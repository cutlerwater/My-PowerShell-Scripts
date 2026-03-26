$sendMailMessageSplat = @{
    From = 'me <cutlerwater2@live.com>'
    To = 'ITGroup <cutlerwater2@live.com>'
    Cc = 'User02 <user02@fabrikam.com>'
    Bcc = 'ITMgr <cutlerwater2@live.com>'
    Subject = "Don't forget today's meeting!"
    #Credential = 'domain01\admin01'
    #UseSsl = $true
}
Send-MailMessage @sendMailMessageSplat