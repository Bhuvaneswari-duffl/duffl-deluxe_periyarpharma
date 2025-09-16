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

public partial class choosepage : System.Web.UI.Page
{
    Registration _form = new Registration();
    
    protected void Page_Load(object sender, EventArgs e)
    {
         string applicationno = Request.QueryString["id"];
        
       
        lblApplicationNo.Text = applicationno;

        string stApplicationNo = applicationno;
        if (applicationno == null)
        {
            Response.Redirect("registration-login.aspx");
        }
        if (applicationno != null)
        {
            stApplicationNo = applicationno;
        }

        if (!string.IsNullOrEmpty(stApplicationNo))
        {
            try
            {
                if (!IsPostBack)
                {
                    if (IsOnline(stApplicationNo))
                    {
                        DataTable dt = _form.ViewPaymentIsSuccess23(applicationno);
                        if (dt != null && dt.Rows.Count > 0)
                        {
                            btnPrint.Enabled = true;
                            btnUpdate2.Enabled = false;
                            btnUpdate.Enabled = true;
                        }
                        else
                        {
                            btnPrint.Enabled = false;
                            btnUpdate2.Enabled = true;
                            btnUpdate.Enabled = false;
                        }
                    }
                    else
                    { 
                        bool stcashpaid = _form.IsPaymentDone(stApplicationNo);
                        if (stcashpaid)
                        {
                            btnPrint.Enabled = true;
                            btnUpdate2.Enabled = false;
                            btnUpdate.Enabled = true;
                        }
                        else
                        {
                            btnPrint.Enabled = false;
                            btnUpdate2.Enabled = true;
                            btnUpdate.Enabled = false;
                        }
                    }
                }
            }
            catch (Exception ex)
            {

               // form.InsertError("ChoosePage - PageLoad", ex.Message, Utility.IndianTime, stApplicationNo);
               // log.Error(ex.Message + ", because of Session Expired. ");
            }

        }

    }

    public bool IsOnline(string stApplicationno)
    {
        bool ischeck = false;
        DataTable dt = _form.ViewPaymentMode23(stApplicationno);
        if (dt != null && dt.Rows.Count > 0)
        {
            string st = Convert.ToString(dt.Rows[0]["ModeofPayment"]);
            if (st.Equals("Online"))
                ischeck = true;
            else
                ischeck = false;
        }
        return ischeck;
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        Response.Redirect("applicationUpdate.aspx?id=" + lblApplicationNo.Text);
    }
    protected void btnUpdate2_Click(object sender, EventArgs e)
    {
        Response.Redirect("applicationUpdate-new.aspx?id=" + lblApplicationNo.Text);
    }
    protected void btnPrint_Click(object sender, EventArgs e)
    {
        Response.Redirect("PrintPage.aspx?applicationno="+ lblApplicationNo.Text);
    }
}