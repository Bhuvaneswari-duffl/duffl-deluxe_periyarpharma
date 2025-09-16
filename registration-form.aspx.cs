using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class registration_formvtwo : System.Web.UI.Page
{
    Registration reg = new Registration();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string stName = string.Empty;
            string stDOB = string.Empty;
            string stEmail = string.Empty;
            string stMobile = string.Empty;
            string stCourseMode = string.Empty;
            string stCourseType = string.Empty;
            string stSubject = string.Empty;
            string stApplnFor = string.Empty;
            string stChoice1 = string.Empty;
            string strError = string.Empty;
            string stSource = string.Empty;
            lblErrMsg.Text = "";

            stName = txtName.Text.Trim();
            stDOB = txtDateofBirth.Text.Trim();
            stMobile = txtMobileNo.Text.Trim();
            stEmail = txtEmailId.Text.Trim();
            stCourseMode = rbCoursemode.SelectedItem.Text;
            stCourseType = rbCourseType.SelectedItem.Text;
            stSubject = ddlsubject.SelectedItem.Value;
            stApplnFor = ddlApplicationFor.SelectedItem.Value;
            stChoice1 = ddlChoice1.SelectedItem.Value;
            stSource = ddlSource.SelectedItem.Value;


            if (string.IsNullOrEmpty(stName)) strError = "Enter Name";
            else if (string.IsNullOrEmpty(stDOB)) strError = "Enter DOB";
            else if (string.IsNullOrEmpty(stMobile)) strError = "Enter MobileNo";
            else if (string.IsNullOrEmpty(stEmail)) strError = "Enter Email ID";
            else if (string.IsNullOrEmpty(stCourseMode)) strError = "Select Course Mode";
            else if (string.IsNullOrEmpty(stCourseType)) strError = "Select Course Type";
            else if (string.IsNullOrEmpty(stApplnFor))
            {
                if(rbCoursemode.SelectedItem.Text == "Regular")
                {
                    strError = "Select ApplicationFor";
                }
                else
                {
                    strError = "";
                }     
            }
            else if (string.IsNullOrEmpty(stChoice1)) strError = "Select Choice of Branch";
            else if (string.IsNullOrEmpty(stSource)) strError = "Select Source";

            else if ((stCourseType == "UG" || stCourseType == "Diploma") && (string.IsNullOrEmpty(stSubject)))
            {
                strError = "Select Subject taken";
            }
            else if (IsEmailIdExistsInForm(stEmail))
                strError = "Email Id already exists";
            else if (IMobileNoExistsInForm(txtMobileNo.Text))
                strError = "Mobile no already exists";


            if (stCourseType == "UG" || stCourseType == "Diploma")
            {
                div_subj.Attributes.Add("style", "display:block");
            }
            else
            {
                div_subj.Attributes.Add("style", "display:none");
            }

            if (string.IsNullOrEmpty(strError))
            {
                reg.NameOfApplicant = stName;
                reg.CandidateMobileNo = stMobile;
                reg.EmailID = stEmail;
                reg.DateOfBirth = DateTime.ParseExact(stDOB, "dd/MM/yyyy", System.Globalization.CultureInfo.InvariantCulture);
                reg.CandidateMobileNo = stMobile;
                reg.CourseType = stCourseType;
                reg.Coursemode = stCourseMode;
                reg.Subject = stSubject;
                reg.ApplicationFor = stApplnFor;
                reg.TextApplicationFor = ddlApplicationFor.SelectedItem.Text;
                reg.Choice = stChoice1;
                reg.PostedDate = Utility.IndianTime;
                reg.Source = stSource;

                string strApplnNo = reg.AddRegistrationForm2024(reg);
                if (!string.IsNullOrEmpty(strApplnNo))
                {
                    Session["ApplicationNo"] = strApplnNo;
                    string emailbody = PopulateEmailBody(strApplnNo);
                    string thankemailbody = Populatethankemailbody();
                    string adminemailbody = PopulateadminemailBody(strApplnNo);
                    SendMailpopulate(stEmail, emailbody);
                    SendMailThankyou(stEmail, thankemailbody);
                    SendMails("pcpsadmissions@gmail.com", adminemailbody);
                    clear();
                    Response.Redirect("Welcome.aspx");
                }
                else
                {
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Something Went Wrong!!');</script>");
                }
            }
            else
            {
                //Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Something Went Wrong!!');</script>");
                lblErrMsg.Text = strError;
            }
        }
        catch (Exception ex) { }
    }
    public void SendMailpopulate(string ToMail, string body)
    {
        //try
        //{
            SmtpClient smtpClient = new SmtpClient("relay-hosting.secureserver.net"); // Use your actual SMTP server
            smtpClient.Credentials = new System.Net.NetworkCredential("forms@quick-query.info", "info2023##");
            smtpClient.EnableSsl = true; // Set to false if SSL is not required
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", "Periyar Pharma");
            message.Subject = "Periyar Pharma Admission " + DateTime.Now.Year + "";
            message.To.Add(ToMail);
            message.Body = body;
            message.IsBodyHtml = true;
            smtpClient.Send(message);
        //}
        //catch (Exception ex)
        //{
        //}

    }


    public void SendMails(string ToMail, string body)
    {
        //try
        //{
            SmtpClient smtpClient = new SmtpClient("relay-hosting.secureserver.net"); // Use your actual SMTP server
            smtpClient.Credentials = new System.Net.NetworkCredential("forms@quick-query.info", "info2023##");
            smtpClient.EnableSsl = true; // Set to false if SSL is not required
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", "Periyar Pharma");
            message.Subject = "Periyar Pharma Admission " + DateTime.Now.Year + "";
            message.To.Add(ToMail);
            message.Body = body;
            message.IsBodyHtml = true;
            smtpClient.Send(message);
        //}
        //catch (Exception ex)
        //{
        //}
    }

    public void SendMailThankyou(string ToMail, string body)
    {
        //try
        //{
            SmtpClient smtpClient = new SmtpClient("relay-hosting.secureserver.net"); // Use your actual SMTP server
            smtpClient.Credentials = new System.Net.NetworkCredential("forms@quick-query.info", "info2023##");
            smtpClient.EnableSsl = true; // Set to false if SSL is not required
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", "Periyar Pharma");
            message.Subject = "Periyar Pharma Admission " + DateTime.Now.Year + "";
            message.To.Add(ToMail);
            message.Body = body;
            message.IsBodyHtml = true;
            smtpClient.Send(message);
        //}
        //catch (Exception ex)
        //{
        //}
    }

    private string Populatethankemailbody()
    {
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(Server.MapPath("/mailtemplate/thankyou-mail.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{UserName}", txtName.Text);

        return body;
    }
    private string PopulateEmailBody(string serialno)
    {
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(Server.MapPath("/mailtemplate/login-mail.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Dear}", txtName.Text);
        body = body.Replace("{UserName}", serialno);
        body = body.Replace("{Password}", txtMobileNo.Text.Trim());
        body = body.Replace("{Click Here}", "Click here to complete Admission http://periyarpharma.in/registration-login.aspx");

        return body;
    }
    private string PopulateadminemailBody(string serialno)
    {
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(Server.MapPath("/mailtemplate/admin-mail.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", txtName.Text);
        body = body.Replace("{ApplicationNo}", serialno);
        body = body.Replace("{MobileNo}", txtMobileNo.Text.Trim());
        body = body.Replace("{EmailID}", txtEmailId.Text.Trim());
        body = body.Replace("{Dob}", txtDateofBirth.Text.Trim());
        body = body.Replace("{CourseType}", rbCourseType.SelectedItem.Text);
        body = body.Replace("{CourseMode}", rbCoursemode.SelectedItem.Text);
        body = body.Replace("{Applicationfor}", ddlApplicationFor.SelectedItem.Text);
        body = body.Replace("{Choice}", ddlChoice1.SelectedItem.Text);
        body = body.Replace("{Subject}", ddlsubject.SelectedItem.Text);
        body = body.Replace("{Source}", ddlSource.SelectedItem.Value);

        return body;
    }

    public void clear()
    {
        txtName.Text = "";
        txtMobileNo.Text = "";
        txtEmailId.Text = "";
        txtDateofBirth.Text = "";
        rbCoursemode.ClearSelection();
        ddlApplicationFor.ClearSelection();
        ddlChoice1.ClearSelection();
        rbCourseType.ClearSelection();
    }
    protected void rbCourseType_SelectedIndexChanged(object sender, EventArgs e)
    {
        string coursemode = string.Empty;
        if (rbCoursemode.SelectedIndex != -1) coursemode = rbCoursemode.SelectedItem.Value;
        string coursetype = rbCourseType.SelectedItem.Value;
        BindApplyingFor(coursetype, coursemode);
    }

    public void BindSubject(string course)
    {
        try
        {
            string SubjectID = string.Empty;
            if (course == "1" || course == "2")
            {
                SubjectID = "1,2,3";
            }
            else if (course == "5")
            {
                SubjectID = "2,4,5";
            }

            if (!string.IsNullOrEmpty(SubjectID))
            {
                ddlsubject.Enabled = true;
                ddlsubject.Items.Clear();
                ddlsubject.Items.Insert(0, new ListItem("Select", ""));
                string stSID = string.Empty;
                string stSubject = string.Empty;
                DataSet dsContent = reg.ViewSubjectByID(SubjectID);
                if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
                {
                    for (int i = 0; i < dsContent.Tables[0].Rows.Count; i++)
                    {
                        stSID = Convert.ToString(dsContent.Tables[0].Rows[i]["ID"]);
                        stSubject = Convert.ToString(dsContent.Tables[0].Rows[i]["Subject"]);
                        ddlsubject.Items.Add(new ListItem(stSubject, stSID));
                    }
                    ddlsubject.DataBind();
                }
            }
            else
            {
                ddlsubject.Enabled = false;
                ddlsubject.Items.Clear();
                ddlsubject.Items.Insert(0, new ListItem("Select", ""));
                ddlsubject.Items.Insert(0, new ListItem("No Subject Available", ""));
            }
        }
        catch (Exception ex)
        {
        }
    }
    public void BindApplyingFor(string coursetype, string coursemode)
    {
        try
        {
            ddlApplicationFor.Enabled = true;
            ddlApplicationFor.Items.Clear();
            ddlApplicationFor.Items.Insert(0, new ListItem("Select", ""));
            ddlChoice1.Enabled = true;
            ddlChoice1.Items.Clear();
            ddlChoice1.Items.Insert(0, new ListItem("Select", ""));
            ddlsubject.Items.Clear();
            ddlsubject.Items.Insert(0, new ListItem("Select", ""));
            ddlsubject.Enabled = false;

            string stCourseID = string.Empty;
            string stCourse = string.Empty;
            DataSet dsContent = reg.ViewCourseNameByModeType(coursetype, coursemode);
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsContent.Tables[0].Rows.Count; i++)
                {
                    stCourseID = Convert.ToString(dsContent.Tables[0].Rows[i]["CourseID"]);
                    stCourse = Convert.ToString(dsContent.Tables[0].Rows[i]["CourseName"]);
                    ddlApplicationFor.Items.Add(new ListItem(stCourse, stCourseID));
                }
                ddlApplicationFor.DataBind();
            }
            else
            {
                ddlApplicationFor.Enabled = false;
                ddlApplicationFor.Items.Insert(0, new ListItem("No Course Available", ""));
                ddlChoice1.Enabled = false;
            }
        }
        catch (Exception ex)
        {
        }
    }
    protected void rbCoursemode_SelectedIndexChanged(object sender, EventArgs e)
    {

        if (rbCoursemode.SelectedItem.Text == "Lateral")
        {
            ddlChoice1.Enabled = false;
        }
        if (rbCourseType.SelectedIndex != -1)
        {
            string coursemode = rbCoursemode.SelectedItem.Text.Trim();
            string coursetype = rbCourseType.SelectedItem.Text.Trim();
            rvApplicationfor.Visible = false;
            BindApplyingFor(coursetype, coursemode);
        }
    }

    protected void ddlApplicationFor_SelectedIndexChanged(object sender, EventArgs e)
    {
        string coursemode = rbCoursemode.SelectedItem.Text.Trim();
        string coursetype = rbCourseType.SelectedItem.Text.Trim();

        string course = ddlApplicationFor.SelectedValue;
        BindBranchName(course, coursetype, coursemode);
        BindSubject(course);
    }
    public void BindBranchName(string course, string coursetype, string coursemode)
    {
        try
        {
            ddlChoice1.Enabled = true;
            ddlChoice1.Items.Clear();
            ddlChoice1.Items.Insert(0, new ListItem("Select", ""));

            string stBranchID = string.Empty;
            string stBranch = string.Empty;
            DataSet dsContent = reg.ViewBranchByCNameModeType(course, coursetype, coursemode);
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsContent.Tables[0].Rows.Count; i++)
                {
                    stBranchID = Convert.ToString(dsContent.Tables[0].Rows[i]["BranchID"]);
                    stBranch = Convert.ToString(dsContent.Tables[0].Rows[i]["Branchname1"]);
                    ddlChoice1.Items.Add(new ListItem(stBranch, stBranchID));
                }
                ddlChoice1.DataBind();
            }
        }
        catch (Exception ex)
        {
        }
    }
    public bool IsEmailIdExistsInForm(string stEmailId)
    {
        bool IsExists = false;
        if (string.IsNullOrEmpty(stEmailId))
            IsExists = false;
        else
        {
            DataSet ds = reg.ViewRegByEmailId23(stEmailId);
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                IsExists = true;
        }
        return IsExists;
    }
    public bool IMobileNoExistsInForm(string stMobileNo)
    {
        bool IsExists = false;
        if (string.IsNullOrEmpty(stMobileNo))
            IsExists = false;
        else
        {
            DataSet ds = reg.ViewRegByMobileNo23(stMobileNo);
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                IsExists = true;
        }
        return IsExists;
    }


}