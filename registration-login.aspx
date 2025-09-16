<%@ Page Language="C#" AutoEventWireup="true" CodeFile="registration-login.aspx.cs" Inherits="registration_login" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Periyarpharma</title>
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
<link href="css/font-awesome.css" rel="stylesheet" />

<!--lean slider start-->
<link rel="stylesheet" href="css/lean.css" type="text/css" />
<!--lean slider end-->


<link rel="stylesheet" href="css/common.css" type="text/css" />
<link rel="stylesheet" href="css/registration-login.css" type="text/css" />

<link href="css/slick.css" rel="stylesheet" />

 <!-- Google tag (gtag.js) --> 
 <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
 <script> 
 window.dataLayer = window.dataLayer || []; function gtag(){dataLayer.push(arguments);} gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY'); 
 </script>

</head>

<body>
      <form id="form1" runat="server">
        <uc:header ID="header" runat="server" />  

<!--=========== BANNER ============-->
<section class="banner-section" data-aos="fade-in" data-aos-duration="1500">
  <div class="banner-section-inner">
  <img src="assets-new/img/entrolment-banner.jpg" class="img-fluid">
  <div class="overlay"></div>
  <div class="banner-container ">
      <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
          <h1 class="mb-0 text-white" >APPLICATION FORM DETAILS</h1>
         
      </div>
  </div>
   </div>
 </section>


<!--=========== END: BANNER ============-->

<div class="overall-bg">



  <!--=========== LOGIN SECTION ============-->
    <div class="login-section col-lg-9 col-xl-8 col-sm-9 col-11 mx-auto">
        <div class="title-section">
            <h4>Login</h4>
        </div>
        <div class="hrz-line"></div>
        <p style="font-size: 14px;">
          <b>Note:</b>  Please use your Application No. received in Mail as Username and Registered Mobile Number as Password 
        </p>
        <img class="login-icon" src="images/registration/login-icon.png">
        <div class="form-section col-lg-6 mx-auto">
            <div class="form-group mb-3">
                 <asp:TextBox ID="txtName" CssClass="form-control" placeholder=" Username" runat="server"></asp:TextBox>
                 <span class="error"><asp:RequiredFieldValidator ID="reqv" runat="server" ControlToValidate="txtName" ValidationGroup="val" ErrorMessage="Please enter your username" Display="Dynamic"></asp:RequiredFieldValidator>
                     </span>

            </div>
            <div class="form-group" style="position: relative;">
                <asp:TextBox ID="txtPassword" CssClass="form-control toggle_pwd_txt" placeholder=" Password" TextMode="Password" runat="server"></asp:TextBox>

                <span id="toggle_pwd" class="fa fa-fw fa-eye-slash field-icon toggle_pwd"></span>
                 <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ValidationGroup="val" ControlToValidate="txtPassword" ErrorMessage="Please enter your password" Display="Dynamic"></asp:RequiredFieldValidator>
</span> 
            </div>
            <div class="text-alignright">
                <asp:Button ID="btnlogin" CssClass="submit-btn" runat="server" Text="Submit" OnClick="btnlogin_Click" ValidationGroup="val" 
                    OnClientClick=" if (validatePage() ) { this.value='Please wait..';this.style.display='none';getElementById('bWait').style.display = ''; }"/>
                <input type="button" class="submit-btn" id="bWait" value="Please wait.." disabled="disabled" style="display:none"/>
            </div>
        <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
        </div>
    </div>
  <!--=========== END: LOGIN SECTION ============-->

</div>


<uc2:footer runat="server" ID="footer" />

<script src="js/jquery.min.js"></script>
<script src="js/popper.min.js"></script>
<script src="js/bootstrap.min.js"></script>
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

    function validatePage() {
        var flag = window.Page_ClientValidate('val');

            return flag;
    } 
</script>
</form>
</body>
</html>