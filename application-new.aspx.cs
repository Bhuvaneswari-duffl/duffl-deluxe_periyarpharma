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


public partial class applicationtest : System.Web.UI.Page
{
    string RequestTyle = "";
    string MerchantCode = "";
    string MerchantTxnRefNo = "";
    string ITC = "";
    string Amount = "";
    string CurrencyCode = "";
    string UniqueCustomerID = "";
    string ReturnUrl = "";
    string S2SReturnURL = "";
    string TPSLTXNID = "";
    string ShoppingCartDetails = "";
    string TxnDate = "";
    string Email = "";
    string MobileNo = "";
    string Bankcode = "";
    string CustomerName = "";
    string PropertyPath = "";

    string Rate;
    decimal amt = 150;
    Registration _form = new Registration();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ApplicationNo"] == null)
        {
            Response.Redirect("registration-login.aspx");
        }
        else
        {
            if (!IsPostBack)
            {
                string ApplnNo = Session["ApplicationNo"].ToString();
                string stApplicationNo= Session["ApplicationNo"].ToString();
                _form.BindReligion(ddlReligion);
                Bindstate(ddlState);
                Bindstate(ddlState1);
                Bindstate(ddlstudiedstate);
                BindRegDetails(ApplnNo);

                ddlOthersnationality.DataSource = GetCountry();
                ddlOthersnationality.DataBind();
                ddlOthersnationality.Items.Insert(0, "Select");

            }
        }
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

    protected void ddlsubject5_SelectedIndexChanged(object sender, EventArgs e)
    {
        ddlsubject6.Enabled = true;
        ddlsubject6.Items.Clear();
        string subj5 = ddlsubject5.SelectedItem.Value;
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
    public void BindRegDetails(string ApplnNo)
    {
         try
        {
          

            DataSet ds = _form.ViewRegDetailsListByApplnNo(ApplnNo);
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                txtApplNo.Text = ApplnNo;
                txtApplicantName.Text = Convert.ToString(ds.Tables[0].Rows[0]["NameOfApplicant"]);
                txtEmailAddress.Text = Convert.ToString(ds.Tables[0].Rows[0]["EmailID"]);
                txtDoB.Text = bindDate(Convert.ToDateTime(ds.Tables[0].Rows[0]["DateOfBirth"]));
                txtMobileNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["CandidateMobileNo"]);
                txtWhatsApp.Text = Convert.ToString(ds.Tables[0].Rows[0]["WhatsAppNo"]);
                txtAadhar.Text = Convert.ToString(ds.Tables[0].Rows[0]["AadharNumber"]);
                txtpaymode.Text = Convert.ToString(ds.Tables[0].Rows[0]["ModeOfPayment"]);
                    hdnApplnFor.Value = Convert.ToString(ds.Tables[0].Rows[0]["ApplicationFor"]);
            hdnChoice.Value = Convert.ToString(ds.Tables[0].Rows[0]["Choice"]);
                
                string stcourse = Convert.ToString(ds.Tables[0].Rows[0]["Course"]);
                string stcoursetype = Convert.ToString(ds.Tables[0].Rows[0]["CourseType"]);

                if (stcourse == "Lateral")
                {
                    div_degree.Attributes.Add("style", "display:block");
                }
                else if (stcoursetype == "PG")
                {
                    div_degree.Attributes.Add("style", "display:block");
                }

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
                    rbPaymode.Enabled = true;
                }
                

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CommunityCertificate"])))
                {
                    hdn_CommCert.Value = Convert.ToString(ds.Tables[0].Rows[0]["CommunityCertificate"]);
                    string path = "CommunityCert/" + hdn_CommCert.Value;
                    //communityCertUpload.Enabled = false;
                    divcomm.InnerHtml = "<a href =" + path + "  target='_blank'>" + hdn_CommCert.Value + "</a>";
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["nativityCertificate"])))
                {
                    hdn_nativeCert.Value = Convert.ToString(ds.Tables[0].Rows[0]["nativityCertificate"]);
                    string path = "NativityCert/" + hdn_nativeCert.Value;
                    divnative.InnerHtml = "<a href =" + path + "  target='_blank'>" + hdn_nativeCert.Value + "</a>";
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["SSLCCertificate"])))
                {
                    hdn_SSLCCert.Value = Convert.ToString(ds.Tables[0].Rows[0]["SSLCCertificate"]);
                    string path = "SSLCCert/" + hdn_SSLCCert.Value;
                    divten.InnerHtml = "<a href =" + path + "  target='_blank'>" + hdn_SSLCCert.Value + "</a>";
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["EleventhCertificate"])))
                {
                    hdn_eleventhCert.Value = Convert.ToString(ds.Tables[0].Rows[0]["EleventhCertificate"]);
                    string path = "EleventhCert/" + hdn_eleventhCert.Value;
                    diveleven.InnerHtml = "<a href =" + path + "  target='_blank'>" + hdn_eleventhCert.Value + "</a>";
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["HSCCertificate"])))
                {
                    hdn_HSCCert.Value = Convert.ToString(ds.Tables[0].Rows[0]["HSCCertificate"]);
                    string path = "HSCCert/" + hdn_HSCCert.Value;
                    divHSC.InnerHtml = "<a href =" + path + "  target='_blank'>" + hdn_HSCCert.Value + "</a>";
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["DegreeCertificate"])))
                {
                    hdn_degreeCert.Value = Convert.ToString(ds.Tables[0].Rows[0]["DegreeCertificate"]);
                    string path = "DegreeCert/" + hdn_degreeCert.Value;
                    divten.InnerHtml = "<a href =" + path + "  target='_blank'>" + hdn_degreeCert.Value + "</a>";
                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Photo"])))
                {
                    hdn_Photo.Value = Convert.ToString(ds.Tables[0].Rows[0]["Photo"]);
                    string path = "Photo/" + hdn_Photo.Value;
                    divphoto.InnerHtml = "<a href =" + path + "  target='_blank'>" + hdn_Photo.Value + "</a>";
                }
                GetHSCMarks23(ApplnNo);
            }
        }
        catch (Exception ex)
        {
            //_form.InsertError("ApplicationUpdate - Bind", ex.StackTrace, Utility.IndianTime, ApplnNo);
        }
        
        // DataSet ds = _form.ViewRegDetailsByApplnNo(ApplnNo);
        // if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        // {
        //     txtApplNo.Text = ApplnNo;
        //     txtApplicantName.Text = Convert.ToString(ds.Tables[0].Rows[0]["Name"]);
        //     txtMobileNo.Text = Convert.ToString(ds.Tables[0].Rows[0]["MobileNo"]);
        //     txtEmailAddress.Text = Convert.ToString(ds.Tables[0].Rows[0]["EmailID"]);
        //     txtDoB.Text = Convert.ToDateTime(ds.Tables[0].Rows[0]["DateOfBirth"]).ToString("dd/MM/yyyy");

        //     string stcourse = Convert.ToString(ds.Tables[0].Rows[0]["Course"]);
        //     string stcoursetype = Convert.ToString(ds.Tables[0].Rows[0]["CourseType"]);

        //     if (stcourse == "Lateral")
        //     {
        //         div_degree.Attributes.Add("style", "display:block");
        //     }
        //     else if (stcoursetype == "PG")
        //     {
        //         div_degree.Attributes.Add("style", "display:block");
        //     }
        //     hdnApplnFor.Value = Convert.ToString(ds.Tables[0].Rows[0]["ApplicationFor"]);
        //     hdnChoice.Value = Convert.ToString(ds.Tables[0].Rows[0]["Choice"]);

        //     string stChoice = hdnChoice.Value;
        //     string stFees = string.Empty;
        //   if (stChoice == "1") stFees = "1";
        //     else if (stChoice == "2") stFees = "1";
        //     else if (stChoice == "3") stFees = "1";
        //     else if (stChoice == "4") stFees = "2";
        //     else if (stChoice == "5") stFees = "1";
        //     else if (stChoice == "6") stFees = "1";
        //     else if (stChoice == "7") stFees = "1";
        //     else if (stChoice == "8") stFees = "1";
        //     else if (stChoice == "9") stFees = "5";
        //     //else if (stChoice == "10") stFees = "600";

        //     txtfees.Text = stFees;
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
    protected void ValidateCheckBox(object source, ServerValidateEventArgs args)
    {
        args.IsValid = checkbox1.Checked;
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
    
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string captchastring = Session["captchaAppln"].ToString();

            bool IsValid = false;
            IsValid = checkbox1.Checked;

            if (txtVerify.Text.Equals(captchastring))
            {
                if (IsValid)
                {
                    _form.ApplicationNo = txtApplNo.Text;
                    _form.NameOfApplicant = txtApplicantName.Text;
                    _form.CandidateMobileNo = txtMobileNo.Text;
                    _form.CandidateWhatsAppNo = txtWhatsApp.Text;
                    _form.EmailID = txtEmailAddress.Text;
                    _form.DateOfBirth = DateTime.ParseExact(txtDoB.Text, "dd/MM/yyyy", System.Globalization.CultureInfo.InvariantCulture);
                    string stGender = string.Empty;
                    if (rbGender.SelectedIndex != -1) stGender = rbGender.SelectedItem.Value;
                    _form.Gender = stGender;
                    _form.BloodGroup = ddlBloodGrp.SelectedItem.Value;
                    _form.ApplicationFor = hdnApplnFor.Value;
                    _form.AadharNumber = txtAadhar.Text;
                    _form.Religion = ddlReligion.SelectedItem.Value;
                    _form.Community = rbGeneral.SelectedItem.Text;
                    string Commcert = string.Empty;
                    if (communityCertUpload.HasFile)
                    {
                        Commcert = !string.IsNullOrEmpty(communityCertUpload.FileName) ? communityCertUpload.FileName : string.Empty;
                        SaveDocsFile(txtApplNo.Text, communityCertUpload, "CommunityCertPath");
                        Commcert = txtApplNo.Text + RemoveSpaceFileName(Commcert);

                    }
                    _form.CommCertificate = Commcert;
                    _form.Nationality = ddlnationality.SelectedItem.Value;
                    _form.Othersnationality = ddlOthersnationality.SelectedItem.Value;
                    _form.Caste = txtCaste.Text;

                    string stDisable = string.Empty;
                    if (ChkYes.Checked) stDisable = "Yes";
                    else if (ChkNo.Checked) stDisable = "No";
                    _form.DifferentAblePerson = stDisable;

                    _form.PercentageOfDisability = txtdisable.Text;
                    _form.FatherName = txtfname.Text;
                    _form.MotherName = txtmname.Text;
                    _form.FatherOccupation = txtfOccupation.Text;
                    _form.MotherOccupation = txtmOccupation.Text;
                    _form.AnnualIncome = ddlParentIncome.SelectedItem.Value;

                    _form.AddressForCommunication = (txtDoorNo.Text + "," + txtaddress1.Text + "," + txtaddress2.Text);
                    _form.Village = txtVillage.Text;
                    _form.District = txtDistrict.Text;
                    _form.City = txtCity.Text;
                    _form.State = ddlState.SelectedItem.Value;
                    _form.Pincode = txtpincode.Text;

                    _form.PermanentAddress = (txtDoorNo1.Text + "," + txtaddress11.Text + "," + txtaddress21.Text);
                    _form.Village1 = txtVillage1.Text;
                    _form.District1 = txtDistrict1.Text;
                    _form.City1 = txtCity1.Text;
                    _form.State1 = ddlState1.SelectedItem.Value;
                    _form.Pincode1 = txtpincode1.Text;
                    _form.ParentMobileNo = txtFatherMobileno.Text;
                    _form.ParentTelephoneNo = txtParentMobileno.Text;
                    string nativecert = string.Empty;
                    if (nativityCertUpload.HasFile)
                    {
                        nativecert = !string.IsNullOrEmpty(nativityCertUpload.FileName) ? nativityCertUpload.FileName : string.Empty;
                        SaveDocsFile(txtApplNo.Text, nativityCertUpload, "NativityCertPath");
                        nativecert = txtApplNo.Text + RemoveSpaceFileName(nativecert);
                    }
                    _form.NativCertificate = nativecert;
                    _form.SslcSchoolName = txtSSLCSchoolName.Text;
                    _form.SslcBoardOFExamination = ddlSSLCBoardCode.SelectedItem.Value;
                    _form.SslcMediumOfInstruction = ddlSSLCmedium.SelectedItem.Value;
                    _form.SslcNoOFAttempt = txtSSLCAttempt.Text;
                    _form.SslcRegistrationNo = txtRegsNo.Text;
                    _form.SslcYearOfPassing = ddlmonthSslc.SelectedItem.Value + " " + ddlyrSslc.SelectedItem.Value;
                    _form.SslcPercentage = txtSSLCPer.Text;
                    _form.SslcTotalMarks = txtTotalMarks.Text;

                    string tenthcert = string.Empty;
                    if (tenmarkUpload.HasFile)
                    {
                        tenthcert = !string.IsNullOrEmpty(tenmarkUpload.FileName) ? tenmarkUpload.FileName : string.Empty;
                        SaveDocsFile(txtApplNo.Text, tenmarkUpload, "SSLCCertPath");
                        tenthcert = txtApplNo.Text + RemoveSpaceFileName(tenthcert);
                    }
                    _form.SSLCCertificate = tenthcert;

                    string eleventhcert = string.Empty;
                    if (elevenmarkUpload.HasFile)
                    {
                        eleventhcert = !string.IsNullOrEmpty(elevenmarkUpload.FileName) ? elevenmarkUpload.FileName : string.Empty;
                        SaveDocsFile(txtApplNo.Text, elevenmarkUpload, "EleventhCertPath");
                        eleventhcert = txtApplNo.Text + RemoveSpaceFileName(eleventhcert);
                    }
                    _form.EleventhCertificate = eleventhcert;
                    _form.HscSchoolName = txtHSCSchoolName.Text;
                    _form.HscMediumOfInstruction = ddlHscMedium.SelectedItem.Value;
                    _form.HscBoardOFExamination = ddlHSCCBoardCode.SelectedItem.Value;
                    _form.HscBoardOthers = txtothersHSCboard.Text;
                    _form.HscNoOfAttempt = txtHSCAttempts.Text;
                    _form.HscRegistrationNo = txtregistration.Text;
                    _form.HscYearOfPassing = ddlmonthHsc.SelectedItem.Value + " " + ddlyrHsc.SelectedItem.Value;
                    _form.Eligibility = "";
                    _form.CutOffMarks = "";
                    _form.HscTotalMarks = txtTotalMark.Text;
                    _form.HscPercentage = txtHSCPer.Text;
                    _form.StudiedState = ddlstudiedstate.SelectedItem.Value;

                    string HSCcert = string.Empty;
                    if (HSCUpload.HasFile)
                    {
                        HSCcert = !string.IsNullOrEmpty(HSCUpload.FileName) ? HSCUpload.FileName : string.Empty;
                        SaveDocsFile(txtApplNo.Text, HSCUpload, "HSCCertPath");
                        HSCcert = txtApplNo.Text + RemoveSpaceFileName(HSCcert);
                    }
                    _form.HSCCertificate = HSCcert;

                    _form.CollageName = txtcollege.Text;
                    _form.Degree = txtdegree.Text;
                    _form.University = txtuniversity.Text;
                    _form.DegreeMedium = ddldegreemedium.SelectedItem.Value;
                    _form.RegistrationNo = txtdegreeRegno.Text;
                    _form.YearOfPassing = ddlDegreemonth.Text + " " + ddlDegreeYr.Text;
                    _form.Percentage = txtaggregatemark.Text;
                    _form.DegreeQualified = ddlqualified.SelectedItem.Value;
                    _form.DegreeSerialNo = txtserialNo.Text;
                    _form.DegreeScore = txtqualifiedscore.Text;

                    string Degreecert = string.Empty;
                    if (scoreUpload.HasFile)
                    {
                        Degreecert = !string.IsNullOrEmpty(scoreUpload.FileName) ? scoreUpload.FileName : string.Empty;
                        SaveDocsFile(txtApplNo.Text, scoreUpload, "DegreeCertPath");
                        Degreecert = txtApplNo.Text + RemoveSpaceFileName(Degreecert);
                    }
                    _form.DegreeCertificate = Degreecert;

                    _form.HostelRequired = rbHostel.SelectedItem.Text;
                    _form.AchivementInSports = rbInternational.SelectedItem.Text;

                    string stLevel = string.Empty;
                    if (rbLevel.SelectedIndex != -1) stLevel = rbLevel.SelectedItem.Value;
                    _form.Level = stLevel;

                    _form.Game = ddlGame.SelectedItem.Value;
                    _form.Medal = ddlmedal.SelectedItem.Value;

                    _form.ModeOfPayment = rbPaymode.SelectedItem.Text;
                    _form.Fees = txtfees.Text;

                    string stPhoto = string.Empty;
                    if (PhotoUpload.HasFile)
                    {
                        stPhoto = !string.IsNullOrEmpty(PhotoUpload.FileName) ? PhotoUpload.FileName : string.Empty;
                        SaveDocsFile(txtApplNo.Text, PhotoUpload, "PhotoPath");
                        stPhoto = txtApplNo.Text + RemoveSpaceFileName(stPhoto);
                    }
                    _form.Photo = stPhoto;
                    _form.PostedDate = Utility.IndianTime;

                    List<HSCMarks> _Marks = new List<HSCMarks>();
                    HSCMarks _Mark = new HSCMarks();


                    if (!string.IsNullOrEmpty(txtScore1.Text))
                    {
                        if (!string.IsNullOrEmpty(txtSubject.Text))
                            _Mark.ApplicationNo = _form.ApplicationNo;
                        _Mark.SubjectName = txtSubject.Text;
                        _Mark.SubjectMark = Convert.ToInt32(txtScore1.Text);
                        _Mark.Board = ddlHSCCBoardCode.SelectedItem.Value;
                        _Mark.RegistrationNo = txtregistration.Text;
                        _Marks.Add(_Mark);
                    }

                    if (!string.IsNullOrEmpty(txtScore2.Text))
                    {

                        _Mark = new HSCMarks();
                        _Mark.ApplicationNo = _form.ApplicationNo;
                        _Mark.SubjectName = txtSubject2.Text;
                        _Mark.SubjectMark = Convert.ToInt32(txtScore2.Text);
                        _Mark.Board = ddlHSCCBoardCode.SelectedItem.Value;
                        _Mark.RegistrationNo = txtRegistrationNo2.Text;
                        _Marks.Add(_Mark);
                    }

                    if (!string.IsNullOrEmpty(txtScore3.Text))
                    {
                        _Mark = new HSCMarks();
                        _Mark.ApplicationNo = _form.ApplicationNo;
                        _Mark.SubjectName = txtSubject3.Text;
                        _Mark.SubjectMark = Convert.ToInt32(txtScore3.Text);
                        _Mark.Board = ddlHSCCBoardCode.SelectedItem.Value;
                        _Mark.RegistrationNo = txtRegistrationNo3.Text;
                        _Marks.Add(_Mark);

                    }

                    if (!string.IsNullOrEmpty(txtScore4.Text))
                    {
                        _Mark = new HSCMarks();
                        _Mark.ApplicationNo = _form.ApplicationNo;
                        _Mark.SubjectName = txtSubject4.Text;
                        _Mark.SubjectMark = Convert.ToInt32(txtScore4.Text);
                        _Mark.Board = ddlHSCCBoardCode.SelectedItem.Value;
                        _Mark.RegistrationNo = txtRegistrationNo4.Text;
                        _Marks.Add(_Mark);

                    }

                    if (!string.IsNullOrEmpty(txtScore5.Text))
                    {
                        _Mark = new HSCMarks();
                        _Mark.ApplicationNo = _form.ApplicationNo;
                        _Mark.SubjectName = ddlsubject5.SelectedItem.Value;
                        _Mark.SubjectMark = Convert.ToInt32(txtScore5.Text);
                        _Mark.Board = ddlHSCCBoardCode.SelectedItem.Value;
                        _Mark.RegistrationNo = txtRegistrationNo5.Text;
                        _Marks.Add(_Mark);
                    }

                    if (!string.IsNullOrEmpty(txtScore6.Text))
                    {
                        _Mark = new HSCMarks();
                        _Mark.ApplicationNo = _form.ApplicationNo;
                        _Mark.SubjectName = ddlsubject6.SelectedItem.Value;
                        _Mark.SubjectMark = Convert.ToInt32(txtScore6.Text);
                        _Mark.Board = ddlHSCCBoardCode.SelectedItem.Value;
                        _Mark.RegistrationNo = txtRegistrationNo6.Text;
                        _Marks.Add(_Mark);
                    }

                    _form.HscMarks = _Marks;

                    string stAmt = string.Empty;
                    string stMobileNo = string.Empty;
                    string stEmailAddress = string.Empty;
                    string stFees = string.Empty;

                    stFees = txtfees.Text;
                    int ret = 0;
                    ret = _form.AddRegistrationDetails();
                    if (ret > 0)
                    {
                        //string emailbody = this.PopulateEmailBody();
                        stAmt = stFees;
                        stMobileNo = txtMobileNo.Text.Trim();
                        stEmailAddress = txtEmailAddress.Text.Trim();
                        stFees = Math.Round(Convert.ToDouble(stFees), 0).ToString();

                        if (string.Equals(rbPaymode.SelectedItem.Text.Trim(), "Online"))
                        {
                            PayOnline(txtApplNo.Text, "Online", stFees.Trim(), stEmailAddress);
                        }
                        else
                        {
                            try
                            {
                                //SendMails(txtEmailAddress.Text, txtApplNo.Text, emailbody);
                                if (!string.IsNullOrEmpty(txtMobileNo.Text))
                                {
                                    //SendWhatsAppMessage(stMobileNo, txtApplNo.Text, txtApplicantName.Text.Trim());
                                    //SendNewSMS(stMobileNo, txtApplNo.Text, txtApplicantName.Text.Trim());
                                }
                                Response.Redirect("thankcash.aspx", false);
                            }
                            catch (Exception ex)
                            {

                            }
                        }
                    }
                    else
                    {
                        Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Something Went Wrong');</script>");
                    }
                }
            }
            else
            {
                Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Enter Verification Code Correctly');</script>");
            }
        }
        catch (Exception ex)
        {
            //_form.InsertError("ApplicationForm - Submit", ex.StackTrace, Utility.IndianTime, txtApplNo.Text);
            //log.Error(ex.Message + ", On submitting form");
            string body_content = "Application Form - Submit Error for Application No:" + txtApplNo.Text + "<br> Message is " + ex.Message + "<br> StackTrace is " + ex.StackTrace;
            SendErrorMails(body_content);
        }
    }
    public async void PayOnline(string ApplnNo, string paymode, string fees, string email)
    {
        var handler = GetProxySetting("");

        HttpClient client = new HttpClient(handler);

        System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12;
        TimeZoneInfo southPole = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        // an UTC DateTime    
        var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, southPole);
        // DateTime with offset
        DateTimeOffset dateAndOffset = new DateTimeOffset(now, southPole.GetUtcOffset(now));
        var orderdate = dateAndOffset.ToString("yyyy-MM-ddTHH:mm:sszzz");

        var payload = new
        {
            mercid = System.Configuration.ConfigurationManager.AppSettings["BillDeskMerchantID"],
            orderid = "ORD" + now.ToString("yyyyMMddHHmmss"),
            amount = fees,
            order_date = orderdate,
            currency = "356",
            ru = "https://periyarpharma.in/thankyou.aspx?id=" + ApplnNo,

            additional_info = new
            {
                additional_info1 = "Details1",
                additional_info2 = "Details2",
                additional_info3 = "Details3",
                additional_info4 = "NA",
                additional_info5 = "NA",
                additional_info6 = "NA",
                additional_info7 = "NA"
            },
            itemcode = "DIRECT",
            device = new
            {
                init_channel = "internet",
                ip = "148.72.90.64",
                user_agent = "Mozilla/5.0",
                accept_header = "text/html"

            }
        };

        var headers = new Dictionary<string, object>()
        {
            { "clientid", System.Configuration.ConfigurationManager.AppSettings["BillDeskClientID"]
            }
        };

        var secretKey = System.Configuration.ConfigurationManager.AppSettings["BillDeskSecretKey"];

        Jwk key = new Jwk(Encoding.UTF8.GetBytes(secretKey));
        var token = Jose.JWT.Encode(payload, key, JwsAlgorithm.HS256, headers);
        Response.Write("JTW: " + token);

        client.DefaultRequestHeaders.Add("Accept", "application/jose");

        HttpContent _Body = new StringContent(token);
        _Body.Headers.ContentType = new MediaTypeHeaderValue("application/jose");

        var traceid = DateTime.Now.ToString("yyyyMMddHHmmssfff");
        var bdTimestamp = DateTime.Now.ToString("yyyyMMddHHmmss");
        Response.Write("<br>BD-Traceid: " + traceid);
        Response.Write("<br>BD-Timestamp: " + bdTimestamp);
        _Body.Headers.Add("BD-Traceid", traceid);
        _Body.Headers.Add("BD-Timestamp", bdTimestamp);

        var url = "https://api.billdesk.com/payments/ve1_2/orders/create";


        var response = await client.PostAsync(url, _Body);

        if (response.IsSuccessStatusCode)
        {
            string result = response.Content.ReadAsStringAsync().Result;
            var pgresponse = Jose.JWT.Decode(result, key, JwsAlgorithm.HS256);

            dynamic jsonObject = JsonConvert.DeserializeObject(pgresponse);
            var result1 = jsonObject;
            var bdorderid = result1.bdorderid;
            var authorization = jsonObject["links"][1]["headers"].authorization;

            Session["bdorderid"] = bdorderid;
            Session["authorization"] = authorization;
            //Response.Write("<br>bdorderid: " + Session["bdorderid"].ToString());
            //Response.Write("<br>authorization: " + Session["authorization"].ToString());
            Session["PayApplnNo"] = ApplnNo;
            Response.Redirect("Payment.aspx");
        }
    }
    private string PopulateEmailBody()
    {
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Applnform-mail.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", txtApplicantName.Text.Trim());
        body = body.Replace("{UserName}", txtApplNo.Text.Trim());
        body = body.Replace("{Password}", txtMobileNo.Text.Trim());
        body = body.Replace("{Click Here}", "Click here to Download your Application Form Details http://periyarpharma.in/registration-login.aspx");
        return body;
    }

    public void SendMails(string ToMail, string SerailNo, string body)
    {
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage("Periyar Pharma Application<info@quick-query.info>", ToMail))
            {

                mm.Subject = "Periyar Pharma - Admission 2023";
                mm.Body = body;
                MailAddress Bcopy = new MailAddress("veni@duffldigital.com");
                mm.Bcc.Add(Bcopy);
                mm.IsBodyHtml = true;
                SmtpClient smtp = new SmtpClient();
                smtp.Host = " relay-hosting.secureserver.net";
                NetworkCredential NetworkCred = new NetworkCredential("info@quick-query.info", "info2023##");
                smtp.Credentials = NetworkCred;
                smtp.Port = 25;
                smtp.UseDefaultCredentials = true;
                smtp.EnableSsl = false;
                smtp.Send(mm);

            }
        }
        catch (Exception ex)
        {
            //_Form.InsertError("Application Form 2023 - Mail", ex.Message, Utility.IndianTime, SerailNo);
        }
    }

    //#region SendWhatsApp 
    //public void SendWhatsAppMessage(string stMobileNo, string SerialNo, string stName)
    //{
    //    string stuserWhatsAppno = string.Empty;
    //    stuserWhatsAppno = "91" + stMobileNo;

    //    using (var client = new HttpClient())
    //    {
    //        var request = new HttpRequestMessage
    //        {
    //            Method = System.Net.Http.HttpMethod.Post,
    //            RequestUri = new Uri("https://live-server-9444.wati.io/api/v1/sendTemplateMessage?whatsappNumber=" + stuserWhatsAppno + ""),
    //            Headers =
    //                {
    //                    { "Authorization", "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJqdGkiOiJmZjRhODE0ZS0xYTVhLTQzMzEtYWMwMC1kOTIzYWJiNDBmNjkiLCJ1bmlxdWVfbmFtZSI6InZlbmlAZHVmZmxkaWdpdGFsLmNvbSIsIm5hbWVpZCI6InZlbmlAZHVmZmxkaWdpdGFsLmNvbSIsImVtYWlsIjoidmVuaUBkdWZmbGRpZ2l0YWwuY29tIiwiYXV0aF90aW1lIjoiMDYvMDIvMjAyMiAxODo1Nzo1NSIsImRiX25hbWUiOiI5NDQ0IiwiaHR0cDovL3NjaGVtYXMubWljcm9zb2Z0LmNvbS93cy8yMDA4LzA2L2lkZW50aXR5L2NsYWltcy9yb2xlIjoiQURNSU5JU1RSQVRPUiIsImV4cCI6MjUzNDAyMzAwODAwLCJpc3MiOiJDbGFyZV9BSSIsImF1ZCI6IkNsYXJlX0FJIn0.Mydjw2voP8S2UkwVTEpIFZPLDQUbOFA_KD_i3aKDLkU" },
    //                },
    //            Content = new StringContent("{\"parameters\":[{\"name\":\"username\",\"value\":\"" + stName.Trim() + "\"},{\"name\":\"applicationnumber\",\"value\":\"" + SerialNo.Trim() + "\"}],\"template_name\":\"applicationsubmission\",\"broadcast_name\":\"applicationsubmission\"}")
    //            {
    //                Headers =
    //                    {
    //                        ContentType = new MediaTypeHeaderValue("application/json-patch+json")
    //                    }
    //            }
    //        };


    //        var response = client.SendAsync(request).Result;

    //        if (response.IsSuccessStatusCode)
    //        {
    //            var responseContent = response.Content;

    //            // by calling .Result you are synchronously reading the result
    //            string responseString = responseContent.ReadAsStringAsync().Result;

    //            //Response.Write(responseString);
    //        }
    //    }

    //}
    //#endregion

    public void SendErrorMails(string body)
    {
        string mailid = "selvi@duffldigital.com";
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage("Periyar Pharma Application<info@quick-query.info>", mailid))
            {

                mm.Subject = "Periyarpharma-Admission";
                mm.Body = body;
                //MailAddress Bcopy = new MailAddress("veni@duffldigital.com");
                //mm.Bcc.Add(Bcopy);
                mm.IsBodyHtml = true;
                SmtpClient smtp = new SmtpClient();
                smtp.Host = " relay-hosting.secureserver.net";
                NetworkCredential NetworkCred = new NetworkCredential("info@quick-query.info", "info2023##");
                smtp.Credentials = NetworkCred;
                smtp.Port = 25;
                smtp.UseDefaultCredentials = true;
                smtp.EnableSsl = false;
                smtp.Send(mm);

            }
        }
        catch (Exception ex)
        {
            //_Form.InsertError("ApplicationForm - Mail", ex.Message, Utility.IndianTime, "SendErrormail");
        }
    }

    public static HttpClientHandler GetProxySetting(string proxyUrl)
    {
        if (proxyUrl != "")
        {
            WebProxy proxy = new WebProxy
            {
                Address = new Uri(proxyUrl)
            };

            HttpClientHandler handler = new HttpClientHandler()
            {
                Proxy = proxy
            };

            return handler;
        }
        else
        {

            HttpClientHandler handler = new HttpClientHandler();

            return handler;
        }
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
