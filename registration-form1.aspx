<%@ Page Language="C#" AutoEventWireup="true" CodeFile="registration-form1.aspx.cs" Inherits="registration_form" %>
<%@ Register Src="~/includes/Footer.ascx" TagPrefix="uc1" TagName="Footer" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Periyarpharma</title>
<link href="images/fav.png" rel="shortcut icon" />
<meta name="viewport" content="width=device-width, user-scalable=no" />
<link href="css/style.css" rel="stylesheet" />
<link href="css/responsive.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css?family=Montserrat:400,700" rel="stylesheet">
<link href="https://fonts.googleapis.com/css?family=Oswald:400,700" rel="stylesheet">
<link href="css/font-awesome.css" rel="stylesheet" />

<!--lean slider start-->
<link rel="stylesheet" href="css/lean.css" type="text/css" />
<!--lean slider end-->

<link rel="stylesheet" href="css/registration.css" type="text/css" />
<link rel="stylesheet" href="css/common.css" type="text/css" />

<link href="css/slick.css" rel="stylesheet" />

<link rel="stylesheet" href="assets/new/css/jquery-ui.css" />

<link href="css/updates.css" rel="stylesheet" />

<script>
  (function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){
  (i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o),
  m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m)
  })(window,document,'script','https://www.google-analytics.com/analytics.js','ga');

  ga('create', 'UA-87758058-1', 'auto');
  ga('send', 'pageview');

</script>
<style>
  [type="radio"]:checked + label::after, [type="radio"]:not(:checked) + label::after {
  content: '';
  width: 10px;
  height: 10px;
  }
</style>
</head>

<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="script1" runat="server"></asp:ScriptManager>

<div class="header-new">
  <div class="">
    <div class="header-new-inner">
      <div class="logo-new"> <span><a href="index.aspx"><img src="images/logo1.png" /></a></span> </div>
      <div class="wid-100">
        <div class="r-menu">
        <div class="d-app">
            	<a href="application-form.aspx">Download Application Form</a>
            </div>
          <div class="top-menu">
            <div class="top-headrer"> <a href="http://periyarpharma.in/convocation2017.aspx">Register here for Convocation 2017</a> </div>
            <ul class="tt-menu">
              <li class=" ">
                <a href="https://periyarpharma.in/registration-form.aspx" class="admmissionBox"> Admission 2024 - 2025 </a>
                </li>
              <li><a href="index.aspx"><i class="fa fa-home"></i></a></li>
              <li><a href="about.aspx">About</a></li>
              <li><a href="hightlights.aspx">Highlights</a></li>
             <li><a href="http://periyarpharma.in/grievances.html">Grievance</a></li>
              <li><a href="Contact.aspx">Contact</a></li>
            </ul>
            <p class="social"> <a href="#"><img src="images/fb.png" /></a> <a href="#"><img src="images/tw.png" /></a> <a href="#"><img src="images/gp.png" /></a> </p>
          </div>
          <div class="clear"></div>
          <div class="bt-menu">
            <div class="res-menu"><a href="javascript:void(0);"><i class="fa fa-bars"></i></a></div>
            <ul class="bb-menu">
              <li><a href="javascript:void(0);" class="sub ">ACADEMIC <i class="fa fa-angle-down hvr-hang" aria-hidden="true"></i></a>
                <ul class="submenu">
                  <li><a href="DPHARM.aspx">D.PHARM</a></li>
                  <li><a href="BPHARM.aspx">B.PHARM</a></li>
                  <li><a href="MPHARM.aspx">M.PHARM</a></li>
                  <li><a href="phd.aspx" class="sm">Ph.D</a></li>
                  <li><a href="DMLT.aspx">DMLT</a></li>
                </ul>
              </li>
              <li><a href="javascript:void(0);">Departments <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                <ul class="submenu">
                  <li><a href="pharmaceutics.aspx">PHARMACEUTICS</a></li>
                  <li><a href="pharmaceuticalchemistry.aspx">PHARMACEUTICAL CHEMISTRY</a></li>
                  <li><a href="pharmacognosy.aspx">PHARMACOGNOSY</a></li>
                  <li><a href="pharmacology.aspx">PHARMACOLOGY</a></li>
                  <li><a href="pharmacypractice.aspx">PHARMACY PRACTICE</a></li>
                  <li><a href="medicallaboratorytechnology.aspx">MEDICAL LABORATORY TECHNOLOGY</a></li>
                </ul>
              </li>
              <li><a href="javascript:void(0);">FACILITIES <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                <ul class="submenu">
                  <li><a href="javascript:void(0);">STUDENT FACILITIES <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                    <ul class="dropmenu">
                      <li><a href="trainingandplacement.aspx">TRAINING & PLACEMENT CELL</a></li>
                      <li><a href="centralauditorium.aspx">CENTRAL AUDITORIUM</a></li>
                      <li><a href="counseling-services.aspx">COUNSELING SERVICES</a></li>
                      <li><a href="physicaleducation.aspx">PHYSICAL EDUCATION</a></li>
                      <li><a href="gymnastics.aspx">GYMNASIUM</a></li>
                      <li><a href="korean-karate.aspx">Taek-wondo (Korean Karate)</a></li>
                      <li><a href="hostel.aspx">PERIYAR HOSTEL</a></li>
                      <li><a href="dispensary.aspx">PERIYAR MANIAMMAI Dispensary</a></li>
                    </ul>
                  </li>
                  <li><a href="javascript:void(0);">CENTRAL FACILITIES <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                    <ul class="dropmenu">
                      <li><a href="Analyticallaboratory.aspx">ANALYTICAL LABORATORY</a></li>
                      <li><a href="centralinstrumentationlaboratory.aspx">CENTRAL INSTRUMENTATION LABORATORY</a></li>
                      <li><a href="computercentre.aspx">PERIYAR COMPUTER CENTRE</a></li>
                      <li><a href="kalaignar-karunanidhi-library.aspx" class="sm">KALAIGNAR Dr. M. KARUNANIDHI LIBRARY</a></li>
                      <li><a href="druginformationcenter.aspx">PERIYAR DRUG INFORMATION CENTRE</a></li>
                      <li><a href="centralfacilities.aspx">EMD CENTRE</a></li>
                      <li><a href="herbalfarm.aspx">HERBAL FARM</a></li>
                      <li><a href="Animalhouse.aspx">ANIMAL HOUSE</a></li>
                    </ul>
                  </li>
                </ul>
              </li>
              <li><a href="javascript:void(0);">RESEARCH & Development <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                <ul class="submenu">
                  <li><a href="mou.aspx" class="sm">MoU</a></li>
                  <li><a href="ppcs.aspx">PPCS</a></li>
                  <li><a href="RD-cell.aspx">R & D Cell</a></li>
                  <li><a href="newsletter.aspx">CAMPUS NEWSLETTERS</a></li>
                </ul>
              </li>
              <li><a href="student-resources.aspx">STUDENTS RESOURCES </a></li>
              <li><a href="javascript:void(0);">ALUMNI <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                <ul class="submenu">
                  <li><a href="enrollment-form.aspx">Enrollment</a></li>
                  <li><a href="share-recruitment.aspx">Share Recruitment</a></li>
                  <li><a href="AlumniMeet.aspx">Alumni Meet</a></li>
                  <li><a href="testimonials.aspx">Testimonals</a></li>
                  <li><a href="ProudAlumni.aspx">Proud Alumni</a></li>
                  <li><a href="recruitment.aspx">Job Opportunities</a></li>
                </ul>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<!--=========== BANNER ============-->
<div class="regi-banner">
  <img src="images/registration/banner.png">
  <div class="vert-cnt">
    <h4>APPLICATION FORM DETAILS</h4>
  </div>
</div>
<!--=========== END: BANNER ============-->

<div class="overall-bg">

  <!--=========== INSTRUCTION ============-->
  <div class="instruction-bg">
    <ul>
      <li>
        <img src="images/registration/bullet-icon.png">
        <span>Already Registered and want to redownload your filled -in application form? <a href="http://periyarpharma.in/registration-login.aspx">Click Here</a></span>
      </li>
      <li>
        <img src="images/registration/bullet-icon.png">
        <span>For any doubts and Clarifications in filling online Application Kindly Contact <a href="tel:+919750175784">+91 9750175784</a> or email to <a href="mailto:periyarcps@gmail.com">periyarcps@gmail.com </a></span>
      </li>
    </ul>
  </div>
  <!--=========== END: INSTRUCTION ============-->

  <!--=========== FORM SECTION ============-->
  <div class="form-bg">
    <div class="title-section">
      <h4>Registration Form</h4>
      <span>In this all the details are mandatory </span>
    </div>
      <asp:HiddenField ID="hdnflag" runat="server" Value="1"  />
       <div class="errorMessage" style="color: red;
text-align: center;"><asp:Label ID="lblErrMsg" runat="server"></asp:Label></div>
    <div class="hrz-line"></div>
    <div class="form-section">
      <div class="form-grp">
        <div class="label-wid">
          <label>Name of the Applicant<span class="req">*</span> </label>
        </div>
        <div class="inputField">
          <asp:TextBox ID="txtName" CssClass="form-control" runat="server"></asp:TextBox>
           <span class="error">
               <asp:RequiredFieldValidator ID="reqvd" SetFocusOnError="true" ValidationGroup="val" runat="server" ControlToValidate="txtName" ErrorMessage="Please Enter Your Name" ForeColor="Red" Display="Dynamic" Font-Size="Small"></asp:RequiredFieldValidator>
               <asp:RegularExpressionValidator ID="regv" runat="server" ValidationGroup="val" ControlToValidate="txtName" ValidationExpression="^[a-zA-Z'.\s]{3,54}" ErrorMessage="Enter Your Valid Name" ForeColor="Red" Display="Dynamic" Font-Size="Small"></asp:RegularExpressionValidator>
        </span> 
        </div>
      </div>
      <div class="form-grp">
        <div class="label-wid">
          <label>Date of Birth<span class="req">*</span> </label>
        </div>
        <div class="inputField">
          <asp:TextBox ID="txtDateofBirth" runat="server" CssClass="form-control" AutoComplete="off"></asp:TextBox>
            <span class="error">
            <asp:RequiredFieldValidator ID="rvDateofbirth" runat="server" ValidationGroup="val" ControlToValidate="txtDateofBirth" ErrorMessage="Select Your Date Of Birth"
                Display="Dynamic" Font-Size="Small" ForeColor="Red"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revDate2" ErrorMessage="DateFormat should be dd/mm/yyyy" Display="Dynamic" Font-Size="Small" ForeColor="Red"
    ControlToValidate="txtDateofBirth" runat="server" ValidationGroup="val" ValidationExpression="(0[1-9]|[12][0-9]|3[01])[/](0[1-9]|1[012])[/]\d{4}" />
</span>
        </div>
      </div>
      <div class="form-grp">
        <div class="label-wid">
          <label>Mobile Number<span class="req">*</span> </label>
        </div>
        <div class="inputField">
          <asp:TextBox ID="txtMobileNo" CssClass="form-control" runat="server" maxlength="10"></asp:TextBox>
           <span class="error">    <asp:RequiredFieldValidator ID="rvCaste" runat="server" ControlToValidate="txtMobileNo" ValidationGroup="val"
                                            ErrorMessage="Please Enter Your Mobile No"
                                            Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="regmobile" runat="server" ControlToValidate="txtMobileNo" ValidationGroup="val"
                                            ValidationExpression="[0-9]{10,10}" ErrorMessage="Enter Your Vaild Mobile No" Display="Dynamic"></asp:RegularExpressionValidator>
              </span> 
        </div>
      </div>
      <div class="form-grp">
        <div class="label-wid">
          <label>Email ID<span class="req">*</span> </label>
        </div>
        <div class="inputField">
           <asp:TextBox ID="txtEmailId" CssClass="form-control" runat="server"></asp:TextBox>
           <span class="error">   <asp:RequiredFieldValidator ID="rvEmailid" runat="server" ControlToValidate="txtEmailId" ValidationGroup="val"
                ErrorMessage="Please Enter Your Email Id"
                Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="regEmailId" runat="server" ControlToValidate="txtEmailId" ValidationGroup="val"
            ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$" ErrorMessage="Enter Your Vaild Email Id" Display="Dynamic"></asp:RegularExpressionValidator>
    </span> 
        </div>
      </div>

      <div class="form-grp">
        <div class="label-wid">
          <label>Where did you see the admission advertisement?<span class="req">*</span> </label>
        </div>
     
        
      <div class="inputField">
        <asp:DropDownList ID="ddlSource" CssClass="form-select" runat="server">
          <asp:ListItem Value="">Select</asp:ListItem>
          <asp:ListItem Value="Google Search">Google Search</asp:ListItem>
          <asp:ListItem Value="WhatsApp Message">WhatsApp Message</asp:ListItem>
          <asp:ListItem Value="SMS">SMS</asp:ListItem>
          <asp:ListItem Value="Online Advertisement">Online Advertisement</asp:ListItem>
          <asp:ListItem Value="Instagram">Instagram</asp:ListItem>
          <asp:ListItem Value="Facebook">Facebook</asp:ListItem>
          <asp:ListItem Value="Newspaper">Newspaper</asp:ListItem>
          <asp:ListItem Value="Friends / Relatives">Friends / Relatives</asp:ListItem>
          <asp:ListItem Value="Magazines">Magazines</asp:ListItem>
          <asp:ListItem Value="Website">Website</asp:ListItem>
          <asp:ListItem Value="Student / Alumnae">Student / Alumnae</asp:ListItem>
          <asp:ListItem Value="Others">Others</asp:ListItem>
        </asp:DropDownList>
        <span class="error">
          <asp:RequiredFieldValidator ID="rvSchool" runat="server" ControlToValidate="ddlSource"
            ErrorMessage="Please select how you came to know us" InitialValue=""
            ValidationGroup="UserValidationGroup" SetFocusOnError="true"></asp:RequiredFieldValidator>
          </span>
  
        </div>
      </div>



    <asp:UpdatePanel ID="updatePanel" runat="server">
        <ContentTemplate>

      <div class="form-grp">
        <div class="label-wid">
          <label>Course Type<span class="req">*</span> </label>
        </div>
        <div class="inputField" style="align-self: center;">
          <div class="rowInline">
           <%-- <label class="container-lbl">UG
              <input type="radio" name="radio">
              <span class="check"></span>
            </label>
            <label class="container-lbl">Diploma
              <input type="radio" name="radio">
              <span class="check"></span>
            </label>
            <label class="container-lbl">PG
              <input type="radio" name="radio">
              <span class="check"></span>
            </label>
            <label class="container-lbl">Ph.D
              <input type="radio" name="radio">
              <span class="check"></span>
            </label>--%>
              <asp:RadioButtonList runat="server" ID="rbCourseType" AutoPostBack="true" OnSelectedIndexChanged="rbCourseType_SelectedIndexChanged" RepeatDirection="Horizontal" RepeatLayout="Flow" onclick="ShowHide()" ClientIDMode="Static">
                <asp:ListItem Value="UG" Text="UG"></asp:ListItem>
                <asp:ListItem Value="Diploma" Text="Diploma"></asp:ListItem>
                <asp:ListItem Value="PG" Text="PG"></asp:ListItem>
                  <asp:ListItem Value="Ph.D" Text="Ph.D"></asp:ListItem>
            </asp:RadioButtonList>
          </div>
           <span class="error"><asp:RequiredFieldValidator ID="rvCourse" runat="server" ValidationGroup="val" ControlToValidate="rbCourseType" ErrorMessage="Select Course Type" Display="Dynamic"></asp:RequiredFieldValidator>
</span> 
        </div>
      </div>
             </ContentTemplate>
      </asp:UpdatePanel>
      <div class="form-grp">
        <div class="label-wid">
          <label>Course Mode<span class="req">*</span> </label>
        </div>
        <div class="inputField" style="align-self: center;">
          <div class="rowInline">
           <%-- <label class="container-lbl">Regular
              <input type="radio" name="cmode">
              <span class="check"></span>
            </label>
            <label class="container-lbl">Lateral
              <input type="radio" name="cmode">
              <span class="check"></span>
            </label>--%>
              <asp:RadioButtonList ID="rbCoursemode" runat="server" AutoPostBack="true"
 RepeatDirection="Horizontal" RepeatLayout="Flow" OnSelectedIndexChanged="rbCoursemode_SelectedIndexChanged">
                    <asp:ListItem Value="Regular" Text="Regular"></asp:ListItem>
                    <asp:ListItem Value="Lateral" Text="Lateral"></asp:ListItem>

                </asp:RadioButtonList>

          </div>
          <span class="error"><asp:RequiredFieldValidator ID="revcourseType" runat="server" ValidationGroup="val" ControlToValidate="rbCoursemode" ErrorMessage="Select Course Mode" Display="Dynamic"></asp:RequiredFieldValidator>
</span> 
        </div>
      </div>
         <asp:UpdatePanel ID="updatePanel1" runat="server">
        <ContentTemplate>
      <div class="form-grp">
        <div class="label-wid">
          <label>Application For<span class="req">*</span> </label>
        </div>
        <div class="inputField">
            <asp:DropDownList ID="ddlApplicationFor" runat="server" AutoPostBack="true"
            OnSelectedIndexChanged="ddlApplicationFor_SelectedIndexChanged" CssClass="form-select">
            <asp:ListItem Value="">Select</asp:ListItem>
                                                   
        </asp:DropDownList>
 <span class="error"> <asp:RequiredFieldValidator ID="rvApplicationfor" runat="server" InitialValue="" ControlToValidate="ddlApplicationFor" ValidationGroup="val"
             ErrorMessage="Select Application For" Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator>
</span> 
        </div>
      </div>
              </ContentTemplate>
        <Triggers>
            <asp:AsyncPostBackTrigger ControlID="rbCoursemode" EventName="SelectedIndexChanged" />
            <asp:AsyncPostBackTrigger ControlID="rbCourseType" EventName="SelectedIndexChanged" />
        </Triggers>
        </asp:UpdatePanel>
         
      <div class="form-grp">
        <div class="label-wid">
          <label>Choice of Branch<span class="req">*</span> </label>
        </div>
        <div class="inputField">
            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
               <ContentTemplate>
          <asp:DropDownList ID="ddlChoice1" CssClass="form-select" runat="server">  
                <asp:ListItem Value="">Select</asp:ListItem>
            </asp:DropDownList>
                   </ContentTemplate>
                        <Triggers>
            <asp:AsyncPostBackTrigger ControlID="ddlApplicationFor" EventName="SelectedIndexChanged" />
        </Triggers>
</asp:UpdatePanel>
           <span class="error"> <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" InitialValue="" ControlToValidate="ddlChoice1"
            ErrorMessage="Select Choice of Branch" Display="Dynamic" ValidationGroup="val"></asp:RequiredFieldValidator>
</span> 
        </div>
      </div>
            
         <div  id="div_subj" runat="server" clientidmode="static">
        <div class="form-grp w-100" style="width: 100%;">
        <div class="label-wid">
          <label>Subject taken<span class="req">*</span></label>
        </div>
        <div class="inputField">
             <asp:UpdatePanel ID="updatePanel3" runat="server">
        <ContentTemplate>
            <asp:DropDownList ID="ddlsubject" runat="server" CssClass="form-select">
            <asp:ListItem Value="">Select</asp:ListItem>
        </asp:DropDownList>
              </ContentTemplate>
           </asp:UpdatePanel>
 <span class="error"> <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" InitialValue="" ControlToValidate="ddlsubject" ValidationGroup="val"
             ErrorMessage="Select Subject taken" Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator>
</span> 
        </div>
      </div></div>
          
      <div class="text-right">
    <asp:Button ID="btnsubmit" runat="server" CssClass="submit-btn" Text="Submit" onclick="btnsubmit_Click" ValidationGroup="val" ClientIDMode="Static"  
                OnClientClick=" if (validatePage() ) { this.value='Please wait..';this.style.display='none';getElementById('bWait').style.display = ''; return true; } else { return false; } "/>
      <input type="button" class="submit-btn" id="bWait" value="Please wait.." disabled="disabled" style="display:none"/>  

      </div>


    </div>
  </div>
  <!--=========== END: FORM SECTION ============-->

</div>



  <uc1:Footer runat="server" ID="Footer" />

<script src="js/jquery.min.js"></script>
<script src="js/lean-slider.js"></script>
<script src="js/slick.min.js"></script>
<script src="js/js.js" type="text/javascript"></script>

<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

<script>
  $( function() {
        $( "#txtDateofBirth" ).datepicker({
        changeMonth: true,
        changeYear: true,
        dateFormat: 'dd/mm/yy',
        yearRange: "-35:+0",
        defaultDate: '01/01/1985',
        maxDate: 0
        });
    });

    var inputField = document.getElementById("txtDateofBirth");
    inputField.addEventListener("keydown", function (event) {
        event.preventDefault();
    });
    inputField.addEventListener("contextmenu", function (event) {
        event.preventDefault();
    });

     function validatePage() {

        if (document.getElementById("<%=hdnflag.ClientID %>").value == "1")
        {
            ValidatorEnable(document.getElementById("<%=RequiredFieldValidator2.ClientID %>"), true);
        }
        else {
            ValidatorEnable(document.getElementById("<%=RequiredFieldValidator2.ClientID %>"), false);
         }

        var flag = window.Page_ClientValidate('val');

            return flag;
    } 

     function validateNumber(event) {
        var key = window.event ? event.keyCode : event.which;

        if (event.keyCode == 8 || event.keyCode == 46
            || event.keyCode == 37 || event.keyCode == 39) {
            return true;
        }
        else if (key < 48 || key > 57) {
            return false;
        }
        else return true;
    }

function validateName(e) {
    var keyCode = e.keyCode || e.which;
    var emailReg = /^[a-zA-Z\s.]+$/;
    var isValid = emailReg.test(String.fromCharCode(keyCode));
    return isValid;
}

$('[id^=txtMobileNo]').keypress(validateNumber);
$('[id^=txtName]').keypress(validateName);
$('[id^=txtCity]').keypress(validateName);

function ShowHide() {
    var radioButtons = document.getElementsByName("rbCourseType");
    var cnt = 0;
    for (var x = 0; x < radioButtons.length; x++)
    {
        if (radioButtons[x].checked && (radioButtons[x].value == "PG" || radioButtons[x].value == "Ph.D"))
        {
            cnt = 1;
            break;
        }
    }
    if (cnt == 1) {
        document.getElementById("<%=hdnflag.ClientID %>").value = "0";
        document.getElementById("<%=div_subj.ClientID %>").style.display = "none";
    }
    else {
        document.getElementById("<%=hdnflag.ClientID %>").value = "1";
         document.getElementById("<%=div_subj.ClientID %>").style.display = "flex";
    }
}


</script>
</form>
</body>
</html>