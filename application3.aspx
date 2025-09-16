<%@ Page Language="C#" AutoEventWireup="true" CodeFile="application3.aspx.cs" Inherits="applicationtest" Async="true" %>
  <%@ Register Src="~/includes/Footer.ascx" TagPrefix="uc1" TagName="Footer" %>

    <!DOCTYPE html
      PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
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

      <link rel="stylesheet" href="css/bootstrap.min.css" />
      <link rel="stylesheet" href="css/common.css" type="text/css" />
      <link rel="stylesheet" href="css/application-tab.css" type="text/css" />

      <link href="css/slick.css" rel="stylesheet" />

      <link href="css/updates.css" rel="stylesheet" />
      <!-- Plugins css -->
      <link href="assets/new/libs/dropzone/min/dropzone.min.css" rel="stylesheet" type="text/css" />


      <link href="assets/new/css/multiselect-checkbox.css" rel="stylesheet">
      <link rel="stylesheet" href="assets/new/css/jquery-ui.css" />

      <script>
        (function (i, s, o, g, r, a, m) {
          i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
            (i[r].q = i[r].q || []).push(arguments)
          }, i[r].l = 1 * new Date(); a = s.createElement(o),
            m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', 'https://www.google-analytics.com/analytics.js', 'ga');

        ga('create', 'UA-87758058-1', 'auto');
        ga('send', 'pageview');

      </script>
    </head>

    <body>
      <form id="Form1" runat="server">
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
                    <div class="top-headrer"> <a href="http://periyarpharma.in/convocation2017.aspx">Register here for
                        Convocation 2017</a> </div>
                    <ul class="tt-menu">
                      <!-- <li class=" ">
                <a href="https://periyarpharma.in/registration-form.aspx" class="admmissionBox"> Admission 2024 - 2025 </a>
                </li> -->
                      <li><a href="index.aspx"><i class="fa fa-home"></i></a></li>
                      <li><a href="about.aspx">About</a></li>
                      <li><a href="hightlights.aspx">Highlights</a></li>
                      <li><a href="http://periyarpharma.in/grievances.html">Grievance</a></li>
                      <li><a href="Contact.aspx">Contact</a></li>
                    </ul>
                    <p class="social"> <a href="#"><img src="images/fb.png" /></a> <a href="#"><img
                          src="images/tw.png" /></a> <a href="#"><img src="images/gp.png" /></a> </p>
                  </div>
                  <div class="clear"></div>
                  <div class="bt-menu">
                    <div class="res-menu"><a href="javascript:void(0);"><i class="fa fa-bars"></i></a></div>
                    <ul class="bb-menu">
                      <li><a href="javascript:void(0);" class="sub ">ACADEMIC <i class="fa fa-angle-down hvr-hang"
                            aria-hidden="true"></i></a>
                        <ul class="submenu">
                          <li><a href="DPHARM.aspx">D.PHARM</a></li>
                          <li><a href="BPHARM.aspx">B.PHARM</a></li>
                          <li><a href="MPHARM.aspx">M.PHARM</a></li>
                          <li><a href="phd.aspx" class="sm">Ph.D</a></li>
                          <li><a href="DMLT.aspx">DMLT</a></li>
                        </ul>
                      </li>
                      <li><a href="javascript:void(0);">Departments <i class="fa fa-angle-down"
                            aria-hidden="true"></i></a>
                        <ul class="submenu">
                          <li><a href="pharmaceutics.aspx">PHARMACEUTICS</a></li>
                          <li><a href="pharmaceuticalchemistry.aspx">PHARMACEUTICAL CHEMISTRY</a></li>
                          <li><a href="pharmacognosy.aspx">PHARMACOGNOSY</a></li>
                          <li><a href="pharmacology.aspx">PHARMACOLOGY</a></li>
                          <li><a href="pharmacypractice.aspx">PHARMACY PRACTICE</a></li>
                          <li><a href="medicallaboratorytechnology.aspx">MEDICAL LABORATORY TECHNOLOGY</a></li>
                        </ul>
                      </li>
                      <li><a href="javascript:void(0);">FACILITIES <i class="fa fa-angle-down"
                            aria-hidden="true"></i></a>
                        <ul class="submenu">
                          <li><a href="javascript:void(0);">STUDENT FACILITIES <i class="fa fa-angle-down"
                                aria-hidden="true"></i></a>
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
                          <li><a href="javascript:void(0);">CENTRAL FACILITIES <i class="fa fa-angle-down"
                                aria-hidden="true"></i></a>
                            <ul class="dropmenu">
                              <li><a href="Analyticallaboratory.aspx">ANALYTICAL LABORATORY</a></li>
                              <li><a href="centralinstrumentationlaboratory.aspx">CENTRAL INSTRUMENTATION LABORATORY</a>
                              </li>
                              <li><a href="computercentre.aspx">PERIYAR COMPUTER CENTRE</a></li>
                              <li><a href="kalaignar-karunanidhi-library.aspx" class="sm">KALAIGNAR Dr. M. KARUNANIDHI
                                  LIBRARY</a></li>
                              <li><a href="druginformationcenter.aspx">PERIYAR DRUG INFORMATION CENTRE</a></li>
                              <li><a href="centralfacilities.aspx">EMD CENTRE</a></li>
                              <li><a href="herbalfarm.aspx">HERBAL FARM</a></li>
                              <li><a href="Animalhouse.aspx">ANIMAL HOUSE</a></li>
                            </ul>
                          </li>
                        </ul>
                      </li>
                      <li><a href="javascript:void(0);">RESEARCH & Development <i class="fa fa-angle-down"
                            aria-hidden="true"></i></a>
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



          <!--=========== APPLICATION SECTION ============-->
          <div class="col-xl-10 col-lg-11 px-0 mx-auto application-tabs" id="tabs">
            <!-- Nav tabs -->
            <ul class="nav nav-tabs nav-tabs-custom nav-justified" role="tablist">
              <li class="nav-item">
                <a class="nav-link active odd personal" data-bs-toggle="tab" role="tab">
                  <div class="hexagon">1</div><span>Personal Details</span>
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link even address" data-bs-toggle="tab" role="tab">
                  <div class="hexagon">2</div> <span>Address</span>
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link odd education" data-bs-toggle="tab" role="tab">
                  <div class="hexagon">3</div> <span>Educational Details</span>
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link even payment" data-bs-toggle="tab" role="tab">
                  <div class="hexagon">4</div> <span>Payment</span>
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link odd upload" data-bs-toggle="tab" role="tab">
                  <div class="hexagon">5</div> <span>Photo & Declaration</span>
                </a>
              </li>
            </ul>

            <!-- Tab panes -->
            <div class="tab-content">
              <div class="tab-pane active personal-content" id="personal" role="tabpanel">
                <div class="tabSection-bg">
                  <div class="title-section">
                    <h4>Personal Details</h4>
                    <span>In this all the details are mandatory </span>
                  </div>
                  <asp:HiddenField ID="hdnApplnFor" runat="server" />
                  <asp:HiddenField ID="hdnChoice" runat="server" />

                  <div class="hrz-line"></div>
                  <div class="row mx-0 mt-5">
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Application No.<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtApplNo" runat="server" ReadOnly="true" CssClass="form-control">
                        </asp:TextBox>
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Name of the Applicant<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtApplicantName" ReadOnly="true" CssClass="form-control" runat="server">
                        </asp:TextBox>
                        <!-- <span class="error">Enter name</span> -->
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Date of Birth<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtDoB" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                        <!-- <span class="error">Enter date of birth</span> -->
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Gender<span class="req">*</span> </label>
                      </div>
                      <div class="inputField" style="align-self: center;">
                        <div class="rowInline">
                          <asp:RadioButtonList runat="server" ID="rbGender" RepeatDirection="Horizontal"
                            RepeatLayout="Flow">
                            <asp:ListItem Value="Male" Text="Male"></asp:ListItem>
                            <asp:ListItem Value="Female" Text="Female"></asp:ListItem>
                            <asp:ListItem Value="Transgender" Text="Transgender"></asp:ListItem>
                          </asp:RadioButtonList>

                        </div>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator runat="server" ID="RvGender" ControlToValidate="rbGender"
                            ValidationGroup="UserValidationGroup" ErrorMessage="Select Gender">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Blood Group<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:DropDownList ID="ddlBloodGrp" CssClass="form-select" runat="server">
                          <asp:ListItem Value="">Select</asp:ListItem>
                          <asp:ListItem Value="A Positive">A Positive</asp:ListItem>
                          <asp:ListItem Value="A Negative">A Negative</asp:ListItem>
                          <asp:ListItem Value="B Positive">B Positive</asp:ListItem>
                          <asp:ListItem Value="B Negative">B Negative</asp:ListItem>
                          <asp:ListItem Value="AB Positive">AB Positive</asp:ListItem>
                          <asp:ListItem Value="AB Negative">AB Negative</asp:ListItem>
                          <asp:ListItem Value="O Positive">O Positive</asp:ListItem>
                          <asp:ListItem Value="O Negative">O Negative</asp:ListItem>
                          <asp:ListItem Value="Unknown">Unknown</asp:ListItem>
                        </asp:DropDownList>
                        <%--<span class="error">
                          <asp:RequiredFieldValidator ID="rvBloodGrp" runat="server" ControlToValidate="ddlBloodGrp"
                            ErrorMessage="Please select blood group" InitialValue=""
                            ValidationGroup="UserValidationGroup" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Email ID<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtEmailAddress" runat="server" ReadOnly="true" CssClass="form-control">
                        </asp:TextBox>
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Mobile Number<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtMobileNo" runat="server" ReadOnly="true" MaxLength="10"
                          CssClass="form-control"></asp:TextBox>
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>WhatsApp Number<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtWhatsApp" runat="server" CssClass="form-control" MaxLength="10">
                        </asp:TextBox>
                        <span class="error">
                          <asp:RequiredFieldValidator ID="rvMobileNo" runat="server" ControlToValidate="txtWhatsApp"
                            ErrorMessage="Please enter WhatsApp No" ValidationGroup="UserValidationGroup"
                            SetFocusOnError="true"></asp:RequiredFieldValidator>
                          <asp:RegularExpressionValidator ID="RegWhatsApp" runat="server"
                            ControlToValidate="txtWhatsApp" ValidationExpression="[0-9]{10,10}" Display="Dynamic"
                            ErrorMessage="Enter Valid WhatsApp No"></asp:RegularExpressionValidator>
                        </span>
                      </div>
                      <div class="inputField ml-auto mt-2">
                        <div class="d-flex ml-auto">
                          <input type="checkbox" id="check1" name="check1" class="" onclick="copyTextValue();"
                            style="margin-top: 0px !important">
                          <label for="check1" class="mb-0 w-auto" style="font-size: 12px;padding-top: 0px; margin-top: 0px; display: inline-block;line-height: 13px;
                         margin-left: 7px">Click if this is the same as your whatsapp no.</label>
                        </div>
                      </div>

                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Aadhar Number / Passport Number<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtAadhar" runat="server" CssClass="form-control" MaxLength="15"></asp:TextBox>
                        <%--<span class="error">
                          <asp:RequiredFieldValidator ID="rqAadhar" runat="server" ControlToValidate="txtAadhar"
                            ErrorMessage="Please enter Aadhar Number" ValidationGroup="UserValidationGroup"
                            SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span> --%>
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Nationality<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:DropDownList ID="ddlnationality" CssClass="form-select" ClientIDMode="Static"
                          runat="server" onchange="shownationalityothers(this.value)">
                          <asp:ListItem Value="">Select</asp:ListItem>
                          <asp:ListItem Value="Indian">Indian</asp:ListItem>
                          <asp:ListItem Value="Others">Others</asp:ListItem>
                        </asp:DropDownList>
                        <%-- <asp:TextBox ID="txtNationality" runat="server" CssClass="form-control"></asp:TextBox>--%>
                          <span class="error">
                            <asp:RequiredFieldValidator ID="rvNationality" InitialValue="" runat="server"
                              ControlToValidate="ddlnationality" ErrorMessage="Please select nationality"
                              ValidationGroup="UserValidationGroup" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>
                      </div>
                      <div class="inputField othersnationality ml-auto" style="display: none;" id="div1" runat="server"
                        clientidmode="Static">
                        <asp:DropDownList ID="ddlOthersnationality" CssClass="form-select" runat="server"
                          clientidmode="Static">
                          <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                        <span class="error">
                          <asp:RequiredFieldValidator runat="server" ID="RqOthers" ValidationGroup="UserValidationGroup"
                            InitialValue="" ControlToValidate="ddlOthersnationality"
                            ErrorMessage="Select others nationality"></asp:RequiredFieldValidator>
                        </span>
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Religion<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <%-- <asp:TextBox ID="txtReligion" runat="server" CssClass="form-control"></asp:TextBox>--%>
                          <asp:DropDownList ID="ddlReligion" CssClass="form-select" runat="server">
                            <asp:ListItem Value="">Select</asp:ListItem>
                          </asp:DropDownList>
                          <%--<span class="error">
                            <asp:RequiredFieldValidator ID="rqReligion" runat="server" InitialValue=""
                              ControlToValidate="ddlReligion" ErrorMessage="Please Select Religion"
                              ValidationGroup="UserValidationGroup" SetFocusOnError="true"></asp:RequiredFieldValidator>
                            </span> --%>

                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Community<span class="req">*</span> </label>
                      </div>
                      <div class="inputField" style="align-self: center;">
                        <div class="rowInline">


                          <asp:RadioButtonList runat="server" ID="rbGeneral" RepeatDirection="Horizontal"
                            RepeatLayout="Flow">
                            <asp:ListItem Value="General/OC">General/OC</asp:ListItem>
                            <asp:ListItem Value="BC">BC</asp:ListItem>
                            <asp:ListItem Value="BCM">BCM</asp:ListItem>
                            <asp:ListItem Value="MBC">MBC</asp:ListItem>
                            <asp:ListItem Value="DNC">DNC</asp:ListItem>
                            <asp:ListItem Value="SC">SC</asp:ListItem>
                            <asp:ListItem Value="SCA">SCA</asp:ListItem>
                            <asp:ListItem Value="ST">ST</asp:ListItem>
                            <asp:ListItem Value="SCC">SCC</asp:ListItem>


                          </asp:RadioButtonList>

                        </div>
                        <%--<span class="error">
                          <asp:RequiredFieldValidator runat="server" ID="rvCommunity"
                            ValidationGroup="UserValidationGroup" ControlToValidate="rbGeneral"
                            ErrorMessage="Select Community"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="inputField ml-auto" style="display: none;">
                        <div class="custom-file">
                          <asp:HiddenField ID="hdnComfileexceed" runat="server" ClientIDMode="Static" />
                          <asp:FileUpload ID="communityCertUpload" runat="server" ClientIDMode="Static"
                            CssClass="custom-file-input"
                            onchange="return fileValidation(this.id,'lblComMsg','hdnComfileexceed')" />
                          <label class="custom-file-label" for="customFile">Upload Certificate</label>
                        </div>
                        <span class="info"> (In .pdf / .jpeg / .jpg / .png format only)</span>
                        <span class="info">*File size not more than 5MB</span>
                        <div><span class="error">
                            <asp:RegularExpressionValidator id="RegUpload" runat="server"
                              ErrorMessage="Please upload only pdf/jpeg/jpg/png format" Display="Dynamic"
                              ValidationExpression="(([a-zA-Z]:)|(\\{2}\w+)\$?)(\\(\w[\w].*))+(.pdf|.png|.jpg|.jpeg|.PDF|.PNG|.JPG|.JPEG)$"
                              ValidationGroup="UserValidationGroup" ControlToValidate="communityCertUpload">
                            </asp:RegularExpressionValidator>
                            <asp:Label ID="lblComMsg" Text="File size should not exceed 5 MB" style="display:none"
                              runat="server" clientidmode="static"></asp:Label>
                          </span>
                        </div>
                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Caste<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtCaste" autocomplete="off" CssClass="form-control" runat="server">
                        </asp:TextBox>

                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rqcaste" runat="server" ControlToValidate="txtCaste"
                            ErrorMessage="Please Enter Caste" ValidationGroup="UserValidationGroup"
                            SetFocusOnError="true"></asp:RequiredFieldValidator>
                          <asp:RegularExpressionValidator ID="regcaste" runat="server" ControlToValidate="txtCaste"
                            ValidationExpression="^[a-zA-Z'.\s]{3,32}" ErrorMessage="Please enter Vaild Caste"
                            ValidationGroup="UserValidationGroup" Display="Dynamic"></asp:RegularExpressionValidator>
                          </span> --%>

                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Differently Abled Person<span class="req">*</span> </label>
                      </div>
                      <div class="inputField" style="align-self: center;">
                        <div class="rowInline">
                          <%-- <asp:RadioButtonList runat="server" ID="rbDifferentableperson"
                            RepeatDirection="Horizontal" RepeatLayout="Flow" onclick="ShowDisable()">
                            <asp:ListItem Value="0" Text="Yes"></asp:ListItem>
                            <asp:ListItem Value="1" Text="No"></asp:ListItem>
                            </asp:RadioButtonList>--%>

                            <label class="form-check-label mb-0" for="exampleCheck1">
                              <asp:RadioButton ID="ChkYes" GroupName="Abledgrp" ClientIDMode="Static" Text="Yes"
                                runat="server" onclick="ShowDisable()" />
                            </label>
                            <label class="form-check-label d-flex mb-0" for="ChkConfirm">
                              <asp:RadioButton ID="ChkNo" GroupName="Abledgrp" ClientIDMode="Static" Text="No"
                                runat="server" onclick="ShowDisable()" />
                            </label>
                        </div>
                        <span class="error">
                          <asp:CustomValidator ID="CustomValidator1" ClientValidationFunction="ValidateDisablechkbox"
                            runat="server" ValidationGroup="UserValidationGroup" />
                          <asp:Label ID="lblchkerr" Text="Select Differently Abled Person" style="display:none"
                            runat="server" clientidmode="static"></asp:Label>
                        </span>

                        <%-- <span class="error">
                          <asp:RequiredFieldValidator runat="server" ID="rvdisable"
                            ValidationGroup="UserValidationGroup" ControlToValidate="rbDifferentableperson"
                            ErrorMessage="Select DifferentAblePerson"></asp:RequiredFieldValidator>
                          </span> --%>
                      </div>
                      <div class="inputField abledDetails ml-auto" style="display: none;" id="divAbledPerson"
                        runat="server" clientidmode="Static">
                        <%-- <input type="text" class="form-control"
                          placeholder="If Yes, State the Percentage of Disability Certified by Medical Board*">--%>
                          <asp:TextBox ID="txtdisable" runat="server" CssClass="form-control"
                            placeholder="If Yes, State the Percentage of Disability Certified by Medical Board*">
                          </asp:TextBox>
                          <span class="error">
                            <asp:RequiredFieldValidator runat="server" ID="rvdisable"
                              ValidationGroup="UserValidationGroup" ControlToValidate="txtdisable"
                              ErrorMessage="Enter Percentage of Disability"></asp:RequiredFieldValidator>
                          </span>
                      </div>

                    </div>

                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Father's Name<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtfname" autocomplete="off" CssClass="form-control" runat="server">
                        </asp:TextBox>

                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rqFname" runat="server" ControlToValidate="txtfname"
                            ErrorMessage="Please Enter Father's Name" ValidationGroup="UserValidationGroup"
                            SetFocusOnError="true"></asp:RequiredFieldValidator>
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server"
                            ControlToValidate="txtfname" ValidationExpression="^[a-zA-Z'.\s]{3,32}"
                            ErrorMessage="Please enter valid Name" ValidationGroup="UserValidationGroup"
                            Display="Dynamic"></asp:RegularExpressionValidator>
                          </span> --%>

                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Father's Occupation<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtfOccupation" autocomplete="off" CssClass="form-control" runat="server">
                        </asp:TextBox>

                        <%--<span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                            ControlToValidate="txtfOccupation" ErrorMessage="Please Enter Father's Occupation"
                            ValidationGroup="UserValidationGroup" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
                            ControlToValidate="txtfOccupation" ValidationExpression="^[a-zA-Z'.\s]{3,32}"
                            ErrorMessage="Please enter valid Occupation" ValidationGroup="UserValidationGroup"
                            Display="Dynamic"></asp:RegularExpressionValidator>
                          </span> --%>

                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Mother's Name<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtmname" autocomplete="off" CssClass="form-control" runat="server">
                        </asp:TextBox>

                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                            ControlToValidate="txtmname" ErrorMessage="Please Enter Mother's Name"
                            ValidationGroup="UserValidationGroup" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server"
                            ControlToValidate="txtmname" ValidationExpression="^[a-zA-Z'.\s]{3,32}"
                            ErrorMessage="Please enter valid Name" ValidationGroup="UserValidationGroup"
                            Display="Dynamic"></asp:RegularExpressionValidator>
                          </span> --%>

                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Mother's Occupation<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <asp:TextBox ID="txtmOccupation" autocomplete="off" CssClass="form-control" runat="server">
                        </asp:TextBox>

                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server"
                            ControlToValidate="txtmOccupation" ErrorMessage="Please Enter Mother's Occupation"
                            ValidationGroup="UserValidationGroup" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server"
                            ControlToValidate="txtmOccupation" ValidationExpression="^[a-zA-Z'.\s]{3,32}"
                            ErrorMessage="Please enter valid Occupation" ValidationGroup="UserValidationGroup"
                            Display="Dynamic"></asp:RegularExpressionValidator>
                          </span> --%>

                      </div>
                    </div>
                    <div class="form-grp">
                      <div class="label-wid">
                        <label>Parent's Annual Income<span class="req">*</span> </label>
                      </div>
                      <div class="inputField">
                        <div class="input-group">
                          <%--<div class="input-group-prepend">
                            <div class="input-group-text"><img src="images/registration/rupee.png" style="width: 20px;">
                            </div>
                        </div>--%>
                        <asp:DropDownList ID="ddlParentIncome" CssClass="form-select" runat="server">
                          <asp:ListItem Value="">Select</asp:ListItem>
                          <asp:ListItem Value="Below 50,000">Below 50,000</asp:ListItem>
                          <asp:ListItem Value="50,001 to 1,00,000">50,001 to 1,00,000</asp:ListItem>
                          <asp:ListItem Value="1,00,001 to 2,00,000">1,00,001 to 2,00,000</asp:ListItem>
                          <asp:ListItem Value="2,00,001 to 4,00,000">2,00,001 to 4,00,000</asp:ListItem>
                          <asp:ListItem Value="4,00,001 to 6,00,000">4,00,001 to 6,00,000</asp:ListItem>
                          <asp:ListItem Value="Above(6,00,000)">Above(6,00,000)</asp:ListItem>
                        </asp:DropDownList>
                        <%-- <input type="text" class="form-control" id="inlineFormInputGroupUsername"
                          placeholder=" ">--%>
                      </div>

                      <%-- <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server"
                          ControlToValidate="ddlParentIncome" ErrorMessage="Please Select Parent Income" InitialValue=""
                          ValidationGroup="UserValidationGroup" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span> --%>

                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="col-lg-6 ml-auto d-flex justify-content-end px-0">
                      <asp:Button ID="Button1" runat="server" CssClass="btn btn-danger nxt-btn shadow btnNext1"
                        Text="Next" ValidationGroup="UserValidationGroup" CausesValidation="true" ClientIDMode="Static"
                        OnClientClick="validatePage1()" />

                    </div>
                  </div>


                </div>
              </div>
            </div>
            <div class="tab-pane address-content" id="address" role="tabpanel">
              <div class="tabSection-bg">
                <div class="title-section">
                  <h4>ADDRESS FOR COMMUNICATION</h4>
                </div>
                <div class="hrz-line"></div>
                <div class="row mx-0 mt-5">
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Communicate Address<span class="req">*</span> </label>
                    </div>
                    <div class="inputField row mx-0">
                      <div class="col-lg-3 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:TextBox ID="txtDoorNo" runat="server" autocomplete="off" placeholder="Door / Plot No."
                          CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rvDoorNo" runat="server" ControlToValidate="txtDoorNo"
                            ErrorMessage="Please enter Door No" ValidationGroup="val" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-9 px-0 mb-3">
                        <asp:TextBox ID="txtaddress1" runat="server" autocomplete="off" placeholder="Address Line 1"
                          CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rqaddress" runat="server" ControlToValidate="txtaddress1"
                            ErrorMessage="Please enter Address Line 1" ValidationGroup="val" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                    </div>
                    <div class="inputField ml-auto mb-3">
                      <asp:TextBox ID="txtaddress2" runat="server" autocomplete="off" placeholder="Address Line 2"
                        CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="inputField row ml-auto mr-0">
                      <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:TextBox ID="txtVillage" runat="server" autocomplete="off" placeholder="Village"
                          CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rqvillage" runat="server" ControlToValidate="txtVillage"
                            ErrorMessage="Please enter Village" ValidationGroup="val" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:TextBox ID="txtCity" runat="server" autocomplete="off" placeholder="City / Town"
                          CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rqcity" runat="server" ControlToValidate="txtCity"
                            ErrorMessage="Please enter city/town" ValidationGroup="val" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-4 px-0 mb-3">
                        <asp:TextBox ID="txtDistrict" runat="server" autocomplete="off" placeholder="District"
                          CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rqdistrict" runat="server" ControlToValidate="txtDistrict"
                            ErrorMessage="Please enter District" ValidationGroup="val" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                    </div>
                    <div class="inputField row ml-auto mr-0">
                      <div class="col-lg-6 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:DropDownList ID="ddlState" CssClass="form-select" runat="server">
                          <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rvState" runat="server" ControlToValidate="ddlState"
                            ErrorMessage="Please select state" InitialValue="" ValidationGroup="val"
                            SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-6 px-0 mb-3">
                        <asp:TextBox ID="txtpincode" runat="server" autocomplete="off" MaxLength="6"
                          placeholder="Pincode / Zip Code" CssClass="form-control"></asp:TextBox>
                        <%--<span class="error">
                          <asp:RequiredFieldValidator ID="rqpin" runat="server" ControlToValidate="txtpincode"
                            ErrorMessage="Please enter Pincode / Zip Code" ValidationGroup="val" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="inputField ml-auto mt-2">
                      <div class="d-flex ml-auto">
                        <input type="checkbox" id="check2" onclick="copyAddressValue();" name="check2"
                          style="margin-top: 0px !important">
                        <label for="check2" class="mb-0 w-auto" style="font-size: 12px;padding-top: 0px; margin-top: 0px; display: inline-block;line-height: 13px;
                       margin-left: 7px">Click if this is the same as your communicate</label>
                      </div>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Permanent Address<span class="req">*</span> </label>
                    </div>
                    <div class="inputField row mx-0">
                      <div class="col-lg-3 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:TextBox ID="txtDoorNo1" runat="server" autocomplete="off" placeholder="Door / Plot No."
                          CssClass="form-control"></asp:TextBox>
                        <%--<span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server"
                            ControlToValidate="txtDoorNo1" ErrorMessage="Please enter Door No" ValidationGroup="val"
                            SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-9 px-0 mb-3">
                        <asp:TextBox ID="txtaddress11" runat="server" autocomplete="off" placeholder="Address Line 1"
                          CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server"
                            ControlToValidate="txtaddress11" ErrorMessage="Please enter Address Line 1"
                            ValidationGroup="val" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                    </div>
                    <div class="inputField ml-auto mb-3">
                      <asp:TextBox ID="txtaddress21" runat="server" autocomplete="off" placeholder="Address Line 2"
                        CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="inputField row ml-auto mr-0">
                      <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:TextBox ID="txtVillage1" runat="server" autocomplete="off" placeholder="Village"
                          CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="rqvillage1" runat="server" ControlToValidate="txtVillage1"
                            ErrorMessage="Please enter Village" ValidationGroup="val" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:TextBox ID="txtCity1" runat="server" autocomplete="off" placeholder="City / Town"
                          CssClass="form-control"></asp:TextBox>
                        <%--<span class="error">
                          <asp:RequiredFieldValidator ID="rqcity1" runat="server" ControlToValidate="txtCity1"
                            ErrorMessage="Please enter city/town" ValidationGroup="val" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-4 px-0 mb-3">
                        <asp:TextBox ID="txtDistrict1" runat="server" autocomplete="off" placeholder="District"
                          CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server"
                            ControlToValidate="txtDistrict1" ErrorMessage="Please enter District" ValidationGroup="val"
                            SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                    </div>
                    <div class="inputField row ml-auto mr-0">
                      <div class="col-lg-6 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:DropDownList ID="ddlState1" CssClass="form-select" runat="server">
                          <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                        <%--<span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server"
                            ControlToValidate="ddlState1" ErrorMessage="Please select state" InitialValue=""
                            ValidationGroup="val" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-6 px-0 mb-3">
                        <asp:TextBox ID="txtpincode1" runat="server" autocomplete="off" MaxLength="6"
                          placeholder="Pincode / Zip Code" CssClass="form-control"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server"
                            ControlToValidate="txtpincode1" ErrorMessage="Please enter Pincode / Zip Code"
                            ValidationGroup="val" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Nativity Certificate<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <div class="custom-file">
                        <asp:HiddenField ID="hdnNativfileexceed" runat="server" ClientIDMode="Static" />
                        <asp:FileUpload ID="nativityCertUpload" runat="server" ClientIDMode="Static"
                          CssClass="custom-file-input"
                          onchange="return fileValidation(this.id,'lblnativMsg','hdnNativfileexceed')" />
                        <label class="custom-file-label" for="customFile">Upload Certificate</label>
                      </div>
                      <span class="info"> (In .pdf / .jpeg / .jpg / .png format only)</span>
                      <span class="info">*File size not more than 5MB</span>
                      <div><span class="error">
                          <%--<asp:RequiredFieldValidator ID="reqNat" runat="server" ControlToValidate="nativityCertUpload"
                            ErrorMessage="Please upload Nativity Certificate" ValidationGroup="val"
                            SetFocusOnError="true"></asp:RequiredFieldValidator>--%>

                          <asp:RegularExpressionValidator id="RegNat" runat="server"
                            ErrorMessage="Please upload only pdf/jpeg/jpg/png format" Display="Dynamic"
                            ValidationExpression="(([a-zA-Z]:)|(\\{2}\w+)\$?)(\\(\w[\w].*))+(.pdf|.png|.jpg|.jpeg|.PDF|.PNG|.JPG|.JPEG)$"
                            ValidationGroup="val" ControlToValidate="nativityCertUpload">
                          </asp:RegularExpressionValidator>
                          <asp:Label ID="lblnativMsg" Text="File size should not exceed 5 MB" style="display:none"
                            runat="server" clientidmode="static"></asp:Label>
                        </span></div>
                    </div>

                  </div>

                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Father / Guardian's No.<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:TextBox ID="txtFatherMobileno" runat="server" MaxLength="10" autocomplete="off"
                        placeholder="" CssClass="form-control"></asp:TextBox>
                      <%-- <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server"
                          ControlToValidate="txtFatherMobileno" ErrorMessage="Please enter Father / Guardian's No"
                          ValidationGroup="val" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span>--%>

                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Parent's Telephone<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:TextBox ID="txtParentMobileno" runat="server" MaxLength="10" autocomplete="off"
                        placeholder="" CssClass="form-control"></asp:TextBox>
                      <%--<span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server"
                          ControlToValidate="txtParentMobileno" ErrorMessage="Please enter Parent's Telephone"
                          ValidationGroup="val" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span> --%>
                    </div>
                  </div>


                  <div class="form-grp">
                    <div class="col-lg-6 ml-auto d-flex justify-content-end px-0">
                      <%-- <input type="button" class="btn btn-danger nxt-btn shadow mr-4 btnPrev1" value="Prev">
                        <input type="button" class="btn btn-danger nxt-btn shadow btnNext2" value="Next">--%>
                        <input type="button" class="btn btn-danger nxt-btn shadow mr-4 btnPrev1" value="Prev" />
                        <asp:Button ID="btn1" runat="server" CssClass="btn btn-danger nxt-btn shadow btnNext2"
                          Text="Next" ValidationGroup="val" CausesValidation="true" ClientIDMode="Static"
                          OnClientClick="validatePage2()" />
                    </div>
                  </div>
                </div>
              </div>

            </div>
            <div class="tab-pane education-content" id="education" role="tabpanel">
              <div class="tabSection-bg">
                <div class="title-section">
                  <h4>EDUCATIONAL DETAILS</h4>
                </div>
                <div class="hrz-line"></div>
                <div class="col-lg-11 mx-auto mt-3">
                  <h5>10<sup>th</sup> Std</h5>
                  <hr>
                </div>
                <div class="row mx-0 mt-5">
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>School Name<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:TextBox ID="txtSSLCSchoolName" runat="server" CssClass="form-control"></asp:TextBox>
                      <%-- <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator16" runat="server"
                          ControlToValidate="txtSSLCSchoolName" ErrorMessage="Please enter Sslc School Name"
                          ValidationGroup="val1" ForeColor="Red" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator7" ValidationGroup="val1"
                          CssClass="Failure" runat="server" ErrorMessage="Enter Valid School Name"
                          ControlToValidate="txtSSLCSchoolName" ValidationExpression="^[a-zA-Z'.\s]{0,54}"
                          ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
                        </span>--%>

                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Board<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:DropDownList ID="ddlSSLCBoardCode" runat="server" CssClass="form-select">
                        <asp:ListItem Value="">Select</asp:ListItem>
                        <asp:ListItem Value="CENTRAL BOARD OF SECONDARY EDUCATION">CENTRAL BOARD OF SECONDARY EDUCATION
                        </asp:ListItem>
                        <asp:ListItem Value="COUNCIL FOR THE INDIAN SCHOOL CERTIFICATE EXAMINATIONS">COUNCIL FOR THE
                          INDIAN SCHOOL CERTIFICATE EXAMINATIONS</asp:ListItem>
                        <asp:ListItem Value="TAMIL NADU BOARD OF HIGHER SECONDARY EDUCATION">TAMIL NADU BOARD OF HIGHER
                          SECONDARY EDUCATION</asp:ListItem>
                        <asp:ListItem Value="DIRECTORATE OF TECHNICAL EDUCATION">DIRECTORATE OF TECHNICAL EDUCATION
                        </asp:ListItem>
                        <asp:ListItem Value="OTHERS">OTHERS</asp:ListItem>
                      </asp:DropDownList>
                      <%--<span class="error">
                        <asp:RequiredFieldValidator ID="rvSslcBoard" runat="server" ControlToValidate="ddlSSLCBoardCode"
                          InitialValue="" ErrorMessage="Please Select Sslc Board" ValidationGroup="val1" ForeColor="Red"
                          SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span>--%>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Medium <span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:DropDownList ID="ddlSSLCmedium" runat="server" CssClass="form-select">
                        <asp:ListItem value="">Select</asp:ListItem>
                        <asp:ListItem value="English">English</asp:ListItem>
                        <asp:ListItem value="Tamil">Tamil</asp:ListItem>
                      </asp:DropDownList>
                      <%--<span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator17" runat="server"
                          ControlToValidate="ddlSSLCmedium" InitialValue="" ErrorMessage="Please Select Medium"
                          ValidationGroup="val1" ForeColor="Red" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span>--%>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Month and Year of Passing<span class="req">*</span> </label>
                    </div>
                    <div class="inputField row mx-0">
                      <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:DropDownList ID="ddlmonthSslc" runat="server" CssClass="form-select">
                          <asp:ListItem value="">Month</asp:ListItem>
                          <asp:ListItem value='January'>January</asp:ListItem>
                          <asp:ListItem value='February'>February</asp:ListItem>
                          <asp:ListItem value='March'>March</asp:ListItem>
                          <asp:ListItem value='April'>April</asp:ListItem>
                          <asp:ListItem value='May'>May</asp:ListItem>
                          <asp:ListItem value='June'>June</asp:ListItem>
                          <asp:ListItem value='July'>July</asp:ListItem>
                          <asp:ListItem value='August'>August</asp:ListItem>
                          <asp:ListItem value='September'>September</asp:ListItem>
                          <asp:ListItem value='October'>October</asp:ListItem>
                          <asp:ListItem value='November'>November</asp:ListItem>
                          <asp:ListItem value='December'>December</asp:ListItem>
                        </asp:DropDownList>
                        <%--<span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server"
                            ControlToValidate="ddlmonthSslc" ErrorMessage="Please enter Month of Passing"
                            ValidationGroup="val1" InitialValue="" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span> --%>
                      </div>
                      <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:DropDownList ID="ddlyrSslc" runat="server" CssClass="form-select" ClientIDMode="Static">
                          <asp:ListItem value="">Year</asp:ListItem>
                          <asp:ListItem value='2024'>2024</asp:ListItem>
                          <asp:ListItem value='2023'>2023</asp:ListItem>
                          <asp:ListItem value='2022'>2022</asp:ListItem>
                          <asp:ListItem value='2021'>2021</asp:ListItem>
                          <asp:ListItem value='2020'>2020</asp:ListItem>
                          <asp:ListItem value='2019'>2019</asp:ListItem>
                          <asp:ListItem value='2018'>2018</asp:ListItem>
                          <asp:ListItem value='2017'>2017</asp:ListItem>
                          <asp:ListItem value='2016'>2016</asp:ListItem>
                          <asp:ListItem value='2015'>2015</asp:ListItem>
                        </asp:DropDownList>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator19" runat="server"
                            ControlToValidate="ddlyrSslc" ErrorMessage="Please enter Year of Passing"
                            ValidationGroup="val1" InitialValue="" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          </span>--%>
                      </div>
                      <div class="col-lg-4 px-0 mb-3">
                        <asp:TextBox ID="txtSSLCAttempt" runat="server" CssClass="form-control" Maxlength="1"
                          placeholder="No. of Appearance"></asp:TextBox>
                        <%-- <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator20" runat="server"
                            ControlToValidate="txtSSLCAttempt" ErrorMessage="Please enter Appearance"
                            ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>

                          <asp:RegularExpressionValidator ID="RegularExpressionValidator8" ValidationGroup="val1"
                            runat="server" ErrorMessage="Enter Valid Attempts" ControlToValidate="txtSSLCAttempt"
                            ValidationExpression="[0-9]{0,3}" ForeColor="Red" Display="Dynamic">
                          </asp:RegularExpressionValidator>
                          </span> --%>
                      </div>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Registration No.<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:TextBox ID="txtRegsNo" runat="server" CssClass="form-control"></asp:TextBox>
                      <%-- <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator21" runat="server"
                          ControlToValidate="txtRegsNo" ErrorMessage="Please enter registration no."
                          ValidationGroup="val1" ForeColor="Red" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span>--%>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Total Marks<span class="req">*</span> </label>
                    </div>
                    <div class="inputField row mx-0">
                      <div class="col-lg-6 pl-lg-0 pr-lg-3 px-0 mb-3">

                        <asp:TextBox ID="txtTotalMarks" runat="server" placeholder="500" CssClass="form-control"
                          MaxLength="3" onblur="calSSLCPercent(this.value)"></asp:TextBox>
                        <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator22" runat="server"
                            ControlToValidate="txtTotalMarks" ErrorMessage="Please enter your total mark"
                            ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator9" ValidationGroup="val1"
                            runat="server" ErrorMessage="Enter valid total marks" ControlToValidate="txtTotalMarks"
                            ValidationExpression="[0-9]{0,3}" Display="Dynamic"></asp:RegularExpressionValidator>
                        </span>
                      </div>
                      <div class="col-lg-6 px-0 mb-3">
                        <asp:TextBox ID="txtSSLCPer" runat="server" CssClass="form-control"
                          placeholder="Overall Percentage" Maxlength="3" ClientIDMode="Static"></asp:TextBox>
                        <span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator23" runat="server"
                            ControlToValidate="txtSSLCPer" ErrorMessage="Please enter Sslc Percentage"
                            ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span>
                      </div>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>10<sup>th</sup> Mark Sheet<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <div class="custom-file">
                        <asp:HiddenField ID="hdntenthfileexceed" runat="server" ClientIDMode="Static" />
                        <asp:FileUpload ID="tenmarkUpload" runat="server" ClientIDMode="Static"
                          CssClass="custom-file-input"
                          onchange="return fileValidation(this.id,'lbltenthMsg','hdntenthfileexceed')" />
                        <label class="custom-file-label" for="customFile">Upload Certificate</label>
                      </div>
                      <span class="info"> (In .pdf / .jpeg / .jpg / .png format only)</span>
                      <span class="info">*File size not more than 5MB</span>
                      <div><span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                            ControlToValidate="tenmarkUpload" ErrorMessage="Please upload 10 th MarkSheet"
                            ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>

                          <asp:RegularExpressionValidator id="RegularExpressionValidator10" runat="server"
                            ErrorMessage="Please upload only pdf/jpeg/jpg/png format" Display="Dynamic"
                            ValidationExpression="(([a-zA-Z]:)|(\\{2}\w+)\$?)(\\(\w[\w].*))+(.pdf|.png|.jpg|.jpeg|.PDF|.PNG|.JPG|.JPEG)$"
                            ValidationGroup="val1" ControlToValidate="tenmarkUpload" />
                          <asp:Label ID="lbltenthMsg" Text="File size should not exceed 5 MB" style="display:none"
                            runat="server" clientidmode="static"></asp:Label>
                        </span></div>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>11<sup>th</sup> Mark Sheet<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <div class="custom-file">
                        <asp:HiddenField ID="hdnelevenfileexceed" runat="server" ClientIDMode="Static" />
                        <asp:FileUpload ID="elevenmarkUpload" runat="server" ClientIDMode="Static"
                          CssClass="custom-file-input"
                          onchange="return fileValidation(this.id,'lblelevenMsg','hdnelevenfileexceed')" />
                        <label class="custom-file-label" for="customFile">Upload Certificate</label>
                      </div>
                      <span class="info"> (In .pdf / .jpeg / .jpg / .png format only)</span>
                      <span class="info">*File size not more than 5MB</span>
                      <div><span class="error">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator24" runat="server"
                            ControlToValidate="elevenmarkUpload" ErrorMessage="Please upload 11 th MarkSheet"
                            ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>

                          <asp:RegularExpressionValidator id="RegularExpressionValidator11" runat="server"
                            ErrorMessage="Please upload only pdf/jpeg/jpg/png format" Display="Dynamic"
                            ValidationExpression="(([a-zA-Z]:)|(\\{2}\w+)\$?)(\\(\w[\w].*))+(.pdf|.png|.jpg|.jpeg|.PDF|.PNG|.JPG|.JPEG)$"
                            ValidationGroup="val1" ControlToValidate="elevenmarkUpload" />
                          <asp:Label ID="lblelevenMsg" Text="File size should not exceed 5 MB" style="display:none"
                            runat="server" clientidmode="static"></asp:Label>
                        </span></div>
                    </div>
                  </div>
                </div>
              </div>
              <div class="tabSection-bg mt-4">
                <div class="col-lg-11 mx-auto mt-3">
                  <h5>12<sup>th</sup> Std</h5>
                  <hr>
                </div>
                <div class="row mx-0 mt-5">
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>School Name<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:TextBox ID="txtHSCSchoolName" runat="server" CssClass="form-control"></asp:TextBox>
                      <span class="error">
                        <asp:RequiredFieldValidator ID="reqschool" runat="server" ControlToValidate="txtHSCSchoolName"
                          ErrorMessage="Please enter HSC School Name" ValidationGroup="val1" SetFocusOnError="true">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="regschool" ValidationGroup="val1" CssClass="Failure"
                          runat="server" ErrorMessage="Enter Valid School Name" ControlToValidate="txtHSCSchoolName"
                          ValidationExpression="^[a-zA-Z'.\s]{0,54}" Display="Dynamic"></asp:RegularExpressionValidator>
                      </span>

                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Board<span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:DropDownList ID="ddlHSCCBoardCode" runat="server" CssClass="form-select"
                        onchange="showothers(this.value)">
                        <asp:ListItem Value="">Select</asp:ListItem>
                        <asp:ListItem Value="CENTRAL BOARD OF SECONDARY EDUCATION">CENTRAL BOARD OF SECONDARY EDUCATION
                        </asp:ListItem>
                        <asp:ListItem Value="COUNCIL FOR THE INDIAN SCHOOL CERTIFICATE EXAMINATIONS">COUNCIL FOR THE
                          INDIAN SCHOOL CERTIFICATE EXAMINATIONS</asp:ListItem>
                        <asp:ListItem Value="TAMIL NADU BOARD OF HIGHER SECONDARY EDUCATION">TAMIL NADU BOARD OF HIGHER
                          SECONDARY EDUCATION</asp:ListItem>
                        <asp:ListItem Value="DIRECTORATE OF TECHNICAL EDUCATION">DIRECTORATE OF TECHNICAL EDUCATION
                        </asp:ListItem>
                        <asp:ListItem Value="OTHERS">OTHERS</asp:ListItem>
                      </asp:DropDownList>
                      <span class="error">
                        <asp:RequiredFieldValidator ID="reqboard" runat="server" ControlToValidate="ddlHSCCBoardCode"
                          InitialValue="" ErrorMessage="Please Select HSC Board" ValidationGroup="val1" ForeColor="Red"
                          SetFocusOnError="true"></asp:RequiredFieldValidator>
                      </span>
                    </div>
                    <div class="inputField othersHSCboard ml-auto" style="display: none;" id="div_othersHSCboard"
                      runat="server" clientidmode="Static">
                      <asp:TextBox ID="txtothersHSCboard" runat="server" CssClass="form-control" placeholder="">
                      </asp:TextBox>
                      <span class="error">
                        <%--<asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidator2" ValidationGroup="val1"
                          ControlToValidate="txtothersHSCboard" ErrorMessage="Enter Board"></asp:RequiredFieldValidator>--%>
                      </span>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Medium <span class="req">*</span> </label>
                    </div>
                    <div class="inputField">
                      <asp:DropDownList ID="ddlHscMedium" runat="server" CssClass="form-select">
                        <asp:ListItem value="">Select</asp:ListItem>
                        <asp:ListItem value="English">English</asp:ListItem>
                        <asp:ListItem value="Tamil">Tamil</asp:ListItem>
                      </asp:DropDownList>
                      <span class="error">
                        <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator26" runat="server"
                          ControlToValidate="ddlHscMedium" InitialValue="" ErrorMessage="Please Select Medium"
                          ValidationGroup="val1" ForeColor="Red" SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                   
                      </span>
                    </div>
                  </div>
                  <div class="form-grp">
                    <div class="label-wid">
                      <label>Month and Year of Passing<span class="req">*</span> </label>
                    </div>
                    <div class="inputField row mx-0">
                      <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:DropDownList ID="ddlmonthHsc" runat="server" CssClass="form-select">
                          <asp:ListItem value="">Month</asp:ListItem>
                          <asp:ListItem value='January'>January</asp:ListItem>
                          <asp:ListItem value='February'>February</asp:ListItem>
                          <asp:ListItem value='March'>March</asp:ListItem>
                          <asp:ListItem value='April'>April</asp:ListItem>
                          <asp:ListItem value='May'>May</asp:ListItem>
                          <asp:ListItem value='June'>June</asp:ListItem>
                          <asp:ListItem value='July'>July</asp:ListItem>
                          <asp:ListItem value='August'>August</asp:ListItem>
                          <asp:ListItem value='September'>September</asp:ListItem>
                          <asp:ListItem value='October'>October</asp:ListItem>
                          <asp:ListItem value='November'>November</asp:ListItem>
                          <asp:ListItem value='December'>December</asp:ListItem>
                        </asp:DropDownList>
                        <span class="error">
                          <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator27" runat="server"
                            ControlToValidate="ddlmonthHsc" ErrorMessage="Please enter Month of Passing"
                            ValidationGroup="val1" InitialValue="" SetFocusOnError="true"></asp:RequiredFieldValidator>
                            --%>
                        </span>
                      </div>
                      <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:DropDownList ID="ddlyrHsc" runat="server" CssClass="form-select" ClientIDMode="Static">
                          <asp:ListItem value="">Year</asp:ListItem>
                          <asp:ListItem value='2024'>2024</asp:ListItem>
                          <asp:ListItem value='2023'>2023</asp:ListItem>
                          <asp:ListItem value='2022'>2022</asp:ListItem>
                          <asp:ListItem value='2021'>2021</asp:ListItem>
                          <asp:ListItem value='2020'>2020</asp:ListItem>
                          <asp:ListItem value='2019'>2019</asp:ListItem>
                          <asp:ListItem value='2018'>2018</asp:ListItem>
                          <asp:ListItem value='2017'>2017</asp:ListItem>
                          <asp:ListItem value='2016'>2016</asp:ListItem>
                          <asp:ListItem value='2015'>2015</asp:ListItem>
                        </asp:DropDownList>
                        <span class="error">
                          <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator28" runat="server"
                            ControlToValidate="ddlyrHsc" ErrorMessage="Please enter Year of Passing"
                            ValidationGroup="val1" InitialValue="" SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                        </span>
                      </div>
                      <div class="col-lg-4 px-0 mb-3">
                        <asp:TextBox ID="txtHSCAttempts" runat="server" CssClass="form-control" Maxlength="1"
                          placeholder="No. of Appearance"></asp:TextBox>
                        <span class="error">
                          <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator29" runat="server"
                            ControlToValidate="txtHSCAttempts" ErrorMessage="Please enter Appearance"
                            ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>--%>

                            <asp:RegularExpressionValidator ID="RegularExpressionValidator13" ValidationGroup="val1"
                              runat="server" ErrorMessage="Enter Valid Attempts" ControlToValidate="txtHSCAttempts"
                              ValidationExpression="[0-9]{0,3}" ForeColor="Red" Display="Dynamic">
                            </asp:RegularExpressionValidator>
                        </span>
                      </div>
                    </div>
                  </div>
                  <div class="form-grp">
                    <p class="note">Note: CBSCE Student's enter Subject Name as NA & Scores Marks as '0' in Language
                      field.</p>
                  </div>
                  <div class="form-grp">
                    <div class="table-responsive">
                      <table class="w-100">
                        <thead>
                          <th class="bg-darkred">Subject Name* </th>
                          <th class="bg-lightred">Registration Number* </th>
                          <th class="bg-darkred">Scored Marks* </th>
                          <th class="bg-lightred">Maximum Marks* </th>
                        </thead>
                        <tbody>
                          <tr>
                            <td>
                              <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" Text="Language">
                              </asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtregistration" runat="server" CssClass="form-control"></asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtScore1" runat="server" CssClass="form-control"
                                onblur="calHSCPercent(this.value)" Maxlength="3" ClientIDMode="Static"></asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtMax1" runat="server" CssClass="form-control" Maxlength="3" Text="100"
                                ReadOnly="true"></asp:TextBox>
                            </td>
                          </tr>
                          <tr>
                            <td>
                              <asp:TextBox ID="txtSubject2" runat="server" CssClass="form-control" Text="English">
                              </asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtRegistrationNo2" runat="server" CssClass="form-control"></asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtScore2" runat="server" CssClass="form-control"
                                onblur="calHSCPercent(this.value)" ClientIDMode="Static" Maxlength="3"></asp:TextBox>
                              <span class="error">
                                <%--<asp:RequiredFieldValidator ID="reqscore2" runat="server"
                                  ControlToValidate="txtScore2" ErrorMessage="Please enter mark" ValidationGroup="val1"
                                  SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                              </span>

                            </td>
                            <td>
                              <asp:TextBox ID="txtMax2" runat="server" CssClass="form-control" Maxlength="3" Text="100"
                                ReadOnly="true"></asp:TextBox>
                            </td>
                          </tr>
                          <tr>
                            <td>
                              <asp:TextBox ID="txtSubject3" runat="server" CssClass="form-control" Text="Physics">
                              </asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtRegistrationNo3" runat="server" CssClass="form-control"></asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtScore3" runat="server" CssClass="form-control"
                                onblur="calHSCPercent(this.value)" ClientIDMode="Static" Maxlength="3"></asp:TextBox>
                              <span class="error">

                                <%--<asp:RequiredFieldValidator ID="regscore3" runat="server"
                                  ControlToValidate="txtScore3" ErrorMessage="Please enter mark" ValidationGroup="val1"
                                  SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                              </span>
                            </td>
                            <td>
                              <asp:TextBox ID="txtMax3" runat="server" CssClass="form-control" Maxlength="3" Text="100"
                                ReadOnly="true"></asp:TextBox>
                            </td>
                          </tr>
                          <tr>
                            <td>
                              <asp:TextBox ID="txtSubject4" runat="server" CssClass="form-control" Text="Chemistry">
                              </asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtRegistrationNo4" runat="server" CssClass="form-control"></asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtScore4" runat="server" CssClass="form-control"
                                onblur="calHSCPercent(this.value)" ClientIDMode="Static" Maxlength="3"></asp:TextBox>
                              <span class="error">
                                <%--<asp:RequiredFieldValidator ID="regscore4" runat="server"
                                  ControlToValidate="txtScore4" ErrorMessage="Please enter mark" ValidationGroup="val1"
                                  SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                              </span>
                            </td>
                            <td>
                              <asp:TextBox ID="txtMax4" runat="server" CssClass="form-control" Maxlength="3" Text="100"
                                ReadOnly="true"></asp:TextBox>
                            </td>
                          </tr>
                          <tr>
                            <td>
                              <asp:UpdatePanel ID="updatePanel" runat="server">
                                <ContentTemplate>
                                  <%-- <asp:TextBox ID="txtSubject5" runat="server" CssClass="form-control">
                                    </asp:TextBox>--%>
                                    <asp:DropDownList ID="ddlsubject5" runat="server" CssClass="form-select"
                                      AutoPostBack="true" OnSelectedIndexChanged="ddlsubject5_SelectedIndexChanged">
                                      <asp:ListItem Value="">Select</asp:ListItem>
                                      <asp:ListItem Value="Mathematics">Mathematics</asp:ListItem>
                                      <asp:ListItem Value="Botany">Botany</asp:ListItem>
                                    </asp:DropDownList>
                                </ContentTemplate>
                              </asp:UpdatePanel>
                              <span class="error">
                                <%--<asp:RequiredFieldValidator ID="regsubj5" InitialValue="" runat="server"
                                  ControlToValidate="ddlsubject5" ErrorMessage="Please select subject"
                                  ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                              </span>
                            </td>
                            <td>
                              <asp:TextBox ID="txtRegistrationNo5" runat="server" CssClass="form-control"></asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtScore5" runat="server" CssClass="form-control"
                                onblur="calHSCPercent(this.value)" ClientIDMode="Static" Maxlength="3"></asp:TextBox>
                              <span class="error">
                                <%--<asp:RequiredFieldValidator ID="regscore5" runat="server"
                                  ControlToValidate="txtScore5" ErrorMessage="Please enter mark" ValidationGroup="val1"
                                  SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                              </span>
                            </td>
                            <td>
                              <asp:TextBox ID="txtMax5" runat="server" CssClass="form-control" Maxlength="3" Text="100"
                                ReadOnly="true"></asp:TextBox>
                            </td>
                          </tr>
                          <tr>
                            <td>
                              <asp:UpdatePanel ID="updatePanel1" runat="server">
                                <ContentTemplate>
                                  <asp:DropDownList ID="ddlsubject6" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                  </asp:DropDownList>
                                </ContentTemplate>
                              </asp:UpdatePanel>
                              <span class="error">
                                <%--<asp:RequiredFieldValidator ID="regsub6" InitialValue="" runat="server"
                                  ControlToValidate="ddlsubject6" ErrorMessage="Please select subject"
                                  ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                              </span>
                            </td>
                            <td>
                              <asp:TextBox ID="txtRegistrationNo6" runat="server" CssClass="form-control"></asp:TextBox>
                            </td>
                            <td>
                              <asp:TextBox ID="txtScore6" runat="server" CssClass="form-control"
                                onblur="calHSCPercent(this.value)" ClientIDMode="Static" Maxlength="3"></asp:TextBox>
                              <span class="error">
                                <%--<asp:RequiredFieldValidator ID="regscore6" runat="server"
                                  ControlToValidate="txtScore6" ErrorMessage="Please enter mark" ValidationGroup="val1"
                                  SetFocusOnError="true"></asp:RequiredFieldValidator>--%>
                              </span>
                            </td>
                            <td>
                              <asp:TextBox ID="txtMax6" runat="server" CssClass="form-control" Maxlength="3" Text="100"
                                ReadOnly="true"></asp:TextBox>
                            </td>
                          </tr>
                        </tbody>
                      </table>
                    </div>
                  </div>

                  <%--<div class="form-grp">
                    <div class="label-wid">
                      <label>Cut off<span class="req">*</span> </label>
                    </div>
                    <div class="inputField row mx-0">
                      <div class="col-lg-6 pl-lg-0 pr-lg-3 px-0 mb-3">
                        <asp:TextBox ID="txtCutoff" runat="server" CssClass="form-control" placeholder=""></asp:TextBox>
                        <span class="error">
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator131" runat="server"
                            ControlToValidate="txtCutoff" ErrorMessage="Enter valid cutoff"
                            ValidationExpression="[0-9]{0,3}" Font-Size="12px" ValidationGroup="val1" Display="Dynamic">
                          </asp:RegularExpressionValidator>
                        </span>
                      </div>
                      <div class="col-lg-6 px-0 mb-3">
                        <asp:TextBox ID="txtEligiblity" placeholder="Eligibility" runat="server" CssClass="form-control"
                          Maxlength="3"></asp:TextBox>

                        <span class="error"> 
                         <asp:RegularExpressionValidator ID="RegularExpressionValidator121"
                            runat="server" ControlToValidate="txtEligiblity" ErrorMessage="Enter valid eligiblity score"
                            ValidationExpression="[0-9]{0,3}" Font-Size="12px" ValidationGroup="val1" Display="Dynamic">
                            </asp:RegularExpressionValidator>
                        </span>
                      </div>
                    </div>
                </div>--%>
                <div class="form-grp">
                  <div class="label-wid">
                    <label>Total Marks<span class="req">*</span> </label>
                  </div>
                  <div class="inputField row mx-0">
                    <div class="col-lg-6 pl-lg-0 pr-lg-3 px-0 mb-3">
                      <asp:TextBox ID="txtTotalMark" placeholder="" runat="server" CssClass="form-control" Maxlength="4"
                        ClientIDMode="Static"></asp:TextBox>
                      <span class="error"> 
                      <asp:RegularExpressionValidator ID="RegularExpressionValidator151"
                          runat="server" ControlToValidate="txtTotalMark" ErrorMessage="Enter valid marks"
                          ValidationExpression="[0-9]{0,4}" ValidationGroup="val1" Display="Dynamic">
                          </asp:RegularExpressionValidator>
                      </span>
                    </div>
                    <div class="col-lg-6 px-0 mb-3">
                      <asp:TextBox ID="txtHSCPer" runat="server" CssClass="form-control" placeholder="Percentage"
                        Maxlength="4" ClientIDMode="Static"></asp:TextBox>
                      <span class="error">
                        <%-- <asp:RequiredFieldValidator ID="regHSC" runat="server" ControlToValidate="txtHSCPer"
                          ErrorMessage="Please enter HSC Percentage" ValidationGroup="val1" SetFocusOnError="true">
                          </asp:RequiredFieldValidator>--%>
                          <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator161" runat="server"
                            ControlToValidate="txtHSCPer" ErrorMessage="Enter valid Percentage"
                            ValidationExpression="[0-9]{0,4}" ValidationGroup="val1" Display="Dynamic">
                            </asp:RegularExpressionValidator> --%>

                      </span>
                    </div>
                  </div>
                </div>
                <div class="form-grp">
                  <div class="label-wid">
                    <label>School studied state<span class="req">*</span> </label>
                  </div>
                  <div class="inputField">
                    <asp:DropDownList ID="ddlstudiedstate" CssClass="form-select" runat="server">
                      <asp:ListItem Value="">Select</asp:ListItem>
                    </asp:DropDownList>
                    <%-- <asp:TextBox ID="txtstudiedstate" runat="server" CssClass="form-control"></asp:TextBox>--%>
                  </div>
                  <span class="error">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator30" runat="server"
                      ControlToValidate="ddlstudiedstate" ErrorMessage="Please select School studied state"
                      ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                  </span>

                </div>
                <div class="form-grp">
                  <div class="label-wid">
                    <label>12<sup>th</sup> Mark Sheet<span class="req">*</span> </label>
                  </div>
                  <div class="inputField">
                    <div class="custom-file">
                      <asp:HiddenField ID="hdnHSCfileexceed" runat="server" ClientIDMode="Static" />
                      <asp:FileUpload ID="HSCUpload" runat="server" ClientIDMode="Static" CssClass="custom-file-input"
                        onchange="return fileValidation(this.id,'lblHSCMsg','hdnHSCfileexceed')" />
                      <label class="custom-file-label" for="customFile">Upload Certificate</label>
                    </div>
                    <span class="info"> (In .pdf / .jpeg / .jpg / .png format only)</span>
                    <span class="info">*File size not more than 5MB</span>
                    <div><span class="error">
                        <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator25" runat="server"
                          ControlToValidate="HSCUpload" ErrorMessage="Please upload 12 th MarkSheet"
                          ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>--%>

                          <asp:RegularExpressionValidator id="RegularExpressionValidator12" runat="server"
                            ErrorMessage="Please upload only pdf/jpeg/jpg/png format" Display="Dynamic"
                            ValidationExpression="(([a-zA-Z]:)|(\\{2}\w+)\$?)(\\(\w[\w].*))+(.pdf|.png|.jpg|.jpeg|.PDF|.PNG|.JPG|.JPEG)$"
                            ValidationGroup="val1" ControlToValidate="HSCUpload" />
                          <asp:Label ID="lblHSCMsg" Text="File size should not exceed 5 MB" style="display:none"
                            runat="server" clientidmode="static"></asp:Label>

                      </span></div>
                  </div>
                </div>

              </div>
            </div>
            <div class="tabSection-bg mt-4" id="div_degree" runat="server" style="display: none;" clientidmode="Static">
              <div class="col-lg-11 mx-auto mt-3">
                <h5>Details Of Qualifying Examination For PG Programs</h5>
                <hr>
              </div>
              <div class="row mx-0 mt-5">
                <div class="form-grp">
                  <div class="label-wid">
                    <label>Diploma / Degree</label>
                  </div>
                  <div class="inputField">
                    <asp:TextBox ID="txtdegree" runat="server" CssClass="form-control" placeholder=""></asp:TextBox>
                    <%-- <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator30" runat="server"
                        ControlToValidate="txtdegree" ErrorMessage="Please enter Diploma / Degree"
                        ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                      </span>--%>

                  </div>
                </div>
                <div class="form-grp">
                  <div class="label-wid">
                    <label>College </label>
                  </div>
                  <div class="inputField">
                    <asp:TextBox ID="txtcollege" runat="server" CssClass="form-control" placeholder=""></asp:TextBox>
                    <%-- <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator31" runat="server"
                        ControlToValidate="txtcollege" ErrorMessage="Please enter Diploma / Degree"
                        ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                      </span>--%>
                  </div>
                </div>
                <div class="form-grp">
                  <div class="label-wid">
                    <label>Board / University </label>
                  </div>
                  <div class="inputField">
                    <asp:TextBox ID="txtuniversity" runat="server" CssClass="form-control" placeholder=""></asp:TextBox>
                    <%--<span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator32" runat="server"
                        ControlToValidate="txtuniversity" ErrorMessage="Please enter Board / University"
                        ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                      </span>--%>
                  </div>
                </div>
                <div class="form-grp">
                  <div class="label-wid">
                    <label>Medium </label>
                  </div>
                  <div class="inputField">
                    <asp:DropDownList ID="ddldegreemedium" runat="server" CssClass="form-select">
                      <asp:ListItem value="">Select</asp:ListItem>
                      <asp:ListItem Value="English">English</asp:ListItem>
                      <asp:ListItem Value="Tamil">Tamil</asp:ListItem>
                    </asp:DropDownList>
                    <%-- <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator38" runat="server"
                        ControlToValidate="ddldegreemedium" InitialValue="" ErrorMessage="Please Select Medium"
                        ValidationGroup="val1" ForeColor="Red" SetFocusOnError="true"></asp:RequiredFieldValidator>
                      </span>--%>
                  </div>
                </div>
                <div class="form-grp">
                  <div class="label-wid">
                    <label>Registration No. </label>
                  </div>
                  <div class="inputField">
                    <asp:TextBox ID="txtdegreeRegno" runat="server" CssClass="form-control"
                      placeholder="Board / University"></asp:TextBox>
                    <%-- <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator39" runat="server"
                        ControlToValidate="txtdegreeRegno" ErrorMessage="Please enter Registration No"
                        ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                      </span>--%>

                  </div>
                </div>
                <div class="form-grp">
                  <div class="label-wid">
                    <label>Month and Year of Passing </label>
                  </div>
                  <div class="inputField row mx-0">
                    <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                      <asp:DropDownList ID="ddlDegreemonth" runat="server" CssClass="form-select">
                        <asp:ListItem value="">Month</asp:ListItem>
                        <asp:ListItem value='January'>January</asp:ListItem>
                        <asp:ListItem value='February'>February</asp:ListItem>
                        <asp:ListItem value='March'>March</asp:ListItem>
                        <asp:ListItem value='April'>April</asp:ListItem>
                        <asp:ListItem value='May'>May</asp:ListItem>
                        <asp:ListItem value='June'>June</asp:ListItem>
                        <asp:ListItem value='July'>July</asp:ListItem>
                        <asp:ListItem value='August'>August</asp:ListItem>
                        <asp:ListItem value='September'>September</asp:ListItem>
                        <asp:ListItem value='October'>October</asp:ListItem>
                        <asp:ListItem value='November'>November</asp:ListItem>
                        <asp:ListItem value='December'>December</asp:ListItem>
                      </asp:DropDownList>
                      <%-- <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator33" runat="server"
                          ControlToValidate="ddlDegreemonth" ErrorMessage="Please enter Month of Passing"
                          ValidationGroup="val1" InitialValue="" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span> --%>
                    </div>
                    <div class="col-lg-4 pl-lg-0 pr-lg-3 px-0 mb-3">
                      <asp:DropDownList ID="ddlDegreeYr" runat="server" CssClass="form-select" ClientIDMode="Static">
                        <asp:ListItem value="">Year</asp:ListItem>
                        <asp:ListItem value='2024'>2024</asp:ListItem>
                        <asp:ListItem value='2023'>2023</asp:ListItem>
                        <asp:ListItem value='2022'>2022</asp:ListItem>
                        <asp:ListItem value='2021'>2021</asp:ListItem>
                        <asp:ListItem value='2020'>2020</asp:ListItem>
                        <asp:ListItem value='2019'>2019</asp:ListItem>
                        <asp:ListItem value='2018'>2018</asp:ListItem>
                        <asp:ListItem value='2017'>2017</asp:ListItem>
                        <asp:ListItem value='2016'>2016</asp:ListItem>
                        <asp:ListItem value='2015'>2015</asp:ListItem>
                      </asp:DropDownList>
                      <%-- <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator34" runat="server"
                          ControlToValidate="ddlDegreeYr" ErrorMessage="Please enter Year of Passing"
                          ValidationGroup="val1" InitialValue="" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        </span> --%>
                    </div>
                    <%-- <div class="col-lg-4 px-0 mb-3">
                      <asp:TextBox ID="txtDegreeAttempt" runat="server" CssClass="form-control" Maxlength="1"
                        placeholder="No. of Appearance"></asp:TextBox>
                      <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator35" runat="server"
                          ControlToValidate="txtDegreeAttempt" ErrorMessage="Please enter Appearance"
                          ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator14" ValidationGroup="val1"
                          runat="server" ErrorMessage="Enter Valid Attempts" ControlToValidate="txtDegreeAttempt"
                          ValidationExpression="[0-9]{0,3}" Display="Dynamic"></asp:RegularExpressionValidator>
                      </span>
                  </div>--%>
                </div>
              </div>

              <div class="form-grp">
                <div class="label-wid">
                  <label>Aggregate % of Marks </label>
                </div>
                <div class="inputField">
                  <asp:TextBox ID="txtaggregatemark" runat="server" CssClass="form-control"></asp:TextBox>
                  <%--<span class="error">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator36" runat="server"
                      ControlToValidate="txtaggregatemark" ErrorMessage="Please enter Aggregate % of Marks"
                      ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                    </span> --%>

                </div>
              </div>
              <div class="form-grp">
                <div class="label-wid">
                  <label>Have You Qualified </label>
                </div>
                <div class="inputField">
                  <asp:DropDownlist runat="server" ID="ddlqualified" CssClass="form-select"
                    onchange="Qualify(this.value)">
                    <asp:ListItem value="">Select</asp:ListItem>
                    <asp:ListItem value="Yes">Yes</asp:ListItem>
                    <asp:ListItem value="No">No</asp:ListItem>
                  </asp:DropDownlist>
                  <%--<span class="error">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator37" runat="server"
                      ControlToValidate="ddlqualified" ErrorMessage="Please Select Qualified or not"
                      ValidationGroup="val1" SetFocusOnError="true"></asp:RequiredFieldValidator>
                    </span> --%>
                </div>
                <div class="inputField row ml-auto mr-0 mt-3 qualified-fields" style="display: none;">
                  <div class="col-lg-6 pl-lg-0 pr-lg-3 px-0 mb-3">
                    <asp:TextBox ID="txtserialNo" runat="server" placeholder="Serial No" CssClass="form-control">
                    </asp:TextBox>

                  </div>
                  <div class="col-lg-6 px-0 mb-3">
                    <asp:TextBox ID="txtqualifiedscore" runat="server" placeholder="Score" CssClass="form-control">
                    </asp:TextBox>

                  </div>
                </div>
              </div>
              <div class="form-grp qualified-fields" style="display: none;">
                <div class="label-wid">
                  <label>Score Card </label>
                </div>
                <div class="inputField">
                  <div class="custom-file">
                    <asp:HiddenField ID="hdnscorefileexceed" runat="server" ClientIDMode="Static" />
                    <asp:FileUpload ID="scoreUpload" runat="server" ClientIDMode="Static" CssClass="custom-file-input"
                      onchange="return fileValidation(this.id,'lblScoreMsg','hdnscorefileexceed')" />
                    <label class="custom-file-label" for="customFile">Upload Score Card</label>
                  </div>
                  <span class="info"> (In .pdf / .jpeg / .jpg / .png format only)</span>
                  <span class="info">*File size not more than 5MB</span>
                  <div><span class="error">
                      <%-- <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                        ControlToValidate="scoreUpload" ErrorMessage="Please upload Score card" ValidationGroup="val1"
                        SetFocusOnError="true"></asp:RequiredFieldValidator>

                        <asp:RegularExpressionValidator id="RegularExpressionValidator1" runat="server"
                          ErrorMessage="Please upload only pdf/jpeg/jpg/png format" Display="Dynamic"
                          ValidationExpression="(([a-zA-Z]:)|(\\{2}\w+)\$?)(\\(\w[\w].*))+(.pdf|.png|.jpg|.jpeg|.PDF|.PNG|.JPG|.JPEG)$"
                          ValidationGroup="val1" ControlToValidate="scoreUpload" />--%>
                        <asp:Label ID="lblScoreMsg" Text="File size should not exceed 5 MB" style="display:none"
                          runat="server" clientidmode="static"></asp:Label>
                    </span></div>
                </div>
              </div>

            </div>
          </div>
          <div class="tabSection-bg mt-4">
            <div class="col-lg-11 mx-auto mt-3">
              <h5>Other Details</h5>
              <hr>
            </div>
            <div class="row mx-0 mt-5">
              <div class="form-grp">
                <div class="label-wid">
                  <label>Hostel Required<span class="req">*</span> </label>
                </div>
                <div class="inputField" style="align-self: center;">
                  <div class="rowInline">
                    <asp:RadioButtonList runat="server" ID="rbHostel" RepeatDirection="Horizontal" RepeatLayout="Flow">
                      <asp:ListItem Value="Yes">Yes</asp:ListItem>
                      <asp:ListItem Value="No">No</asp:ListItem>
                    </asp:RadioButtonList>
                  </div>
                  <span class="error">
                    <asp:RequiredFieldValidator runat="server" ID="rvHostel" ControlToValidate="rbHostel"
                      ValidationGroup="val1" ErrorMessage="Select Hostel"></asp:RequiredFieldValidator>
                  </span>
                </div>
              </div>
              <div class="form-grp">
                <div class="label-wid">
                  <label>Achievement(s) in Sports<span class="req">*</span> </label>
                </div>
                <div class="inputField" style="align-self: center;">
                  <div class="rowInline">
                    <asp:HiddenField ID="hdnflag" runat="server" Value="1" />
                    <asp:RadioButtonList runat="server" ID="rbInternational" RepeatDirection="Horizontal"
                      RepeatLayout="Flow" onclick="ShowHideSports()" ClientIDMode="Static">
                      <asp:ListItem Value="Yes" Text="Yes"></asp:ListItem>
                      <asp:ListItem Value="No" Text="No"></asp:ListItem>
                    </asp:RadioButtonList>

                  </div>
                  <span class="error">
                    <asp:RequiredFieldValidator runat="server" ID="rvInternational" ControlToValidate="rbInternational"
                      ValidationGroup="val1" ErrorMessage="Select achievements in sports"></asp:RequiredFieldValidator>
                  </span>
                </div>
              </div>
              <%--<div class="form-grp">
                <p>
                  If YES, then the below three sub - fields to be filled by the user:
                </p>
            </div>--%>
            <div class="form-grp" id="div_sports" runat="server" style="display:none">
              <div class="form-grp">
                <div class="label-wid">
                  <label>Levels<span class="req">*</span> </label>
                </div>
                <div class="inputField" style="align-self: center;">
                  <div class="rowInline">
                    <asp:RadioButtonList ID="rbLevel" runat="server" ClientIDMode="Static" RepeatDirection="Horizontal"
                      RepeatLayout="Flow">
                      <asp:ListItem Value="International Level" Text="International Level"></asp:ListItem>
                      <asp:ListItem Value="National Level" Text="National Level"></asp:ListItem>
                      <asp:ListItem Value="State Level" Text="State Level"></asp:ListItem>
                      <asp:ListItem Value="District Level" Text="District Level"></asp:ListItem>
                    </asp:RadioButtonList>


                  </div>
                  <span class="error">
                    <asp:RequiredFieldValidator runat="server" ID="rqlevel" ControlToValidate="rbLevel"
                      ValidationGroup="val1" ErrorMessage="Select Level"></asp:RequiredFieldValidator>
                  </span>
                </div>
              </div>
              <div class="form-grp">
                <div class="label-wid">
                  <label>Game<span class="req">*</span> </label>
                </div>
                <div class="inputField">
                  <asp:DropDownlist runat="server" ID="ddlGame" CssClass="form-select">
                    <asp:ListItem value="">Select</asp:ListItem>
                    <asp:ListItem value="Basket Ball">Basket Ball</asp:ListItem>
                    <asp:ListItem value="Volley Ball">Volley Ball</asp:ListItem>
                    <asp:ListItem value="Foot Ball">Foot Ball</asp:ListItem>
                    <asp:ListItem value="Kabaddi">Kabaddi</asp:ListItem>
                    <asp:ListItem value="Badminton">Badminton</asp:ListItem>
                    <asp:ListItem value="Ball Badminton">Ball Badminton</asp:ListItem>
                    <asp:ListItem value="Hockey">Hockey</asp:ListItem>
                    <asp:ListItem value="Cricket">Cricket</asp:ListItem>
                    <asp:ListItem value="Table Tennis">Table Tennis</asp:ListItem>
                    <asp:ListItem value="Chess">Chess</asp:ListItem>
                    <asp:ListItem value="Kho-Kho">Kho-Kho</asp:ListItem>
                    <asp:ListItem value="Silambam">Silambam</asp:ListItem>
                    <asp:ListItem value="Boxing">Boxing</asp:ListItem>
                    <asp:ListItem value="Weight Lifting">Weight Lifting</asp:ListItem>
                    <asp:ListItem value="Athletics">Athletics</asp:ListItem>
                  </asp:DropDownlist>
                  <span class="error">
                    <asp:RequiredFieldValidator InitialValue="" runat="server" ID="rqgame" ControlToValidate="ddlGame"
                      ValidationGroup="val1" ErrorMessage="Select Game"></asp:RequiredFieldValidator>
                  </span>

                </div>
              </div>


              <div class="form-grp">
                <div class="label-wid">
                  <label>Medal List<span class="req">*</span> </label>
                </div>
                <div class="inputField">
                  <asp:DropDownlist runat="server" ID="ddlmedal" CssClass="form-select">
                    <asp:ListItem value="">Select</asp:ListItem>
                    <asp:ListItem value="Gold">Gold</asp:ListItem>
                    <asp:ListItem value="Silver">Silver</asp:ListItem>
                    <asp:ListItem value="Bronze">Bronze</asp:ListItem>
                    <asp:ListItem value="Winner">Winner</asp:ListItem>
                    <asp:ListItem value="Runner">Runner</asp:ListItem>
                    <asp:ListItem value="Participation">Participation</asp:ListItem>

                  </asp:DropDownlist>
                  <span class="error">
                    <asp:RequiredFieldValidator runat="server" ID="rqmedal" ControlToValidate="ddlmedal"
                      ValidationGroup="val1" ErrorMessage="Select Medal" InitialValue=""></asp:RequiredFieldValidator>
                  </span>

                </div>
              </div>
            </div>

            <div class="form-grp">
              <div class="col-lg-6 ml-auto d-flex justify-content-end px-0">
                <%-- <input type="button" class="btn btn-danger nxt-btn shadow mr-4 btnPrev2" value="Prev">
                  <input type="button" class="btn btn-danger nxt-btn shadow btnNext3" value="Next">--%>
                  <input type="button" class="btn btn-danger nxt-btn shadow mr-4 btnPrev2" value="Prev" />
                  <asp:Button ID="Button2" runat="server" CssClass="btn btn-danger nxt-btn shadow btnNext3" Text="Next"
                    ValidationGroup="val1" CausesValidation="true" ClientIDMode="Static" />

              </div>
            </div>
          </div>
        </div>

        </div>
        <div class="tab-pane payment-content" id="payment" role="tabpanel">
          <div class="tabSection-bg">
            <div class="title-section">
              <h4>Payment</h4>
            </div>
            <div class="hrz-line"></div>
            <div class="row mx-0 mt-5">
              <div class="form-grp">
                <div class="label-wid">
                  <label>Application Fee<span class="req">*</span> </label>
                </div>
                <div class="inputField">
                  <div class="input-group">
                    <div class="input-group-prepend">
                      <div class="input-group-text"><img src="images/registration/rupee.png" style="width: 20px;"></div>
                    </div>
                    <asp:TextBox ID="txtfees" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>

                  </div>
                  <span class="error">
                    <asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidator43" ControlToValidate="txtfees"
                      ValidationGroup="val2" ErrorMessage="Enter Application fees"></asp:RequiredFieldValidator>
                  </span>
                </div>
              </div>
              <div class="form-grp">
                <div class="label-wid">
                  <label>Payment Mode<span class="req">*</span> </label>
                </div>
                <div class="inputField" style="align-self: center;">
                  <div class="rowInline">
                    <%-- <label class="container-lbl">Online
                      <input type="radio" name="payment">
                      <span class="check"></span>
                      </label>
                      <label class="container-lbl">Cash
                        <input type="radio" name="payment">
                        <span class="check"></span>
                      </label>--%>
                      <asp:RadioButtonList ID="rbPaymode" runat="server" ClientIDMode="Static"
                        RepeatDirection="Horizontal" RepeatLayout="Flow">
                       <asp:ListItem Value="Online">Online</asp:ListItem>
                        <asp:ListItem Value="Cash">Cash</asp:ListItem>
                      </asp:RadioButtonList>
                  </div>
                  <span class="error">
                    <asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidator44"
                      ControlToValidate="rbPaymode" ValidationGroup="val2" ErrorMessage="Select payment mode">
                    </asp:RequiredFieldValidator>
                  </span>
                </div>
                <div class="form-grp">
                  <div class="col-lg-6 ml-auto d-flex justify-content-end px-0">
                    <%-- <input type="button" class="btn btn-danger nxt-btn shadow mr-4 btnPrev3" value="Prev">
                      <input type="button" class="btn btn-danger nxt-btn shadow btnNext4" value="Next">--%>

                      <input type="button" class="btn btn-danger nxt-btn shadow mr-4 btnPrev3" value="Prev" />
                      <asp:Button ID="Button3" runat="server" CssClass="btn btn-danger nxt-btn shadow btnNext4"
                        Text="Next" ValidationGroup="val2" CausesValidation="true" ClientIDMode="Static" />

                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="tab-pane upload-content" id="upload" role="tabpanel">
          <div class="tabSection-bg">
            <div class="title-section">
              <h4>Photo & Declaration</h4>
            </div>
            <div class="hrz-line"></div>
            <div class="col-lg-11 mx-auto mt-3">
              <h5>Upload Recent Passport Size Photo<span class="req">*</span> </h5>
              <hr>
            </div>
            <div class="row mx-0 px-4 mt-5 col-lg-12">
              <div class="inputField">
                <div class="custom-file">
                  <asp:HiddenField ID="hdnphotoFileExceed" runat="server" ClientIDMode="Static" />
                  <asp:FileUpload ID="PhotoUpload" runat="server" ClientIDMode="Static" CssClass="custom-file-input"
                    onchange="return fileValidation(this.id,'lblPhotoMsg','hdnphotoFileExceed')" />
                  <label class="custom-file-label" for="customFile">Upload Photo</label>
                </div>
                <span class="info"> (In .jpeg / .jpg / .png format only)</span>
                <span class="info">*File size not more than 5MB</span>
                <div><span class="error">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                      ControlToValidate="PhotoUpload" ErrorMessage="Please upload Photo" ValidationGroup="val3"
                      SetFocusOnError="true"></asp:RequiredFieldValidator>

                    <asp:RegularExpressionValidator id="RegularExpressionValidator2" runat="server"
                      ErrorMessage="Please upload only jpeg/jpg/png format" Display="Dynamic"
                      ValidationExpression="(([a-zA-Z]:)|(\\{2}\w+)\$?)(\\(\w[\w].*))+(.png|.jpg|.jpeg|.PNG|.JPG|.JPEG)$"
                      ValidationGroup="val3" ControlToValidate="PhotoUpload" />
                    <asp:Label ID="lblPhotoMsg" Text="File size should not exceed 5 MB" style="display:none"
                      runat="server" clientidmode="static"></asp:Label>
                  </span></div>
              </div>
            </div>
          </div>
          <div class="tabSection-bg mt-4">
            <div class="col-lg-11 mx-auto mt-3">
              <h5>Declaration </h5>
              <hr>
            </div>
            <div class="row mx-0 mt-2 px-lg-0 px-4">
              <div class="form-grp">
                <p>
                  <asp:CheckBox ID="checkbox1" ClientIDMode="Static"
                    style="height: auto !important; margin-left: -17px;" runat="server" />
                  I / We do hereby declare that the particulars given above are true and correct to the best of my / our
                  knowledge and that I / We shall render ourselves liable for any action to be taken, if the statement
                  is found to be incorrect / false. <br>

                  I / We shall abide by the rules and regulations of the college. I / We understand that fees once paid
                  to the college will not be refunded. We undertake that I / We will not claim refund of fees in the
                  event of voluntary discontinuation of my ward from the college.
                </p>
                <asp:CustomValidator ID="CustomValidator2" runat="server" ValidationGroup="val3"
                  ErrorMessage="Select Declaration to proceed" Font-Size="Small"
                  ClientValidationFunction="ValidateCheckBox" ForeColor="Red"></asp:CustomValidator>

              </div>
            </div>
          </div>
          <div class="tabSection-bg mt-4">
            <div class="col-lg-11 mx-auto mt-3">
              <h5>Please enter the verification code shown below<span class="req">*</span> </h5>
              <hr>
            </div>
            <div class="row mx-0 mt-2">
              <div class="form-grp">
                <div class="label-wid">
                  <label>
                    <asp:Image ID="Image1" ImageUrl="Captcha.aspx" runat="server" /><br />
                  </label>
                </div>
                <div class="col-lg-4 px-0 mb-3">
                  <asp:TextBox ID="txtVerify" autocomplete="off" CssClass="form-control" runat="server"></asp:TextBox>
                  <span class="error">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                      ControlToValidate="txtVerify" ErrorMessage="Please enter verification code" ValidationGroup="val3"
                      SetFocusOnError="true"></asp:RequiredFieldValidator>
                  </span>
                </div>
              </div>

            </div>
            <div class="form-grp">
              <div class="col-lg-6 ml-auto d-flex justify-content-end px-0">
                <%-- <input type="button" class="btn btn-danger nxt-btn shadow mr-4 btnPrev4" value="Prev">
                  <input type="button" class="btn btn-danger nxt-btn shadow" value="Submit"
                    onclick="window.location.href='applicationform-thankyou.aspx'">--%>

                  <input type="button" class="btn btn-danger nxt-btn shadow mr-4 btnPrev4" value="Prev" />
                  <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-danger nxt-btn shadow" Text="Submit"
                    CausesValidation="true" ValidationGroup="val3" OnClientClick="ValidatePage()"
                    OnClick="btnSubmit_Click" ClientIDMode="Static" />
                  <input type="button" class="btn btn-danger nxt-btn shadow" id="bWait" value="Please wait ..."
                    disabled="disabled" style="display:none" />

              </div>
            </div>
          </div>

        </div>

        </div>
        <!-- End: Application Form -->


        <!-- Thank you pop-up -->
        <div id="thankyou" class="overlay-popup-bg" style="display: none;">
          <div class="popup">
            <a class="close" id="closethankyou">×</a>
            <div class="content font-weight-bold my-30">
              <h3>Thanks for applying. We have received your application.</h3>
            </div>
          </div>
        </div>
        <!--=========== END: APPLICATION SECTION ============-->

        </div>

        </div>

        <uc1:Footer runat="server" ID="Footer" />
      </form>
    </body>

    </html>
    <script src="js/jquery.min.js"></script>
    <script src="js/popper.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script src="js/lean-slider.js"></script>
    <script src="js/slick.min.js"></script>
    <script src="js/js.js" type="text/javascript"></script>


    <!-- Plugins js -->
    <script src="assets/new/libs/dropzone/min/dropzone.min.js"></script>
    <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

    <script src="assets/new/js/multiselect-checkbox.js"></script>

    <script>
      Dropzone.autoDiscover = false;

      $(function () {
        $("#dob").datepicker({
          changeMonth: true,
          changeYear: true,
          dateFormat: 'dd/mm/yy',
          yearRange: "-100:+0",
          defaultDate: '01/01/1960',
          maxDate: 0
        });
      });

      var inputField = document.getElementById("dob");
      inputField.addEventListener("keydown", function (event) {
        event.preventDefault();
      });
      inputField.addEventListener("contextmenu", function (event) {
        event.preventDefault();
      });

      function copyTextValue() {

        if (document.getElementById('check1').checked) {
          let text1 = document.getElementById('txtMobileNo').value;
          document.getElementById('txtWhatsApp').value = text1;
          $('#txtMobileNo').change(function () {
            $('#txtWhatsApp').val($(this).val());
          });
        }
        else {
          document.getElementById('txtWhatsApp').value = "";
        }
      }


      function copyAddressValue() {

        if (document.getElementById('check2').checked) {
          let text1 = document.getElementById('txtDoorNo').value;
          let text2 = document.getElementById('txtaddress1').value;
          let text3 = document.getElementById('txtaddress2').value;
          let text4 = document.getElementById('txtVillage').value;
          let text5 = document.getElementById('txtCity').value;
          let text6 = document.getElementById('txtDistrict').value;
          let text7 = document.getElementById('ddlState').value;
          let text8 = document.getElementById('txtpincode').value;

          document.getElementById('txtDoorNo1').value = text1;
          document.getElementById('txtaddress11').value = text2;
          document.getElementById('txtaddress21').value = text3;
          document.getElementById('txtVillage1').value = text4;
          document.getElementById('txtCity1').value = text5;
          document.getElementById('txtDistrict1').value = text6;
          document.getElementById('ddlState1').value = text7;
          document.getElementById('txtpincode1').value = text8;

          $('#txtDoorNo').change(function () {
            $('#txtDoorNo1').val($(this).val());
          });
          $('#txtaddress1').change(function () {
            $('#txtaddress11').val($(this).val());
          });
          $('#txtaddress2').change(function () {
            $('#txtaddress21').val($(this).val());
          });
          $('#txtVillage').change(function () {
            $('#txtVillage1').val($(this).val());
          });
          $('#txtCity').change(function () {
            $('#txtCity1').val($(this).val());
          });
          $('#txtDistrict').change(function () {
            $('#txtDistrict1').val($(this).val());
          });
          $('#ddlState').change(function () {
            $('#ddlState1').val($(this).val());
          });
          $('#txtpincode').change(function () {
            $('#txtpincode1').val($(this).val());
          });
        }
        else {
          document.getElementById('txtDoorNo1').value = "";
          document.getElementById('txtaddress11').value = "";
          document.getElementById('txtaddress21').value = "";
          document.getElementById('txtVillage1').value = "";
          document.getElementById('txtCity1').value = "";
          document.getElementById('txtDistrict1').value = "";
          document.getElementById('ddlState1').value = "";
          document.getElementById('txtpincode1').value = "";
        }
      }

      $("#qualified").change(function () {
        if ($(this).val() == "Yes") {
          $('.qualified-fields').show();


        } else {
          $('.qualified-fields').hide();


        }
      });

      $(function () {
        $('input#communityCertUpload').change(function () {
          if ($(this).val() != "") {
            $(this).css('color', '#000');
            $(this).css('fontSize', '14px');
            $('.communityCertUpload').hide();
          } else {
            $(this).css('color', 'transparent');
            $('.communityCertUpload').show();
          }
        });
        $('input#nativityCertUpload').change(function () {
          if ($(this).val() != "") {
            $(this).css('color', '#000');
            $(this).css('fontSize', '14px');
            $('.nativityCertUpload').hide();
          } else {
            $(this).css('color', 'transparent');
            $('.nativityCertUpload').show();
          }
        });
        $('input#tenmarkUpload').change(function () {
          if ($(this).val() != "") {
            $(this).css('color', '#000');
            $(this).css('fontSize', '14px');
            $('.tenmarkUpload').hide();
          } else {
            $(this).css('color', 'transparent');
            $('.tenmarkUpload').show();
          }
        });
        $('input#elevenmarkUpload').change(function () {
          if ($(this).val() != "") {
            $(this).css('color', '#000');
            $(this).css('fontSize', '14px');
            $('.elevenmarkUpload').hide();
          } else {
            $(this).css('color', 'transparent');
            $('.elevenmarkUpload').show();
          }
        });
        $('input#stateUpload').change(function () {
          if ($(this).val() != "") {
            $(this).css('color', '#000');
            $(this).css('fontSize', '14px');
            $('.stateUpload').hide();
          } else {
            $(this).css('color', 'transparent');
            $('.stateUpload').show();
          }
        });
        $('input#scoreUpload').change(function () {
          if ($(this).val() != "") {
            $(this).css('color', '#000');
            $(this).css('fontSize', '14px');
            $('.stateUpload').hide();
          } else {
            $(this).css('color', 'transparent');
            $('.stateUpload').show();
          }
        });
      })

      $('select[multiple]').multiselect();
    </script>
    <script>


      $(document).ready(function () {
        $(".successPopup").click(function () {
          $("#thankyou").css("display", "block");
        });
        $("#closethankyou").click(function () {
          $("#thankyou").css("display", "none");
        });
      });

      function validatePage1() {
        var flag = window.Page_ClientValidate('UserValidationGroup');
        if ((document.getElementById("<%=divAbledPerson.ClientID %>").style.display == "block") &&
          (document.getElementById("<%=txtdisable.ClientID %>").value == "")) {
          ValidatorEnable(document.getElementById("<%=rvdisable.ClientID %>"), true);
        }
        else {
          ValidatorEnable(document.getElementById("<%=rvdisable.ClientID %>"), false);
        }
        if (document.getElementById("hdnComfileexceed").value == "1") {
          flag = false;
        }
        if ((document.getElementById("<%=ddlnationality.ClientID %>").value == "Others") &&
          (document.getElementById("<%=ddlOthersnationality.ClientID %>").value == "")) {
          ValidatorEnable(document.getElementById("<%=RqOthers.ClientID %>"), true);
        }
        else {
          ValidatorEnable(document.getElementById("<%=RqOthers.ClientID %>"), false);
        }

        return flag;
      }

      function validatePage2() {
        var flag = window.Page_ClientValidate('val');
        if (document.getElementById("hdnNativfileexceed").value == "1") {
          flag = false;
        }
        return flag;
      }
      function ValidatePage() {
        var flag = window.Page_ClientValidate('val3');
        if (document.getElementById("hdnphotoFileExceed").value == "1") {
          flag = false;
        }
        return flag;
      }
      $(document).ready(function () {
        //$(".abledYes").click(function(){
        //    $(".abledDetails").show();
        //});
        //$(".abledNo").click(function(){
        //    $(".abledDetails").hide();
        //});



        $(".btnNext1").click(function () {
          if (validatePage1()) {
            $(".address").addClass('active');
            $(".personal").removeClass('active');
            $('.personal-content').removeClass('active');
            $('.address-content').addClass('active');
          }
          return false;
        });
        $(".btnNext2").click(function () {
          if (validatePage2()) {
            $(".education").addClass('active');
            $(".address").removeClass('active');
            $('.address-content').removeClass('active');
            $('.education-content').addClass('active');
          }
          return false;
        });
        $(".btnNext3").click(function () {
          if (validatePage3()) {
            $(".payment").addClass('active');
            $(".education").removeClass('active');
            $('.education-content').removeClass('active');
            $('.payment-content').addClass('active');
          }
          return false;
        });
        $(".btnNext4").click(function () {
          if (Page_ClientValidate('val2')) {
            $(".upload").addClass('active');
            $(".payment").removeClass('active');
            $('.payment-content').removeClass('active');
            $('.upload-content').addClass('active');
          }
          return false;
        });
        $(".btnPrev1").click(function () {
          $(".address").removeClass('active');
          $(".personal").addClass('active');
          $('.personal-content').addClass('active');
          $('.address-content').removeClass('active');
        });
        $(".btnPrev2").click(function () {
          $(".education").removeClass('active');
          $(".address").addClass('active');
          $('.address-content').addClass('active');
          $('.education-content').removeClass('active');
        });
        $(".btnPrev3").click(function () {
          $(".payment").removeClass('active');
          $(".education").addClass('active');
          $('.education-content').addClass('active');
          $('.payment-content').removeClass('active');
        });
        $(".btnPrev4").click(function () {
          $(".upload").removeClass('active');
          $(".payment").addClass('active');
          $('.payment-content').addClass('active');
          $('.upload-content').removeClass('active');
        });
      });


      $("#Employeestatus").change(function () {
        if ($(this).val() == "yes") {
          $('#otherFieldGroupDiv').show();



        } else {
          $('#otherFieldGroupDiv').hide();


        }
      });
      $("#Employeestatus").trigger("change");



      function Qualify(val) {
        if (val == "Yes") {
          $('.qualified-fields').show();
        }
        else {
          $('.qualified-fields').hide();
        }
      }
      function showothers(val) {
        if (val == "OTHERS") {
          $('.othersHSCboard').show();
        }
        else {
          $('.othersHSCboard').hide();
        }
      }
      function shownationalityothers(val) {
        if (val == "Others") {
          $('.othersnationality').show();
        }
        else {
          $('.othersnationality').hide();
        }
      }
      function ValidateDisablechkbox(sender, args) {
        var chkyes = document.getElementById("<%=ChkYes.ClientID %>").checked;
        var chkno = document.getElementById("<%=ChkNo.ClientID %>").checked;

        if (chkyes == false && chkno == false) {
          isValid = false;
          document.getElementById("<%=lblchkerr.ClientID %>").style.display = "block";
        }
        else {
          document.getElementById("<%=lblchkerr.ClientID %>").style.display = "none";
          isValid = true;
        }
        args.IsValid = isValid;
      }
      function ShowDisable() {
        document.getElementById("<%=lblchkerr.ClientID %>").style.display = "none";
        var divAbledPerson = document.getElementById("<%=divAbledPerson.ClientID %>");

        var chkyes = document.getElementById("<%=ChkYes.ClientID %>").checked;
        var chkno = document.getElementById("<%=ChkNo.ClientID %>").checked;
        if (chkyes == true) {
          document.getElementById("<%=divAbledPerson.ClientID %>").style.display = "block";
        }
        else {
          document.getElementById("<%=divAbledPerson.ClientID %>").style.display = "none";
        }
      }

      function ValidateCheckBox(sender, args) {
        if (document.getElementById("checkbox1").checked == true) {
          args.IsValid = true;
        } else {
          args.IsValid = false;
        }
      }
      function validatePage3() {
        var flag = window.Page_ClientValidate('val1');
        //  <%--if ((document.getElementById("<%=ddlqualified.ClientID %>").value == "Yes") &&
        //   (document.getElementById("<%=scoreUpload.ClientID %>").value == "")) {
        //   ValidatorEnable(document.getElementById("<%=RequiredFieldValidator2.ClientID %>"), true);
        // }
        // else {
        //   ValidatorEnable(document.getElementById("<%=RequiredFieldValidator2.ClientID %>"), false);
        // } --%>

        if (document.getElementById("hdntenthfileexceed").value == "1") {
          flag = false;
        }
        if (document.getElementById("hdnelevenfileexceed").value == "1") {
          flag = false;
        }
        if (document.getElementById("hdnHSCfileexceed").value == "1") {
          flag = false;
        }
        if (document.getElementById("hdnscorefileexceed").value == "1") {
          flag = false;
        }
        if (document.getElementById("<%=hdnflag.ClientID %>").value == "1") {
          ValidatorEnable(document.getElementById("<%=rqlevel.ClientID %>"), true);
          ValidatorEnable(document.getElementById("<%=rqgame.ClientID %>"), true);
          ValidatorEnable(document.getElementById("<%=rqmedal.ClientID %>"), true);
        }
        else {
          ValidatorEnable(document.getElementById("<%=rqlevel.ClientID %>"), false);
          ValidatorEnable(document.getElementById("<%=rqgame.ClientID %>"), false);
          ValidatorEnable(document.getElementById("<%=rqmedal.ClientID %>"), false);
        }
        //if (flag == true ) return true;
        //else return false;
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
      $('[id^=txtWhatsApp]').keypress(validateNumber);
      //$('[id^=txtNationality]').keypress(validateName);
      $('[id^=txtCaste]').keypress(validateName);
      $('[id^=txtfname]').keypress(validateName);
      $('[id^=txtfOccupation]').keypress(validateName);
      $('[id^=txtmname]').keypress(validateName);
      $('[id^=txtmOccupation]').keypress(validateName);
      $('[id^=txtpincode]').keypress(validateNumber);
      $('[id^=txtpincode1]').keypress(validateNumber);
      $('[id^=txtFatherMobileno]').keypress(validateNumber);
      $('[id^=txtParentMobileno]').keypress(validateNumber);
      $('[id^=txtTotalMarks]').keypress(validateNumber);
      $('[id^=txtTotalMark]').keypress(validateNumber);
      $('[id^=txtSSLCAttempt]').keypress(validateNumber);
      $('[id^=txtHSCAttempts]').keypress(validateNumber);
      $('[id^=txtScore1]').keypress(validateNumber);
      $('[id^=txtScore2]').keypress(validateNumber);
      $('[id^=txtScore3]').keypress(validateNumber);
      $('[id^=txtScore4]').keypress(validateNumber);
      $('[id^=txtScore5]').keypress(validateNumber);
      $('[id^=txtScore6]').keypress(validateNumber);
      $('[id^=txtMax1]').keypress(validateNumber);
      $('[id^=txtMax2]').keypress(validateNumber);
      $('[id^=txtMax3]').keypress(validateNumber);
      $('[id^=txtMax4]').keypress(validateNumber);
      $('[id^=txtMax5]').keypress(validateNumber);
      $('[id^=txtMax6]').keypress(validateNumber);



      $(".custom-file-input").on("change", function () {
        var fileName = $(this).val().split("\\").pop();
        $(this).siblings(".custom-file-label").addClass("selected").html(fileName);
      });

      function ShowHideSports() {
        var radioButtons = document.getElementsByName("rbInternational");
        var cnt = 0;
        for (var x = 0; x < radioButtons.length; x++) {
          if (radioButtons[x].checked && (radioButtons[x].value == "Yes")) {
            cnt = 1;
            break;
          }
        }
        if (cnt == 0) {
          document.getElementById("<%=hdnflag.ClientID %>").value = "0";
          document.getElementById("<%=div_sports.ClientID %>").style.display = "none";
        }
        else {
          document.getElementById("<%=hdnflag.ClientID %>").value = "1";
          document.getElementById("<%=div_sports.ClientID %>").style.display = "flex";
        }
      }


      //Size limitation for each file - max. size not to be more than 5MB
      function fileValidation(id, errlbl, hdnID) {
        var fileInput = document.getElementById(id);
        var filePath = fileInput.value;

        // Allowing file type 
        var files = fileInput.files;
        var file = files[0];
        var size = parseFloat(files[0].size / 1024).toFixed(2);
        var r = (size / 1024).toFixed(2);

        if (r > 5) {
          document.getElementById(errlbl).style.display = "block";
          document.getElementById(hdnID).value = "1";
          return false;
        }
        else {
          document.getElementById(errlbl).style.display = "none";
          document.getElementById(hdnID).value = "0";
          return true;
        }
      }

      function calHSCPercent(val) {
        if (val != '') {
          HSCDetails(val);
        }
      }

      function HSCDetails(val) {
        var val1 = document.getElementById("txtScore1").value;
        var val2 = document.getElementById("txtScore2").value;
        var val3 = document.getElementById("txtScore3").value;
        var val4 = document.getElementById("txtScore4").value;
        var val5 = document.getElementById("txtScore5").value;
        var val6 = document.getElementById("txtScore6").value;

        if (val2 != "" && val3 != "" && val4 != "" && val5 != "" && val6 != "") {
          $.ajax({
            type: "POST",
            url: "applicationtest.aspx/HSCDetails",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            data: '{stval1: "' + val1 + '" , stval2: "' + val2 + '", stval3: "' + val3 + '", stval4: "' + val4 + '", stval5: "' + val5 + '", stval6: "' + val6 + '"}',
            success: OnSuccessHSC,
            failure: function (response) {
              alert(response.d);
            }
          });
        }
      }

      function OnSuccessHSC(response) {
        var items = response.d;
        //alert("items");
        if (items != "") {
          var itemarr = items.split("##");
          var tot = itemarr[0];
          var perc = itemarr[1];
          $('#txtTotalMark').val(tot);
          $('#txtHSCPer').val(perc);
        }
        else {
          // $('#txtHSCPer').val("");
        }
      }

      function calSSLCPercent(val) {
        if (val != '') {
          SSLCDetails(val);
        }
      }

      function SSLCDetails(val) {
        if (val != '') {
          $.ajax({
            type: "POST",
            url: "applicationtest.aspx/SSLCDetails",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            data: '{stval: "' + val + '"}',
            success: OnSuccess,
            failure: function (response) {
              alert(response.d);
            }
          });
        }
      }

      function OnSuccess(response) {
        var perc = response.d;
        if (perc != "") {
          $('#txtSSLCPer').val(perc);
        }
        else {
          // $('#txtSSLCPer').val("");
        }
      }
    </script>