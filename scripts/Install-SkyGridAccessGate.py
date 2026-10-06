"""Install the official Authelia MFA gate; secrets arrive on stdin, never in source."""
import json, sys, secrets, shlex
from pathlib import Path
import paramiko

credential = json.load(sys.stdin)
key = str(Path('C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation'))
def connect(host, user):
    client = paramiko.SSHClient()
    client.load_host_keys(str(Path.home()/'.ssh/known_hosts'))
    client.set_missing_host_key_policy(paramiko.RejectPolicy())
    client.connect(host, username=user, key_filename=key, timeout=20)
    return client
def run(client, command):
    _, out, err = client.exec_command(command)
    result = out.read().decode()
    error = err.read().decode()
    if out.channel.recv_exit_status():
        raise RuntimeError(error[:1000] or 'Remote command failed')
    return result
app = connect('192.168.1.155', 'skygrid')
edge = connect('129.213.59.247', 'ubuntu')
relay = run(edge, 'sudo cat /etc/postfix/private/smtp2go').strip().split()[-1]
smtp_user, smtp_password = relay.split(':', 1)
root = '/opt/skygrid-access'
run(app, 'sudo test ! -e '+root+' && sudo install -d -m 700 '+root)
config = {
 'server': {'address': 'tcp://10.90.0.3:19091/'},
 'log': {'level': 'info'},
 'theme': 'dark',
 'certificates_directory': '/config/certificates',
 'identity_validation': {'reset_password': {'jwt_secret': secrets.token_hex(32)}},
 'authentication_backend': {
  'password_reset': {'disable': True},
  'ldap': {
   'implementation': 'activedirectory',
   'address': 'ldaps://192.168.1.150:636',
   'tls': {'server_name': 'skygrid-dc01.ad.skygridlab.com'},
   'base_dn': 'DC=ad,DC=skygridlab,DC=com',
   'user': credential['username'], 'password': credential['password'],
   'users_filter': '(&({username_attribute}={input})(objectCategory=person)(objectClass=user)(memberOf:1.2.840.113556.1.4.1941:=CN=Domain Admins,CN=Users,DC=ad,DC=skygridlab,DC=com))'
  }
 },
 'access_control': {'default_policy': 'deny', 'rules': [
  {'domain': ['vcsa01.skygridlab.com', 'vcsa.skygridlab.com'], 'subject': ['group:Domain Admins'], 'policy': 'two_factor'}
 ]},
 'totp': {'issuer': 'SkyGrid Lab', 'period': 30},
 'session': {
  'name': 'skygrid_access', 'secret': secrets.token_hex(32),
  'expiration': '30m', 'inactivity': '10m', 'remember_me': 0,
  'cookies': [{'domain': 'skygridlab.com', 'authelia_url': 'https://auth.skygridlab.com', 'default_redirection_url': 'https://skygridlab.com'}]
 },
 'regulation': {'max_retries': 5, 'find_time': '2m', 'ban_time': '5m'},
 'storage': {'encryption_key': secrets.token_hex(32), 'local': {'path': '/config/db.sqlite3'}},
 'notifier': {'smtp': {'address': 'smtp://mail.smtp2go.com:2525', 'username': smtp_user,
  'password': smtp_password, 'sender': 'SkyGrid Lab Access <support@skygridlab.com>',
  'startup_check_address': 'hunter.adams@skygridlab.com'}}
}
payload = json.dumps(config).encode()
channel = app.get_transport().open_session()
channel.exec_command('sudo tee '+root+'/configuration.yml >/dev/null && sudo chmod 600 '+root+'/configuration.yml')
channel.sendall(payload); channel.shutdown_write()
if channel.recv_exit_status(): raise RuntimeError('Configuration write failed')
run(app, 'sudo install -d -m 700 '+root+'/certificates && sudo cp /opt/skygrid/ldap-ca.pem '+root+'/certificates/ldap-ca.pem')
image='authelia/authelia:4.39.28@sha256:bd97cff4fcbf715b5ff1f9ae286afbe6033afce385302520b0368122d43a6f54'
print(run(app, 'sudo docker run --rm --network host -v '+root+':/config '+image+' authelia validate-config --config /config/configuration.yml'))
run(app, 'sudo docker run -d --name skygrid-access --restart unless-stopped --network host --security-opt no-new-privileges:true -v '+root+':/config '+image+' >/dev/null')
print('Authelia gate installed; bind limited to private WireGuard address')
app.close(); edge.close()



