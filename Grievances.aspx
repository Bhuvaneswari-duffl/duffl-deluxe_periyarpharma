

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="grievances.aspx.cs" Inherits="grievances" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Grievance - Periyar Pharma</title>
    <link rel="icon" href="assets-new/img/fav.png">
    <meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
  
       <link rel="canonical" href="https://periyarpharma.in/Grievances.aspx" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://periyarpharma.in/Grievances.aspx">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
   <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
  
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://periyarpharma.in/Grievances.aspx">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <link rel="stylesheet" type="text/css" href="assets-new/css/aos.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/jquery.fancybox.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/swiper.min.css">
    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/style.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/header.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/grievance.css">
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

    <section class="banner-section" data-aos="fade-in" data-aos-duration="1500">
        <div class="banner-section-inner">
        <img src="assets-new/img/grienvancebanner.jpg" class="img-fluid">
        <div class="overlay"></div>
        <div class="banner-container ">
            <div class="banner-content ">
                <h1 class="mb-0" data-aos="slide-up" data-aos-duration="2000">GRIEVANCE ONLINE</h1>
               
            </div>
        </div>
         </div>
       </section>

       <div class="col-11 mx-auto grievance-container" >
               <div class="row p-3" data-aos="slide-up" data-aos-duration="1000">
                <div class="col-lg-7 grievance-content ps-lg-5  pt-md-3">
                    <h2 class="h2 title ">PERIYAR PHARMA ONLINE GRIEVANCE CELL </h2>
                    <div class="redressal">
                       <h3 class="mb-1">Grievance Redressal Cell</h3>
                       <p>The Grievance Redressal Cell attempts to address genuine problems and complaints of students whatever be the nature of the problem. Students are encouraged to use the suggestion boxes placed on different sections of the campus to express constructive suggestions and grievances. They may also approach the members of the cell or any of their other teachers as is comfortable to them.</p>
                   
                       <p>Students may also express their grievances online by filling out the form below. </p>
                       <p>Students are requested to note that making a complaint is serious and therefore they are to use this power in a responsible manner. At the same time, the college assures students that once a complaint is made, it will be treated with sensitivity and confidentiality. </p>
                       <h3 class="mb-1">Co-ordinator </h3>
                       <P>Dr. S. Karpagam Kumara Sundari</P>
                   
                       <h3 class="mb-1">Members</h3>
                       <p>Dr. S. Shakila Banu / Mr. C. Rajesh </p>
                       </div>
                </div>
                 <div class="col-lg-5">
                    <div class="form row px-4 pt-5 pb-4">
                        <div class="col-lg-12 col-md-6 col-12 mb-4">
                           <div class="form-group input-margin ">
                            <label class="form-label form-label-white" >Name</label>
                               <asp:TextBox ID="txtName" runat="server" 
                                               autocomplete="off" class="form-control" ></asp:TextBox>
                                <span class="err"><asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" CssClass="error" ValidationGroup="Val" 
                                       Display="Dynamic" ControlToValidate="txtName" ErrorMessage="Enter name"></asp:RequiredFieldValidator>
                       
                                </span>
                           </div>
                        </div>
                        <div class="col-lg-12 col-md-6 col-12 mb-4">
                           <div class="form-group input-margin ">
                            <label class="form-label form-label-white" >Course</label>
                               <asp:TextBox ID="txtCourse" runat="server" CssClass="input-txt form-control" 
                                               autocomplete="off"  ></asp:TextBox>
                              <span>
                         
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" CssClass="error" ValidationGroup="Val" 
                                       Display="Dynamic" ControlToValidate="txtCourse" ErrorMessage="Enter course"></asp:RequiredFieldValidator>
                       
                                </span>          
                           </div>
                        </div>
                        <div class="col-lg-12 col-md-6 col-12 mb-4">
                           <div class="form-group input-margin ">
                            <label class="form-label form-label-white" >Phone Number</label>
                                <asp:TextBox ID="txtPhoneNo" runat="server" CssClass="input-txt form-control" 
                                               autocomplete="off" ></asp:TextBox>
                                               
                              <span>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator7" runat="server" CssClass="error" ValidationGroup="Val" ErrorMessage="Enter valid contact number"  ControlToValidate="txtPhoneNo"  ValidationExpression="^\d{10}$"  Display="Dynamic" ></asp:RegularExpressionValidator>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" CssClass="error" ValidationGroup="Val" 
                                       Display="Dynamic" ControlToValidate="txtPhoneNo" ErrorMessage="Enter phone number"></asp:RequiredFieldValidator>

                                     
                       
                                </span>                         
                           </div>
                        </div>
                        <div class="col-lg-12 col-md-6 col-12 mb-4">
                           <div class="form-group input-margin ">
                            <label class="form-label form-label-white" >Email ID</label>
                                <asp:TextBox ID="txtEmailId" runat="server" CssClass="input-txt form-control" 
                                               autocomplete="off" ></asp:TextBox>
                          <span><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" CssClass="error" ValidationGroup="Val" 
                                       Display="Dynamic" ControlToValidate="txtEmailId" ErrorMessage="Enter email id"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" 
                     runat="server" ValidationGroup="Val" CssClass="error" Display="Dynamic" 
                     ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ControlToValidate="txtEmailId" ErrorMessage="Enter valid email id"></asp:RegularExpressionValidator>
   
                                </span>                              
                           </div>
                        </div>
                        <div class="col-lg-12 col-md-6 col-12 mb-4">
                            <div class="form-group input-margin ">
                                <label class="form-label form-label-white" >Details</label>
                                <asp:TextBox ID="txtDetails" runat="server" CssClass="input-txt form-control" 
                                             autocomplete="off" ></asp:TextBox>
             <span><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" CssClass="error" ValidationGroup="Val" 
                                     Display="Dynamic" ControlToValidate="txtDetails" ErrorMessage="Enter details"></asp:RequiredFieldValidator>
                     
                              </span>                                 
                            </div>
                         </div> 
                        <div class="col-lg-12 col-md-6 col-12 mb-4">
                            <p class=" form-label-2">Type of Complaint</p>
                           <div class="label-txt txt radiobtn d-flex flex-wrap align-items-center justify-content-between me-xl-4 me-3">
                             
                              <input type="radio" id="test1" name="radio-group" runat="server" value="1" checked>
                              <label for="test1">Academic</label> 
                              <input type="radio" id="test2" name="radio-group" runat="server" value="2">
                              <label for="test2">Infrastructural</label>    
                              <input type="radio" id="test3" name="radio-group" runat="server" value="3">
                               <label for="test3">Other (Please Specify)</label>                    
                           </div>
                        </div>
                         
                        <div class="col-12">
                            <div class="label-txt txt">
                                <asp:TextBox ID="txtOthers" runat="server" CssClass="input-txt form-control mb-4" placeholder="Others" ClientIDMode="Static"
                                             autocomplete="off" style="display:none" ></asp:TextBox>
                            </div>
                         </div> 
                        
                          <div class="col-lg-8  mb-4">
                    <label class="form-label-2 mb-1"> Verify the captcha below </label>
                    <div class="col-lg-12 d-flex justify-content-between pl-0">
                        <div class="g-recaptcha" data-sitekey='6Ld3x2QrAAAAAOIZz26Frk3_N0ZOIj1ch5y-I1dc' data-callback="recaptchaVerified" ></div>
                           
                    </div>
                    <span class="Error-msg error" id="captchaError"  style="display: none; margin-top: -11px;">Verify captcha</span>
                    
                </div>
                         <div class="col-12 d-flex align-items-center">
                            <asp:Button ID="btnSend" runat="server" CssClass="sub form-btn me-2" Text="Submit" OnClick="btnSend_Click"
                            OnClientClick="if (validatePage()) { this.value='Please wait..'; this.style.display='none'; document.getElementById('bntplswait').style.display = 'block'; document.getElementById('btnReset').style.display='none'; } else { return false; }" />
                        <asp:Button ID="bntplswait" runat="server" Text="Please wait.." Style="display:none;color: #ffffff96;" class="submit-btn px-2 me-2" disabled />
                            <asp:Button ID="btnReset" runat="server" CssClass="sub form-btn me-2" Text="Reset" ClientIDMode="Static" />
                         
         
                        </div>
  
   
                     </div>
                 </div>
               </div>
       </div>
       
      
                <!-- Modal -->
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
<div class="mt-5"></div>

<uc2:footer ID="footer" runat="server" />
</form>


       <script src="assets-new/js/jquery.min.js"></script> 
       <script src="assets-new/js/aos.js"></script>
       <script src="assets-new/js/bootstrap-bundle.min.js"></script>
       <script src="assets-new/js/jquery.fancybox.min.js"></script>
       <script src="assets-new/js/swiper.min.js"></script>
<script src="assets-new/js/script.js"></script>
<script> AOS.init(); </script>

       <script>
if (window.history.replaceState) {
    window.history.replaceState(null, null, window.location.href);
}
function validatePage() {
    var flag = Page_ClientValidate('Val'); // Validate all ASP.NET controls in 'Val' group

  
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


    const mobile = document.getElementById('txtPhoneNo').value.trim(); // Trim spaces
    const firstDigit = mobile.substring(0, 1); // Get the first character using substring
 


    
    
 
        if(firstDigit == '0' || firstDigit == '1' || firstDigit == '2' || firstDigit == '3' || firstDigit == '4' || firstDigit == '5'){
               $("#RegularExpressionValidator7").show();
               flag = false;
        }
    


   

    return flag;
}







        document.addEventListener("DOMContentLoaded", function () {
    var phoneInput = document.getElementById('<%= txtPhoneNo.ClientID %>');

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
        document.getElementById('<%= txtName.ClientID %>').addEventListener('keypress', function (e) {
            if (!/^[A-Za-z ]+(\.)?$/.test(e.key)) {
                e.preventDefault();
            }
        });
      </script>
       <script>
        $("#submitpopupclose").click(function () {
            $("#thnkovr").hide();
        });
        $("#btnReset").click(function (event) {
            event.preventDefault();
            $("#txtName").val("");
            $("#txtCourse").val("");
            $("#txtPhoneNo").val("");
            $("#txtEmailId").val("");
            $("#txtDetails").val("");
            $("#txtOthers").val("");
            $("#txtAnswer").val("");
            $("input").removeClass('filled');
    $("input").parents('.form-group').removeClass('focused');  
    $('.error').hide();
    refreshcaptcha();
        });

        $("input[type='radio']").change(function () {
            if ($(this).val() == "3") {
                $("#txtOthers").show();

                
            }
            else {
                $("#txtOthers").hide();
            }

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