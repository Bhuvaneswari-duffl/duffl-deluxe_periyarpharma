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
        lblApplicationNo.Text = Convert.ToString(Session["ApplicationNo"]);
        string stApplicationNo = string.Empty;
        if (Session["ApplicationNo"] == null)
        {
            Response.Redirect("registration-logintest.aspx");
        }
        if (Session["ApplicationNo"] != null)
        {
            stApplicationNo = Session["ApplicationNo"].ToString();
        }

        if (!string.IsNullOrEmpty(stApplicationNo))
        {
            try
            {
                if (!IsPostBack)
                {
                    if (IsOnline(stApplicationNo))
                    {
                        DataTable dt = _form.ViewPaymentIsSuccess23(Session["ApplicationNo"].ToString());
                        if (dt != null && dt.Rows.Count > 0)
                        {
                            btnPrint.Enabled = true;
                        }
                        else
                        {
                            btnPrint.Enabled = false;
                        }
                    }
                    else
                    { 
                        bool stcashpaid = _form.IsPaymentDone(stApplicationNo);
                        if (stcashpaid)
                        {
                            btnPrint.Enabled = true;
                        }
                        else
                        {
                            btnPrint.Enabled = false;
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
        DataTable dt = _form.ViewPaymentMode23(Session["ApplicationNo"].ToString());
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
        Response.Redirect("applicationUpdatetest.aspx");
    }
    protected void btnPrint_Click(object sender, EventArgs e)
    {
        Response.Redirect("PrintPage.aspx?applicationno="+ Session["ApplicationNo"].ToString());
    }
}