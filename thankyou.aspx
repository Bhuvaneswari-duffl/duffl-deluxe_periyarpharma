<%@ Page Language="C#" AutoEventWireup="true" CodeFile="thankyou.aspx.cs" Inherits="thankyou" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Periyarpharma</title>
<link href="images/fav.png" rel="shortcut icon" />
<meta name="viewport" content="width=device-width, user-scalable=no" />

<link href="https://fonts.googleapis.com/css?family=Montserrat:400,700" rel="stylesheet">
<link href="https://fonts.googleapis.com/css?family=Oswald:400,700" rel="stylesheet">
<link href="css/font-awesome.css" rel="stylesheet" />

<!--lean slider start-->
<link rel="stylesheet" href="css/lean.css" type="text/css" />
<!--lean slider end-->
<link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
<link href="assets-new/css/style.css" rel="stylesheet" />
<link href="css/responsive.css" rel="stylesheet" />
<link rel="stylesheet" type="text/css" href="assets-new/css/header.css">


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

      <uc:header ID="header" runat="server" />  
<!--=========== BANNER ============-->
<div class="regi-banner">
  <img src="images/registration/banner.png">
  <div class="vert-cnt">
    <h4>APPLICATION FORM DETAILS</h4>
  </div>
</div>
<!--=========== END: BANNER ============-->

<div class="overall-bg pt-5">



  <!--=========== LOGIN SECTION ============-->
    <div class="form-bg col-lg-9 col-xl-7 col-sm-11 col-11 mx-auto px-0 mt-0">
        <div class="title-section">
            <h4 style="text-transform: unset;">Thanks for Applying</h4>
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
              <label>Date</label>
            </div>
            <div class="inputField">
              <span class="form-control"><asp:Label ID="lblDate" runat="server"></asp:Label> </span>
            </div>
          </div>
 

          <div class="form-grp justify-content-center">
<%--            <input type="button" name="btnsubmit" value="Print" class="submit-btn mr-2 w-auto px-2 f-15">
            <input type="button" name="btnsubmit" value="Cancel" class="submit-btn w-auto px-2 f-15">--%>
               <asp:Button ID="btnPrint" runat="server" CssClass="submit-btn mr-2 w-auto px-2 f-15" Text="Print" OnClick="btnPrint_Click" CausesValidation="false" />
                <asp:Button ID="btnCancel" Text="Cancel" CssClass="submit-btn w-auto px-2 f-15" runat="server" CausesValidation="false"
                    OnClick="btnCancel_Click" />
          </div>
        </div>
    </div>
  <!--=========== END: LOGIN SECTION ============-->

</div>

<uc2:footer runat="server" ID="footer" />
</form>
<script src="js/jquery.min.js"></script>
<script src="js/popper.min.js"></script>
<script src="assets-new/js/bootstrap-bundle.min.js"></script>
<script src="js/lean-slider.js"></script>
<script src="js/slick.min.js"></script>
<script src="js/js.js" type="text/javascript"></script>
<script src="assets-new/js/script.js"></script>

<script>
     $(function () {
		   $(".toggle_pwd").click(function () {
			   $(this).toggleClass("fa-eye-slash fa-eye");
			  var type = $(this).hasClass("fa-eye") ? "text" : "password";
			   $(".toggle_pwd_txt").attr("type", type);
		   });
		});
</script>
</body>
</html>
