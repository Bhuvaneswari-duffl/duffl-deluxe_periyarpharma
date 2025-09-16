<%@ Page Language="C#" AutoEventWireup="true" CodeFile="recruitment.aspx.cs" Inherits="recuritment_list" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title> Job Recruitments - Periyar Pharma</title>
<link href="images/fav.png" rel="shortcut icon" />
<meta name="viewport" content="width=device-width, user-scalable=no" />

<meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
<meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

      <link rel="canonical" href="https://periyarpharma.in/recruitment.aspx" />
<!-- Open Graph / Facebook -->
<meta property="og:type" content="website">
<meta property="og:url" content="https://periyarpharma.in/recruitment.aspx">
<meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
<meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
<meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">

<!-- Twitter -->
<meta property="twitter:card" content="summary_large_image">
<meta property="twitter:url" content="https://periyarpharma.in/recruitment.aspx">
<meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
<meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">


<link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
<link href="css/style.css" rel="stylesheet" />
<link href="assets/css/style.css" rel="stylesheet" />
<link href="css/webinars.css" rel="stylesheet" />
<link href="css/recruitment.css" rel="stylesheet" />
<link rel="stylesheet" type="text/css" href="assets/css/magnific-popup.css" />
<link href="css/responsive.css" rel="stylesheet" />

<link href="assets-new/css/style.css" rel="stylesheet" />
<link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
<!--lean slider start-->
<link rel="stylesheet" href="css/lean.css" type="text/css" />
<!--lean slider end-->

<link href="css/slick.css" rel="stylesheet" />
 <!-- Google tag (gtag.js) --> 
 <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
 <script> 
 window.dataLayer = window.dataLayer || []; function gtag(){dataLayer.push(arguments);} gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY'); 
 </script>
</head>

<body>


  <uc:header ID="header" runat="server" />   
  <section class="banner-section" data-aos="fade-in" data-aos-duration="1500">
    <div class="banner-section-inner">
    <img src="assets-new/img/Jobopportunity-banner.jpg" class="img-fluid">
    <div class="overlay"></div>
    <div class="banner-container ">
        <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
            <h1 class="mb-0 text-white" >Job Recruitments</h1>
           
        </div>
    </div>
     </div>
   </section>
<section id="completed-webinars">
  <div id="completed-webinars-section">
    
  
    
<div class="col-lg-11 col-xl-10 row mx-auto shadow">

  <asp:Repeater ID="rprRecuritment" runat="server">
    <ItemTemplate>


  <div class="col-lg-12 row mx-0 upcoming-event upcomingevent">
  
    <div class="col-lg-4 col-xl-3 col-md-4 col-sm-12 event-list align-self-center mb-md-0 mb-sm-4 mb-4">
        <div class="contact-details">
          <h2 class="contact">Contact :</h2>
          <p>
            <b>E-Mail:</b> <%#Eval("CompanyEmailId")%>
          </p>
          <p>
            <b>Phone:</b>  <%#Eval("CompanyContactNo")%>
          </p>
        </div>
    </div>
    <div class="col-xl-9 col-lg-8  row col-md-8 col-sm-12 col-12 event-list eventlist">
      <div class="col-xl-10 col-lg-11 col-md-11 col-sm-12 col-12 align-self-center brd-lft">
        <h4 class="recruit-title"><%#Eval("CompanyName")%>
          <span><%#Eval("Designation")%></span>
        </h4>
        <p class="recruit-para" style="line-height:25px;">
          Requirement: <%#Eval("JobDetails")%>
        </p>
      </div>
      <div class="col-xl-2 col-lg-1 col-md-1 col-sm-12 text-sm-center text-center align-self-center brd-lft">
        <a href="recruit/<%#Eval("JDUrl")%>" class="mt-3 text-dark pdf-aln" target="_blank">
          <img src="images/recruitment/pdf.png" width="30">
          <span> JD</span></a>
      </div>
        
    </div>
  </div>

  
</ItemTemplate>
</asp:Repeater>




<div class="col-lg-10 row mx-auto upcoming-event animated fadeInUp" id="norecord" runat="server" tyle="animation-delay: .3s">
  <h5 class="w-100 text-center">No Records</h5>
</div>

  <div class="col-lg-12">
    <hr style="border-style: dashed;border-color: #000;">
  </div>

  <!-- <div class="col-lg-12 row mx-0 upcoming-event upcomingevent">
  
    <div class="col-lg-4 col-xl-3 col-md-4 col-sm-12 event-list align-self-center mb-md-0 mb-sm-4 mb-4">
        <div class="contact-details">
          <h2 class="contact">Contact :</h2>
          <p>
            <b>E-Mail:</b>  periyarcps@gmail.com
          </p>
          <p>
            <b>Phone:</b>  +91 - 0431 - 2456677
          </p>
        </div>
    </div>
    <div class="col-xl-9 col-lg-8  row col-md-8 col-sm-12 col-12 event-list eventlist">
      <div class="col-xl-10 col-lg-11 col-md-11 col-sm-12 col-12 align-self-center brd-lft">
        <h4 class="recruit-title">AMSHUHU ITECH SOLUTIONS PVT LTD
          <span>Software Developer</span>
        </h4>
        <p class="recruit-para" style="line-height:25px;">
          Requirement: Logical thinking, Analytical and Programming skills. Interview Process: Test for Programming skills, Logical thinking and Aptitude Internship Period: 3 months Stipend: Rs.12 k pm for first 3 months during Internship. CTC of 2.4 lakhs per annum after the successful completion of the internship program. Candidates will be working on any of the following technologies Web (Java, PHP, AngularJS, Node JS, Mongo, MySql) Mobile (Android, IOS)
        </p>
      </div>
      <div class="col-xl-2 col-lg-1 col-md-1 col-sm-12 text-sm-center text-center align-self-center brd-lft">
        <a href="pdf/sample.pdf" class="mt-3 text-dark pdf-aln" target="_blank">
          <img src="images/recruitment/pdf.png" width="30">
          <span> JD</span></a>
      </div>
        
    </div>
  </div> -->
</div>




</div>
</section>


  <uc2:footer runat="server" ID="footer" />

</body>
</html>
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