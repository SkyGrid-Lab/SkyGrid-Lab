using System;
using System.IO;
using System.Text;
using System.Collections.Generic;
using System.Security.Cryptography;
using System.Globalization;

public sealed class SkyUtilRestoreTarget {
    public string Key { get; set; }
    public string Path { get; set; }
    public long Bytes { get; set; }
    public string Sha256 { get; set; }
}

public static class SkyUtilRestoreTar {
    static void Exact(Stream s, byte[] b, int n) {
        int p=0;
        while(p<n) { int k=s.Read(b,p,n-p); if(k<=0) throw new EndOfStreamException(); p+=k; }
    }
    static string Str(byte[] b,int p,int n) {
        int end=p; while(end<p+n && b[end]!=0)end++;
        return Encoding.UTF8.GetString(b,p,end-p);
    }
    static long Number(byte[] b,int p,int n) {
        if((b[p]&128)!=0) {
            long v=b[p]&127; for(int i=p+1;i<p+n;i++)v=checked(v*256+b[i]); return v;
        }
        string s=Str(b,p,n).Trim(); return s.Length==0?0:Convert.ToInt64(s,8);
    }
    static string Hex(byte[] b) { return BitConverter.ToString(b).Replace("-","").ToLowerInvariant(); }
    public static string PathKey(string p) {
        p=p.Replace('\\','/').TrimStart('/').ToLowerInvariant();
        while(p.StartsWith("./",StringComparison.Ordinal))p=p.Substring(2);
        if(p.StartsWith("volumed/",StringComparison.Ordinal))p=p.Substring(8);
        using(SHA256 h=SHA256.Create())return Hex(h.ComputeHash(Encoding.UTF8.GetBytes(p)));
    }
    static Dictionary<string,string> Pax(byte[] b) {
        var d=new Dictionary<string,string>(); int p=0;
        while(p<b.Length) {
            int sp=p; while(sp<b.Length && b[sp]!=32)sp++;
            if(sp==b.Length)throw new InvalidDataException("PAX length");
            int len=int.Parse(Encoding.ASCII.GetString(b,p,sp-p),CultureInfo.InvariantCulture);
            if(len<=sp-p+1 || p+len>b.Length)throw new InvalidDataException("PAX record");
            string v=Encoding.UTF8.GetString(b,sp+1,p+len-sp-2);
            int eq=v.IndexOf('='); if(eq>0)d[v.Substring(0,eq)]=v.Substring(eq+1);
            p+=len;
        }
        return d;
    }
    // Targets are supplied by the caller after validating destination paths.
    // Unmatched archive entries are consumed without writing them.
    public static int Extract(Stream s, SkyUtilRestoreTarget[] targets) {
        var wanted=new Dictionary<string,SkyUtilRestoreTarget>(StringComparer.OrdinalIgnoreCase);
        foreach(var t in targets) {
            if(t==null || String.IsNullOrEmpty(t.Key) || wanted.ContainsKey(t.Key))
                throw new InvalidDataException("Duplicate target");
            wanted.Add(t.Key,t);
        }
        var seen=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        var h=new byte[512]; var buf=new byte[1048576];
        Dictionary<string,string> pax=null; string longName=null;
        while(true) {
            Exact(s,h,512); bool zero=true;
            for(int j=0;j<512;j++)if(h[j]!=0){zero=false;break;}
            if(zero)break;
            long checksum=Number(h,148,8), sum=0;
            for(int j=0;j<512;j++)sum+=(j>=148 && j<156)?32:h[j];
            if(sum!=checksum)throw new InvalidDataException("Tar checksum");
            string name=Str(h,0,100), prefix=Str(h,345,155);
            if(prefix.Length>0)name=prefix+"/"+name;
            long size=Number(h,124,12); char type=(char)h[156];
            if(type=='x' || type=='g' || type=='L' || type=='K') {
                if(size>4194304 || size<0)throw new InvalidDataException("Tar metadata size");
                byte[] meta=new byte[(int)size]; Exact(s,meta,meta.Length);
                if(type=='x')pax=Pax(meta);
                if(type=='L')longName=Encoding.UTF8.GetString(meta).TrimEnd('\0','\n');
                Exact(s,buf,(int)((512-size%512)%512)); continue;
            }
            if(longName!=null)name=longName;
            if(pax!=null) {
                if(pax.ContainsKey("path"))name=pax["path"];
                if(pax.ContainsKey("size"))size=long.Parse(pax["size"],CultureInfo.InvariantCulture);
            }
            if(size<0)throw new InvalidDataException("Negative size");
            string key=PathKey(name); SkyUtilRestoreTarget t=null;
            bool match=(type=='0' || type=='\0') && wanted.TryGetValue(key,out t);
            if(match && (!seen.Add(key) || size!=t.Bytes))throw new InvalidDataException("Target mismatch");
            FileStream output=null; SHA256 hash=null;
            try {
                if(match) {
                    string dir=Path.GetDirectoryName(t.Path);
                    Directory.CreateDirectory(dir);
                    output=new FileStream(t.Path+".partial",FileMode.CreateNew,FileAccess.Write,FileShare.None);
                    hash=SHA256.Create();
                }
                long left=size;
                while(left>0) {
                    int take=(int)Math.Min((long)buf.Length,left); Exact(s,buf,take);
                    if(match) { output.Write(buf,0,take); hash.TransformBlock(buf,0,take,buf,0); }
                    left-=take;
                }
                if(match) {
                    hash.TransformFinalBlock(new byte[0],0,0);
                    if(!String.Equals(Hex(hash.Hash),t.Sha256,StringComparison.OrdinalIgnoreCase))
                        throw new InvalidDataException("Target content mismatch");
                    output.Flush(true); output.Dispose(); output=null;
                    File.Move(t.Path+".partial",t.Path);
                }
            } finally {
                if(output!=null)output.Dispose();
                if(hash!=null)hash.Dispose();
            }
            Exact(s,buf,(int)((512-size%512)%512)); pax=null; longName=null;
        }
        // Consume through EOF so the caller can verify the decryptor exit code.
        while(s.Read(buf,0,buf.Length)>0) {}
        if(seen.Count!=wanted.Count)throw new InvalidDataException("Archive targets missing");
        return seen.Count;
    }
}
