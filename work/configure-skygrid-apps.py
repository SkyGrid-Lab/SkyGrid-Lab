import json, subprocess, os, time
os.chdir('/opt/skygrid')
directory=json.load(open('directory.json'))
def occ(*args):
    return subprocess.run(['docker','compose','exec','-T','-u','www-data','nextcloud','php','occ',*args],check=True,text=True,capture_output=True).stdout
for _ in range(120):
    try:
        state=json.loads(occ('status','--output=json'))
        if state.get('installed'): break
    except Exception: pass
    time.sleep(5)
else: raise RuntimeError('Nextcloud did not finish installation')
occ('app:enable','user_ldap');occ('app:enable','files_external')
configs=occ('ldap:show-config','--output=json')
if configs.strip() in ['[]','{}','null']: occ('ldap:create-empty-config')
settings={
'ldapHost':'ldaps://SKYGRID-DC02.ad.skygridlab.com', 'ldapPort':'636',
'ldapBackupHost':'ldaps://SKYGRID-DC01.ad.skygridlab.com','ldapBackupPort':'636',
'ldapBase':'DC=ad,DC=skygridlab,DC=com','ldapBaseUsers':'DC=ad,DC=skygridlab,DC=com',
'ldapBaseGroups':'DC=ad,DC=skygridlab,DC=com',
'ldapAgentName':'CN=SkyGrid app directory reader,CN=Users,DC=ad,DC=skygridlab,DC=com',
'ldapAgentPassword':directory['password'],
'ldapUserFilter':'(&(objectClass=user)(!(objectClass=computer))(!(userAccountControl:1.2.840.113556.1.4.803:=2)))',
'ldapLoginFilter':'(&(objectClass=user)(!(objectClass=computer))(|(sAMAccountName=%uid)(userPrincipalName=%uid)(mail=%uid)))',
'ldapGroupFilter':'(objectClass=group)','ldapUserDisplayName':'displayName',
'ldapEmailAttribute':'mail','ldapUserName':'sAMAccountName','ldapExpertUsernameAttr':'sAMAccountName',
'ldapGroupDisplayName':'cn','ldapGroupMemberAssocAttr':'member',
'ldapConfigurationActive':'1','ldapTLS':'0','turnOffCertCheck':'0',
}
for k,v in settings.items(): occ('ldap:set-config','s01',k,v)
print(occ('ldap:test-config','s01').strip())
occ('config:system:set','default_phone_region','--value=US')
occ('config:system:set','maintenance_window_start','--type=integer','--value=7')
occ('config:system:set','filelocking.enabled','--type=boolean','--value=true')
occ('background:cron')
occ('theming:config','name','SkyGrid Files');occ('theming:config','slogan','Your lab, one signal away.')
occ('theming:config','color','#071421')
mounts=json.loads(occ('files_external:list','--output=json'))
if not any(m.get('mount_point')=='/Share Drive' for m in mounts):
    result=occ('files_external:create','/Share Drive','smb','password::sessioncredentials','-c','host=192.168.1.154','-c','share=Share Drive','-c','domain=SKYGRID')
    print(result.strip())
    mount_id=result.strip().split()[-1]
    if mount_id.isdigit():
        occ('files_external:option',mount_id,'enable_sharing','false')
        occ('files_external:option',mount_id,'filesystem_check_changes','1')
def gitcli(*args):
    return subprocess.run(['docker','compose','exec','-T','-u','git','gitea','gitea','--config','/data/gitea/conf/app.ini',*args],capture_output=True,text=True,check=True).stdout
if 'SkyGrid Domain' not in gitcli('admin','auth','list'):
    gitcli('admin','auth','add-ldap','--name','SkyGrid Domain','--security-protocol','ldaps','--host','SKYGRID-DC02.ad.skygridlab.com','--port','636','--user-search-base','DC=ad,DC=skygridlab,DC=com','--user-filter','(&(objectClass=user)(!(objectClass=computer))(!(userAccountControl:1.2.840.113556.1.4.803:=2))(|(sAMAccountName=%[1]s)(userPrincipalName=%[1]s)(mail=%[1]s)))','--username-attribute','sAMAccountName','--firstname-attribute','givenName','--surname-attribute','sn','--email-attribute','mail','--bind-dn',settings['ldapAgentName'],'--bind-password',directory['password'],'--admin-filter','(memberOf=CN=Domain Admins,CN=Users,DC=ad,DC=skygridlab,DC=com)','--attributes-in-bind')
print('Nextcloud domain sign-in, per-user SMB storage, and Gitea LDAPS configured')
