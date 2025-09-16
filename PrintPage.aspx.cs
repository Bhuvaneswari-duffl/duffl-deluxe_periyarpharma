using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;
public partial class PrintPage : System.Web.UI.Page
{
    Registration _form = new Registration();
    AddDB add = new AddDB();
    protected void Page_Load(object sender, EventArgs e)
    {
        string _ApplicationNo = string.Empty;
        if (Request.QueryString["applicationno"] != null)
        {
            _ApplicationNo = Request.QueryString["applicationno"];
            BindDetails(_ApplicationNo);
        }
        else
        {
            Response.Redirect("registration-login.aspx");
        }
    }
    public string bindDate(DateTime dt)
    {
        if (dt != null)
        {
            return dt.ToString("dd/MM/yyyy");
        }
        else
        {
            return " - ";
        }
    }
    protected void BindDetails(string ApplnNo)
    {
        DataSet ds = _form.ViewPrintPage2023(ApplnNo);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            lblApplicationNo.Text = ApplnNo;

            if (ds.Tables[0].Rows[0]["paymentDate"] != DBNull.Value && !string.IsNullOrWhiteSpace(ds.Tables[0].Rows[0]["paymentDate"].ToString()))
            {
                lblApplnPaymentDate.Text = Convert.ToDateTime(ds.Tables[0].Rows[0]["paymentDate"]).ToString("dd-MM-yyyy");
            }

            lblCourseType.Text = Convert.ToString(ds.Tables[0].Rows[0]["CourseType"]);
            lblCourseMode.Text = Convert.ToString(ds.Tables[0].Rows[0]["Course"]);

            string ch1 = Convert.ToString(ds.Tables[0].Rows[0]["Choice"]);
            if (!string.IsNullOrEmpty(ch1))
            {
                lblChoice1.Text = DisplayBranchName(ch1);
                lblbranchname.Text = DisplayBranchName(ch1);
            }
            string ch2 = Convert.ToString(ds.Tables[0].Rows[0]["ChoiceTwo"]);
            if (!string.IsNullOrEmpty(ch2))
            {
                lblChoice2.Text = DisplayBranchName(ch2);
            }
            string ch3 = Convert.ToString(ds.Tables[0].Rows[0]["ChoiceThree"]);
            if (!string.IsNullOrEmpty(ch3))
            {
                lblChoice3.Text = DisplayBranchName(ch3);
            }

            lblApplicantName.Text = Convert.ToString(ds.Tables[0].Rows[0]["NameOfApplicant"]);
            lblaadhar.Text = Convert.ToString(ds.Tables[0].Rows[0]["AadharNumber"]);
            lblApplicationFor.Text = DisplayCourseName(Convert.ToString(ds.Tables[0].Rows[0]["ApplicationFor"]));
            lblMobileNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["CandidateMobileNo"]);
            lblEmailId.Text = Convert.ToString(ds.Tables[0].Rows[0]["EmailID"]);
            lblWhatsAppNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["WhatsAppNo"]);
            lblGender.Text = Convert.ToString(ds.Tables[0].Rows[0]["Gender"]);
            lblDateOfBirth.Text = bindDate(Convert.ToDateTime(ds.Tables[0].Rows[0]["DateOfBirth"]));
            lblNationality.Text = Convert.ToString(ds.Tables[0].Rows[0]["Nationality"]);
            lblReligion.Text = _form.DisplayReligion(Convert.ToString(ds.Tables[0].Rows[0]["Religion"]));
            lblCommunity.Text = Convert.ToString(ds.Tables[0].Rows[0]["Community"]);
            lblVillage.Text = Convert.ToString(ds.Tables[0].Rows[0]["Village"]);
            lblBloodGroup.Text = Convert.ToString(ds.Tables[0].Rows[0]["BloodGroup"]);
            lblMotherName.Text = Convert.ToString(ds.Tables[0].Rows[0]["MotherName"]);
            lblFatherName.Text = Convert.ToString(ds.Tables[0].Rows[0]["FatherName"]);
            lblFOccupation.Text = Convert.ToString(ds.Tables[0].Rows[0]["FatherOccupation"]);
            lblMOccupation.Text = Convert.ToString(ds.Tables[0].Rows[0]["MotherOccupation"]);

            lblAddressLine.Text = Convert.ToString(ds.Tables[0].Rows[0]["AddressForCommunication"]);
            lblDistrict.Text = Convert.ToString(ds.Tables[0].Rows[0]["District"]);
            lblVillage.Text = Convert.ToString(ds.Tables[0].Rows[0]["Village"]);
            lblState.Text = GetStateName(Convert.ToString(ds.Tables[0].Rows[0]["State"]));
            lblCity.Text = Convert.ToString(ds.Tables[0].Rows[0]["City"]);
            lblpincode.Text = Convert.ToString(ds.Tables[0].Rows[0]["pincode"]);

            lblAddressLine1.Text = Convert.ToString(ds.Tables[0].Rows[0]["PermanentAddress"]);
            lblDistrict1.Text = Convert.ToString(ds.Tables[0].Rows[0]["District1"]);
            lblVillage1.Text = Convert.ToString(ds.Tables[0].Rows[0]["Village1"]);

            lblState1.Text = GetStateName(Convert.ToString(ds.Tables[0].Rows[0]["State1"]));
            lblCity1.Text = Convert.ToString(ds.Tables[0].Rows[0]["City1"]);
            lblpincode1.Text = Convert.ToString(ds.Tables[0].Rows[0]["pincode1"]);
            lblParentMobileNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["ParentMobileNo"]);
            lblParentMobileNo1.Text = Convert.ToString(ds.Tables[0].Rows[0]["ParentTelephoneNo"]);
            lblParentIncome.Text = Convert.ToString(ds.Tables[0].Rows[0]["AnnualIncome"]);
            lblCaste.Text = Convert.ToString(ds.Tables[0].Rows[0]["Caste"]);

            lblDisable.Text = Convert.ToString(ds.Tables[0].Rows[0]["DifferentAblePerson"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PercentageOfDisability"])))
            {
                lblpercentagedisability.Text = Convert.ToString(ds.Tables[0].Rows[0]["PercentageOfDisability"]);
            }
            else
                lblpercentagedisability.Text = "-";

            lblSSLCName.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcSchoolName"]);
            lblSSLCAttempt.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcNoOFAttempt"]);
            lblSSlcBoard.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcBoardOFExamination"]);
            lblSSlCMonth.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcYearOfPassing"]);
            lblSSLcPercentage.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcPercentage"]);
            lblsRegistration.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcRegistrationNo"]);
            lblSMediumOfInstruction.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcMediumOfInstruction"]);
            lblHSCName.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscSchoolName"]);
            lblHSCMonth.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscYearOfPassing"]);
            lblHScBoard.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscBoardOFExamination"]);
            lblHScMediumOfInstruction.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscMediumOfInstruction"]);
            lblHScPercentage.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscPercentage"]);
            lblHscRegistrationNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscRegistrationNo"]);
            lblHSCAttempt.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscNoOfAttempt"]);

            lblTotalHSCMarks.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscTotalMarks"]);
            lblCuttoff.Text = Convert.ToString(ds.Tables[0].Rows[0]["CutOffMarks"]);
            lblEligiblity.Text = Convert.ToString(ds.Tables[0].Rows[0]["Eligibility"]);

            lblHostel.Text = Convert.ToString(ds.Tables[0].Rows[0]["HostelRequired"]);
            lblAchievementsSports.Text = Convert.ToString(ds.Tables[0].Rows[0]["AchivementInSports"]);
            lblMedal.Text = Convert.ToString(ds.Tables[0].Rows[0]["Medal"]);
            lblGame.Text = Convert.ToString(ds.Tables[0].Rows[0]["Game"]);
            lblLevel.Text = Convert.ToString(ds.Tables[0].Rows[0]["Level"]);

            lblPaymentMode.Text = Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"]);
            lblAmount.Text = Convert.ToString(ds.Tables[0].Rows[0]["Fees"]);

            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Degree"])))
            {
                lblRegistrationNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["RegistrationNo"]);
                lblInstitute.Text = Convert.ToString(ds.Tables[0].Rows[0]["CollageName"]);
                lblDegree.Text = Convert.ToString(ds.Tables[0].Rows[0]["Degree"]);
                lblPercentage.Text = Convert.ToString(ds.Tables[0].Rows[0]["Percentage"]);
                lblBoard.Text = Convert.ToString(ds.Tables[0].Rows[0]["BoardOfExamination"]);
                lblYearPassing.Text = Convert.ToString(ds.Tables[0].Rows[0]["YearOfPassing"]);
                lblDegreemedium.Text = Convert.ToString(ds.Tables[0].Rows[0]["Medium"]);
            }

            lbldegqualified.Text = Convert.ToString(ds.Tables[0].Rows[0]["DegreeQualified"]);
            lbldegSerialNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["DegreeSerialNo"]);
            lbldegScore.Text = Convert.ToString(ds.Tables[0].Rows[0]["DegreeScore"]);

            if (lblCourseMode.Text == "Lateral")
            {
                div_degree.Attributes.Add("style", "display:block");
            }
            else if (lblCourseMode.Text == "PG")
            {
                div_degree.Attributes.Add("style", "display:block");
            }
            lbltodaydate.Text = Utility.IndianTime.ToString("dd-MM-yyyy");
            //lblcurrenttime.Text = Utility.IndianTime.ToLongTimeString();

            lblBillNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["BillNo"]);
            string strphoto = Convert.ToString(ds.Tables[0].Rows[0]["Photo"]);
            if (!string.IsNullOrEmpty(strphoto))
            {
                imgPhoto.ImageUrl = "Photo/" + strphoto;
            }

            DataSet dsHsc = _form.ViewHSCMark(ApplnNo);
            if (dsHsc.Tables.Count > 0 && dsHsc.Tables[0].Rows.Count > 0)
            {
                gridHscMarks.DataSource = dsHsc;
                gridHscMarks.DataBind();
            }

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
    public string GetStateName(string StateID)
    {
        string state = string.Empty;
        DataSet ds = _form.ViewStateByID(StateID);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            state = ds.Tables[0].Rows[0]["State"].ToString();
        return state;
    }
}
