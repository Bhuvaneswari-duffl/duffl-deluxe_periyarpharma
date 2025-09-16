using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.IO;
using System.Net.Mail;
using System.Net;
using System.Web.Security;
public partial class enrollment_form : System.Web.UI.Page
{
    alumini alum = new alumini();
    private static string _numbers = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
    Random random = new Random();
    protected void Page_Load(object sender, EventArgs e)
    {
        string Srno = Convert.ToString(Request.QueryString["RegID"]);
        if (!string.IsNullOrEmpty(Srno))
        {
            int sno = Convert.ToInt32(Srno);
            if (!IsPostBack)
            {
                BindDetails(sno);


            }
        }

    }

    public void BindDetails(int ID)
    {
        DataSet dsContent = alum.ViewAluminiById(ID);
        if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
        {

            //txtEmailId.ReadOnly = true;
            //txtMobileNo.ReadOnly = true;
            txtName.ReadOnly = true;
            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["RegistrationNo"])))
                txtRegistrationNo.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["RegistrationNo"]);

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Name"])))
                txtName.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["Name"]);

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["EmailId"])))
                txtEmailId.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["EmailId"]);

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["MobileNo"])))
                txtMobileNo.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["MobileNo"]);

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["WhatsappNo"])))
                txtWhatsappNo.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["WhatsappNo"]);

            // if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Degree"])))
            //     txtDegree.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["Degree"]);

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Designation"])))
                txtJobDesignation.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["Designation"]);

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Organisation"])))
                txtOrganisation.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["Organisation"]);

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Address"])))
                txtAddress.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["Address"]);

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Department"])))
            {
                string stDepartment = Convert.ToString(dsContent.Tables[0].Rows[0]["Department"]);
                ddlDepartment.Items.FindByText(ddlDepartment.SelectedItem.Text).Selected = false;
                ddlDepartment.Items.FindByText(stDepartment).Selected = true;

            }
            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["PassingYear"])))
            {
                string stPassingyear = Convert.ToString(dsContent.Tables[0].Rows[0]["PassingYear"]);
                ddlPassingyear.Items.FindByText(ddlPassingyear.SelectedItem.Text).Selected = false;
                ddlPassingyear.Items.FindByText(stPassingyear).Selected = true;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["AdmissionYear"])))
            {
                string stAdmissionyear = Convert.ToString(dsContent.Tables[0].Rows[0]["AdmissionYear"]);
                ddlAdmissionyear.Items.FindByText(ddlAdmissionyear.SelectedItem.Text).Selected = false;
                ddlAdmissionyear.Items.FindByText(stAdmissionyear).Selected = true;
            }

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["PhotoUrl"])))
            {
                hdnPhoto.Value = Convert.ToString(dsContent.Tables[0].Rows[0]["PhotoUrl"]);
                string filePath = System.Configuration.ConfigurationManager.AppSettings["Alumini"];
                string url = "<a href = '" + filePath + hdnPhoto.Value.ToString().Trim() + "' target = '_blank'>View Photo</a>";
                phPhoto.Controls.Add(new LiteralControl(url));
            }
            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["TestimonialContent"])))
                txtTestimonial.Text = Convert.ToString(dsContent.Tables[0].Rows[0]["TestimonialContent"]);

        }

        //}

        //catch (Exception ex)
        //{
        //}
    }


    public string GeneratePassword()
    {
        StringBuilder builder = new StringBuilder(6);
        string Password = "";
        for (var i = 0; i < 6; i++)
        {
            builder.Append(_numbers[random.Next(0, _numbers.Length)]);
        }
        Password = builder.ToString();
        return Password;
    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        string Srno = Convert.ToString(Request.QueryString["RegID"]);

        if (string.IsNullOrEmpty(Srno))
        {
            if (!string.IsNullOrEmpty(txtEmailId.Text) && !string.IsNullOrEmpty(txtMobileNo.Text))
            {
                if (!IsEmailIdExists(txtEmailId.Text))
                {
                    if (!IsMobileNoExists(txtMobileNo.Text))
                    {
                        InsertContent();
                        clear();
                    }
                    else
                    {
                        Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Mobile No already Exists');</script>");
                    }
                }
                else
                {
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Email Id already Exists');</script>");

                }
            }
        }
        else
        {
            int sno = Convert.ToInt32(Srno);
            if (!IsEmailIdExistsForUpdate(txtEmailId.Text, sno))
            {
                if (!IsMobileNoExistsForUpdate(txtMobileNo.Text, sno))
                {

                    UpdateContent(sno);
                    BindDetails(sno);
                }
                else
                {
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Mobile No already Exists');</script>");
                }
            }

        }


    }

    public void CreateCookies(string stName, string stsno)
    {
        if (Request.Browser.Cookies)
        {
            HttpCookie LoginCookie = Request.Cookies["AlumniLogin"];
            if (LoginCookie == null)
            {
                LoginCookie = new HttpCookie("AlumniLogin");
            }
            LoginCookie["AlumniName"] = stName.Trim();
            LoginCookie["AlumniSno"] = stsno.Trim();
            Response.Cookies.Add(LoginCookie);

        }
        Session["AlumniName"] = stName.Trim();
        Session["AlumniSno"] = stsno.Trim();
    }

    public bool IsEmailIdExistsForUpdate(string stEmailId, int Sno)
    {
        bool IsExist = false;
        DataSet ds = alum.ViewAluminiByEmailId(stEmailId);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            if (Sno != Convert.ToInt32(ds.Tables[0].Rows[0]["Sno"]))
            {
                IsExist = true;
            }
            else
            {
                IsExist = false;
            }
        }

        return IsExist;

    }
    public bool IsMobileNoExistsForUpdate(string stMobileNo, int Sno)
    {
        bool IsExist = false;
        DataSet ds = alum.ViewAluminiByMobileNo(stMobileNo);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            if (Sno != Convert.ToInt32(ds.Tables[0].Rows[0]["Sno"]))
            {
                IsExist = true;
            }
            else
            {
                IsExist = false;
            }
        }
        return IsExist;

    }

    public bool IsEmailIdExists(string stEmailId)
    {
        bool IsExist = false;
        DataSet ds = alum.ViewAluminiByEmailId(stEmailId);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            IsExist = true;
        return IsExist;

    }

    public bool IsMobileNoExists(string stMobileNo)
    {
        bool IsExist = false;
        DataSet ds = alum.ViewAluminiByMobileNo(stMobileNo);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            IsExist = true;
        return IsExist;

    }
    public void InsertContent()
    {
        try
        {
            string stfile = string.Empty;



            string stError = string.Empty;
            if (string.IsNullOrEmpty(txtName.Text))
                stError = "Enter your name";
            else if (string.IsNullOrEmpty(txtEmailId.Text))
                stError = "Enter your Email Id";
            else if (string.IsNullOrEmpty(txtMobileNo.Text))
                stError = "Enter your mobile number";
            else if (string.IsNullOrEmpty(txtWhatsappNo.Text))
                stError = "Enter your WhatsApp number";
            else if (string.Equals(ddlDepartment.SelectedItem.Text, "Select Department"))
                stError = "please select department";


            string stDesignation = string.Empty;
            string stOrganisation = string.Empty;
            string stAddress = string.Empty;
            string stCourse = string.Empty;
            string stDepartment = string.Empty;
            string stPassingyear = string.Empty;
            string stAdmissionyear = string.Empty;
            string stPassword = string.Empty;
            int seqNo = GetNextSequenceNo();

            if (string.IsNullOrEmpty(stError))
            {
                if (flPhoto.HasFile)
                    stfile = "P" + seqNo + flPhoto.FileName.Trim();
                if (!string.Equals(ddlDepartment.SelectedItem.Text, "Select Department"))
                    stDepartment = ddlDepartment.SelectedItem.Text;
                if (!string.Equals(ddlPassingyear.SelectedItem.Text, "Select Year of passing"))
                    stPassingyear = ddlPassingyear.SelectedItem.Text;
                if (!string.Equals(ddlAdmissionyear.SelectedItem.Text, "Select Year of admission"))
                    stAdmissionyear = ddlAdmissionyear.SelectedItem.Text;
                if (!string.IsNullOrEmpty(txtOrganisation.Text))
                    stOrganisation = txtOrganisation.Text.Trim();
                if (!string.IsNullOrEmpty(txtJobDesignation.Text))
                    stDesignation = txtJobDesignation.Text.Trim();
                if (!string.IsNullOrEmpty(txtAddress.Text))
                    stAddress = txtAddress.Text.Trim();

                List<alumini> lstContent = new List<alumini> {
            new alumini{
                RegistrationNo=(!string.IsNullOrEmpty(txtRegistrationNo.Text.Trim()))?txtRegistrationNo.Text.Trim():string.Empty,
                Name=(!string.IsNullOrEmpty(txtName.Text.Trim()))?txtName.Text.Trim():string.Empty,
                EmailId=(!string.IsNullOrEmpty(txtEmailId.Text.Trim()))?txtEmailId.Text.Trim():string.Empty,
                MobileNo=(!string.IsNullOrEmpty(txtMobileNo.Text.Trim()))?txtMobileNo.Text.Trim():string.Empty,
                WhatsappNo=(!string.IsNullOrEmpty(txtWhatsappNo.Text.Trim()))?txtWhatsappNo.Text.Trim():string.Empty,
                CurrentStatus="",
                Department=stDepartment,
                PassingYear=stPassingyear,
                AdmissionYear=stAdmissionyear,
                Organisation=stOrganisation,
                Designation=stDesignation,
                Address=stAddress,
                PhotoUrl=stfile,
                Password=(!string.IsNullOrEmpty(txtMobileNo.Text.Trim()))?txtMobileNo.Text.Trim():string.Empty,
                TestimonialContent=(!string.IsNullOrEmpty(txtTestimonial.Text.Trim()))?txtTestimonial.Text.Trim():string.Empty,
                Active=true,
                PostedDate=Utility.IndianTime,
                PostedBy="user",
                UpdatedDate=Utility.IndianTime,
                UpdatedBy="NONE"

              }
        };
                int save = 0;
                if (!string.IsNullOrEmpty(stfile))
                    save = SaveFile(flPhoto, seqNo, "P");
                else
                    save = 1;
                //if (save == 1) it is non mandatory 
                //{
                int InsContent = alum.AddAlumini(lstContent);
                    SendThankyouMail(txtName.Text.Trim(), stPassword, txtMobileNo.Text.Trim(), txtEmailId.Text.Trim());
                    if (InsContent == -1)
                    {

                        thankyouModal.Attributes.Add("class", "");
                        thankyouModal.Attributes.Add("class", "modal fade show overlay-popup-bg");
                        thankyouModal.Attributes.Remove("aria-hidden");
                        thankyouModal.Attributes.Add("aria-modal", "true");
                        thankyouModal.Attributes.Add("style", "padding-right: 21px; display: block;");

                    }
                //}
            }

        }

        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }

    }


    public void UpdateContent(int Sno)
    {
        //    try
        //    {
        string stfile = string.Empty;
        string stError = string.Empty;
        if (string.IsNullOrEmpty(txtName.Text))
            stError = "Enter your name";
        else if (string.IsNullOrEmpty(txtEmailId.Text))
            stError = "Enter your Email Id";
        else if (string.IsNullOrEmpty(txtMobileNo.Text))
            stError = "Enter your mobile number";
        else if (string.IsNullOrEmpty(txtWhatsappNo.Text))
            stError = "Enter your WhatsApp number";
        else if (string.Equals(ddlDepartment.SelectedItem.Text, "Select Department"))
            stError = "please select department";

        string stDesignation = string.Empty;
        string stOrganisation = string.Empty;
        string stAddress = string.Empty;
        string stCourse = string.Empty;
        string stDepartment = string.Empty;
        string stPassingyear = string.Empty;
        string stAdmissionyear = string.Empty;

        if (string.IsNullOrEmpty(stError))
        {
            if (flPhoto.HasFile)
                stfile = "P" + Sno + flPhoto.FileName.Trim();
            if (!string.Equals(ddlDepartment.SelectedItem.Text, "Select Department"))
                stDepartment = ddlDepartment.SelectedItem.Text;
            if (!string.Equals(ddlPassingyear.SelectedItem.Text, "Select Year of passing"))
                stPassingyear = ddlPassingyear.SelectedItem.Text;
            if (!string.Equals(ddlAdmissionyear.SelectedItem.Text, "Select Year of admission"))
                stAdmissionyear = ddlAdmissionyear.SelectedItem.Text;
            if (!string.IsNullOrEmpty(txtOrganisation.Text))
                stOrganisation = txtOrganisation.Text.Trim();
            if (!string.IsNullOrEmpty(txtJobDesignation.Text))
                stDesignation = txtJobDesignation.Text.Trim();
            if (!string.IsNullOrEmpty(txtAddress.Text))
                stAddress = txtAddress.Text.Trim();


            int save = 0;
            if (flPhoto.HasFile)
            {
                save = SaveFile(flPhoto, Sno, "P");
                stfile = "P" + Sno + flPhoto.FileName.Trim();

            }
            else if (flPhoto.HasFile && !string.IsNullOrEmpty(hdnPhoto.Value))
            {
                save = SaveFile(flPhoto, Sno, "P");
                stfile = "P" + Sno + flPhoto.FileName.Trim();
            }
            else if (!flPhoto.HasFile && !string.IsNullOrEmpty(hdnPhoto.Value))
            {

                stfile = hdnPhoto.Value.Trim();
                save = 1;
            }
          
            List<alumini> lstContent = new List<alumini> {
            new alumini{


                RegistrationNo=(!string.IsNullOrEmpty(txtRegistrationNo.Text.Trim()))?txtRegistrationNo.Text.Trim():string.Empty,
                EmailId=(!string.IsNullOrEmpty(txtEmailId.Text.Trim()))?txtEmailId.Text.Trim():string.Empty,
                MobileNo=(!string.IsNullOrEmpty(txtMobileNo.Text.Trim()))?txtMobileNo.Text.Trim():string.Empty,
                WhatsappNo=(!string.IsNullOrEmpty(txtWhatsappNo.Text.Trim()))?txtWhatsappNo.Text.Trim():string.Empty,

                Department=stDepartment,
                PassingYear=stPassingyear,
                AdmissionYear=stAdmissionyear,
                Organisation=stOrganisation,
                Designation=stDesignation,
                Address=stAddress,
                PhotoUrl=stfile,
                TestimonialContent=(!string.IsNullOrEmpty(txtTestimonial.Text.Trim()))?txtTestimonial.Text.Trim():string.Empty,
                UpdatedDate=Utility.IndianTime,
                UpdatedBy="user"

              }
        };

            //if (save == 1)// it is non mandatory 
            //{

            int InsContent = alum.UpdateAluminiUser(lstContent, Sno);
                if (InsContent == -1)
                {

                    dvUpdateModel.Attributes.Add("class", "");
                    dvUpdateModel.Attributes.Add("class", "modal fade show overlay-popup-bg");
                    dvUpdateModel.Attributes.Remove("aria-hidden");
                    dvUpdateModel.Attributes.Add("aria-modal", "true");
                    dvUpdateModel.Attributes.Add("style", "padding-right: 21px; display: block;");

                }
            //}
        }

        //}

        //catch (Exception ex)
        //{
        //    Response.Write(ex.ToString());
        //}

    }

    public bool IsRegEmailIdExists(string stEmailId, ref string stPassword)
    {
        bool IsExists = false;
        DataSet ds = alum.ViewAluminiByEmailId(stEmailId);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            stPassword = Convert.ToString(ds.Tables[0].Rows[0]["Password"]);
            IsExists = true;
        }
        return IsExists;
    }
    public int GetNextSequenceNo()
    {
        int sqno = 0;
        DataSet ds = alum.ViewMaxAlumni();
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            string stValue = Convert.ToString(ds.Tables[0].Rows[0]["MaxSno"]);
            if (string.IsNullOrEmpty(stValue))
            {
                sqno = 1;
            }
            else
            {
                sqno = Convert.ToInt32(ds.Tables[0].Rows[0]["MaxSno"]) + 1;
            }
        }
        return sqno;
    }
    public void SendThankyouMail(string stUserName, string stPassword, string stMobileNo, string stEmailId)
    {


        string filePath = System.Web.HttpRuntime.AppDomainAppPath + "\\alumni\\mailtemplate\\regform.html";
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(filePath))
        {
            body = reader.ReadToEnd();
        }

        body = body.Replace("{UserName}", stUserName.Trim() ?? string.Empty);
        body = body.Replace("{MobileNo}", stMobileNo.Trim() ?? string.Empty);
        body = body.Replace("{Password}", stPassword.Trim());
        SendMails(stEmailId, "Periyar Pharma Alumni - Thanks for Registration", body);


    }
    public void SendForgotPasswordMail(string stPassword, string stEmailId)
    {


        string filePath = System.Web.HttpRuntime.AppDomainAppPath + "\\alumni\\mailtemplate\\forgotpassword.html";
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(filePath))
        {
            body = reader.ReadToEnd();
        }

        body = body.Replace("{Password}", stPassword.Trim());
        SendMails(stEmailId, "Periyar Pharma Alumni - Forgot Password", body);


    }
    public void SendMails(string ToMail, string subject, string body)
    {
        SmtpClient SmtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("info@quick-query.info", subject);
        message.Subject = subject;
        message.To.Add(ToMail);
        message.CC.Add("veni@duffldigital.com");
        message.Body = body;
        message.IsBodyHtml = true;
        SmtpClient.EnableSsl = false;
        SmtpClient.Send(message);

        // using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage("Periyar Pharma Alumni<periyarhealthclub@gmail.com>", ToMail))
        // {

        //     mm.Subject = subject;

        //     mm.Body = body;
        //     MailAddress Bcopy = new MailAddress("veni@duffldigital.com");
        //     mm.Bcc.Add(Bcopy);
        //     mm.IsBodyHtml = true;
        //     SmtpClient smtp = new SmtpClient();
        //     smtp.Host = " relay-hosting.secureserver.net";
        //     NetworkCredential NetworkCred = new NetworkCredential("periyarhealthclub@gmail.com", "phc@2012");
        //     smtp.Credentials = NetworkCred;
        //     smtp.Port = 25;
        //     smtp.UseDefaultCredentials = true;
        //     smtp.EnableSsl = false;
        //     smtp.Send(mm);

        // }


    }
    public void clear()
    {
        txtName.Text = "";
        txtMobileNo.Text = "";
        txtEmailId.Text = "";
        txtRegistrationNo.Text = "";
        txtTestimonial.Text = "";
        ddlPassingyear.SelectedIndex = 0;
        ddlAdmissionyear.SelectedIndex = 0;
        ddlDepartment.SelectedIndex = 0;
        txtJobDesignation.Text = "";
        txtOrganisation.Text = "";

    }
    public int SaveFile(FileUpload fl, int seqNo, string filestart)
    {
        int savefile = 0;
        //try
        //{
        string filePath = string.Empty;
        filePath = System.Configuration.ConfigurationManager.AppSettings["Alumini"];
        string stFileName = filestart + seqNo.ToString() + fl.FileName;
        string temppath = filePath.Trim() + @"\" + stFileName;
        string savepath = Server.MapPath(temppath);
        fl.SaveAs(savepath);
        string strPath = stFileName;
        savefile = 1;
        //}
        //catch (Exception ex)
        //{
        //    savefile = 0;
        //    Response.Write(ex.ToString());
        //}
        return savefile;
    }
}