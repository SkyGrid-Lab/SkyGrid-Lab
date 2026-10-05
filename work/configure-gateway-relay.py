import json,sys,pathlib,subprocess
data=json.load(sys.stdin)
root=pathlib.Path('/etc/postfix/private')
root.mkdir(mode=0o700,exist_ok=True)
root.chmod(0o700)
p=root/'smtp2go'
p.write_text('[mail.smtp2go.com]:2525 '+data['username']+':'+data['password']+'\n')
p.chmod(0o600)
subprocess.run(['postmap',str(p)],check=True)
pathlib.Path(str(p)+'.db').chmod(0o600)
policy=pathlib.Path('/etc/postfix/tls_policy')
policy.write_text('[10.90.0.2]:2526 secure match=mail.skygridlab.com servername=mail.skygridlab.com\n[10.90.0.2]:2527 secure match=mail.skygridlab.com servername=mail.skygridlab.com\n[mail.smtp2go.com]:2525 secure match=mail.smtp2go.com servername=mail.smtp2go.com\n')
subprocess.run(['postmap',str(policy)],check=True)
for value in ['relayhost = [mail.smtp2go.com]:2525','smtp_sasl_auth_enable = yes','smtp_sasl_password_maps = hash:/etc/postfix/private/smtp2go','smtp_sasl_security_options = noanonymous','smtp_sasl_tls_security_options = noanonymous','smtp_tls_policy_maps = hash:/etc/postfix/tls_policy']:
 subprocess.run(['postconf','-e',value],check=True)
subprocess.run(['postfix','check'],check=True)
subprocess.run(['postfix','reload'],check=True)
print('Gateway delivery-failure relay configured; credentials restricted to root.')
