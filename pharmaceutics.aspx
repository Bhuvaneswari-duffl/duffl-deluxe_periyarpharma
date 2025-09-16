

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
    <title>Department of Pharmaceutics - Periyar Pharma</title>
    <link rel="icon" href="assets-new/img/fav.png"> 


<meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
        <link rel="canonical" href="https://periyarpharma.in/pharmaceutics.aspx" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://periyarpharma.in/pharmaceutics.aspx">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
   <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
  
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://periyarpharma.in/pharmaceutics.aspx">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <link rel="stylesheet" type="text/css" href="assets-new/css/aos.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/jquery.fancybox.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/swiper.min.css">
    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/style.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/department.css">

        <!-- Google tag (gtag.js) --> 
        <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
        <script> 
        window.dataLayer = window.dataLayer || []; function gtag(){dataLayer.push(arguments);} gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY'); 
        </script>
  

    <style>
        .highlight-section{
            padding-top: 38px;
        }
    </style>
</head>
<body>

    <uc:header ID="header" runat="server" />

    <section class="banner-section">
        <div class="banner-section-inner">
        <img src="assets-new/img/Department/banner-img.jpg" class="img-fluid">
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
                <img src="assets-new/img/Department/about-left-img.png" class="about-left-img ">
                <img src="assets-new/img/Department/department-right-boximg.png" class="department-right-boximg d-xl-block d-none">
                 <div class="col-xl-5 about-left ps-md-0 ">
                    <div class="d-flex dept-heading align-items-center">
                        <img src="assets-new/img/Department/analog-signal.png" class="signal-img d-md-block d-none">
                        <h3>DEPARTMENT OF PHARMACEUTICS</h3>
                    </div>
                 </div>
                 <div class="col-xl-7 py-5 about-right">
                    <p class="text-white about-content mb-0">
                        The Department of Pharmaceutics is one of the key departments of the institute.  It is equipped with state of the art facilities to undertake research in drug development and delivery of conventional dosage forms and novel drug delivery systems. This department’s research laboratory is approved by the Tamilnadu Dr. MGR Medical University, Chennai for the award of PhD in pharmaceutics. from this department 106 post graduate students have passed out, including a Gold Medallist, since 1993 and presently 6 students are on roll.  
                    </p>
                 </div>
              </div>
       </div>
       
       <div class="col-md-11 mx-auto pt-5 px-md-0 px-3" data-aos="fade-in" data-aos-duration="1500">
        <div class="department-content-section">
            <div class=" pb-3">
                <!-- <h4 class="mb-3">Achievements and Highlights of the Department</h4> -->
                <ul class="department-content-list department-bullet-type1">
                    <li>More than 59 international publications in peer-reviewed journals</li>
<li>Having credit of 16 International Patents granted & 09 Patent published</li>
<li>Grants received from AICTE, New Delhi, MHRD, New Delhi, etc. for nearly 8.5 lakhs in the last five years by our department from a total of 42.85 lakhs since inception</li>
<li>Maintaining 100% in M.Pharm result since inception</li>
<li>Recognized as Research Center from 2004 for the award of Ph.D. degree by the Tamil Nadu Dr. M.G.R. Medical University, Chennai</li>
<li>Established an 'Entrepreneurship and Management Development Centre' with the grant of Rs. 4 lakhs from AICTE, New Delhi</li>
                </ul>
            </div>
            <div class="pb-3">
                <h4 class="mb-3 text-uppercase">Conducted Sponsored Seminars and Workshops by our department</h4>
                <ul class="department-content-list department-bullet-type1">
                    <li>Workshop for Community Pharmacists - attended by 140 delegates</li>
                    <li>Workshop on Entrepreneurship and Pharma Management - attended by 95 delegates</li>
                    <li>National Seminar on Intellectual Property Rights - attended by 109 delegates</li>
                    <li>National Seminar on Nanobiogovernance - attended by 120 delegates</li>
                    <li>Short Term Training Programme on Recent Trends in Pharmaceutical Nanotechnology - participated by 30 delegates</li>
                    <li>National Symposium 'PRISM - 2008' - attended by 276 delegates from 7 Universities and 25 colleges</li>
                    <li>Entrepreneurship Awareness Camp for Students - attended by 70 delegates</li>
                    <li>Seminar on Entrepreneurship - attended by 115 delegates</li>
                </ul>
            </div>
        </div>
        <div class="dep-faculty-section  px-md-5 px-3 pt-4 pb-4 mt-3" data-aos="slide-up" data-aos-duration="1500">
            <div class="dept-faculty-heading d-flex align-items-center ">
                <div class="line col"></div>
                <h2>facilities</h2>
                <div class="line col"></div>
            </div>
            <div class="col-lg-11 col-12 mx-auto pb-2">
            
                    <ul class="accordion-list pt-3 pb-3 px-0 d-xl-flex d-none">
                        <li data-tab-name="#tab1" class="active"><span>Nanotechnology Laboratory</span></li>
                         <li class="line"></li>
                        <li  data-tab-name="#tab2"><span>Tablet & Capsule Manufacturing Section</span></li>
                        <li class="line"></li>
                        <li  data-tab-name="#tab3"><span>Oral Liquid Manufacturing Section</span></li>
                    </ul>
                    <div class="tabs-contents-list px-md-5 px-3 py-4 mx-2 mt-xl-0 mt-3" >
                         <button class="mb-accordion-btn d-xl-none d-flex align-items-center justify-content-between active" data-tab-name="#tab1">
                            <span>Nanotechnology Laboratory</span>     
                            <i class="bi bi-chevron-down"></i>         
                         </button>
                        <div class="tabs-content" id="tab1" style="display: block;">
                            <div class="row">
                                   <div class="col-lg-6 col-12">
                                    <ul class="dots-bullet faculty-list-li mb-0">
                                        <li>Lyophilizer</li>
                                        <li>Franz Diffusion Cell - 8 station</li>
                                        <li>Brookfield Viscometer</li>
                                        <li>Trinocular Microscope equipped with Dewinter software</li>
                                    </ul>
                                   </div>
                                   <div class="col-lg-6 col-12">
                                      <ul class="dots-bullet faculty-list-li mb-0">
                                        <li>Rotary Flash Drier</li>
                                        <li>Ultrasonicator</li>
                                        <li>Cooling Centrifuge</li>
                                        <li>Ultra low Freezer</li>
                                        <li>Environment Stability Chamber</li>
                                      </ul>                                
                                    </div>
                            </div>

                        </div>
                       
                        <button class="mb-accordion-btn d-xl-none d-flex align-items-center justify-content-between" data-tab-name="#tab2">
                            <span>Tablet & Capsule Manufacturing Section</span>
                            <i class="bi bi-chevron-down"></i>  
                        </button>
                        <div class="tabs-content" id="tab2">
                                    <div class="row">
                                        <div class="col-lg-6 col-12">
                                            <ul class="dots-bullet faculty-list-li mb-0">
                                                <li>Double Cone Blender Mixer</li>
                                                <li>Single Tablet Compression Machine</li>
                                                <li>Rotary Tablet Compression Machine - 10 station with 5 set of different punches</li>
                                              </ul>
                                        </div>
                                        <div class="col-lg-6 col-12">
                                            <ul class="dots-bullet faculty-list-li mb-0">
                                                <li>Tray Drier</li>
                                                <li>Tablet coating and polishing machine</li>
                                                <li>Kalweka - Oscillator Granulator</li>
                                                <li>Capsule filling machine - 2 nos.</li>
                                                <li>Extruder Spheronizer</li>
                                              </ul>
                                        </div>
                                    </div>
                        </div>
                        <button class="mb-accordion-btn d-xl-none d-flex align-items-center justify-content-between" data-tab-name="#tab3">
                            <span>Oral Liquid Manufacturing Section</span>
                            <i class="bi bi-chevron-down"></i>  
                        </button>
                        <div class="tabs-content" id="tab3">
                                <div class="row">
                                    <div class="col-lg-6 col-12">
                                        <ul class="dots-bullet faculty-list-li mb-0">
                                            <li>Liquid Mixer / Stirrer - multidirectional</li>
                                            <li>Kalweka liquid / semisolid mixer</li>
                                            <li>Filter Press</li>
                                          </ul>
                                    </div>
                                    <div class="col-lg-6 col-12">
                                        <ul class="dots-bullet faculty-list-li mb-0">
                                            <li>Colloid Mill</li>
                                            <li>Semiautomatic Bottle Filling Machine</li>
                                            <li>Semiautomatic Bottle Sealing Machine</li>
                                          </ul>
                                    </div>
                                </div>
                        </div>

                    </div>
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

        $('.accordion-list li').click(function(e){
           var gettabname= $(this).attr('data-tab-name');
          
           $('.accordion-list li').removeClass('active');
           $(this).addClass('active');
           $('.tabs-content').hide();
           $(gettabname).show();
        })
         
        $('.mb-accordion-btn').click(function(e) {
    var mgettabname = $(this).attr('data-tab-name');

    // If the clicked button is already active, close the content
    if ($(this).hasClass('active')) {
        $(this).removeClass('active');
        $(mgettabname).slideUp(400); // Use slideUp for smooth closing
    } else {
        $('.mb-accordion-btn').removeClass('active');
        $(this).addClass('active');
        $('.tabs-content').slideUp(400); // Hide all content smoothly
        $(mgettabname).slideDown(400); // Show the selected content
    }
});
    </script>
</body>
</html>