using DotNetIntegrationKit;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using System.IO;
using Newtonsoft.Json;
using Jose;
using System.Text;

public partial class thankyou : System.Web.UI.Page
{
    #region Variable Declaration

    string strPG_TxnStatusCode = string.Empty,
            strPG_OrderID = string.Empty,
            strPG_TPSLTxnBankCode = string.Empty,
            strPG_TPSLTxnID = string.Empty,
            strPG_TxnAmount = string.Empty,
            strPG_TxnDateTime = string.Empty,
            strPG_TxnDate = string.Empty,
            strPG_TxnTime = string.Empty;
    string strPGResponse;
    #endregion

    string stApplicationNo = string.Empty;
    Registration _form = new Registration();
    AddDB add = new AddDB();

    protected void Page_Load(object sender, EventArgs e)
    {
        stApplicationNo = Request.QueryString["id"];
        //stApplicationNo = "DPR23004";
        if (string.IsNullOrEmpty(stApplicationNo))
            Response.Redirect("registration-login.aspx");

        if (!IsPostBack)
        {
            BindDetails(stApplicationNo);
        }
    }

    public void BindDetails(string stApplicationNo)
    {
        try
        {
            if (!string.IsNullOrEmpty(stApplicationNo))
            {
                DataSet ds = _form.ViewRegDetailsListByApplnNo(stApplicationNo);
                if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    lblApplnNo.Text = stApplicationNo;
                    lblApplicantName.Text = Convert.ToString(ds.Tables[0].Rows[0]["NameOfApplicant"]);
                    lblPaymentMode.Text = Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"]);
                    lblApplicationFees.Text = Convert.ToString(ds.Tables[0].Rows[0]["Fees"]);
                    lblDate.Text = Convert.ToString(Convert.ToDateTime(ds.Tables[0].Rows[0]["PostedDate"]).ToString("dd-MM-yyyy"));
                    lblAppliedFor.Text = DisplayCourseName(Convert.ToString(ds.Tables[0].Rows[0]["ApplicationFor"]));
                    string Fees = Convert.ToString(ds.Tables[0].Rows[0]["Fees"]);
                    string PaymentMode = Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"]);
                    string email = Convert.ToString(ds.Tables[0].Rows[0]["EmailId"]);
                    BindResponse(stApplicationNo, Fees, PaymentMode, email);
                }
                else
                {
                    Response.Redirect("registration-login.aspx");
                }
            }
            else
            {
                Response.Redirect("http://periyarpharma.in/");
            }
        }
        catch (Exception ex)
        {
            //_form.InsertError("AdmissionFeesOnlinePayment", ex.StackTrace, Utility.IndianTime, lblApplnNo.Text);
        }
    }
    public string DisplayCourseName(string courseID)
    {
        string stcourse = string.Empty;
        if (!string.IsNullOrEmpty(courseID))
        {
            DataSet dsContent = add.ViewCourseByID(courseID);
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                stcourse = Convert.ToString(dsContent.Tables[0].Rows[0]["CourseName"]);
            }
        }
        return stcourse;
    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        Response.Redirect("http://periyarpharma.in/");
    }

    protected void btnPrint_Click(object sender, EventArgs e)
    {
        Response.Redirect("PrintPage.aspx?applicationno=" + lblApplnNo.Text);
    }
    public void BindResponse(string ApplicationNo, string fees, string paymode, string Email)
    {
        string stmsg = string.Empty;
        strPGResponse = Request.Form["transaction_response"];
        string stBillNO = string.Empty;

        if (!string.IsNullOrEmpty(strPGResponse))
        {
            var secretKey = System.Configuration.ConfigurationManager.AppSettings["BillDeskSecretKey"];
            Jwk key = new Jwk(Encoding.UTF8.GetBytes(secretKey));
            //Decrypting the PG response
            string pgresponse = Jose.JWT.Decode(strPGResponse, key, JwsAlgorithm.HS256);
            //Response.Write("PGResponse Decrypted: " + pgresponse);

            dynamic jsonObject = JsonConvert.DeserializeObject(pgresponse);
            strPG_TxnStatusCode = jsonObject.auth_status;
            strPG_TPSLTxnID = jsonObject.transactionid;
            strPG_TPSLTxnBankCode = jsonObject.bankid; //BankId
            strPG_OrderID = jsonObject.orderid; //OrderID
            //transaction_date

            if (strPG_TxnStatusCode == "0300")
            {
                stmsg = "Success";
                stBillNO = GenerateBILLNO(ApplicationNo);
            }
            else if (strPG_TxnStatusCode == "0399")
            {
                stmsg = "Fail";
            }
            else
            {
                stmsg = "Page Error";
            }

            _form.InsertPaymentOnline2023(stBillNO, ApplicationNo, fees, paymode,
                strPG_TxnStatusCode, stmsg, strPG_OrderID, strPG_TPSLTxnBankCode, strPG_TPSLTxnID);

            if (string.Equals(stmsg, "Success"))
            {
                if (lblPaymentMode.Text == "Online")
                {
                    btnPrint.Visible = true;
                }
                else if(lblPaymentMode.Text== "Cash")
                {
                    btnPrint.Visible = true;
                }
            }
            else if (string.Equals(stmsg, "Fail"))
            {
                Response.Redirect("paymentfailed.aspx?ID=" + ApplicationNo);
            }
            else
                Response.Redirect("error.aspx");
        }
    }
    public string GenerateBILLNO(string ApplicationNo)
    {
        string strID = string.Empty;
        DataSet ds = _form.ViewRegDetailsListByApplnNo(ApplicationNo);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            strID = Convert.ToString(ds.Tables[0].Rows[0]["Sno"]);
        }
        return "BNo" + string.Format("{0:D5}", strID);
    }

}