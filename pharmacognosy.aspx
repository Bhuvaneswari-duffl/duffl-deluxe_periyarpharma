
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="common.aspx.cs" Inherits="Common" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>
<%@ Register src="includes-new/department_submenu.ascx"  TagPrefix="uc3" TagName="department_submenu" %>
<%@ Register src="includes-new/department_highlights.ascx"  TagPrefix="uc4" TagName="department_highlights" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Department of Pharmacognosy - Periyar Pharma</title>
    <link rel="icon" href="assets-new/img/fav.png"> 


<meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
   <link rel="canonical" href="https://periyarpharma.in/pharmacognosy.aspx" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://periyarpharma.in/pharmacognosy.aspx">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
   <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
  
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://periyarpharma.in/pharmacognosy.aspx">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <link rel="stylesheet" type="text/css" href="assets-new/css/aos.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/jquery.fancybox.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/swiper.min.css">
    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/style.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/header.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/department.css">

        <!-- Google tag (gtag.js) --> 
        <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
        <script> 
        window.dataLayer = window.dataLayer || []; function gtag(){dataLayer.push(arguments);} gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY'); 
        </script>
  
</head>
<body>

    <uc:header ID="header" runat="server" />
    <section class="banner-section">
        <div class="banner-section-inner">
        <img src="assets-new/img/Department/pharmacognosy-banner.jpg" class="img-fluid" alt="image">
        <div class="overlay"></div>
        <div class="banner-container ">
            <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
                <h1 class="mb-0 text-white">Departments</h1>
               
            </div>
        </div>
         </div>
       </section>
       <div class="departmentment-top-section  container-fluid">
        
        <uc3:department_submenu ID="department_submenu" runat="server" />

              <div class="row  about-section align-items-center pt-xl-0 pt-5" data-aos="fade-in" data-aos-duration="1500">
                <img src="assets-new/img/Department/about-left-img.png" alt="image" class="about-left-img ">
                <img src="assets-new/img/Department/department-right-boximg.png"  alt="image" class="department-right-boximg d-xl-block d-none">
                 <div class="col-xl-5 about-left ps-md-0 ">
                    <div class="d-flex dept-heading align-items-center">
                        <img src="assets-new/img/Department/analog-signal.png" alt="image" class="signal-img d-md-block d-none">
                        <h3>DEPARTMENT OF PHARMACOGNOSY</h3>
                    </div>
                 </div>
                 <div class="col-xl-7 py-5 about-right">
                    <p class="text-white about-content mb-0">
                        The Department of Pharmacognosy specializes in the study of medicinal plants and natural products, focusing on their identification, extraction, and therapeutic applications. It integrates traditional knowledge with modern scientific techniques to develop herbal medicines and bioactive compounds, contributing to natural drug discovery and development.
                    </p>
                 </div>
              </div>
       </div>
       
       <div class="col-md-11 mx-auto pt-5 px-md-0 px-3" data-aos="fade-in" data-aos-duration="1500">
        <div class="department-content-section">
            <div class=" pb-3">
                <h4 class="mb-3">The department involves in various research activities like </h4>
                <ul class="department-content-list department-bullet-type1">
                    <li>Authentication of medicinal plants.</li>
                    <li>Standardization of herbal drugs.</li>
                    <li>Isolation and evaluation of therapeutically important phytoconstituents.</li>
                    <li>Histochemical studies, isolation, formulation, and evaluation of volatile components.</li>
                    <li>Characterization of such isolated compounds.</li>
                  </ul>
            </div>
            <div class="pb-3">
                <h4 class="mb-3">Received various grants from </h4>
                <ul class="department-content-list department-bullet-type1">
                    <li>All India Council for Technical Education (AICTE), New Delhi under Research and Development Programme.</li>
                    <li>Tamil Nadu Pharmaceutical Sciences Welfare Trust (TNPSWT), Chennai.</li>
                    <li>Tamil Nadu State Council for Science and Technology (TNSCST), Chennai.</li>
                    <li>Organized many State level Workshops and Staff Development Programme (SDP) sponsored by the AICTE, New Delhi.</li>
                  </ul>
            </div>
            <div class="pb-3">
                <h4 class="mb-3">The department maintains</h4>
                <ul class="department-content-list department-bullet-type1">
                    <li>Herbal conservation area (1 acre) having 150 species of medicinal plants</li>
                    <li>Herbal museum with a display of crude drugs, herbarium & photographs of rare medicinal plants to promote herbal research</li>
                  </ul>
            </div>
            <div class="pb-3">
                <h4 class="mb-3">Publications</h4>
                <ul class="department-content-list department-bullet-type1">
                    <li>Medicinal plant booklet - "Medicinal Plants &amp; their uses" </li>
                    <li>Paper publication - 58</li>
                    <li>Paper presentation - 81</li>
                  </ul>
            </div>
        </div>
       
            
        </div>
   
        <div class="">
            <uc4:department_highlights ID="department_highlights" runat="server" />
        </div>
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
    });
</script>

    
</body>
</html>