<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Login</title>
<link href="https://periyarpharma.in/images/fav.png" rel="shortcut icon" />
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



<!-- <link href="css/bootstrap.min.css" rel="stylesheet"> -->
<link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
<link href="assets-new/css/style.css" rel="stylesheet" />
<link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
<!-- <link href="css/style.css" rel="stylesheet" />
<link href="assets/css/style.css" rel="stylesheet" /> -->
<link href="css/webinars.css" rel="stylesheet" />


<link href="assets-new/css/proud-alumni.css" rel="stylesheet" />
<link rel="stylesheet" type="text/css" href="assets/css/magnific-popup.css" />
<link href="css/responsive.css" rel="stylesheet" />

<link href="css/font-awesome.css" rel="stylesheet" />

<!--lean slider start-->
<link rel="stylesheet" href="css/lean.css" type="text/css" />
<!--lean slider end-->

<link href="css/slick.css" rel="stylesheet" />



<link href="assets-new/css/enrollment-form.css" rel="stylesheet" />
 <!-- Google tag (gtag.js) --> 
 <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
 <script> 
 window.dataLayer = window.dataLayer || []; function gtag(){dataLayer.push(arguments);} gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY'); 
 </script>
</head>

<body>
    <form id="form1" runat="server">
      <uc:header ID="header" runat="server" />   
      <section class="banner-section" data-aos="fade-in" data-aos-duration="1500">
        <div class="banner-section-inner">
        <img src="assets-new/img/facilities/fac-banner.jpg" class="img-fluid">
        <div class="overlay"></div>
        <div class="banner-container ">
            <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
                <h1 class="mb-0 text-white" >Login</h1>
               
            </div>
        </div>
         </div>
       </section>
<div class="col-lg-7 col-xl-6 col-md-10 col-sm-10 mx-auto create-account mt-5 mb-5">
  <div class="card shadow">
      <div class="card-header">
          <h5 class="pt-0 pb-0">Welcome to Periyar Pharma Alumni</h5>
          <!-- <p class="mb-3">Login with your email & password</p> -->
          <div class="bottom-line"></div>

      </div>
      <div class="card-body">
          
          <p class="mt-3 mb-2 f-14">Email id and Phone no. to be same as entered while registration</p>
<p><asp:Label ID="lUsrName" runat="server"></asp:Label></p>

          <div id="login22" class="col-xl-10 col-lg-12 mx-auto login2 mt-4 px-0">
              <div class="form-group">
                <div class="form-list__row col-md-12">
                    <label>Email ID <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control"
                    autocomplete="off"></asp:TextBox>
                    <span class="error" style="display:none;" id="regMobNo">Enter your email id</span>
                  </div>
                  <div class="form-list__row col-md-12">
                    <label>Mobile Number <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtPassword" TextMode="Password" runat="server" CssClass="form-control" 
                    autocomplete="off"></asp:TextBox>
                    <span toggle="#txtPassword" class="fa fa-fw fa-eye field-icon toggle-password"></span>
                  <span class="error" style="display:none;" id="regPassword">Enter your mobile number</span>
                    <!-- <input name="txtPassword" id="txtPassword" type="password" class="form-control"/>
                    <span toggle="#txtPassword" class="fa fa-fw fa-eye field-icon toggle-password"></span>
                      <span class="error"><span id="RequiredFieldValidator1" style="display:none;">Enter your password</span> -->
                  </div>
                  <div class="form-list__row col-md-12 text-center">
                    <!-- <input type="button" class="btn btn-dark col-sm-3 successPopup"  value="Submit"> -->
                    <asp:Button ID="btnLogin" runat="server" CssClass="submit-btn" Text="Login" OnClientClick="return Loginvalid();"
                    OnClick="btnLogin_Click" ClientIDMode="Static" />
                    </div>
              </div>
          </div>

      </div>
  </div>
  <p class="link-page mt-3 mb-5 pb-5" style="font-size: 18px !important;">Don't have an account? <a id="lnksignup" href="enrollment-form.aspx" style="color:#C33E41 !important; "> <br><i class="fa fa-pencil-square-o" style="position: relative;
      top: 2px;" aria-hidden="true"></i>
       <span style="text-decoration: underline;">Register Here</span></a></p>
</div>
<div id="thankyou" class="overlay-popup-bg">
    <div class="popupform col-lg-4 col-sm-5 col-11">
        <a class="close" id="closethankyou">&times;</a>
        <div class="content font-weight-bold my-30">
            <h3>Your form has been submitted!</h3>
        </div>
    </div>
  </div>
  <uc2:footer runat="server" ID="footer" />

<script src="js/jquery.min.js"></script>
<script src="js/lean-slider.js"></script>
<script src="js/slick.min.js"></script>
<script src="assets-new/js/bootstrap-bundle.min.js"></script>
<script src="js/js.js" type="text/javascript"></script>
<script src="assets-new/js/script.js"></script>
<script src="assets/js/pagination.js"></script>
<script src="assets/js/jquery.magnific-popup.js"></script>

<script>  AOS.init();</script>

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

             //Password show and hide
             $(".toggle-password").click(function() {
              $(this).toggleClass("fa-eye fa-eye-slash");
              var input = $($(this).attr("toggle"));
              if (input.attr("type") == "password") {
                input.attr("type", "text");
              } else {
                input.attr("type", "password");
              }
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