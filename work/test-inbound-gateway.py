import smtplib, ssl
s = smtplib.SMTP('127.0.0.1',25,timeout=15)
s.ehlo('test.skygridlab.com')
s._host='edge01.skygridlab.com'
s.starttls(context=ssl.create_default_context())
s.ehlo('test.skygridlab.com')
print('Public SMTP certificate validated.')
s.mail('test@example.com')
for address in ['hunter.adams@skygridlab.com','hunter@skygridlab.com','postmaster@skygridlab.com','not-a-real-user@skygridlab.com','unrelated@example.net']:
    code,_=s.rcpt(address)
    print(address,code)
    expected=250 if address in ['hunter.adams@skygridlab.com','hunter@skygridlab.com','postmaster@skygridlab.com'] else (550 if address.endswith('@skygridlab.com') else 554)
    if code!=expected: raise RuntimeError('Unexpected recipient handling')
s.rset()
s.quit()
print('No message sent. Valid recipients accepted; unknown recipients and external relay rejected.')
