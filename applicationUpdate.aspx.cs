using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using System.Web;
using System.Web.Mail;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Web.Services;
using System.Web.Security;
using System.Diagnostics;
using System.Globalization;
using Newtonsoft.Json;
using Jose;
using System.Threading.Tasks;


public partial class applicationUpdate : System.Web.UI.Page
{
    
    Registration _form = new Registration();
    protected void Page_Load(object sender, EventArgs e)
    {
        string applicationno = Request.QueryString["id"];
        string stApplicationNo = applicationno;
        // if (Session["ApplicationNo"] != null)
        //     stApplicationNo = Session["ApplicationNo"].ToString();
        if (applicationno == null)
        {
            Response.Redirect("registration-login.aspx");
        }
        if (!string.IsNullOrEmpty(stApplicationNo))
        {
            try
            {
                if (!IsPostBack)
                {
                    //bool stcashpaid = _form.IsBillNoAlreadyRegister2023(stApplicationNo);
                    //if (stcashpaid)
                    //{
                    //    btnPrint.Enabled = true;
                    //}
                    //else
                    //{
                    //    btnPrint.Enabled = false;
                    //}
                    string ApplnNo = applicationno;
                    _form.BindReligion(ddlReligion);
                    Bindstate(ddlState);
                    Bindstate(ddlState1);
                    Bindstate(ddlstudiedstate);
                    ddlOthersnationality.DataSource = GetCountry();
                    ddlOthersnationality.DataBind();
                    ddlOthersnationality.Items.Insert(0, "");
                    BindDetails(stApplicationNo);
                }
            }
            catch (Exception ex)
            {
                //_form.InsertError("ApplicationUpdate - PageLoad", ex.Message, Utility.IndianTime, stApplicationNo);
                //log.Error(ex.Message + ", because of Session Expired. ");
            }
        }
        else
        {
            Response.Redirect("registration-login.aspx");
        }
    }
    public List<string> GetCountry()
    {
        List<string> list = new List<string>();
        CultureInfo[] cultures = CultureInfo.GetCultures(CultureTypes.InstalledWin32Cultures | CultureTypes.SpecificCultures);
        foreach (CultureInfo info in cultures)
        {
            if (info.LCID != 127 && !info.IsNeutralCulture)
            {
                RegionInfo info2 = new RegionInfo(info.LCID);
                if (!list.Contains(info2.EnglishName))
                {
                    list.Add(info2.EnglishName);
                }
            }
        }
        list.Sort();
        return list;
    }
    public void Bindstate(DropDownList ddl)
    {
        DataSet ds = _form.ViewState();
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            string stText = string.Empty;
            string stValue = string.Empty;
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                stText = Convert.ToString(ds.Tables[0].Rows[i]["State"]);
                stValue = Convert.ToString(ds.Tables[0].Rows[i]["StateID"]);
                ddl.Items.Add(new ListItem(stText, stValue));
            }
            ddl.DataBind();
        }
    }
    public string bindDate(DateTime dt)
    {
        string dd = dt.ToString("dd/MM/yyyy");

        if ((dt != null) && (dd != "31/12/9999"))
        {
            return dt.ToString("dd/MM/yyyy");
        }
        else
        {
            return "  ";
        }
    }
    public void BindDetails(string stApplicationNo)
    {
        // try
        // {
            DataSet ds1 = _form.ViewRegDetailsByApplnNo(stApplicationNo);
            if (ds1.Tables.Count > 0 && ds1.Tables[0].Rows.Count > 0)
            {
                string stcourse = Convert.ToString(ds1.Tables[0].Rows[0]["Course"]);
                string stcoursetype = Convert.ToString(ds1.Tables[0].Rows[0]["CourseType"]);

                if (stcourse == "Lateral")
                {
                    div_degree.Attributes.Add("style", "display:block");
                }
                else if (stcoursetype == "PG")
                {
                    div_degree.Attributes.Add("style", "display:block");
                }
            }

            DataSet ds = _form.ViewRegDetailsListByApplnNo(stApplicationNo);
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                txtApplNo.Text = stApplicationNo;
                txtApplicantName.Text = Convert.ToString(ds.Tables[0].Rows[0]["NameOfApplicant"]);
                txtEmailAddress.Text = Convert.ToString(ds.Tables[0].Rows[0]["EmailID"]);
                txtDoB.Text = bindDate(Convert.ToDateTime(ds.Tables[0].Rows[0]["DateOfBirth"]));
                txtMobileNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["CandidateMobileNo"]);
                txtWhatsApp.Text = Convert.ToString(ds.Tables[0].Rows[0]["WhatsAppNo"]);
                txtAadhar.Text = Convert.ToString(ds.Tables[0].Rows[0]["AadharNumber"]);
                txtpaymode.Text = Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"]);

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Gender"])))
                {
                    string ge = Convert.ToString(ds.Tables[0].Rows[0]["Gender"]);
                    rbGender.Items.FindByText(ge).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["BloodGroup"])))
                {
                    string bloodgrp = Convert.ToString(ds.Tables[0].Rows[0]["BloodGroup"]);
                    ddlBloodGrp.Items.FindByText(bloodgrp).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Nationality"])))
                {
                    string nat = Convert.ToString(ds.Tables[0].Rows[0]["Nationality"]);
                    ddlnationality.Items.FindByText(nat).Selected = true;

                    if (nat == "Others")
                    {
                        if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["nationalityothers"])))
                        {
                            div_othersnation.Attributes.Add("style", "display:block");
                            string other = Convert.ToString(ds.Tables[0].Rows[0]["nationalityothers"]);
                            ddlOthersnationality.Items.FindByText(other).Selected = true;
                        }
                    }
                    else
                    {
                        div_othersnation.Attributes.Add("style", "display:none");
                    }
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Religion"])))
                {
                    string relig = Convert.ToString(ds.Tables[0].Rows[0]["Religion"]);
                    ddlReligion.Items.FindByValue(relig).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Community"])))
                {
                    string ce = Convert.ToString(ds.Tables[0].Rows[0]["Community"]);
                    rbGeneral.Items.FindByText(ce).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Caste"])))
                    txtCaste.Text = Convert.ToString(ds.Tables[0].Rows[0]["Caste"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["DifferentAblePerson"])))
                {
                    string disable = Convert.ToString(ds.Tables[0].Rows[0]["DifferentAblePerson"]);
                    if (disable == "Yes")
                    {
                        ChkYes.Checked = true;
                        if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PercentageOfDisability"])))
                        {
                            divAbledPerson.Attributes.Add("style", "display:block");
                            txtdisable.Text = Convert.ToString(ds.Tables[0].Rows[0]["PercentageOfDisability"]);
                        }
                    }
                    else if (disable == "No")
                    {
                        divAbledPerson.Attributes.Add("style", "display:none");
                        ChkNo.Checked = true;
                    }
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["FatherName"])))
                    txtfname.Text = Convert.ToString(ds.Tables[0].Rows[0]["FatherName"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["MotherName"])))
                    txtmname.Text = Convert.ToString(ds.Tables[0].Rows[0]["MotherName"]);

                txtfOccupation.Text = Convert.ToString(ds.Tables[0].Rows[0]["FatherOccupation"]);
                txtmOccupation.Text = Convert.ToString(ds.Tables[0].Rows[0]["MotherOccupation"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["AnnualIncome"])))
                {
                    string pe = Convert.ToString(ds.Tables[0].Rows[0]["AnnualIncome"]);
                    ddlParentIncome.Items.FindByText(pe).Selected = true;
                }

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["AddressForCommunication"])))
                {
                    string comm = Convert.ToString(ds.Tables[0].Rows[0]["AddressForCommunication"]);
                    string[] stAddres = comm.Split(new char[] { ',' });
                    if (stAddres.Length != 0)
                    {
                        txtDoorNo.Text = stAddres[0];
                        txtaddress1.Text = stAddres[1];
                        txtaddress2.Text = stAddres[2];
                    }

                }
                txtVillage.Text = Convert.ToString(ds.Tables[0].Rows[0]["Village"]);
                txtCity.Text = Convert.ToString(ds.Tables[0].Rows[0]["City"]);
                txtDistrict.Text = Convert.ToString(ds.Tables[0].Rows[0]["District"]);
                txtpincode.Text = Convert.ToString(ds.Tables[0].Rows[0]["Pincode"]);

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["State"])))
                {
                    string state = Convert.ToString(ds.Tables[0].Rows[0]["State"]);
                    ddlState.Items.FindByText(ddlState.SelectedItem.Text).Selected = false;
                    ddlState.Items.FindByValue(state).Selected = true;
                }

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PermanentAddress"])))
                {
                    string comm = Convert.ToString(ds.Tables[0].Rows[0]["PermanentAddress"]);
                    string[] stAddres = comm.Split(new char[] { ',' });
                    if (stAddres.Length != 0)
                    {
                        txtDoorNo1.Text = stAddres[0];
                        txtaddress11.Text = stAddres[1];
                        txtaddress21.Text = stAddres[2];
                    }
                }

                txtVillage1.Text = Convert.ToString(ds.Tables[0].Rows[0]["Village1"]);
                txtCity1.Text = Convert.ToString(ds.Tables[0].Rows[0]["City1"]);
                txtDistrict1.Text = Convert.ToString(ds.Tables[0].Rows[0]["District1"]);
                txtpincode1.Text = Convert.ToString(ds.Tables[0].Rows[0]["Pincode1"]);

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["State1"])))
                {
                    string state1 = Convert.ToString(ds.Tables[0].Rows[0]["State1"]);
                    ddlState1.Items.FindByText(ddlState.SelectedItem.Text).Selected = false;
                    ddlState1.Items.FindByValue(state1).Selected = true;
                }

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["ParentMobileNo"])))
                    txtFatherMobileno.Text = Convert.ToString(ds.Tables[0].Rows[0]["ParentMobileNo"]);

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["ParentTelephoneNo"])))
                    txtParentMobileno.Text = Convert.ToString(ds.Tables[0].Rows[0]["ParentTelephoneNo"]);

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SslcSchoolName"])))
                    txtSSLCSchoolName.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcSchoolName"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SslcBoardOfExamination"])))
                {
                    string board = Convert.ToString(ds.Tables[0].Rows[0]["SslcBoardOfExamination"]);
                    ddlSSLCBoardCode.Items.FindByText(ddlSSLCBoardCode.SelectedItem.Text).Selected = false;
                    ddlSSLCBoardCode.Items.FindByText(board).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SslcMediumOfInstruction"])))
                {
                    string smedium = Convert.ToString(ds.Tables[0].Rows[0]["SslcMediumOfInstruction"]);
                    ddlSSLCmedium.Items.FindByText(ddlSSLCmedium.SelectedItem.Text).Selected = false;
                    ddlSSLCmedium.Items.FindByText(smedium).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SslcYearOfPassing"])))
                {
                    string SSLCyrpass = Convert.ToString(ds.Tables[0].Rows[0]["SslcYearOfPassing"]);

                    string[] stArrYrpass = SSLCyrpass.Split(new char[] { ' ' });
                    if (stArrYrpass.Length != 0)
                    {
                        if (!string.IsNullOrEmpty(stArrYrpass[0]))
                        {
                            string month = Convert.ToString(stArrYrpass[0]);
                            ddlmonthSslc.Items.FindByText(ddlmonthSslc.SelectedItem.Text).Selected = false;
                            ddlmonthSslc.Items.FindByText(month).Selected = true;
                        }
                        if (!string.IsNullOrEmpty(stArrYrpass[1]))
                        {
                            string yr = Convert.ToString(stArrYrpass[1]);
                            ddlyrSslc.Items.FindByText(ddlyrSslc.SelectedItem.Text).Selected = false;
                            ddlyrSslc.Items.FindByText(yr).Selected = true;
                        }
                    }
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SslcRegistrationNo"])))
                    txtRegsNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcRegistrationNo"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SslcTotalMarks"])))
                    txtTotalMarks.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcTotalMarks"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SslcPercentage"])))
                    txtSSLCPer.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcPercentage"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SslcNoOfAttempt"])))
                    txtSSLCAttempt.Text = Convert.ToString(ds.Tables[0].Rows[0]["SslcNoOfAttempt"]);


                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HscSchoolName"])))
                    txtHSCSchoolName.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscSchoolName"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HscBoardOfExamination"])))
                {
                    string board = Convert.ToString(ds.Tables[0].Rows[0]["HscBoardOfExamination"]);
                    ddlHSCCBoardCode.Items.FindByText(ddlHSCCBoardCode.SelectedItem.Text).Selected = false;
                    ddlHSCCBoardCode.Items.FindByText(board).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HscMediumOfInstruction"])))
                {
                    string smedium = Convert.ToString(ds.Tables[0].Rows[0]["HscMediumOfInstruction"]);
                    ddlHscMedium.Items.FindByText(ddlHscMedium.SelectedItem.Text).Selected = false;
                    ddlHscMedium.Items.FindByText(smedium).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HscNoOfAttempt"])))
                    txtHSCAttempts.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscNoOfAttempt"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HscYearOfPassing"])))
                {
                    string HSCyrpass = Convert.ToString(ds.Tables[0].Rows[0]["HscYearOfPassing"]);

                    string[] stArrYrpass = HSCyrpass.Split(new char[] { ' ' });
                    if (stArrYrpass.Length != 0)
                    {
                        if (!string.IsNullOrEmpty(stArrYrpass[0]))
                        {
                            string month = Convert.ToString(stArrYrpass[0]);
                            ddlmonthHsc.Items.FindByText(ddlmonthHsc.SelectedItem.Text).Selected = false;
                            ddlmonthHsc.Items.FindByText(month).Selected = true;
                        }
                        if (!string.IsNullOrEmpty(stArrYrpass[1]))
                        {
                            string yr = Convert.ToString(stArrYrpass[1]);
                            ddlyrHsc.Items.FindByText(ddlyrHsc.SelectedItem.Text).Selected = false;
                            ddlyrHsc.Items.FindByText(yr).Selected = true;
                        }
                    }
                }

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HscTotalMarks"])))
                    txtTotalMark.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscTotalMarks"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HscPercentage"])))
                    txtHSCPer.Text = Convert.ToString(ds.Tables[0].Rows[0]["HscPercentage"]);
                //if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CutOffMarks"])))
                //    txtCutoff.Text = Convert.ToString(ds.Tables[0].Rows[0]["CutOffMarks"]);
                //if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Eligibility"])))
                //    txtEligiblity.Text = Convert.ToString(ds.Tables[0].Rows[0]["Eligibility"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["StudiedState"])))
                {
                    string studystate = Convert.ToString(ds.Tables[0].Rows[0]["StudiedState"]);
                    ddlstudiedstate.Items.FindByText(ddlstudiedstate.SelectedItem.Text).Selected = false;
                    ddlstudiedstate.Items.FindByValue(studystate).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Degree"])))
                    txtdegree.Text = Convert.ToString(ds.Tables[0].Rows[0]["Degree"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CollageName"])))
                    txtcollege.Text = Convert.ToString(ds.Tables[0].Rows[0]["CollageName"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["BoardOfExamination"])))
                    txtuniversity.Text = Convert.ToString(ds.Tables[0].Rows[0]["BoardOfExamination"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["RegistrationNo"])))
                    txtdegreeRegno.Text = Convert.ToString(ds.Tables[0].Rows[0]["RegistrationNo"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Percentage"])))
                    txtaggregatemark.Text = Convert.ToString(ds.Tables[0].Rows[0]["Percentage"]);

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Medium"])))
                {
                    string smedium = Convert.ToString(ds.Tables[0].Rows[0]["Medium"]);
                    ddldegreemedium.Items.FindByText(ddldegreemedium.SelectedItem.Text).Selected = false;
                    ddldegreemedium.Items.FindByText(smedium).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HscYearOfPassing"])))
                {
                    string degreeyrpass = Convert.ToString(ds.Tables[0].Rows[0]["YearOfPassing"]);

                    string[] stArrYrpass = degreeyrpass.Split(new char[] { ' ' });
                    if (stArrYrpass.Length != 0)
                    {
                        if (!string.IsNullOrEmpty(stArrYrpass[0]))
                        {
                            string month = Convert.ToString(stArrYrpass[0]);
                            ddlDegreemonth.Items.FindByText(ddlDegreemonth.SelectedItem.Text).Selected = false;
                            ddlDegreemonth.Items.FindByText(month).Selected = true;
                        }
                        if (!string.IsNullOrEmpty(stArrYrpass[1]))
                        {
                            string yr = Convert.ToString(stArrYrpass[1]);
                            ddlDegreeYr.Items.FindByText(ddlDegreeYr.SelectedItem.Text).Selected = false;
                            ddlDegreeYr.Items.FindByText(yr).Selected = true;
                        }
                    }
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["DegreeQualified"])))
                {
                    string qual = Convert.ToString(ds.Tables[0].Rows[0]["DegreeQualified"]);
                    ddlqualified.Items.FindByText(ddlqualified.SelectedItem.Text).Selected = false;
                    ddlqualified.Items.FindByText(qual).Selected = true;
                    if (qual == "Yes")
                    {
                        div_qualify.Attributes.Add("style", "display:block");
                        txtserialNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["DegreeSerialNo"]);
                        txtqualifiedscore.Text = Convert.ToString(ds.Tables[0].Rows[0]["DegreeScore"]);
                    }
                    else if (qual == "No")
                        div_qualify.Attributes.Add("style", "display:none");
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HostelRequired"])))
                {
                    string hostel = Convert.ToString(ds.Tables[0].Rows[0]["HostelRequired"]);
                    rbHostel.Items.FindByText(hostel).Selected = true;
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["AchivementInSports"])))
                {
                    string sports = Convert.ToString(ds.Tables[0].Rows[0]["AchivementInSports"]);
                    rbInternational.Items.FindByText(sports).Selected = true;
                    if (string.Equals(sports, "Yes"))
                    {
                        div_sports.Attributes.Add("style", "display:block");
                        string level = Convert.ToString(ds.Tables[0].Rows[0]["Level"]);
                        //rbLevel.Items.FindByText(rbLevel.SelectedItem.Text).Selected = false;
                        rbLevel.Items.FindByText(level).Selected = true;

                        string game = Convert.ToString(ds.Tables[0].Rows[0]["Game"]);
                        //ddlGame.Items.FindByText(ddlGame.SelectedItem.Text).Selected = false;
                        ddlGame.Items.FindByText(game).Selected = true;

                        string medal = Convert.ToString(ds.Tables[0].Rows[0]["Medal"]);
                        //ddlmedal.Items.FindByText(ddlmedal.SelectedItem.Text).Selected = false;
                        ddlmedal.Items.FindByText(medal).Selected = true;
                    }
                    else
                    {
                        div_sports.Attributes.Add("style", "display:none");
                    }
                }

                txtfees.Text = Convert.ToString(ds.Tables[0].Rows[0]["Fees"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"])))
                {
                    string paymode = Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"]);
                    rbPaymode.Items.FindByText(paymode).Selected = true;
                    rbPaymode.Enabled = false;
                }

                
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Photo"])))
                {
                    hdn_Photo.Value = Convert.ToString(ds.Tables[0].Rows[0]["Photo"]);
                    string path = "Photo/" + hdn_Photo.Value;
                    divphoto.InnerHtml = "<a href =" + path + "  target='_blank'>" + hdn_Photo.Value + "</a>";
                }
                GetHSCMarks23(stApplicationNo);
            }
        // }
        // catch (Exception ex)
        // {
        //     //_form.InsertError("ApplicationUpdate - Bind", ex.StackTrace, Utility.IndianTime, stApplicationNo);
        // }
    }

    public void GetHSCMarks23(string stApplicationNo)
    {
        DataSet ds = _form.ViewHSCMark(stApplicationNo);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i <= 5; i++)
            {
                string stsubject  = Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"]);
                if (stsubject == "Language")
                {
                    //if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"])))
                    //    txtSubject.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"])))
                        txtregistration.Text = Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"])))
                        txtScore1.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"]);
                }

                if (stsubject == "English")
                {
                    //if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"])))
                    //    txtSubject2.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"])))
                        txtRegistrationNo2.Text = Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"])))
                        txtScore2.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"]);
                }
                if (stsubject == "Physics")
                {
                    //if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"])))
                    //    txtSubject3.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"])))
                        txtRegistrationNo3.Text = Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"])))
                        txtScore3.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"]);
                }
                if (stsubject == "Chemistry")
                {
                    //if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"])))
                    //    txtSubject4.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"])))
                        txtRegistrationNo4.Text = Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"])))
                        txtScore4.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"]);
                }
                if (stsubject == "Mathematics" || stsubject == "Botany")
                {
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"])))
                    {
                        string sub5 = Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"]);
                        ddlsubject5.Items.FindByText(sub5).Selected = true;

                        Loadsubjectdropdown(sub5, ddlsubject6);
                    }

                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"])))
                        txtRegistrationNo5.Text = Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"])))
                        txtScore5.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"]);
                }
                if (stsubject == "Biology" || stsubject == "Computer Science" || stsubject == "Zoology")
                {
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"])))
                    {
                        string sub6 = Convert.ToString(ds.Tables[0].Rows[i]["SubjectName"]);
                        ddlsubject6.Items.FindByText(sub6).Selected = true;
                    }
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"])))
                        txtRegistrationNo6.Text = Convert.ToString(ds.Tables[0].Rows[i]["RegistrationNo"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"])))
                        txtScore6.Text = Convert.ToString(ds.Tables[0].Rows[i]["SubjectMark"]);
                }
            }
        }
    }
	
    protected void ValidateCheckBox(object source, ServerValidateEventArgs args)
    {
        args.IsValid = checkbox1.Checked;
    }
    protected void ddlsubject5_SelectedIndexChanged(object sender, EventArgs e)
    {
        string subj5 = ddlsubject5.SelectedItem.Value;
        Loadsubjectdropdown(subj5, ddlsubject6);
    }

    public void Loadsubjectdropdown(string subj5,DropDownList ddlsubject6)
    {
        ddlsubject6.Enabled = true;
        ddlsubject6.Items.Clear();
        if (subj5 == "Mathematics")
        {
            ddlsubject6.Items.Insert(0, new ListItem("Select", ""));
            ddlsubject6.Items.Add(new ListItem("Biology", "Biology"));
            ddlsubject6.Items.Add(new ListItem("Computer Science", "Computer Science"));
            ddlsubject6.DataBind();
        }
        else if (subj5 == "Botany")
        {
            ddlsubject6.Items.Insert(0, new ListItem("Select", ""));
            ddlsubject6.Items.Add(new ListItem("Zoology", "Zoology"));
            ddlsubject6.DataBind();
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
            //string captchastring = Session["captchaAppln"].ToString();
            bool IsValid = false;
            IsValid = checkbox1.Checked;
            // try
            // {
                // if (txtVerify.Text.Equals(captchastring))
                // {
                    if (IsValid)
                    {
                        _form.ApplicationNo = txtApplNo.Text;
                        _form.CandidateWhatsAppNo= txtWhatsApp.Text;
                        _form.Gender = rbGender.SelectedItem.Text;
                        _form.AddressForCommunication = (txtDoorNo.Text + "," + txtaddress1.Text + "," + txtaddress2.Text);
                        _form.Village = txtVillage.Text;
                        _form.District = txtDistrict.Text;
                        _form.City = txtCity.Text;
                        _form.State = ddlState.SelectedItem.Value;
                        _form.Pincode = txtpincode.Text;

                        _form.AadharNumber = txtAadhar.Text;
                        string stDisable = string.Empty;
                        if (ChkYes.Checked) stDisable = "Yes";
                        else if (ChkNo.Checked) stDisable = "No";
                        _form.DifferentAblePerson = stDisable;

                        _form.PercentageOfDisability = txtdisable.Text;
                        _form.ParentMobileNo = txtFatherMobileno.Text;
                        _form.ParentTelephoneNo = txtParentMobileno.Text;
                        _form.BloodGroup = ddlBloodGrp.SelectedItem.Value;
                        _form.Caste = txtCaste.Text;
                        _form.Religion = ddlReligion.SelectedItem.Value;
                        _form.Community = rbGeneral.SelectedItem.Text;
                        _form.Nationality = ddlnationality.SelectedItem.Value;
                        _form.Othersnationality = ddlOthersnationality.SelectedItem.Value;

                        _form.FatherName = txtfname.Text;
                        _form.MotherName = txtmname.Text;
                        _form.FatherOccupation = txtfOccupation.Text;
                        _form.MotherOccupation = txtmOccupation.Text;
                        _form.AnnualIncome = ddlParentIncome.SelectedItem.Text;
                        _form.PermanentAddress = (txtDoorNo1.Text + "," + txtaddress11.Text + "," + txtaddress21.Text);
                        _form.Village1 = txtVillage1.Text;
                        _form.District1 = txtDistrict1.Text;
                        _form.City1 = txtCity1.Text;
                        _form.State1 = ddlState1.SelectedItem.Value;
                        _form.Pincode1 = txtpincode1.Text;

                        _form.SslcSchoolName = txtSSLCSchoolName.Text;
                        _form.SslcBoardOFExamination = ddlSSLCBoardCode.SelectedItem.Value;
                        _form.SslcMediumOfInstruction = ddlSSLCmedium.SelectedItem.Value;
                        _form.SslcNoOFAttempt = txtSSLCAttempt.Text;
                        _form.SslcRegistrationNo = txtRegsNo.Text;
                        _form.SslcYearOfPassing = ddlmonthSslc.Text + " " + ddlyrSslc.Text;
                        _form.SslcPercentage = txtSSLCPer.Text;
                        _form.SslcTotalMarks = txtTotalMarks.Text;

                        _form.HscSchoolName = txtHSCSchoolName.Text;
                        _form.HscMediumOfInstruction = ddlHscMedium.SelectedItem.Value;
                        _form.HscBoardOFExamination = ddlHSCCBoardCode.SelectedItem.Value;
                        _form.HscNoOfAttempt = txtHSCAttempts.Text;
                        _form.HscRegistrationNo = txtregistration.Text;
                        _form.HscPercentage = txtHSCPer.Text;
                        _form.HscYearOfPassing = ddlmonthHsc.Text + " " + ddlyrHsc.Text;
                        _form.HscTotalMarks = txtTotalMark.Text;
                        _form.Eligibility = "";
                        _form.CutOffMarks = "";
                        _form.StudiedState = ddlstudiedstate.SelectedItem.Value;

                        _form.CollageName = txtcollege.Text;
                        _form.YearOfPassing = ddlDegreemonth.Text + " " + ddlDegreeYr.Text;
                        _form.Degree = txtdegree.Text;
                        _form.Percentage = txtaggregatemark.Text;
                        _form.University = txtuniversity.Text;
                        _form.RegistrationNo = txtdegreeRegno.Text;
                        _form.DegreeQualified = ddlqualified.SelectedItem.Value;
                        _form.DegreeSerialNo = txtserialNo.Text;
                        _form.DegreeScore = txtqualifiedscore.Text; 
                        _form.DegreeMedium = ddldegreemedium.SelectedItem.Value;

                        _form.HostelRequired = rbHostel.SelectedItem.Text;
                        _form.AchivementInSports = rbInternational.SelectedItem.Text;
                         _form.ModeOfPayment = rbPaymode.SelectedItem.Text;

                        string stlevel = string.Empty;
                        string stgame = string.Empty;
                        string stmedal = string.Empty;
                        
                        if (!string.IsNullOrEmpty(rbLevel.SelectedValue)) stlevel = rbLevel.SelectedValue;
                        if (!string.IsNullOrEmpty(ddlGame.SelectedItem.Value)) stgame = ddlGame.SelectedItem.Value;
                        if (!string.IsNullOrEmpty(ddlmedal.SelectedItem.Value)) stmedal = ddlmedal.SelectedItem.Value;

                        _form.Level = stlevel;
                        _form.Game = stgame;
                        _form.Medal = stmedal;

                        string Commcert = string.Empty;
                        
                        _form.CommCertificate = Commcert;

                        string nativecert = string.Empty;
                        
                        _form.NativCertificate = nativecert;

                        string tenthcert = string.Empty;
                        
                        _form.SSLCCertificate = tenthcert;

                        string eleventhcert = string.Empty;
                        
                        _form.EleventhCertificate = eleventhcert;

                        string HSCcert = string.Empty;
                        
                        _form.HSCCertificate = HSCcert;

                        string Degreecert = string.Empty;
                        
                        _form.DegreeCertificate = Degreecert;

                        string stPhoto = string.Empty;
                        if (PhotoUpload.HasFile)
                        {
                            stPhoto = !string.IsNullOrEmpty(PhotoUpload.FileName) ? PhotoUpload.FileName : string.Empty;
                            SaveDocsFile(txtApplNo.Text, PhotoUpload, "PhotoPath");
                            stPhoto = txtApplNo.Text + RemoveSpaceFileName(stPhoto);
                        }
                        else
                        {
                            stPhoto = hdn_Photo.Value;
                        }
                        _form.Photo = stPhoto;



                        List<HSCMarks> _Marks = new List<HSCMarks>();
                        HSCMarks _Mark = new HSCMarks();


                        if (!string.IsNullOrEmpty(txtScore1.Text))
                        {
                            _Mark = new HSCMarks();
                            _Mark.ApplicationNo = _form.ApplicationNo;
                            _Mark.SubjectName = txtSubject.Text.Trim();
                            _Mark.SubjectMark = Convert.ToInt32(txtScore1.Text);
                            _Mark.Board = ddlHSCCBoardCode.SelectedValue;
                            _Mark.RegistrationNo = txtregistration.Text;
                            _Marks.Add(_Mark);
                        }

                        if (!string.IsNullOrEmpty(txtScore2.Text))
                        {
                            _Mark = new HSCMarks();
                            _Mark.ApplicationNo = _form.ApplicationNo;
                            _Mark.SubjectName = txtSubject2.Text;
                            _Mark.SubjectMark = Convert.ToInt32(txtScore2.Text);
                            _Mark.Board = ddlHSCCBoardCode.SelectedValue;
                            _Mark.RegistrationNo = txtRegistrationNo2.Text;
                            _Marks.Add(_Mark);
                        }

                        if (!string.IsNullOrEmpty(txtScore3.Text))
                        {
                            _Mark = new HSCMarks();
                            _Mark.ApplicationNo = _form.ApplicationNo;
                            _Mark.SubjectName = txtSubject3.Text;
                            _Mark.SubjectMark = Convert.ToInt32(txtScore3.Text);
                            _Mark.Board = ddlHSCCBoardCode.SelectedValue;
                            _Mark.RegistrationNo = txtRegistrationNo3.Text;
                            _Marks.Add(_Mark);
                        }
                        if (!string.IsNullOrEmpty(txtScore4.Text))
                        {
                            _Mark = new HSCMarks();
                            _Mark.ApplicationNo = _form.ApplicationNo;
                            _Mark.SubjectName = txtSubject4.Text;
                            _Mark.SubjectMark = Convert.ToInt32(txtScore4.Text);
                            _Mark.Board = ddlHSCCBoardCode.SelectedValue;
                            _Mark.RegistrationNo = txtRegistrationNo4.Text;
                            _Marks.Add(_Mark);
                        }
                        if (!string.IsNullOrEmpty(txtScore5.Text))
                        {
                            _Mark = new HSCMarks();
                            _Mark.ApplicationNo = _form.ApplicationNo;
                            _Mark.SubjectName = ddlsubject5.SelectedItem.Value;
                            _Mark.SubjectMark = Convert.ToInt32(txtScore5.Text);
                            _Mark.Board = ddlHSCCBoardCode.SelectedValue;
                            _Mark.RegistrationNo = txtRegistrationNo5.Text;
                            _Marks.Add(_Mark);
                        }
                        if (!string.IsNullOrEmpty(txtScore6.Text))
                        {
                        _Mark = new HSCMarks();
                        _Mark.ApplicationNo = _form.ApplicationNo;
                        _Mark.SubjectName = ddlsubject6.SelectedItem.Value;
                        _Mark.SubjectMark = Convert.ToInt32(txtScore6.Text);
                        _Mark.Board = ddlHSCCBoardCode.SelectedValue;
                        _Mark.RegistrationNo = txtRegistrationNo6.Text;
                            _Marks.Add(_Mark);
                        }

                        _form.HscMarks = _Marks;


                        int row = 0;
                        row = _form.UpdateRegistrationDetails();
                        if (row == 1)
                        {
                            //lblMesg.Text = "Updated Sucessfully";
                            Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Upated Sucessfully');</script>");
                            Response.Redirect("applicationform-update.aspx");
                        }
                        else 
                        {
                           Response.Write("not saved");
                        }
                    }

                }
            //     else
            //     {
            //         //exampleModalCenter.Attributes.Add("style", "");
            //         Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Enter Verification Code Correctly');</script>");
            //     }
            // }
            // catch (Exception ex)
            // {
            //     //_Form.InsertError("ApplicationUpdate", ex.Message, Utility.IndianTime, txtApplNo.Text);
            // }
        // }

    public int SaveDocsFile(string stApplnNo, FileUpload flupload, string path)
    {
        int savefile = 0;
        try
        {
            string filename = RemoveSpaceFileName(flupload.FileName);
            string filePath = System.Configuration.ConfigurationManager.AppSettings[path];
            string temppath = filePath.Trim() + @"\" + stApplnNo + filename;

            string savepath = Server.MapPath(temppath);
            flupload.SaveAs(savepath);
            savefile = 1;
        }
        catch (Exception ex)
        {
            savefile = -1;
            Response.Write(ex.ToString());
        }
        return savefile;
    }
    public string RemoveSpaceFileName(string filename)
    {
        string strfilename = Regex.Replace(filename, @"\s", "");
        return strfilename;
    }

    [WebMethod]
    public static string SSLCDetails(string stval)
    {
        string temp = "";
        double percentage;
        int mark = Convert.ToInt32(stval);
        percentage = (double)(mark * 100) / 500;
        temp = Math.Round(percentage, 2).ToString();
        return temp;
    }

    [WebMethod]
    public static string HSCDetails(string stval1, string stval2, string stval3, string stval4, string stval5, string stval6)
    {
        string temp = "";
        string temptotal = "";
        string tempperc = "";
        int stScore1 = 0;
        int stScore2 = 0;
        int stScore3 = 0;
        int stScore4 = 0;
        int strScore5 = 0;
        int strScore6 = 0;
        if (!string.IsNullOrEmpty(stval1))
            stScore1 = Convert.ToInt32(stval1);
        if (!string.IsNullOrEmpty(stval2))
            stScore2 = Convert.ToInt32(stval2);
        if (!string.IsNullOrEmpty(stval3))
            stScore3 = Convert.ToInt32(stval3);
        if (!string.IsNullOrEmpty(stval4))
            stScore4 = Convert.ToInt32(stval4);
        if (!string.IsNullOrEmpty(stval5))
            strScore5 = Convert.ToInt32(stval5);
        if (!string.IsNullOrEmpty(stval6))
            strScore6 = Convert.ToInt32(stval6);

        int total = stScore1 + stScore2 + stScore3 + stScore4 + strScore5 + strScore6;

        temptotal = Convert.ToString(total);
        double percentage;

        int mark = Convert.ToInt32(temptotal);
        if (!string.IsNullOrEmpty(stval1))
        {
            percentage = mark * 100 / 600;
            tempperc = Math.Round(percentage, 2).ToString();
        }
        else
        {
            percentage = mark * 100 / 500;
            tempperc = Math.Round(percentage, 2).ToString();
        }
        //if (mark > 600)
        //{
        //    percentage = mark * 100 / 1200;
        //    tempperc = Math.Round(percentage, 2).ToString();
        //}
        //else
        //{
        //    percentage = mark * 100 / 600;
        //    tempperc = Math.Round(percentage, 2).ToString();
        //}

        temp = temptotal + "##" + tempperc;
        return temp;
    }

}
