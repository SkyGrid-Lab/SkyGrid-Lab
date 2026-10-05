package main

import (
 "bytes"
 "context"
 "crypto/tls"
 "crypto/x509"
 "encoding/json"
 "encoding/base64"
 "encoding/pem"
 "fmt"
 "io"
 "net/http"
 "net/url"
 "os"
 "github.com/vmware/govmomi/vim25"
 "github.com/vmware/govmomi/vim25/soap"
 "github.com/vmware/govmomi/sts"
 "github.com/vmware/govmomi/ssoadmin"

 "github.com/vmware/govmomi/ssoadmin/types"
 vim "github.com/vmware/govmomi/vim25/types"
)
type ldapDetails struct { types.LdapIdentitySourceDetails; Certificates []string `xml:"certificates,omitempty"` }
type register struct {
 This vim.ManagedObjectReference `xml:"_this"`
 ServerType string `xml:"serverType"`
 DomainName string `xml:"domainName"`
 DomainAlias string `xml:"domainAlias"`
 Details ldapDetails `xml:"details"`
 AuthenticationType string `xml:"authenticationType"`
 AuthnCredentials *types.SsoAdminIdentitySourceManagementServiceAuthenticationCredentails `xml:"authnCredentials"`
}
type registerBody struct { Req *register `xml:"urn:sso RegisterLdap,omitempty"`; Res *types.RegisterLdapResponse `xml:"urn:sso RegisterLdapResponse,omitempty"`; Fault_ *soap.Fault `xml:"http://schemas.xmlsoap.org/soap/envelope/ Fault,omitempty"` }
func(b *registerBody) Fault()*soap.Fault{return b.Fault_}

func run() error {
 if len(os.Args)>1 && os.Args[1]=="wsdl" {return wsdl()}
 if len(os.Args)>1 && os.Args[1]=="dns" {return dns()}
 ctx:=context.Background()
 u,err:=url.Parse(os.Getenv("GOVC_URL")); if err!=nil{return err}
 u.Path="/sdk"
 u.User=url.UserPassword(os.Getenv("GOVC_USERNAME"),os.Getenv("GOVC_PASSWORD"))
 sc:=soap.NewClient(u,false)
 if err=sc.SetRootCAs(os.Getenv("GOVC_TLS_CA_CERTS"));err!=nil{return err}
 vc,err:=vim25.NewClient(ctx,sc);if err!=nil{return err}
 c,err:=ssoadmin.NewClient(ctx,vc);if err!=nil{return err}
 tokens,err:=sts.NewClient(ctx,vc);if err!=nil{return err}
 signer,err:=tokens.Issue(ctx,sts.TokenRequest{Userinfo:u.User});if err!=nil{return err}
 if err=c.Login(c.WithHeader(ctx,soap.Header{Security:signer}));err!=nil{return err}
 defer c.Logout(ctx)
 existing,err:=c.GetTrustedCertificates(ctx);if err!=nil{return err}
 fmt.Printf("Trusted certificates: %d\n",len(existing))
 if len(os.Args)<2{return nil}
 data,err:=os.ReadFile(os.Args[1]);if err!=nil{return err}
 certs:=[]string{}
 for len(data)>0 {
  block,rest:=pem.Decode(data); data=rest;if block==nil{break};if block.Type!="CERTIFICATE"{continue}
  certs=append(certs,base64.StdEncoding.EncodeToString(block.Bytes))
 }
 if len(certs)!=2{return fmt.Errorf("Expected two directory certificates")}
 sources,err:=c.IdentitySources(ctx);if err!=nil{return err};for _,old:=range sources.LDAPS{if old.Name=="ad.skygridlab.com"{return fmt.Errorf("Source already exists; refusing duplicate")}}
 req:=registerBody{Req:&register{This:c.ServiceContent.IdentitySourceManagementService,ServerType:"ActiveDirectory",DomainName:"ad.skygridlab.com",DomainAlias:"SKYGRID",AuthenticationType:"password",Details:ldapDetails{LdapIdentitySourceDetails:types.LdapIdentitySourceDetails{FriendlyName:"SkyGrid Lab Active Directory",UserBaseDn:"DC=ad,DC=skygridlab,DC=com",GroupBaseDn:"DC=ad,DC=skygridlab,DC=com",PrimaryURL:"ldaps://skygrid-dc01.ad.skygridlab.com:636",FailoverURL:"ldaps://skygrid-dc02.ad.skygridlab.com:636"},Certificates:certs},AuthnCredentials:&types.SsoAdminIdentitySourceManagementServiceAuthenticationCredentails{Username:os.Getenv("SKYGRID_LDAP_USERNAME"),Password:os.Getenv("SKYGRID_LDAP_PASSWORD")}}}
 var res registerBody;if err=c.RoundTrip(ctx,&req,&res);err!=nil{return err};fmt.Println("SkyGrid LDAPS identity source registered with both certificates")
 return nil
}
func wsdl() error {
 data,err:=os.ReadFile(os.Getenv("GOVC_TLS_CA_CERTS"));if err!=nil{return err}
 pool:=x509.NewCertPool();pool.AppendCertsFromPEM(data)
 client:=&http.Client{Transport:&http.Transport{TLSClientConfig:&tls.Config{RootCAs:pool,MinVersion:tls.VersionTLS12}}}
 resp,err:=client.Get(os.Getenv("GOVC_URL")+"/sso-adminserver/sdk/vsphere.local?wsdl");if err!=nil{return err};defer resp.Body.Close()
 b,_:=io.ReadAll(resp.Body);fmt.Printf("WSDL status %d, bytes %d\n",resp.StatusCode,len(b));return os.WriteFile("work/vcenter-sso.wsdl",b,0600)
}
func dns() error {
 data,err:=os.ReadFile(os.Getenv("GOVC_TLS_CA_CERTS"));if err!=nil{return err}
 pool:=x509.NewCertPool();if !pool.AppendCertsFromPEM(data){return fmt.Errorf("invalid TLS trust")}
 client:=&http.Client{Transport:&http.Transport{TLSClientConfig:&tls.Config{RootCAs:pool,MinVersion:tls.VersionTLS12}}}
 req,_:=http.NewRequest("POST",os.Getenv("GOVC_URL")+"/rest/com/vmware/cis/session",nil)
 req.SetBasicAuth(os.Getenv("GOVC_USERNAME"),os.Getenv("GOVC_PASSWORD"))
 resp,err:=client.Do(req);if err!=nil{return err};defer resp.Body.Close()
 var session struct{Value string `json:"value"`};if resp.StatusCode!=200{return fmt.Errorf("REST login status %d",resp.StatusCode)}
 if err=json.NewDecoder(resp.Body).Decode(&session);err!=nil{return err}
 method:="GET";var body io.Reader
 if len(os.Args)>2 {method="PUT";body=bytes.NewBufferString(os.Args[2])}
 req,_=http.NewRequest(method,os.Getenv("GOVC_URL")+"/rest/appliance/networking/dns/servers",body)
 req.Header.Set("vmware-api-session-id",session.Value);req.Header.Set("Content-Type","application/json")
 resp,err=client.Do(req);if err!=nil{return err};defer resp.Body.Close()
 result,_:=io.ReadAll(resp.Body);fmt.Printf("DNS response %d: %s\n",resp.StatusCode,result)
 logout,_:=http.NewRequest("DELETE",os.Getenv("GOVC_URL")+"/rest/com/vmware/cis/session",nil);logout.Header.Set("vmware-api-session-id",session.Value);r,e:=client.Do(logout);if e==nil{r.Body.Close()}
 if resp.StatusCode>=300{return fmt.Errorf("DNS API failed")};return nil
}
func main(){if err:=run();err!=nil{fmt.Fprintln(os.Stderr,err);os.Exit(1)}}




