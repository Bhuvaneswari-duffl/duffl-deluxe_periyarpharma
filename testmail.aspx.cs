using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.IO;

public partial class testmail : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btn_Click(object sender, EventArgs e)
    {
        try
        {
            string stEmail = "selviganesh2006@gmail.com";
            string strApplnNo = "R9777";
            string stMobile = "6435345344";
                
            string emailbody = PopulateEmailBody(strApplnNo);
            string thankemailbody = Populatethankemailbody();
            SendMail(stEmail, strApplnNo, stMobile, emailbody);
            SendMail(stEmail, strApplnNo, stMobile, thankemailbody);
        }
        catch (Exception ex) { }
    }

    public void SendMail(string ToMail, string SerailNo, string MobileNo, string body)
    {
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage("Periyar Pharma Application<inputsfrom@sitequery.info>", ToMail))
            {

                mm.Subject = "Periyar Pharma Admission";
                mm.Body = body;
                MailAddress Bcopy = new MailAddress("veni@duffldigital.com", "venigggg@gmail.com");
               
                mm.Bcc.Add(Bcopy);
                mm.IsBodyHtml = true;
                SmtpClient smtp = new SmtpClient();
                smtp.Host = " relay-hosting.secureserver.net";
                NetworkCredential NetworkCred = new NetworkCredential("inputsfrom@sitequery.info", "forms2021#");
                smtp.Credentials = NetworkCred;
                smtp.Port = 25;
                smtp.UseDefaultCredentials = true;
                smtp.EnableSsl = false;
                smtp.Send(mm);
                Response.Write("Mail sent");

            }
        }
        catch (Exception ex)
        {
            Console.Write(ex.Message);
        }

    }

    private string Populatethankemailbody()
    {
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/thankyou-mail.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{UserName}", "test");

        return body;
    }
    private string PopulateEmailBody(string serialno)
    {
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/login-mail.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Dear}", "test");
        body = body.Replace("{UserName}", "R000");
        body = body.Replace("{Password}", "7878787878");
        body = body.Replace("{Click Here}", "Click here to complete Admission http://periyarpharma.in/registration-login.aspx");

        return body;
    }
}