using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.IO;
using System.Net;
using System.Data;
using System.Data.Common;
using System.Data.SqlClient;
using System.Configuration;
public partial class grievances : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        

    }
    public void clear()
    {
        txtName.Text = "";
        txtCourse.Text = "";
        txtDetails.Text = "";
        txtEmailId.Text = "";
        txtPhoneNo.Text = "";
        txtOthers.Text = "";
     
        test1.Checked = true;
        txtOthers.Attributes.Add("style", "dispaly:none");
        thnkovr.Attributes.Add("style", "display:none");

    }
    protected void btnSend_Click(object sender, EventArgs e)
    {
        string name = string.Empty;
        if (!string.IsNullOrEmpty(txtName.Text))
            name = txtName.Text.Trim();
        string mobileno = string.Empty;
        if (!string.IsNullOrEmpty(txtPhoneNo.Text))
            mobileno = txtPhoneNo.Text.Trim();
        string course = string.Empty;
        if (!string.IsNullOrEmpty(txtCourse.Text))
            course = txtCourse.Text.Trim();
        string details = string.Empty;
        if (!string.IsNullOrEmpty(txtDetails.Text))
            details = txtDetails.Text.Trim();
        string others = string.Empty;

        string complaints = string.Empty;
        if (test1.Checked)
            complaints = "Academic";
        if (test2.Checked)
            complaints = "Infrastructural";
        if (test3.Checked)
        {
            complaints = "Others";
            others = txtOthers.Text.Trim();
        }

        string stErrorText = string.Empty;
        string emailBody = PopulateEmailBody(complaints, others);
          string contactthankyou = this.thankyouPopulateEmailBody();
                string useremail = txtEmailId.Text;
                sentthankyoumail(useremail, "Grievance Form Submitted Successfully", contactthankyou);
        sendGodaddyMail("New Grievance Submitted", emailBody);
        thnkovr.Attributes.Add("style", "display:block");
        lblmesg.Text = "Your grievance submitted successfully.";
      
        txtName.Text = "";
        txtCourse.Text = "";
        txtDetails.Text = "";
        txtEmailId.Text = "";
        txtPhoneNo.Text = "";
        txtOthers.Text = "";

        test1.Checked = true;
        txtOthers.Attributes.Add("style", "dispaly:none");

        //Response.Redirect("thankyou.aspx");
    }
 private string thankyouPopulateEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/grievance-thankyou.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", txtName.Text.Trim());
        

        return body;
    }
    public string PopulateEmailBody(string comp, string Others)
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/grievance-admin-mail.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", txtName.Text.Trim());
        body = body.Replace("{Mobile}", txtPhoneNo.Text.Trim());
        body = body.Replace("{Course}", txtCourse.Text.Trim());
        body = body.Replace("{emailid}", txtEmailId.Text.Trim());
        body = body.Replace("{Details}", txtDetails.Text.Trim());
        body = body.Replace("{Complaints}", comp.Trim());
        body = body.Replace("{Others}", Others);
        
        return body;
    }

    public static void sendGodaddyMail(string subject, string body)
    {

        //try
        //{
        var SmtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("forms@quick-query.info", "Periyar Pharma");
        message.Subject = subject;
    
         message.To.Add("periyarcps@gmail.com");
         message.CC.Add("vignesh@duffldigital.com");
        // message.Bcc.Add("asmvelan@parampriti.com");
        message.Body = body;
        message.IsBodyHtml = true;
        //SmtpClient.Port = 25; 
        SmtpClient.EnableSsl = false;
        SmtpClient.Send(message);


        //}
        //catch (Exception ex)
        //{

        //}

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