import smtplib,ssl
s=smtplib.SMTP('127.0.0.1',25,timeout=20)
s.ehlo();s._host='edge01.skygridlab.com';s.starttls(context=ssl.create_default_context());s.ehlo()
s.mail('test@example.net')
code,message=s.rcpt('support@skygridlab.com')
print('Support recipient:',code,message.decode())
assert code==250
s.rset();s.quit()

