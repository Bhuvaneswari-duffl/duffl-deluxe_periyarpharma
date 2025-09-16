using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class test : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("inputsfrom@sitequery.info");
        message.Subject = "Test";
        message.To.Add("developer4.ppweb@gmail.com");
        //message.Bcc.Add("pavithra@parampriti.com, asmvelan@parampriti.com");
        message.Body = "test";
        message.IsBodyHtml = true;
        SmtpClient smtp = new SmtpClient("relay-hosting.secureserver.net");
        smtp.Credentials = new System.Net.NetworkCredential("inputsfrom@sitequery.info", "info123");
        smtp.Port = 25;
        smtp.EnableSsl = false;

        smtp.Send(message);
    }
}