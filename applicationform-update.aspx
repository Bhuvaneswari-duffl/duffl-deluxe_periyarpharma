<%@ Page Language="C#" AutoEventWireup="true" CodeFile="applicationform-update.aspx.cs" Inherits="thankyou" %>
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
<link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
<link href="css/responsive.css" rel="stylesheet" />
<link rel="stylesheet" href="css/common.css" type="text/css" />
<link rel="stylesheet" href="css/registration-login.css" type="text/css" />

<link href="css/slick.css" rel="stylesheet" />
<script>
  (function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){
  (i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o),
  m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m)
  })(window,document,'script','https://www.google-analytics.com/analytics.js','ga');

  ga('create', 'UA-87758058-1', 'auto');
  ga('send', 'pageview');

</script>
</head>

<body>
  <uc:header ID="header" runat="server" />  
<!--=========== BANNER ============-->
<div class="regi-banner">
  <img src="images/registration/banner.png">
  <div class="vert-cnt">
    <h4>APPLICATION FORM DETAILS</h4>
  </div>
</div>
<!--=========== END: BANNER ============-->

<div class="overall-bg">



  <!--=========== LOGIN SECTION ============-->
    <div class="login-section col-lg-9 col-xl-7 col-sm-11 col-11 mx-auto">
        <div class="title-section">
            <h4 style="text-transform: unset;">Thank you!</h4>
        </div>
        <div class="hrz-line"></div>
        <img class="login-icon h-auto mt-4" src="images/registration/check.png">
        <h5>Details have been updated successfully.</h5>
        <!-- <h6>Your Application No is: <span>XXXX12874</span></h6>
        <p>Login with your Application No. to Complete your Admission Form.</p>
        <div class="text-alignright text-center cnt-btn my-4">
          <input type="button" class="submit-btn" value="Login" onclick="window.location.href='registration-login.aspx'">
      </div> -->
    </div>
  <!--=========== END: LOGIN SECTION ============-->

</div>


<form id="Form1" runat="server">
  <uc2:footer runat="server" ID="footer" />
</form>
<script src="js/jquery.min.js"></script>
<script src="js/popper.min.js"></script>
<script src="assets-new/js/bootstrap-bundle.min.js"></script>
<script src="js/lean-slider.js"></script>
<script src="js/slick.min.js"></script>
<script src="js/js.js" type="text/javascript"></script>
<script src="assets-new/js/script.js"></script>
</body>
</html>

