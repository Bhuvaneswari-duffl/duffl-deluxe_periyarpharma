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

public partial class login : System.Web.UI.Page
{
    alumini alum = new alumini();
    private static string _numbers = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
    Random random = new Random();
    protected void Page_Load(object sender, EventArgs e)
    {
        string stUserName = GetUserName();
       
        // if (!string.IsNullOrEmpty(stUserName))
        // {
        //     lUsrName.Text = stUserName;
        //     if (!string.IsNullOrEmpty(GetSno()))
        //     {
        //         int sno = Convert.ToInt32(GetSno());
        //         if (!IsPostBack)
        //         {
        //             BindDetails(sno);

                   
        //         }
             
               
        //     }

        // }
        
    }
    public string GetUserName()
    {
        string strUserName = string.Empty;
        try
        {
            if (HttpContext.Current.Session["AlumniName"] != null)
            {
                strUserName = Convert.ToString(HttpContext.Current.Session["AlumniName"]);

            }
            else
            {
                if (HttpContext.Current.Request.Cookies["AlumniLogin"] != null)
                {
                    HttpCookie Logincookie = HttpContext.Current.Request.Cookies["AlumniLogin"];
                    strUserName = Logincookie["AlumniName"];
                }
            }
        }
        catch
        {
        }
        return strUserName;
    }
    public string GetSno()
    {
        string strSno = string.Empty;
        try
        {
            if (HttpContext.Current.Session["AlumniSno"] != null)
            {
                strSno = Convert.ToString(HttpContext.Current.Session["AlumniSno"]);

            }
            else
            {
                if (HttpContext.Current.Request.Cookies["AlumniLogin"] != null)
                {
                    HttpCookie Logincookie = HttpContext.Current.Request.Cookies["AlumniLogin"];
                    strSno = Logincookie["AlumniSno"];
                }
            }
        }
        catch
        {
        }
        return strSno;
    }
    protected void lnkSignOut_Click(object sender, EventArgs e)
    {
        Session["AlumniName"] = null;
        Session["AlumniSno"] = null;
        Session.Abandon();
        FormsAuthentication.SignOut();
        if (Request.Cookies["AlumniLogin"] != null)
        {
            var c = new HttpCookie("AlumniLogin");
            c.Expires = DateTime.Now.AddDays(-1);
            Response.Cookies.Add(c);

        }

        clear();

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
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string lblLoginErrorMesg = "";
        if (string.IsNullOrEmpty(txtUserName.Text))
        {
            lblLoginErrorMesg = "Please enter email id";
            txtUserName.Focus();
        }
        else if (string.IsNullOrEmpty(txtPassword.Text))
        {
            lblLoginErrorMesg = "Please enter the password";
            txtPassword.Focus();
        }
        if (string.IsNullOrEmpty(lblLoginErrorMesg))
        {
            string stName = string.Empty;
            string stNo= string.Empty;
            bool blActive = false;
            if (IsValidLogin(txtUserName.Text.Trim(), txtPassword.Text.Trim(),ref stName,ref stNo,ref blActive))
            {
                if (blActive)
                {
                    CreateCookies(stName, stNo);
                    FormsAuthentication.SetAuthCookie(txtUserName.Text.Trim(), true);
                    string stRegNo = GetSno();
                    Response.Redirect("http://periyarpharma.in/enrollment-form.aspx?RegID="+ stRegNo);
                   
                }
                
                else
                {
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Not authorized to login');</script>");
                 
                }
            }
            else
            {
                Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Invalid Username and Password');</script>");
            
               
            }
        }

    }

    public bool IsValidLogin(string stMobileNo,string stPassword,ref string stName, ref string Sno,ref bool blActive)
    {
       
        bool IsValid = false;
        DataSet ds = new DataSet();
        ds = alum.ViewActiveAlumniLogin(stMobileNo, stPassword);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            stName= Convert.ToString(ds.Tables[0].Rows[0]["Name"]);
            Sno=Convert.ToString(ds.Tables[0].Rows[0]["Sno"]);
            blActive= Convert.ToBoolean(ds.Tables[0].Rows[0]["Active"]);
            IsValid = true;
        }
            
        return IsValid;
    }
    public void CreateCookies(string stName,string stsno)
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


    public bool IsRegEmailIdExists(string stEmailId,ref string stPassword)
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
            if(string.IsNullOrEmpty(stValue))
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


    public void clear()
    {
        txtPassword.Text = "";
        // txtMobileNo.Text = "";

    }

}