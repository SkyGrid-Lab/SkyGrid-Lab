using System;
using System.Diagnostics;
using System.IO;
using System.ServiceProcess;
using System.Threading;
public sealed class SkyGridPrivateTLS : ServiceBase {
 readonly string root=@"C:\ProgramData\SkyGrid\PKI\ManagedTLS";
 Timer timer;int busy;Process client;
 public SkyGridPrivateTLS(){ServiceName="SkyGridPrivateTLS";CanStop=true;AutoLog=true;}
 protected override void OnStart(string[] args){timer=new Timer(Run,null,TimeSpan.Zero,TimeSpan.FromHours(4));}
 protected override void OnCustomCommand(int command){if(command==128)ThreadPool.QueueUserWorkItem(Run,true);else base.OnCustomCommand(command);}
 void Log(string text){lock(this){File.AppendAllText(Path.Combine(root,"service-renew.log"),DateTime.UtcNow.ToString("o")+" "+text+Environment.NewLine);}}
 void Run(object state){
  if(Interlocked.CompareExchange(ref busy,1,0)!=0)return;
  try{
   string fqdn=Environment.MachineName.ToLowerInvariant()+".ad.skygridlab.com";
   bool force=state is bool && (bool)state;
   bool enroll=!File.Exists(Path.Combine(root,"current.json"));
   string args=enroll?
    "--source csr --csrfile \""+Path.Combine(root,"native-request.csr")+"\" --id skygrid-management-native --friendlyname SkyGrid-Management-TLS --validation selfhosting --store pemfiles --pemfilespath \""+Path.Combine(root,"pem")+"\" --pemfilesname management --installation script --script \""+Path.Combine(root,"Apply-NativeManagementCertificate.ps1")+"\" --scriptparameters \"-Thumbprint {CertThumbprint}\" --notaskscheduler --accepttos":
    (force?"--renew --force --nocache --id skygrid-management-native --notaskscheduler":"--renew --id skygrid-management-native --notaskscheduler");
   var info=new ProcessStartInfo(Path.Combine(root,@"client\wacs.exe"),args);
   info.WorkingDirectory=Path.Combine(root,"client");info.UseShellExecute=false;info.CreateNoWindow=true;
   info.RedirectStandardOutput=true;info.RedirectStandardError=true;
   client=new Process();client.StartInfo=info;
   client.OutputDataReceived+=(s,e)=>{if(e.Data!=null)Log(e.Data);};
   client.ErrorDataReceived+=(s,e)=>{if(e.Data!=null)Log(e.Data);};
   Log(enroll?"ENROLL_START":"RENEW_CHECK_START");
   client.Start();client.BeginOutputReadLine();client.BeginErrorReadLine();client.WaitForExit();
   int code=client.ExitCode;
   File.WriteAllText(Path.Combine(root,"service-last-result.txt"),DateTime.UtcNow.ToString("o")+" EXIT="+code);
   Log("CLIENT_EXIT="+code);
  }catch(Exception e){Log("CLIENT_FAILURE "+e.GetType().Name);File.WriteAllText(Path.Combine(root,"service-last-result.txt"),DateTime.UtcNow.ToString("o")+" FAILURE="+e.GetType().Name);}
  finally{if(client!=null){client.Dispose();client=null;}Interlocked.Exchange(ref busy,0);}
 }
 protected override void OnStop(){
  if(timer!=null)timer.Change(Timeout.Infinite,Timeout.Infinite);
  if(Interlocked.CompareExchange(ref busy,0,0)!=0){
   RequestAdditionalTime(120000);
   for(int n=0;n<110&&Interlocked.CompareExchange(ref busy,0,0)!=0;n++)Thread.Sleep(1000);
   if(Interlocked.CompareExchange(ref busy,0,0)!=0)throw new InvalidOperationException("Certificate operation active; no forced termination requested.");
  }
  if(timer!=null)timer.Dispose();
 }
 public static void Main(){ServiceBase.Run(new SkyGridPrivateTLS());}
}
