using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
public partial class thankcash : System.Web.UI.Page
{
    Registration _form = new Registration();
    AddDB add = new AddDB();
    protected void Page_Load(object sender, EventArgs e)
    {
        // if (Session["ApplicationNo"] == null) 
        string stApplicationNo = Request.QueryString["id"];


        lblAppNo.Text = stApplicationNo;
        if (!IsPostBack)
        {
            BindDetails(lblAppNo.Text);

        }
    }

    public void BindDetails(string ApplnNo)
    {
        DataSet ds = _form.ViewRegDetailsListByApplnNo(ApplnNo);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            lblAppNo.Text = ApplnNo;
            lblApplicantName.Text = Convert.ToString(ds.Tables[0].Rows[0]["NameOfApplicant"]);
            lblPaymentMode.Text = Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"]);
            lblApplicationFees.Text = Convert.ToString(ds.Tables[0].Rows[0]["Fees"]);
            lblDate.Text = Convert.ToString(Convert.ToDateTime(ds.Tables[0].Rows[0]["PostedDate"]).ToString("dd-MM-yyyy"));
            lblAppliedFor.Text = DisplayCourseName(Convert.ToString(ds.Tables[0].Rows[0]["ApplicationFor"]));
            string Fees = Convert.ToString(ds.Tables[0].Rows[0]["Fees"]);
            string PaymentMode = Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"]);
        }
        ShowHidePrint(ApplnNo);
    }
    protected void ShowHidePrint(string ApplnNo)
    {
        bool stcashpaid = _form.IsPaymentDone(ApplnNo);
        if (stcashpaid)
        {
            btnPrint.Enabled = true;
        }
        else
        {
            btnPrint.Enabled = true;
        }
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        Response.Redirect("http://periyarpharma.in/");
    }

    protected void btnPrint_Click(object sender, EventArgs e)
    {
        Response.Redirect("PrintPage.aspx?applicationno="+ lblAppNo.Text);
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
    public string DisplayBranchName(string BranchID)
    {
        string stbranch = string.Empty;
        if (!string.IsNullOrEmpty(BranchID))
        {
            DataSet dsContent = add.ViewBranchCoursesByID(BranchID);
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                stbranch = Convert.ToString(dsContent.Tables[0].Rows[0]["BranchName1"]);
            }
        }
        return stbranch;
    }
}