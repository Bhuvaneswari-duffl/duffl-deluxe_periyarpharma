


<%@ Page Language="C#" AutoEventWireup="true" CodeFile="common.aspx.cs" Inherits="Common" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>
<%@ Register src="includes-new/research_submenu.ascx"  TagPrefix="uc4" TagName="research_submenu" %>
<%@ Register src="includes-new/department_highlights.ascx"  TagPrefix="uc3" TagName="department_highlights" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Periyar Pharma Consultancy Service - Periyar Pharma</title>

    <link rel="icon" href="assets-new/img/fav.png"> 


<meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
  
    
             <link rel="canonical" href="https://periyarpharma.in/ppcs.aspx" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://periyarpharma.in/ppcs.aspx">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
   <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
  
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://periyarpharma.in/ppcs.aspx">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <link rel="stylesheet" type="text/css" href="assets-new/css/aos.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/jquery.fancybox.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/swiper.min.css">
    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/style.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/research.css">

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
        <img src="assets-new/img/research-development/PPCS-banner.jpg" class="img-fluid">
        <div class="overlay"></div>
        <div class="banner-container ">
            <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
                <h1 class="mb-0 text-white">Research & Development</h1>
               
            </div>
        </div>
         </div>
       </section>
  <div class="container-fluid">
    <div class="col-11 mx-auto">
        <div class="row">
           
                <uc4:research_submenu ID="research_submenu" runat="server" />
      
            <div class="col-12 content-box pt-md-5 pt-2 pb-md-5 pb-2" data-aos="slide-up" data-aos-duration="900">
                <div class="row pt-3 pb-2 ">
                    <div class="col-lg-8 ps-xl-5 order-lg-1 order-2">
                        <img src="assets-new/img/research-development/PPCS-right.jpg" class=" tab-right-img d-lg-none d-md-block d-none">
                        <div class="pt-xl-4 pt-md-0 pt-3 pe-xl-4">
                            <h3 class="sec-title">PERIYAR PHARMA CONSULTANCY SERVICE (PPCS)</h3>

                            <div class="pb-1">
                                <p class="sub-title">The following activities are carried out in our campus through PPCS</p>
                                <ul class="arrow-bullet">
                                    <li class="mb-3">Development and Marketing of Formulations such as the herbal health drink like  Medcafe</li>
                                    <li class="mb-3">Sale of Booklets</li>
                                    <li class="mb-3">Project work carried out for various colleges/Universities/Industries.</li>
                                    <li class="mb-3">Development and Marketing of Periyar Pharma Products                                    </li>
                                    
                                </ul>
                                <p class="sub-title">Information Booklets</p>
                                <ul class="arrow-bullet">
                                    <li class="mb-3">The department of Pharmacognosy had prepared a CD and  booklet regarding medicinal plants.</li>
                                    <li class="mb-3">Project works guided/carried out </li>
                                    <li class="">Till date project 300 works were carried out from various colleges/universities/industries.                               </li>
                                    
                                </ul>
                            </div>
                            <!-- <div class="pb-1">
                                <p class="sub-title">Information Booklets</p>
                                <ul class="arrow-bullet">
                                    <li >The department of Pharmacognosy had prepared a CD and booklet regarding medicinal plants.</li>
                                   
                                </ul>
                            </div> -->
                            <!-- <div class="pb-1">
                                <p class="sub-title">Project works guided/carried out</p>
                                <ul class="arrow-bullet">
                                    <li>Till date project 300 works were carried out from various colleges/universities/industries.</li>
                                   
                                </ul>
                            </div> -->
                        </div>
                           
                    </div>
                    <div class="col-lg-4 col-8 ms-auto me-lg-0 me-auto order-lg-2 order-1 d-lg-block d-md-none d-block"> 
                        <img src="assets-new/img/research-development/PPCS-right.jpg" class="img-fluid desk-research-right-img">
                    </div>
                </div>
            </div>
        </div>
    </div>
  </div>
   <div class="mt-5"></div>
   <uc3:department_highlights ID="department_highlights" runat="server" />
  <uc2:footer ID="footer" runat="server" />
     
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
</script>

</body>
</html>