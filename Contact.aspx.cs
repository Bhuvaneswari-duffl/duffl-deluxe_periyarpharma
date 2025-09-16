using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.IO;
using System.Net.Mail;
using System.Net;
using Newtonsoft.Json.Linq;
public partial class Contact : System.Web.UI.Page
{
     private static string _numbers = "0123456789";
    private static string _numbers1 = "354612897";
    protected void Page_Load(object sender, EventArgs e)
    {
        thnkovr.Attributes.Add("style", "display:none");
  if (!IsPostBack)
        {
            
           
        }
    }
   public bool IsCaptchaValid(string response)
{
    var secretKey = "6Ld3x2QrAAAAAICrS6W2iCVWPUIoP7mRGLGQP48W"; // Replace with your actual secret key
    var client = new WebClient();

   var result = client.DownloadString(
    string.Format("https://www.google.com/recaptcha/api/siteverify?secret={0}&response={1}", secretKey, response));


 var obj = JObject.Parse(result);
    return (bool)obj["success"];
}
   protected void Button1_Click(object sender, EventArgs e)
{
    // 🛡️ Step 1: Honeypot field check (Bot trap)
    if (!string.IsNullOrEmpty(Request.Form["hiddenField"]))
    {
        // It's a bot - ignore submission
        return;
    }

    // 🛡️ Step 2: reCAPTCHA validation
    string captchaResponse = Request.Form["g-recaptcha-response"];
    if (!IsCaptchaValid(captchaResponse))
    {
        // Show captcha error message without reloading page
        ScriptManager.RegisterStartupScript(this, this.GetType(), "showCaptchaError",
            "document.getElementById('captchaError').style.display = 'block';", true);
        return;
    }

    // ✅ Step 3: Check if Page.IsValid (for ASP.NET validators)
    if (IsValid)
    {
        string emailBody = this.PopulateEmailBody();
        string contactthankyou = this.thankyouPopulateEmailBody();
        string useremail = TxtEmailid.Text;

        // Send admin mail
        sendGodaddyMail("vignesh@duffldigital.com", "Contact us enquiry", emailBody);

        // Send thank-you mail to user
        sentthankyoumail(useremail, "Thank You for Contacting Us", contactthankyou);

        // Show success message
        thnkovr.Attributes.Add("style", "display:block");
        lblmesg.Text = "Your enquiry has been submitted successfully.";

        // Clear fields after submission
        TxtName.Text = "";
        TxtMobileno.Text = "";
        TxtEmailid.Text = "";
        TxtMessage.Text = "";
    }
}
    
    private string PopulateEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Contact-admin-mail.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", TxtName.Text.Trim());
        body = body.Replace("{Email}", TxtEmailid.Text.Trim());
        body = body.Replace("{Mobile}", TxtMobileno.Text.Trim());
        body = body.Replace("{Message}", TxtMessage.Text.Trim());

        return body;
    }
     private string thankyouPopulateEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/contact-thankyou.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", TxtName.Text.Trim());
        

        return body;
    }

    public void sendGodaddyMail(string Tomail, string subject, string body)
    {




          var SmtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("forms@quick-query.info", "Periyar Pharma");
        message.Subject = subject;
        message.To.Add(Tomail);
        message.CC.Add("vignesh@duffldigital.com");
        // message.Bcc.Add("asmvelan@parampriti.com");
        message.Body = body;
        message.IsBodyHtml = true;
        //SmtpClient.Port = 25; 
        SmtpClient.EnableSsl = false;
        SmtpClient.Send(message);
    }
     public void sentthankyoumail(string Tomail, string subject, string body)
    {




          var SmtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("forms@quick-query.info", "Periyar Pharma");
        message.Subject = subject;
        message.To.Add(Tomail);
        message.CC.Add("vignesh@duffldigital.com");
        // message.Bcc.Add("asmvelan@parampriti.com");
        message.Body = body;
        message.IsBodyHtml = true;
        //SmtpClient.Port = 25; 
        SmtpClient.EnableSsl = false;
        SmtpClient.Send(message);
    }
}