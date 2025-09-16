
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact - Periyar Pharma</title>
    <link rel="icon" href="assets-new/img/fav.png">
    <meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
   <link rel="canonical" href="https://periyarpharma.in/Contact.aspx" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://periyarpharma.in/Contact.aspx">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
   <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
  
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://periyarpharma.in/Contact.aspx">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <link rel="stylesheet" type="text/css" href="assets-new/css/aos.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/jquery.fancybox.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/swiper.min.css">
    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/style.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/contact.css">
    <!-- <link rel="stylesheet" type="text/css" href="assets-new/css/academic.css"> -->

        <!-- Google tag (gtag.js) --> 
        <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
        <script> 
        window.dataLayer = window.dataLayer || []; function gtag(){dataLayer.push(arguments);} gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY'); 
        </script>

        <style>
            .g-recaptcha{
    transform:scale(0.77);-webkit-transform:scale(0.77);transform-origin:0 0;-webkit-transform-origin:0 0;
}
        </style>
        <script src="https://www.google.com/recaptcha/api.js" async defer></script>
  
</head>
<body>
  <form id="form1" runat="server">
    <uc:header ID="header" runat="server" />
    <div class="contact-section pt-5 pb-4">
        <div class="container pt-3 ">
            <div class="heading mb-4">
                <h2 class="page-heading-type1 ">GET IN TOUCH</h2>
            </div>

            <div class="row">
                <div class="col-xxl-6 col-lg-6">
                    <div class="mx-xxl-auto ms-lg-auto contact-max-width">
                    <div class="contact-layer-box py-4 px-md-5 px-4" data-aos="fade-in" data-aos-duration="1500">
                       
                        <div class="college-adrs text-start pb-4">
                            <h2>Periyar College of Pharmaceutical Sciences</h2>
                            <p class="mb-0">Periyar Centenary Educational Complex,<br>
                                K. Sathanoor Main Road, Tiruchirappalli.<br>
                                Tamil Nadu - 620021 <br>
                                India
                            </p>
                            </div>
                            <a href="mailto:periyarcps@gmail.com " class="contact-info-text">
                                <img src="assets-new/img/mail-fll-icon-1.svg" class="me-2">
                                <span class="ps-1">periyarcps@gmail.com</span>
                            </a>
                            <div class="d-flex align-items-start pt-4" class="">
                                <img src="assets-new/img/phone-fill-icon-1.svg" class="me-2">
                                <div class="ps-1">
                                    <a href="tel:+9104312459911" class="contact-info-text">+91 - 0431 - 2459911</a>
                                    <br>
                                    <a href="tel:+9104312456677" class="contact-info-text">+91 - 0431 - 2456677</a>
                                    <br>
                                    <a href="tel:+917708368880" class="contact-info-text">+91 - 77083 68880</a>
                                </div>
                            </div>
                        
                    </div>
                    <div class="d-flex justify-content-end py-3 align-items-center pe-3 ">
                        <a href="https://www.facebook.com/share/19zPiMwarz/?mibextid=wwXIfr" target="_blank" ><img src="assets-new/img/facebook-white.svg"></a>
                        <a href="https://www.instagram.com/periyarcps?igsh=MTByc2xiZXhja2NxaQ%3D%3D&utm_source=qr" target="_blank" class="ms-5 text-white"><i class="bi bi-instagram" ></i></a>
                        <!-- <a href="" target="_blank"><img src="assets-new/img/youtube-white.svg"></a> -->
                   </div>
                </div>
                </div>
                <div class="col-lg-1"></div>
                <div class="col-xxl-5 col-lg-5 mx-lg-0 mx-auto col-md-10 col-11 footer-right">
                    <div class="contact-form row px-4 pt-5 pb-4" data-aos="slide-up" data-aos-duration="1500">
                       
                            <div class="col-lg-12 col-md-6 col-12 mb-4">
                              <div class="form-group input-margin ">
                                <label class="form-label form-label-white" >Name</label>
                                <asp:TextBox ID="TxtName" runat="server"  CssClass="input-txt form-control"  ></asp:TextBox>
                                <span class="error">
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ValidationGroup="Val"  ValidationExpression="^[a-zA-Z'.\s]{3,54}" ControlToValidate="TxtName" ErrorMessage="Enter valid name"  Display="Dynamic" ></asp:RegularExpressionValidator>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ValidationGroup="Val" ErrorMessage="Enter name"  ControlToValidate="TxtName" Display="Dynamic" ></asp:RequiredFieldValidator>
                              </span>
                              </div>
                            </div>
                            <div class="col-lg-12 col-md-6 col-12 mb-4">
                              <div class="form-group input-margin ">
                                <label class="form-label form-label-white" >Contact Number</label>
                                <asp:TextBox ID="TxtMobileno" runat="server"  CssClass="input-txt form-control" ></asp:TextBox>
                                <span class="error">
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ValidationGroup="Val" ErrorMessage="Enter valid contact number" ForeColor="Red" ControlToValidate="TxtMobileno" ValidationExpression="[0-9]{8,13}"  Display="Dynamic" ></asp:RegularExpressionValidator>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ValidationGroup="Val" ErrorMessage="Enter contact number"  ControlToValidate="TxtMobileno"  Display="Dynamic"></asp:RequiredFieldValidator>
                              </span>
                              </div>
                            </div>
                            <div class="col-lg-12 col-md-6 col-12 mb-4">                
                                          <div class="form-group input-margin ">
                                            <label class="form-label form-label-white" >Email ID</label>
                                <asp:TextBox ID="TxtEmailid" runat="server"   CssClass="input-txt form-control" ></asp:TextBox>
                                <span class="error">
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ValidationGroup="Val" ControlToValidate="TxtEmailid" ErrorMessage="Enter valid email id"  ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic"  ></asp:RegularExpressionValidator>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ValidationGroup="Val" ErrorMessage="Enter email id"  ControlToValidate="TxtEmailid"  Display="Dynamic"></asp:RequiredFieldValidator>
                              </span>
                             
                            </div>
                            </div>
                            <div class="col-lg-12 col-md-12 col-12 mb-4">
                              <div class="form-group input-margin ">
                            <label class=" textarea-label mb-2">Message Here</label>
                            <span class="error">
                                <asp:TextBox ID="TxtMessage" runat="server" textmode="MultiLine"    CssClass=" form-control" ></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"  ErrorMessage="Enter message" ValidationGroup="Val"  ControlToValidate="TxtMessage" Display="Dynamic" ></asp:RequiredFieldValidator>
                              </span>
                              
                            </div>
                            </div>
                        <div class="col-lg-8  mb-4">
                    <label class="col-lg-12 px-0 textarea-label text-left f-14"> Verify the captcha below </label>
                    <div class="col-lg-12 d-flex justify-content-between pl-0">
                        <div class="g-recaptcha" data-sitekey='6Ld3x2QrAAAAAOIZz26Frk3_N0ZOIj1ch5y-I1dc' data-callback="recaptchaVerified" ></div>
                           
                    </div>
                    <span class="Error-msg error" id="captchaError"  style="display: none; margin-top: -11px;">Verify captcha</span>
                    
                              </div>
                              <div style="display: none;">
                                <input type="text" name="hiddenField" id="hiddenField" style="display:none;">
                              </div>
                           
                              <div >
                                <asp:Button ID="Button1" runat="server" CssClass="submit-btn" style="cursor:pointer" OnClick="Button1_Click"  Text="Submit" OnClientClick="if (validatePage()) { this.value='Please wait..'; this.style.display='none'; document.getElementById('bntplswait').style.display = 'block'; } else { return false; }"  />
                                <asp:Button ID="bntplswait" runat="server" name="submit" value="Please wait.." Text="Please wait.." Style="display:none" class="submit-btn" disabled />
                              </div>
                            </div>
                             
                                 
                                </div>
                             
                           
                         
                    </div>


                
                </div>

                <img src="assets-new/img/contact-cirlce.png" class="right-circle">
                <img src="assets-new/img/left-box-contact.png" class="left-side-img">
                <img src="assets-new/img/right-side-box-contact.png" class="right-top-img">
            </div>

            <div class="btm-circle-img ps-md-5">
              <img src="assets-new/img/contact-cirlce.png" class="col-xl-3 ">
            </div>   
    <div class="footer-btm ">
      <div class="col-11 mx-auto">
        <div class="row ">
          <div class="col-lg-4 col-md-8  disclaimer text-md-start text-center">
              <p class="mb-0 py-md-1 py-1">
                &copy;
                    <script type="text/javascript">
                    var today = new Date()
                    var year = today.getFullYear()
                    document.write(year)
                    </script> Periyar College of pharmaceutical sciences
              </p>
              
           </div>
           <div class="col-lg-4 col-md-12 text-center">
      
           <a href="https://periyarpharma.in/privacy-policy.aspx" class="py-md-1 py-1 d-block" target="_blank">Privacy Policy</a> 
        </div>
      
           <div class="col-lg-4 col-md-4 text-md-end text-center">
             
                 <a href="https://duffldigital.com/" class="py-md-1 py-1 d-block" target="_blank">DUFFL DIGITAL</a> 
            
           </div>
          </div>
      </div>
     </div>
     <div class="modal popup-type-modal" id="thnkovr" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"  runat="server">
      <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
          
          <div class="modal-body text-center">
              <div class="text-end">
             <button type="button" class="close" id="submitpopupclose" data-bs-dismiss="modal" aria-label="Close">
              <span>&times;</span>
            </button>
          </div>
          <span class="tick-icon"><i class="bi bi-check-circle text-success"></i></span>
          <h3 class="response-text"><asp:Label ID="lblmesg" runat="server" Width="100%"></asp:Label></h3>
          </div>
          
        </div>
      </div>
    </div>
  </form>
  
  <script src="assets-new/js/jquery.min.js"></script> 
  <script src="assets-new/js/aos.js"></script>
  <script src="assets-new/js/bootstrap-bundle.min.js"></script>
  <script src="assets-new/js/jquery.fancybox.min.js"></script>
  <script src="assets-new/js/swiper.min.js"></script>
  <script src="assets-new/js/script.js"></script>

  <script>
    AOS.init({
      once:true,
    })
    if (window.history.replaceState) {
    window.history.replaceState(null, null, window.location.href);
}
  function validatePage() {

var flag = Page_ClientValidate('Val');
  var response = grecaptcha.getResponse();
  var errorMessage = document.getElementById('captchaError');                       
      if (response.length === 0) {
          // alert('length ok');
          // reCAPTCHA not verified, show error message
          flag = false;
          errorMessage.style.display = 'block';  // Show the error message
          
      } else {
          // reCAPTCHA verified, hide error message if it's showing
          errorMessage.style.display = 'none';
      }

    const mobile = document.getElementById('TxtMobileno').value.trim(); // Trim spaces
    const firstDigit = mobile.substring(0, 1); // Get the first character using substring
 
 
        if(firstDigit == '0' || firstDigit == '1' || firstDigit == '2' || firstDigit == '3' || firstDigit == '4' || firstDigit == '5'){
               $("#RegularExpressionValidator2").show();
               flag = false;
        }
  

//alert(flag);
return flag;
}

    </script>

    

         
<script>

  document.addEventListener("DOMContentLoaded", function () {
    var phoneInput = document.getElementById('<%= TxtMobileno.ClientID %>');

    phoneInput.addEventListener('keypress', function (e) {
        // Prevent non-numeric input
        if (!/^\d$/.test(e.key)) {
            e.preventDefault();
        }

        // Prevent input if already 10 digits
        if (phoneInput.value.length >= 10) {
            e.preventDefault();
        }
    });
});
    
</script>   



<script>
  document.getElementById('<%= TxtName.ClientID %>').addEventListener('keypress', function (e) {
      if (!/^[A-Za-z ]+(\.)?$/.test(e.key)) {
          e.preventDefault();
      }
  });
</script>
   <script>
     $("#submitpopupclose").click(function () {
            $("#thnkovr").hide();
        });
    $('input').focus(function(){
    $(this).parents('.form-group').addClass('focused');
    });

          $('input').blur(function(){
    var inputValue = $(this).val();
    if ( inputValue == "" ) {
    $(this).removeClass('filled');
    $(this).parents('.form-group').removeClass('focused');  
    } else {
    $(this).addClass('filled');
    }
    });
   </script>
</body>
</html>