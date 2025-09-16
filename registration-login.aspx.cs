using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.Text;
using System.IO;
using System.Data;
using System.Web.Security;

public partial class registration_login : System.Web.UI.Page
{
    Registration reg = new Registration();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnlogin_Click(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(txtName.Text) && !string.IsNullOrEmpty(txtPassword.Text))
        {
            reg.ApplicationNo = txtName.Text;
            reg.CandidateMobileNo = txtPassword.Text;

            txtPassword.Attributes.Add("value", txtPassword.Text);
            string stName = txtName.Text;
            DataSet ds = reg.ViewRegLogin(txtName.Text, txtPassword.Text);  ///check tblApplicationMaster2023
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                Session["ApplicationNo"] = txtName.Text;
                string stApplnNo = txtName.Text;
                
                FormsAuthentication.RedirectFromLoginPage(txtName.Text, false);

                DataSet ds1 = reg.ViewRegDetailsListByApplnNo(txtName.Text);///chk tblApplicationMasterList2023
                if (ds1.Tables.Count > 0 && ds1.Tables[0].Rows.Count > 0)
                {
                    Response.Redirect("choosepage.aspx?id=" + stApplnNo);
                }
                else
                {
                    Response.Redirect("application.aspx?id=" + stApplnNo);
                }
            }
            else
            {
                lblError.Text = "Invalid Username / Password";
                lblError.Visible = true;
            }
        }
        else
        {
            lblError.Text = "Please Enter Both Username & Password";
            lblError.Visible = true;
        }

    }
}