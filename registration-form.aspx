<%@ Page Language="C#" AutoEventWireup="true" CodeFile="registration-formv2.aspx.cs" Inherits="registration_formvtwo" %>

<%@ Register Src="includes-new/header.ascx" TagPrefix="uc" TagName="header" %>
<%@ Register Src="includes-new/footer.ascx" TagPrefix="uc2" TagName="footer" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Registration Form - Periyar Pharma</title>
    <link href="images/fav.png" rel="shortcut icon" />
    <meta name="viewport" content="width=device-width, user-scalable=no" />


    <meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="http://www.periyarpharma.in/">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
    <meta property="og:image" content="https://duffldemo.in/periyarpharma/assets-new/img/Meta-img.jpg">

    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="http://www.periyarpharma.in/">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">


    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link href="assets-new/css/style.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="assets-new/css/header.css">



    <link rel="stylesheet" href="css/registration.css" type="text/css" />
    <link rel="stylesheet" href="css/common.css" type="text/css" />


    <link rel="stylesheet" href="assets/new/css/jquery-ui.css" />



    <!-- Google tag (gtag.js) -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
    <script> 
        window.dataLayer = window.dataLayer || []; function gtag() { dataLayer.push(arguments); } gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY');
    </script>

    <style>
        [type="radio"]:checked + label::after, [type="radio"]:not(:checked) + label::after {
            content: '';
            width: 10px;
            height: 10px;
        }

        .form-control {
            width: 100%;
        }

        .form-grp {
            align-items: center;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="script1" runat="server"></asp:ScriptManager>

        <uc:header id="header" runat="server" />
        <section class="banner-section" data-aos="fade-in" data-aos-duration="1500">
            <div class="banner-section-inner">
                <img src="assets-new/img/Application-Formbanner.jpg" class="img-fluid">
                <div class="overlay"></div>
                <div class="banner-container">
                    <div class="banner-content" data-aos="slide-up" data-aos-duration="2000">
                        <h1 class="mb-0 text-white">Application Form Details</h1>

                    </div>
                </div>
            </div>
        </section>

        <div class="overall-bg">

            <!--=========== INSTRUCTION ============-->
            <div class="instruction-bg">
                <ul>
                    <li>
                        <img src="images/registration/bullet-icon.png">
                        <span>Already Registered and want to redownload your filled-in application form? <a href="http://periyarpharma.in/registration-login.aspx">Click Here</a></span>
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
                <asp:HiddenField ID="hdnflag" runat="server" Value="1" />
                <div class="errorMessage" style="color: red; text-align: center;">
                    <asp:Label ID="lblErrMsg" runat="server"></asp:Label>
                </div>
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
                            <asp:TextBox ID="txtMobileNo" CssClass="form-control" runat="server" MaxLength="10"></asp:TextBox>
                            <span class="error">
                                <asp:RequiredFieldValidator ID="rvCaste" runat="server" ControlToValidate="txtMobileNo" ValidationGroup="val"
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
                            <span class="error">
                                <asp:RequiredFieldValidator ID="rvEmailid" runat="server" ControlToValidate="txtEmailId" ValidationGroup="val"
                                    ErrorMessage="Please Enter Your Email Id"
                                    Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="regEmailId" runat="server" ControlToValidate="txtEmailId" ValidationGroup="val"
                                    ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$" ErrorMessage="Enter Your Vaild Email Id" Display="Dynamic"></asp:RegularExpressionValidator>
                            </span>
                        </div>
                    </div>

                    <div class="form-grp">
                        <div class="label-wid">
                            <label>
                                Where did you see the admission<br class="d-xl-block d-none">
                                advertisement?<span class="req">*</span>
                            </label>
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
                                    ValidationGroup="val" SetFocusOnError="true"></asp:RequiredFieldValidator>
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
                                    <span class="error">
                                        <asp:RequiredFieldValidator ID="rvCourse" runat="server" ValidationGroup="val" ControlToValidate="rbCourseType" ErrorMessage="Select Course Type" Display="Dynamic"></asp:RequiredFieldValidator>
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
                                <asp:RadioButtonList ID="rbCoursemode" CssClass="rbCoursemode" ClientIDMode="Static" runat="server" AutoPostBack="true"
                                    RepeatDirection="Horizontal" RepeatLayout="Flow" OnSelectedIndexChanged="rbCoursemode_SelectedIndexChanged">
                                    <asp:ListItem Value="Regular" Text="Regular"></asp:ListItem>
                                    <asp:ListItem Value="Lateral" Text="Lateral"></asp:ListItem>
                                </asp:RadioButtonList>

                            </div>
                            <span class="error">
                                <asp:RequiredFieldValidator ID="revcourseType" runat="server" ValidationGroup="val" ControlToValidate="rbCoursemode" ErrorMessage="Select Course Mode" Display="Dynamic"></asp:RequiredFieldValidator>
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
                                    <span class="error">
                                        <asp:RequiredFieldValidator ID="rvApplicationfor" ClientIDMode="Static" runat="server" InitialValue="" ControlToValidate="ddlApplicationFor" ValidationGroup="val"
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

                                    <span class="error">
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ClientIDMode="Static"  runat="server" InitialValue="" ControlToValidate="ddlChoice1"
                                            ErrorMessage="Select Choice of Branch" Display="Dynamic" ValidationGroup="val"></asp:RequiredFieldValidator>
                                    </span>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:AsyncPostBackTrigger ControlID="ddlApplicationFor" EventName="SelectedIndexChanged" />
                                    <asp:AsyncPostBackTrigger ControlID="rbCoursemode" EventName="SelectedIndexChanged" />
                                    <asp:AsyncPostBackTrigger ControlID="rbCourseType" EventName="SelectedIndexChanged" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </div>
                    </div>

                    <div id="div_subj" runat="server" clientidmode="static">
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

                                        <span class="error">
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ClientIDMode="Static"  runat="server" InitialValue="" ControlToValidate="ddlsubject" ValidationGroup="val"
                                                ErrorMessage="Select Subject taken" Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator>
                                        </span>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>

                    <div class="text-right">
                        <asp:Button ID="btnsubmit" runat="server" CssClass="submit-btn" Text="Submit" OnClick="btnsubmit_Click" ValidationGroup="val" ClientIDMode="Static"
                            OnClientClick=" if (validatePage() ) { this.value='Please wait..';this.style.display='none';getElementById('bWait').style.display = ''; return true; } else { return false; } " />
                        <input type="button" class="submit-btn" id="bWait" value="Please wait.." disabled="disabled" style="display: none" />

                    </div>


                </div>
            </div>
            <!--=========== END: FORM SECTION ============-->

        </div>



         <uc2:footer runat="server" id="footer" />


        <script src="js/jquery.min.js"></script>
        <script src="js/lean-slider.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="assets-new/js/bootstrap-bundle.min.js"></script>
        <script src="js/js.js" type="text/javascript"></script>
        <script src="assets-new/js/script.js"></script>
        <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
        <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

        <script>
            $(function () {
                var today = new Date();
                var maxDate = new Date(); // Today - 17 years
                maxDate.setFullYear(today.getFullYear() - 17);

                var minDate = new Date(); // Today - 35 years
                minDate.setFullYear(today.getFullYear() - 35);

                $("#txtDateofBirth").datepicker({
                    changeMonth: true,
                    changeYear: true,
                    dateFormat: 'dd/mm/yy',
                    yearRange: minDate.getFullYear() + ':' + maxDate.getFullYear(),
                    //minDate: minDate,
                    //maxDate: maxDate,
                    //defaultDate: maxDate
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

                var flag = window.Page_ClientValidate('val');
                if (document.getElementById("<%=hdnflag.ClientID %>").value == "1") {
                    ValidatorEnable(document.getElementById("<%=RequiredFieldValidator2.ClientID %>"), true);
                }
                else {
                    ValidatorEnable(document.getElementById("<%=RequiredFieldValidator2.ClientID %>"), false);

                }
                var selected = document.querySelector('input[name="<%= rbCoursemode.UniqueID %>"]:checked');

                if (selected) {
                    // alert(selected.value); 

                    if (selected.value === "Lateral") {
                        ValidatorEnable(document.getElementById("<%= rvApplicationfor.ClientID %>"), false);
                        ValidatorEnable(document.getElementById("<%= RequiredFieldValidator2.ClientID %>"), false);
                        ValidatorEnable(document.getElementById("<%= RequiredFieldValidator1.ClientID %>"), false);
                    } else {
                        ValidatorEnable(document.getElementById("<%= rvApplicationfor.ClientID %>"), true);
                        ValidatorEnable(document.getElementById("<%= RequiredFieldValidator2.ClientID %>"), true);
                        ValidatorEnable(document.getElementById("<%= RequiredFieldValidator1.ClientID %>"), true);
                    }
                }



                // alert(flag);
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
                for (var x = 0; x < radioButtons.length; x++) {
                    if (radioButtons[x].checked && (radioButtons[x].value == "PG" || radioButtons[x].value == "Ph.D")) {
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
