<%@ Page Language="C#" AutoEventWireup="true" CodeFile="share-recruitment.aspx.cs" Inherits="share_recruitment" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Share Recruitment - Periyar Pharma</title>
<link href="images/fav.png" rel="shortcut icon" />
<meta name="viewport" content="width=device-width, user-scalable=no" />


<meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
<meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

        <link rel="canonical" href="https://periyarpharma.in/share-recruitment.aspx" />
<!-- Open Graph / Facebook -->
<meta property="og:type" content="website">
<meta property="og:url" content="https://periyarpharma.in/share-recruitment.aspx">
<meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
<meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
<meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">

<!-- Twitter -->
<meta property="twitter:card" content="summary_large_image">
<meta property="twitter:url" content="https://periyarpharma.in/share-recruitment.aspx">
<meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
<meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">


      <!-- <link href="css/bootstrap.min.css" rel="stylesheet"> -->
      <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
      <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
      <!-- <link href="css/style.css" rel="stylesheet" /> -->
      <!-- <link href="assets/css/style.css" rel="stylesheet" /> -->
      <link href="assets-new/css/style.css" rel="stylesheet" />
      <link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
  

      <link href="assets-new/css/proud-alumni.css" rel="stylesheet" />


     
      <link href="css/font-awesome.css" rel="stylesheet" />

      <!--lean slider start-->
      <link rel="stylesheet" href="css/lean.css" type="text/css" />
      <!--lean slider end-->



      <link href="assets-new/css/enrollment-form.css" rel="stylesheet" />
 <!-- Google tag (gtag.js) --> 
 <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
 <script> 
 window.dataLayer = window.dataLayer || []; function gtag(){dataLayer.push(arguments);} gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY'); 
 </script>
      <style>
        .overlay::after{
      background: linear-gradient(196deg, #ffffff36 0%, #183054 100%)
        }
        .popup-close-btn1{
          border: 0px;
    outline: 0px;
    font-size: 22px;
    background: transparent;
        }
      </style>
</head>

<body>
    <form id="form1" runat="server">
      <uc:header ID="header" runat="server" />   
      <section class="banner-section" data-aos="fade-in" data-aos-duration="1500">
        <div class="banner-section-inner">
        <img src="assets-new/img/entrolment-banner.jpg" class="img-fluid">
        <div class="overlay"></div>
        <div class="banner-container ">
            <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
                <h1 class="mb-0 text-white" >Share Recruitment</h1>
               
            </div>
        </div>
         </div>
       </section>


<div class="col-lg-9 col-xl-7 col-md-10 col-sm-10 mx-auto create-account mt-5 mb-5">
  <div class="card shadow">
      <div class="card-header">
          <h5 class="pt-0 pb-0">Welcome to Periyar Pharma Alumni</h5>
          <!-- <p class="mb-3">Login with your email & password</p> -->
          <div class="bottom-line"></div>

      </div>
      <div class="card-body">
          
          <!-- <p class="mt-3 mb-2 f-14">You can also log in using any of the below methods</p> -->

          <div class="row mx-0 tag-btn mb-3 mt-4 d-flex justify-content-center">
            <div class="enroll col-xl-3 col-lg-4 col-sm-4 col-5">
              <input name="EO2" type="button" id="EO2" class="btn btn-dark book-btn-slot-new E02" onclick="window.location.href='enrollment-form.aspx'" value="Enrollment Form">
            </div>
             <span id="EPline2" class="col-sm-1 E02 E02_1 col-1"><span class="line"></span></span>
             <div class="share-rec col-xl-3 col-lg-4 col-sm-4 col-5 active">
                <input name="PO3" type="button" id="PO3" class="btn btn-dark book-btn-slot-new P03" onclick="window.location.href='share-recruitment.aspx'" value="Share Recruitment">
              </div>
        </div>

          <div id="login22" class="col-xl-12 col-lg-12 mx-auto login2 mt-4 px-0">
              <div class="form-group row mx-0">
                <div class="form-list__row col-md-12 col-lg-6">
                  <label>Name <span class="text-danger">*</span></label>
                  <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                  autocomplete="off"></asp:TextBox>
          <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                     ValidationGroup="btn" Display="Dynamic" ControlToValidate="txtName"
                     ErrorMessage="Enter your name"></asp:RequiredFieldValidator>
                 <asp:RegularExpressionValidator ID="regv" runat="server"
                     ControlToValidate="txtName" ValidationGroup="btn"
                     ValidationExpression="^[a-zA-Z'.\s]{3,54}"
                     ErrorMessage="Enter your valid name" Display="Dynamic">
                 </asp:RegularExpressionValidator></span>
                </div>
                     
              <div class="form-list__row col-md-12 col-lg-6">
                <label>E-mail Id <span class="text-danger">*</span></label>
                <asp:TextBox ID="txtEmailId" runat="server" CssClass="form-control"
                autocomplete="off"></asp:TextBox>
        <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ValidationGroup="btn" Display="Dynamic"
                    ControlToValidate="txtEmailId" ErrorMessage="Enter your Email Id">
                </asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2"
                    runat="server" ValidationGroup="btn" Display="Dynamic"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    ControlToValidate="txtEmailId"
                    ErrorMessage="Please Enter Valid Email Id">
                </asp:RegularExpressionValidator></span>
                </div>


              <div class="form-list__row col-md-12 col-lg-6">
                <label>Mobile Number <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtMobileNo" runat="server" CssClass="form-control" maxlength="10"
                                                autocomplete="off"></asp:TextBox>
                                         <span class="error">
                                             <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                                    ValidationGroup="btn" Display="Dynamic"
                                                    ControlToValidate="txtMobileNo" ErrorMessage="Enter your mobile number">
                                                </asp:RequiredFieldValidator>--%></span>
              </div>


              <div class="form-list__row col-md-12 col-lg-6">
                <label>Company Contact No. <span class="text-danger">*</span></label>
              <asp:TextBox ID="txtCompanyContactNo" runat="server" CssClass="form-control" maxlength="10"
                                                autocomplete="off"></asp:TextBox>
                                         <span class="error"><%--<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                                                    ValidationGroup="btn" Display="Dynamic"
                                                    ControlToValidate="txtCompanyContactNo" ErrorMessage="Enter your Company Contact No">
                                                </asp:RequiredFieldValidator>--%></span>
                </div>
              <div class="form-list__row col-md-12 col-lg-6">
                <label>Company Name <span class="text-danger">*</span></label>
                <asp:TextBox ID="txtCompanyName" runat="server" CssClass="form-control"
                autocomplete="off"></asp:TextBox>
       <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                   ValidationGroup="btn" Display="Dynamic" ControlToValidate="txtCompanyName"
                   ErrorMessage="Enter your company name"></asp:RequiredFieldValidator>
             </span>
              </div>


              <div class="form-list__row col-md-12 col-lg-6">
                <label>Company E-mail Id <span class="text-danger">*</span></label>
           <asp:TextBox ID="txtCompanyEmailId" runat="server" CssClass="form-control"
                                                autocomplete="off"></asp:TextBox>
                                         <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                                    ValidationGroup="btn" Display="Dynamic"
                                                    ControlToValidate="txtCompanyEmailId" ErrorMessage="Enter your company Email Id">
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1"
                                                    runat="server" ValidationGroup="btn" Display="Dynamic"
                                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                                    ControlToValidate="txtCompanyEmailId"
                                                    ErrorMessage="Please Enter Valid company Email Id">
                                                </asp:RegularExpressionValidator></span>
              </div>


              <div class="form-list__row col-md-12 col-lg-6">
                <label>Designation <span class="text-danger">*</span></label>
      <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control"
                                                 autocomplete="off"></asp:TextBox>
                                       <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server"
                                                    ValidationGroup="btn" Display="Dynamic" ControlToValidate="txtDesignation"
                                                    ErrorMessage="Enter your designation"></asp:RequiredFieldValidator>
                                              </span>
              </div>
              <div class="form-list__row col-md-12 col-lg-6">
                <label>Monthly Renumeration <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtMonthly" runat="server" CssClass="form-control" maxlength="10"
                                                autocomplete="off"></asp:TextBox>
                                  
              </div>
             
              <!--<div class="form-list__row col-md-12 col-lg-6">
                <label>Upload JD</label>
                <div class="custom-file">
                  <asp:FileUpload id ="flJD" runat="server" CssClass="custom-file-input" onchange="return fileValidation()" /> 
                  <%-- <input type="file" name="flJD" id="flJD" class="custom-file-input" onchange="return fileValidation()">      --%>
                
                <label class="custom-file-label" for="customFile" style="position: absolute;">Choose file</label>
              </div>
              <span style="font-size: 12px;
              font-style: italic;">(.pdf format size not more than 5mb)</span>
             </div>-->


             <div class="form-list__row col-md-12 col-lg-12">
              <label>Job Description <span class="text-danger">*</span></label>
              <asp:TextBox ID="txtJobDetails" runat="server" CssClass="form-control" TextMode="MultiLine"
                                                 autocomplete="off"></asp:TextBox>
                                              <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server"
                                                    ValidationGroup="btn" Display="Dynamic" ControlToValidate="txtJobDetails"
                                                    ErrorMessage="Enter your job details"></asp:RequiredFieldValidator>
                                              </span>
            </div>
           

             <div class="form-list__row col-md-12 text-center">
              <asp:Button ID="btnSend" runat="server" CssClass="submit-btn" Text="Submit" ValidationGroup="btn" OnClientClick="return valid();"
              CausesValidation="true" OnClick="btnSend_Click" ClientIDMode="Static" />
              </div>


              </div>
          </div>


          
          
      </div>
  </div>
</div>
<!-- <div id="thankyou" class="overlay-popup-bg">
  <div class="popupform col-lg-4 col-sm-5 col-11">
      <a class="close" id="closethankyou">&times;</a>
      <div class="content font-weight-bold my-30">
          <h3>Your form has been submitted!</h3>
      </div>
  </div>
</div> -->


<div class="modal fade  overlay-popup-bg" id="confirmpopupModal" runat="server" tabindex="-1" role="dialog" aria-labelledby="confirm-popupModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content bg-white pt-3">
        <div class="mx-3 text-end">
            <button type="button" class="close popup-close-btn1" id="close" data-dismiss="modal">
              <i class="bi bi-x-circle-fill"></i>
            </button>
          </div>
      
      <div class="modal-body text-center font-weight-bold mb-3">
        <h4>Thank You!</h4>
        <p>Your details have been submitted successfully</p>
      
      </div>
    </div>
    </div>
  </div>
  
  <uc2:footer ID="footer" runat="server" />

<script src="js/jquery.min.js"></script>
<script src="js/lean-slider.js"></script>
<script src="js/slick.min.js"></script>
<script src="assets-new/js/bootstrap-bundle.min.js"></script>
<script src="js/js.js" type="text/javascript"></script>
<script src="assets-new/js/script.js"></script>
<script src="assets/js/pagination.js"></script>
<script src="assets/js/jquery.magnific-popup.js"></script>

<script>  AOS.init();</script>
<script>
    $('#close').click(function () {
        $("#confirmpopupModal").removeClass('show');
        $("#confirmpopupModal").attr("style", "display:none");
       
          });
  $('#confirm-popup').click(function(e) {
        swal({
          // title: 'Are you sure?',
          text: "Are you sure you want to share?",
          type: 'warning',
          buttons:{
            confirm: {
              text : 'Yes',
              className : 'btn btn-success'
            },
            cancel: {
              visible: true,
              className: 'btn btn-danger'
            }
          }
        }).then((Delete) => {
          if (Delete) {
            swal({
              // title: 'Shared Successfully!',
              text: 'Shared Successfully!',
              icon: "success",
              type: 'success',
              buttons : {
                confirm: {
                  className : 'btn btn-success'
                }
              }
            });
          } else {
            swal.close();
          }
        });
      });
</script>
<script>
    $(document).ready(function(){
        $("select").change(function(){
            $(this).find("option:selected").each(function(){
                var optionValue = $(this).attr("value");
                if(optionValue){
                    $(".box").not("." + optionValue).hide();
                    $("." + optionValue).show();
                } else{
                    $(".box").hide();
                }
            });
        }).change();
    });

    $(".custom-file-input").on("change", function() {
      var fileName = $(this).val().split("\\").pop();
      $(this).siblings(".custom-file-label").addClass("selected").html(fileName);
    });

    var swiper = new Swiper('.placementSlider', {
        slidesPerView: 1,
        // effect: 'coverflow',
        // autoplay: {
        //     delay: 4000,
        //     disableOnInteraction: false,
        // },
        // loop: true,
    });
</script>
      <script> 
        function fileValidation() { 
            var fileInput =  
                document.getElementById('flJD'); 
              
            var filePath = fileInput.value; 
          
            // Allowing file type 
            var allowedExtensions =  
                    /(\.pdf|\.PDF)$/i; 
              
            if (!allowedExtensions.exec(filePath)) { 
                // document.getElementById("lblResErr").innerText = "Please upload resume in doc or pdf format";
                alert('Please upload file in pdf format');
                fileInput.value = ''; 
                return false; 
            }  
            else  
            { 
              var files = fileInput.files;
               var file = files[0];
                var size = parseFloat(files[0].size / 1024).toFixed(2);
                var r = (size / 1024).toFixed(2);
              
                if (r >= 5) {
                    alert("File size is too high , please select file lesser than 1 MB");
                    document.getElementById("flJD").value = null;
                   return false; 
                }
                else {
                    return false; 
                    
                }
            } 
        } 
    </script>

<script>
  function validatePage() {
       var flag = window.Page_ClientValidate('btn');
        return flag;
    } 
     function valid() {

         if (!validatePage()) {
             return false;
        }
        else {
           
            if (validatePage()) {
                  $("#btnSend").val("Please wait..");
                   //this.value = 'Please wait..'; this.style.display = 'none'; getElementById('bWait').style.display = '';
                    return true;
                }
                else {
                    return false;

                }
        }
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
    };
    function isAlfa(evt) {
        evt = (evt) ? evt : window.event;
        var charCode = (evt.which) ? evt.which : evt.keyCode;
       
        if (charCode == 46)
            return true;
        if (charCode > 32 && (charCode < 65 || charCode > 90) && (charCode < 97 || charCode > 122)) {
            return false;
        }
        
        return true;
    }
    $('[id^=txtMobileNo]').keypress(validateNumber);
    $('[id^=txtMonthly]').keypress(validateNumber);
    $('[id^=txtCompanyContactNo]').keypress(validateNumber);
    $('[id^=txtName]').keypress(isAlfa);
     $('[id^=txtDesignation]').keypress(isAlfa);
</script>
        <!-- <script>
             $('.upcoming-tab').click(function(){
                $('.upcoming-tab').addClass('active'); 
                $('.completed-tab').removeClass('active');
                $('#upcoming-webinars').show();
                $('#completed-webinars').hide();
            });
            $('.completed-tab').click(function(){
                $('.upcoming-tab').removeClass('active'); 
                $('.completed-tab').addClass('active');
                $('#upcoming-webinars').hide();
                $('#completed-webinars').show();
            });
        </script> -->

        <script>
          $(document).ready(function () {
                $(".successPopup").click(function () {
                    $("#thankyou").css("display", "block");
                });
                $("#closethankyou").click(function () {
                    $("#thankyou").css("display", "none");
                });
            });

           function copyTextValue() {

if(document.getElementById('check1').checked){
    let text1 = document.getElementById('txtMobileNo').value;        
    document.getElementById('txtWhatsApp').value = text1;
    $('#txtMobileNo').change(function() {
    $('#txtWhatsApp').val($(this).val());
});
}
else{
    document.getElementById('txtWhatsApp').value = "";
}    
}


$(".custom-file-input").on("change", function() {
      var fileName = $(this).val().split("\\").pop();
      $(this).siblings(".custom-file-label").addClass("selected").html(fileName);
    });
          </script>
        <script>


            $(document).ready(function() {
    
                 // add this code after popup JS file is included
    
                $.magnificPopup.instance.next = function() {    
    
                    // if index is not last, call parent method
    
                    if($.magnificPopup.instance.index < $.magnificPopup.instance.items.length - 1) {
    
                        // You may call parent ("original") method like so:
    
                        $.magnificPopup.proto.next.call(this /*, optional arguments */);
    
                    }
    
                };
    
                $.magnificPopup.instance.prev = function() {
    
                    // if index is not first, call parent method
    
                    if($.magnificPopup.instance.index > 0) {
    
                        // You may call parent ("original") method like so:
    
                        $.magnificPopup.proto.prev.call(this /*, optional arguments */);
    
                    }
    
                };
    
    
    
                $.magnificPopup.instance.toggleArrows = function() {
    
                    // if index is not last, show the Next-Image Arrow Button:
    
                    if($.magnificPopup.instance.index < $.magnificPopup.instance.items.length - 1) {
    
                        $(".mfp-arrow-right").show();
    
                    }
    
                    // if index is last, hide the Next-Image Arrow Button:
    
                    if($.magnificPopup.instance.index == $.magnificPopup.instance.items.length - 1) {
    
                        $(".mfp-arrow-right").hide();
    
                    }
    
    
    
                    // if index is not first, show the Previous-Image Arrow Button:
    
                    if($.magnificPopup.instance.index > 0) {
    
                        $(".mfp-arrow-left").show();
    
                    }
    
                    // if index is first, hide the Previous-Image Arrow Button:
    
                    if($.magnificPopup.instance.index == 0) {
    
                        $(".mfp-arrow-left").hide();
    
                    }
    
                };
    
    
    
                $.magnificPopup.instance.updateItemHTML = function() {
    
                    $.magnificPopup.instance.toggleArrows();
    
                    // You may call parent ("original") method like so:
    
                    $.magnificPopup.proto.updateItemHTML.call(this /*, optional arguments */);
    
                };
    
                $('.zoom-gallery1').magnificPopup({
    
                    delegate: 'a',
    
                    type: 'image',
    
                    closeOnContentClick: false,
    
                    closeBtnInside: false,
    
                    mainClass: 'mfp-with-zoom mfp-img-mobile',
    
                    image: {
    
                        verticalFit: true,
    
                        // titleSrc: function(item) {
    
                        //     return item.el.attr('title') + ' &middot; <a class="image-source-link" href="'+item.el.attr('data-source')+'" target="_blank">image source</a>';
    
                        // }
    
                    },
    
                    gallery: {
    
                        enabled: true
    
                    },
    
                    zoom: {
    
                        enabled: true,
    
                        duration: 300, // don't foget to change the duration also in CSS
    
                        opener: function(element) {
    
                            return element.find('img');
    
                        }
    
                    }
    
                    
    
                });
                $('.zoom-gallery2').magnificPopup({
    
    delegate: 'a',
    
    type: 'image',
    
    closeOnContentClick: false,
    
    closeBtnInside: false,
    
    mainClass: 'mfp-with-zoom mfp-img-mobile',
    
    image: {
    
        verticalFit: true,
    
        // titleSrc: function(item) {
    
        //     return item.el.attr('title') + ' &middot; <a class="image-source-link" href="'+item.el.attr('data-source')+'" target="_blank">image source</a>';
    
        // }
    
    },
    
    gallery: {
    
        enabled: true
    
    },
    
    zoom: {
    
        enabled: true,
    
        duration: 300, // don't foget to change the duration also in CSS
    
        opener: function(element) {
    
            return element.find('img');
    
        }
    
    }
    
    
    
    });
    $('.zoom-gallery3').magnificPopup({
    delegate: 'a',
    type: 'image',
    closeOnContentClick: false,
    closeBtnInside: false,
    mainClass: 'mfp-with-zoom mfp-img-mobile',
    image: {
        verticalFit: true,
        // titleSrc: function(item) {
        //     return item.el.attr('title') + ' &middot; <a class="image-source-link" href="'+item.el.attr('data-source')+'" target="_blank">image source</a>';
        // }
    },
    gallery: {
        enabled: true
    },
    zoom: {
        enabled: true,
        duration: 300, // don't foget to change the duration also in CSS
        opener: function(element) {
            return element.find('img');
        }
    }
});
$('.zoom-gallery4').magnificPopup({
    delegate: 'a',
    type: 'image',
    closeOnContentClick: false,
    closeBtnInside: false,
    mainClass: 'mfp-with-zoom mfp-img-mobile',
    image: {
        verticalFit: true,
        // titleSrc: function(item) {
        //     return item.el.attr('title') + ' &middot; <a class="image-source-link" href="'+item.el.attr('data-source')+'" target="_blank">image source</a>';
        // }
    },
    gallery: {
        enabled: true
    },
    zoom: {
        enabled: true,
        duration: 300, // don't foget to change the duration also in CSS
        opener: function(element) {
            return element.find('img');
        }
    }
});
$('.zoom-gallery5').magnificPopup({
    delegate: 'a',
    type: 'image',
    closeOnContentClick: false,
    closeBtnInside: false,
    mainClass: 'mfp-with-zoom mfp-img-mobile',
    image: {
        verticalFit: true,
        // titleSrc: function(item) {
        //     return item.el.attr('title') + ' &middot; <a class="image-source-link" href="'+item.el.attr('data-source')+'" target="_blank">image source</a>';
        // }
    },
    gallery: {
        enabled: true
    },
    zoom: {
        enabled: true,
        duration: 300, // don't foget to change the duration also in CSS
        opener: function(element) {
            return element.find('img');
        }
    }
});
$('.zoom-gallery6').magnificPopup({
    delegate: 'a',
    type: 'image',
    closeOnContentClick: false,
    closeBtnInside: false,
    mainClass: 'mfp-with-zoom mfp-img-mobile',
    image: {
        verticalFit: true,
        // titleSrc: function(item) {
        //     return item.el.attr('title') + ' &middot; <a class="image-source-link" href="'+item.el.attr('data-source')+'" target="_blank">image source</a>';
        // }
    },
    gallery: {
        enabled: true
    },
    zoom: {
        enabled: true,
        duration: 300, // don't foget to change the duration also in CSS
        opener: function(element) {
            return element.find('img');
        }
    }
});
                
    
            });
    
        </script>
        <!-- <script>
         $(document).ready(function() {


                var $videoSrc;  
                $('.video-btn').click(function() {
                    $videoSrc = $(this).data( "src" );
                });
                console.log($videoSrc);

                $('#myModal').on('shown.bs.modal', function (e) {
                    
                $("#video").attr('src',$videoSrc + "?autoplay=1&amp;modestbranding=1&amp;showinfo=0" ); 
                })
                
                $('#myModal').on('hide.bs.modal', function (e) {
                    $("#video").attr('src',$videoSrc); 
                }) 
                
            });
        </script> -->

    <script>
        //sidemenu bar
        function openNav() {
            document.getElementById("mySidenav").style.width = "260px";
        }
        function closeNav() {
            document.getElementById("mySidenav").style.width = "0";
        }
    </script>
    <script>
        jQuery(function($) {
      
        // Function which adds the 'animated' class to any '.animatable' in view
        var doAnimations = function() {
            
            // Calc current offset and get all animatables
            var offset = $(window).scrollTop() + $(window).height(),
                $animatables = $('.animatable');
            
            // Unbind scroll handler if we have no animatables
            if ($animatables.length == 0) {
            $(window).off('scroll', doAnimations);
            }
            
            // Check all animatables and animate them if necessary
                $animatables.each(function(i) {
            var $animatable = $(this);
                    if (($animatable.offset().top + $animatable.height() - 20) < offset) {
                $animatable.removeClass('animatable').addClass('animated');
                    }
            });
        
            };
        
        // Hook doAnimations on scroll, and trigger a scroll
            $(window).on('scroll', doAnimations);
        $(window).trigger('scroll');
        
        });

        $(document).ready(function () {
            $(".successPopup").click(function () {
                $("#success").css("display", "block");
            });
            $("#closethankyou").click(function () {
                $("#success").css("display", "none");
            });
        });
    </script>
</form>

</body>
</html>