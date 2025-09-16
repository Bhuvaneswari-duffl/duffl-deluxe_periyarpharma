

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="common.aspx.cs" Inherits="Common" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>
<%@ Register src="includes-new/studentfacilities_submenu.ascx"  TagPrefix="uc3" TagName="studentfacilities_submenu" %>
<%@ Register src="includes-new/facilities_highlights.ascx"  TagPrefix="uc4" TagName="facilities_highlights" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Training and Placement Cell</title>
    <link rel="icon" href="assets-new/img/fav.png"> 


<meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
     <link rel="canonical" href="https://periyarpharma.in/trainingandplacement.aspx" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://periyarpharma.in/trainingandplacement.aspx">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
    <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
  
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://periyarpharma.in/trainingandplacement.aspx">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
    <link rel="stylesheet" type="text/css" href="assets-new/css/aos.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/jquery.fancybox.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/swiper.min.css">
    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/style.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/header.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/facilities.css">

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
        <img src="assets-new/img/facilities/fac-banner.jpg" class="img-fluid">
        <div class="overlay"></div>
        <div class="banner-container ">
            <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
                <h1 class="mb-0 text-white" >STUDENT FACILITIES</h1>
               
            </div>
        </div>
         </div>
       </section> 

       <section class="col-md-11 col-11 mx-auto">
        <uc3:studentfacilities_submenu ID="studentfacilities_submenu" runat="server" />
                 <div class="container-fluid fac-content-box pt-4" data-aos="slide-up" data-aos-duration="1700">
                    <div class="faculty-contents" >
                        <div class="row pt-md-5 pt-3 px-md-5 px-4 pb-md-4 pb-3">
                            <div class="col-lg-8 col-12 order-lg-1 order-2 pe-xl-5 pe-lg-4">
                                     <div class="facilities-content mt-xl-4 mt-lg-0 mt-4">
                                        <h3 class="d-lg-block d-none">TRAINING & PLACEMENT CELL</h3>
                         
                                        <div>
                                            <h5>About the Cell...</h5>
                                            <ul class="arrow-bullet-red mt-3">
                                                <li class="mb-2">
                                                    Planning, supervising monitoring and evaluation of on-the-job training of students in industries of repute and other user organizations
                                                </li>
                                                <li  class="mb-2">
                                                    Providing facilities and assistance to the outgoing graduates in career selection by maintaining an active liaison with the prospective employers
                                                </li>

                                            </ul>
                                        </div>
                                        <div class="pt-4"></div>
                                        <div>
                                            <h5>Objective</h5>
                                            <ul class="arrow-bullet-red mt-3">
                                                <li class="mb-2">
                                                    Arranging Guest lecture for faculties and students
                                                </li>
                                                <li class="mb-2">
                                                    Organizing Workshop for faculties and students
                                                </li>
                                                <li class="mb-2">
                                                    Industrial visit & Educational tours for students 
                                                </li>
                                                <li class="mb-2">
                                                    Conducting Concurrent Career Development Programme
                                                </li>
                                                <li class="mb-2">
                                                    Faculty Training Programme
                                                </li>
                                                <li class="mb-2">
                                                    Placements
                                                </li>
                                                <li class="mb-2">
                                                    Organizing Campus interview for students
                                                </li>
                                                <li>
                                                    In-Plant training for students
                                                </li>

                                            </ul>
                                        </div>
                                        <div class="pt-4"></div>
                                        <div>
                                            <h5>Concurrent Career Development Programmes...</h5>
                                            <ul class="arrow-bullet-red mt-3">
                                                <li class="mb-2">Communication skill</li>
                                                <li class="mb-2">Computer training</li>
                                                <li class="mb-2">Women entrepreneurship training programme</li>
                                                <li class="mb-2">Careers in Pharmacy</li>
                                                <li class="mb-2">Professional skills and Human resources                                                 </li>
                                                <li class="mb-2">Personality Development Programme</li>
                                                <li class="mb-2">Taekwondo Class</li>
                                               
                                              </ul>
                                        </div>
                                        <div class="pt-4"></div>
                                        <div>
                                            <h5>On / off Campus Interviews were arranged for the arranged for the following Companies / Hospitals </h5>
                                            <!-- <p>A Pass in +2 or equivalent with the following group of subjects</p> -->
                                            <ul class="arrow-bullet-red mt-3">
                                                <li class="mb-2">Caplin point Laboratory, Puducherry</li>
                                                <li class="mb-2">Microlabs, Hosur</li>
                                                <li class="mb-2">Ordain Health Care (P) Ltd, Chennai</li>
                                                <li class="mb-2">Strides Shasun Pharmaceuticals Ltd., Puducherry</li>
                                                <li class="mb-2">Apollo Hospitals, Tamilnadu</li>
                                                <li class="mb-2">MedPlus Pharmacy, Tamilnadu</li>
                                                <li class="mb-2"> Pharm Products (P) Ltd, Tamilnadu </li>
                                              </ul>
                                        </div>
                                        <div class="pt-4"></div>
                                        <div>
                                            <h5>Facilities...</h5>
                                            <ul class="arrow-bullet-red mt-3">
                                                <li class="mb-2">Fully equipped Audio - Visual Lab for the conduction training and tutorials in the college                                                </li>
                                                <li>Fully equipped carpeted Seminar Hall is available for the conduction of seminars, conferences, workshops, symposium etc.</li>
                                              </ul>
                                        </div>
                                     </div>

                                         
                            </div>
                            <div class="col-lg-4 col-md-12 order-lg-2 order-1 mx-auto ">
                                <div>
                                    <h3 class="facilities-heading d-lg-none d-block"> TRAINING & PLACEMENT CELL</h3>
                                </div>
                                <div class="col-lg-12 px-0 col-md-6 mx-auto">
                                <div class="row facilitie-img-group">
                                    <div class="col-6 p-1">
                                        <img src="assets-new/img/facilities/studentfacilities/TrainingPlacementCell/img-1.jpg" alt="image" class="img-fluid">
                                    </div>
                                    <div class="col-6 p-1">
                                        <img src="assets-new/img/facilities/studentfacilities/TrainingPlacementCell/img-2.jpg" alt="image" class="img-fluid">
                                    </div>
                                    <div class="col-6 p-1">
                                        <img src="assets-new/img/facilities/studentfacilities/TrainingPlacementCell/img-3.jpg" alt="image" class="img-fluid">
                                    </div>
                                    <div class="col-6 p-1">
                                        <img src="assets-new/img/facilities/studentfacilities/TrainingPlacementCell/img-4.jpg" alt="image" class="img-fluid">
                                    </div>
                                </div>
                            </div>
                        </div>
                        </div>
                    </div>
                 
                   

                 </div>
       </section>
       <div class="">
        <uc4:facilities_highlights ID="facilities_highlights" runat="server" />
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