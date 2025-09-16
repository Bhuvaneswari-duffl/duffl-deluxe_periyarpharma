<%@ Page Language="C#" AutoEventWireup="true" CodeFile="paymentfailed.aspx.cs" Inherits="paymentfailed" %>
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

<link rel="stylesheet" href="css/bootstrap.min.css" />
<link rel="stylesheet" href="css/common.css" type="text/css" />
<link rel="stylesheet" href="css/registration.css" type="text/css" />

<link href="css/slick.css" rel="stylesheet" />
<script>
  (function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){
  (i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o),
  m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m)
  })(window,document,'script','https://www.google-analytics.com/analytics.js','ga');

  ga('create', 'UA-87758058-1', 'auto');
  ga('send', 'pageview');

</script>
<style>
  .f-15 {
    font-size: 15px;
  }
  .form-control {
    width: 100%;
    height: 35px;
    /* border: none;
    background: #eee; */
  }
</style>
</head>

<body>
    <form id="Form1" runat="server">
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
              <!-- <li class=" ">
                <a href="https://periyarpharma.in/registration-form.aspx" class="admmissionBox"> Admission 2024 - 2025 </a>
                </li> -->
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
<!-- <div class="regi-banner">
  <img src="images/registration/banner.png">
  <div class="vert-cnt">
    <h4>APPLICATION FORM DETAILS</h4>
  </div>
</div> -->
<!--=========== END: BANNER ============-->

<div class="overall-bg pt-5">



  <!--=========== LOGIN SECTION ============-->
    <div class="form-bg col-lg-9 col-xl-7 col-sm-11 col-11 mx-auto px-0 mt-0">
        <div class="title-section">
            <h4 style="text-transform: unset;">Sorry, your payment has failed. Please retry</h4>
        </div>
        <div class="hrz-line mt-3"></div>
        <div class="form-section">
          <div class="form-grp">
            <div class="label-wid">
              <label>Applicant No.</label>
            </div>
            <div class="inputField">
              <span class="form-control"><asp:Label ID="lblApplnNo" runat="server"></asp:Label></span>
            </div>
          </div>
          <div class="form-grp">
            <div class="label-wid">
              <label>Applicant Name</label>
            </div>
            <div class="inputField">
              <span class="form-control"><asp:Label ID="lblApplicantName" runat="server"></asp:Label> </span>
            </div>
          </div>
          <div class="form-grp">
            <div class="label-wid">
              <label>Applied For</label>
            </div>
            <div class="inputField">
              <span class="form-control"> <asp:Label ID="lblAppliedFor" runat="server"></asp:Label></span>
            </div>
          </div>
          <div class="form-grp">
            <div class="label-wid">
              <label>Payment Mode</label>
            </div>
            <div class="inputField">
              <span class="form-control"><asp:Label ID="lblPaymentMode" runat="server"></asp:Label></span>
            </div>
          </div>

          <div class="form-grp">
            <div class="label-wid">
              <label>Applicant Fees</label>
            </div>
            <div class="inputField">
              <span class="form-control"> Rs. <asp:Label ID="lblApplicationFees" runat="server">.00</asp:Label></span>
            </div>
          </div>
          <div class="form-grp">
            <div class="label-wid">
              <label>Transaction Status</label>
            </div>
            <div class="inputField">
              <span class="form-control">Payment Error</span>
            </div>
          </div>
     
          <div class="form-grp">
            <div class="label-wid">
              <label>Date</label>
            </div>
            <div class="inputField">
              <span class="form-control"><asp:Label ID="lblDate" runat="server"></asp:Label> </span>
            </div>
          </div>
 

          <div class="form-grp justify-content-center">
<%--            <input type="button" name="btnsubmit" value="Print" class="submit-btn mr-2 w-auto px-2 f-15">
            <input type="button" name="btnsubmit" value="Cancel" class="submit-btn w-auto px-2 f-15">--%>
               <asp:Button ID="btnPrint" runat="server" CssClass="submit-btn mr-2 w-auto px-2 f-15" Text="Print" style="display: none;" OnClick="btnPrint_Click" CausesValidation="false" />
                <asp:Button ID="btnCancel" Text="Cancel" CssClass="submit-btn w-auto px-2 f-15" style="display: none;" runat="server" CausesValidation="false"
                    OnClick="btnCancel_Click" />
          </div>
        </div>
    </div>
  <!--=========== END: LOGIN SECTION ============-->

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

<script>
     $(function () {
		   $(".toggle_pwd").click(function () {
			   $(this).toggleClass("fa-eye-slash fa-eye");
			  var type = $(this).hasClass("fa-eye") ? "text" : "password";
			   $(".toggle_pwd_txt").attr("type", type);
		   });
		});
</script>