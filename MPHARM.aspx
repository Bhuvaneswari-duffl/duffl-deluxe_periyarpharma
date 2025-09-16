

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="common.aspx.cs" Inherits="Common" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>
<%@ Register src="includes-new/academic_submenu.ascx"  TagPrefix="uc3" TagName="academic_submenu" %>
<%@ Register src="includes-new/academic_highlights.ascx"  TagPrefix="uc4" TagName="academic_highlights" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>M.PHARM - Periyar Pharma</title>
    <link rel="icon" href="assets-new/img/fav.png"> 


<meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
      <link rel="canonical" href="https://periyarpharma.in/MPHARM.aspx" />
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="https://periyarpharma.in/MPHARM.aspx">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
   <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
  
    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="https://periyarpharma.in/MPHARM.aspx">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <link rel="stylesheet" type="text/css" href="assets-new/css/aos.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/jquery.fancybox.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/swiper.min.css">
    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/style.css">
    <link rel="stylesheet"  type="text/css" href="assets-new/css/header.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/academic.css">

        <!-- Google tag (gtag.js) --> 
        <script async src="https://www.googletagmanager.com/gtag/js?id=G-5K3F5K35PY"></script>
        <script> 
        window.dataLayer = window.dataLayer || []; function gtag(){dataLayer.push(arguments);} gtag('js', new Date()); gtag('config', 'G-5K3F5K35PY'); 
        </script>
  

    <style>
        .course-list .custom-accordion{
            background: transparent;
           
            --bs-accordion-bg:transparent;
            --bs-accordion-active-bg:transparent;
        }
         .course-list .custom-accordion .accordion-button{
            display: inline-flex;
            color: #fff;
            box-shadow: none;
            text-transform: uppercase;
         }
         .course-list .custom-accordion .accordion-button::after{
            display: none;
         }
          .course-list .custom-accordion .accordion-button{
               justify-content: space-between;
          }
         .course-list .custom-accordion .accordion-button:not(.collapsed) i{
            transform: rotate(180deg)
         }
         .notes-text{
    font-size: 14px;
    color: #fff;
}
 .hightlight-sectionbg,.highlight-container{
           padding-left: 8px;
           padding-right: 8px;
        }
        .highlight-conent{
            margin: 0px;
        }
        .hightlight-sectionbg{
            background: transparent;
        }
    @media (min-width:992px) and (max-width:1200px){
        .accordion-body{
            --bs-accordion-body-padding-x:8px;
        }
    }
    </style>

</head>
<body>
    
    <uc:header ID="header" runat="server" />


    <section class="banner-section">
        <div class="banner-section-inner">
        <img src="assets-new/img/academic/mpharma-banner.jpg" class="img-fluid">
        <div class="overlay"></div>
        <div class="banner-container ">
            <div class="banner-content ">
                <h1 class="mb-0">M.PHARM</h1>
               
            </div>
        </div>
         </div>
       </section>
       <uc3:academic_submenu ID="academic_submenu" runat="server" />
        <div class="position-relative">
            <div class="right-section">
                <div class="right-img-box">
                    <img src="assets-new/img/academic/mpharmimg.jpg" class="img-fluid">
                </div>
               </div>
            
       <div class="col-11 mx-auto pt-lg-5 pt-4">

        <div class="col-lg-7">
            <h2 class="mb-3  course-title d-flex justify-content-between flex-wrap" style="row-gap: 20px;">M.PHARM (MASTER OF PHARMACY)
                <a class="list-title mb-2 d-none " href="assets-new/pdf/Courses-Outline-MPHARM.pdf" target="_blank" style="font-size: 13px;">
                    <img src="assets-new/img/pdf-icon.svg" class="me-1">
                    View Course Outline</a>
            </h2>
            <div class="pt-3"></div>
             <div class="col-lg-7">
            <table class="table-type1 table-bordered table table-spacing  ">
                   <thead>
                    <tr>
                    <th>Specilizations</th>
                    <th>Branch</th> 
                </tr>
                   </thead>
                   <tbody>
                    <tr>
                        <td>Pharmaceutics </td>
                        <td>I</td>
                    </tr>
                    <tr>
                        <td>Pharmaceutical Analysis 	</td>
                        <td>IV</td>
                    </tr>
                    <tr>
                        <td>Pharmacy Practice </td>
                        <td>VII</td>
                    </tr>
                    <tr>
                        <td>Pharmacognosy</td>
                        <td>X</td>
                    </tr>
                    <tr>
                        <td>Pharmacology </td>
                        <td>XI</td>
                    </tr>
                   </tbody>
            </table>
           </div>
            <div class="pt-3"></div>
            <div>
                <p class="list-title mb-2">APPROVED BY</p>
                <ul class="custom-list-type1 list-type-icon1">
                    <li class="py-2">The Pharmacy Council of India, New Delhi</li>
             
                </ul>
            </div>
            <div class="pt-3"></div>
            <div>
                <p class="list-title mb-2">AFFILIATED TO</p>
                <ul class="custom-list-type1 list-type-icon1">
                    <li class="py-2">The Tamil Nadu Dr.M.G.R. Medical University, Chennai.</li>
                </ul>
            </div>
            <div class="pt-3"></div>
            <div>
                <p class="list-title mb-2">ADMISSION ELIGIBILITY</p>

                <p class="list-over-text">A Pass in B.Pharm degree course of The Tamilnadu Dr. M.G.R. Medical University, Chennai or any other University recognized as equivalent thereto by this university. </p>
                
            <div class="mb-5">
                <div class="pt-3"></div>
                <p class="list-title mb-2">DURATION OF COURSE - Two Years </p>
                <p class="list-title2 mb-2 mt-2">The Course comprises of 2 parts:</p>
                <ul class="custom-list-type1 list-type-icon1 mb-1 pt-1">
                    <li class="py-2">Part I- Three speciality and one common subject.</li>
                    <li class="py-2">Part II- Dissertation</li>
                </ul>
                <p class="list-over-text">As on 31st December (Evidence should be produced)</p>
            </div>


         
        </div>
 

      
          </div>
          <hr class="border-dashed">
          </div>
          <div class="col-11 mx-auto">
            <div class="col-lg-7">
           <p class="list-title mb-2">Courses Outline</p>
           </div>
           </div>
         <div class="accordion-section mt-4 col-xl-9">
                  <div class="row accordion-sec-container mx-lg-2 mx-0">
                    <div class="col-xl-9 col-lg-8 pt-4 pb-4 pe-xl-0 pe-lg-5">
                        <div class="row pt-3 ">
                            <div class="col-4">
                                <div class="tabs-btn d-lg-flex justify-content-center d-none">
                                <ul class="tabs-btn-list ps-xl-3 ps-lg-0 ">
                                    <li class="line active" data-tab="ctab1">Pharmaceutics<span></span></li>
                                    
                                    <li  class=""  data-tab="ctab2">Pharmaceutical Analysis<span></span></li>
                                    <li  class=""  data-tab="ctab3">Pharmacy Practice <span></span></li>
                                    <li  class=""  data-tab="ctab4">Pharmacognosy <span></span></li>
                                    <li  class=""  data-tab="ctab5">Pharmacology<span></span></li>
                                  
                           
                                  </ul>
                                </div>
                            </div>
                            <div class="col-1 d-lg-block d-none">
                                   <div class="h-line mx-xl-0 mx-auto"></div>
                            </div>
                            <div class="col-lg-7 col-12">
                             <P class="notes-text">Intake : 15 Seats</P>
                                <div class="tabs-content">
                                <div class="tab-mb-btn active tab-mb-btn1 justify-content-between d-lg-none d-flex align-items-center " data-tab="ctab1" >
                                    <p class="mb-0">Pharmaceutics</p>      <i class="bi bi-plus-circle-fill"></i>   <i class="bi bi-dash-circle-fill"></i>
                             </div>
                             
                              <div class="course-list" id="ctab1" style="display: block;">
                                <div>
                              <div class="accordion accordion-flush custom-accordion" id="accordionstab1">
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab1-accordionheading1">
                                        <button class="accordion-button " type="button" data-bs-toggle="collapse" data-bs-target="#tab1-collapse1" aria-expanded="true" aria-controls="tab1-collapse1">
                                          <span>Semester 1</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab1-collapse1" class="accordion-collapse collapse show" aria-labelledby="tab1-accordionheading1" data-bs-parent="#accordionstab1">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Modern Pharmaceutical Analytical Techniques</li>
                                                <li>Drug Delivery System </li>
                                                <li>Modern Pharmaceutics</li>
                                                <li>Regulatory Affair</li>
                                                <li>Pharmaceutics Practical I</li>
                                                <li>Seminar/Assignment </li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab1-accordionheading2">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab1-collapse2" aria-expanded="false" aria-controls="tab1-collapse2">
                                           <span>Semester 2</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab1-collapse2" class="accordion-collapse collapse" aria-labelledby="tab1-accordionheading2" data-bs-parent="#accordionstab1">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Advanced Biopharmaceutics and Pharmacokinetics</li>
                                                <li>Scale up and Technology Transfer</li>
                                                <li>Pharmaceutical Production Technology</li>
                                                <li>Entrepreneurship Management</li>
                                                <li>Industrial Pharmacy Practical II</li>
                                                <li>Seminar/Assignment</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab1-accordionheading3">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab1-collapse3" aria-expanded="false" aria-controls="tab1-collapse3">
                                           <span>Semester 3</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab1-collapse3" class="accordion-collapse collapse" aria-labelledby="tab1-accordionheading3" data-bs-parent="#accordionstab1">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Research Methodology and Biostatistics* </li>
                                                <li>Journal club</li>
                                                <li>Discussion / Presentation (Proposal Presentation)</li>
                                                <li>Research Work</li>
                                            </ul>
                                             <P class="notes-text">* Non University Exam</P>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab1-accordionheading4">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab1-collapse4" aria-expanded="false" aria-controls="tab1-collapse4">
                                           <span>Semester 4</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab1-collapse4" class="accordion-collapse collapse" aria-labelledby="tab1-accordionheading4" data-bs-parent="#accordionstab1">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Journal Club</li>
                                                <li>Research Work</li>
                                                <li>Discussion/Final Presentation</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    </div>
                                </div>
                              
                                          
                                 </div>
                                 <div class="tab-mb-btn  tab-mb-btn1 justify-content-between d-lg-none d-flex align-items-center " data-tab="ctab2" >
                                    <p class="mb-0">Pharmaceutical Analysis</p>      <i class="bi bi-plus-circle-fill"></i>   <i class="bi bi-dash-circle-fill"></i>
                             </div>
                             
                              <div class="course-list" id="ctab2">
                                <div>
                                  <div class="accordion accordion-flush custom-accordion" id="accordionstab2">
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab2-accordionheading1">
                                        <button class="accordion-button " type="button" data-bs-toggle="collapse" data-bs-target="#tab2-collapse1" aria-expanded="true" aria-controls="tab2-collapse1">
                                          <span>Semester 1</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab2-collapse1" class="accordion-collapse collapse show" aria-labelledby="tab2-accordionheading1" data-bs-parent="#accordionstab2">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Modern Pharmaceutical Analytical Techniques</li>
                                                <li>Advanced Pharmaceutical Analysis </li>
                                                <li>Pharmaceutical Validation</li>
                                                <li>Food Analysis</li>
                                                <li>Pharmaceutical Analysis Practical I</li>
                                                <li>Seminar/Assignment </li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab2-accordionheading2">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab2-collapse2" aria-expanded="false" aria-controls="tab2-collapse2">
                                           <span>Semester 2</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab2-collapse2" class="accordion-collapse collapse" aria-labelledby="tab2-accordionheading2" data-bs-parent="#accordionstab2">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Advanced Instrumental Analysis</li>
                                                <li>Modern Bio - Analytical Techniques</li>
                                                <li>Quality Control and Quality Assurance</li>
                                                <li>Herbal and Cosmetic Analysis</li>
                                                <li>Pharmaceutical Analysis Practical II</li>
                                                <li>Seminar/Assignment</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab2-accordionheading3">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab2-collapse3" aria-expanded="false" aria-controls="tab2-collapse3">
                                           <span>Semester 3</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab2-collapse3" class="accordion-collapse collapse" aria-labelledby="tab2-accordionheading3" data-bs-parent="#accordionstab2">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Research Methodology and Biostatistics* </li>
                                                <li>Journal club</li>
                                                <li>Discussion / Presentation (Proposal Presentation)</li>
                                                <li>Research Work</li>
                                            </ul>
                                             <P class="notes-text">* Non University Exam</P>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab2-accordionheading4">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab2-collapse4" aria-expanded="false" aria-controls="tab2-collapse4">
                                           <span>Semester 4</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab2-collapse4" class="accordion-collapse collapse" aria-labelledby="tab2-accordionheading4" data-bs-parent="#accordionstab2">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Journal Club</li>
                                                <li>Research Work</li>
                                                <li>Discussion/Final Presentation</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    </div>
                                </div>
                                          
                                 </div>

                                 <div class="tab-mb-btn  tab-mb-btn1 justify-content-between d-lg-none d-flex align-items-center " data-tab="ctab3" >
                                    <p class="mb-0">Pharmacy Practice</p>      <i class="bi bi-plus-circle-fill"></i>   <i class="bi bi-dash-circle-fill"></i>
                             </div>
                             
                              <div class="course-list" id="ctab3">
                                <div>
                                  <div class="accordion accordion-flush custom-accordion" id="accordionstab3">
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab3-accordionheading1">
                                        <button class="accordion-button " type="button" data-bs-toggle="collapse" data-bs-target="#tab3-collapse1" aria-expanded="true" aria-controls="tab3-collapse1">
                                          <span>Semester 1</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab3-collapse1" class="accordion-collapse collapse show" aria-labelledby="tab3-accordionheading1" data-bs-parent="#accordionstab3">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Clinical Pharmacy Practice</li>
                                                <li>Pharmacotherapeutics - I </li>
                                                <li>Hospital & CommunityPharmacy</li>
                                                <li>Clinical Research</li>
                                                <li>Pharmacy Practice Practical I</li>
                                                <li>Seminar/Assignment  </li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab3-accordionheading2">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab3-collapse2" aria-expanded="false" aria-controls="tab3-collapse2">
                                           <span>Semester 2</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab3-collapse2" class="accordion-collapse collapse" aria-labelledby="tab3-accordionheading2" data-bs-parent="#accordionstab3">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Principles of Quality Use of Medicines</li>
                                                <li>Pharmacotherapeutics II</li>
                                                <li>Clinical Pharmacokinetics & Therapeutic Drug Monitoring</li>
                                                <li>Pharmacoepidemiology & Pharmacoeconomics</li>
                                                <li>Pharmacy Practice Practical II</li>
                                                <li>Seminar/Assignment</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab3-accordionheading3">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab3-collapse3" aria-expanded="false" aria-controls="tab3-collapse3">
                                           <span>Semester 3</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab3-collapse3" class="accordion-collapse collapse" aria-labelledby="tab3-accordionheading3" data-bs-parent="#accordionstab3">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Research Methodology and Biostatistics*  </li>
                                                <li>Journal club</li>
                                                <li>Discussion / Presentation (Proposal Presentation)</li>
                                                <li>Research Work</li>
                                            </ul>
                                             <P class="notes-text">* Non University Exam</P>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab3-accordionheading4">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab3-collapse4" aria-expanded="false" aria-controls="tab3-collapse4">
                                           <span>Semester 4</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab3-collapse4" class="accordion-collapse collapse" aria-labelledby="tab3-accordionheading4" data-bs-parent="#accordionstab3">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Journal Club</li>
                                                <li>Research Work</li>
                                                <li>Discussion/Final Presentation</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    </div>
                                </div>
                                          
                                 </div>
                                 <div class="tab-mb-btn  tab-mb-btn1 justify-content-between d-lg-none d-flex align-items-center " data-tab="ctab4" >
                                    <p class="mb-0">Pharmacognosy</p>      <i class="bi bi-plus-circle-fill"></i>   <i class="bi bi-dash-circle-fill"></i>
                             </div>
                             
                              <div class="course-list" id="ctab4">
                                <div>
                                  <div class="accordion accordion-flush custom-accordion" id="accordionstab4">
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab4-accordionheading1">
                                        <button class="accordion-button " type="button" data-bs-toggle="collapse" data-bs-target="#tab4-collapse1" aria-expanded="true" aria-controls="tab4-collapse1">
                                          <span>Semester 1</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab4-collapse1" class="accordion-collapse collapse show" aria-labelledby="tab4-accordionheading1" data-bs-parent="#accordionstab4">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Modern Pharmaceutical Analytical Techniques</li>
                                                <li>Advanced Pharmacognosy-1</li>
                                                <li>Phytochemistry</li>
                                                <li>Industrial Pharmacognostical Technology </li>
                                                <li>Pharmacognosy Practical I</li>
                                                <li>Seminar/Assignment  </li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab4-accordionheading2">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab4-collapse2" aria-expanded="false" aria-controls="tab4-collapse2">
                                           <span>Semester 2</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab4-collapse2" class="accordion-collapse collapse" aria-labelledby="tab4-accordionheading2" data-bs-parent="#accordionstab4">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Medicinal Plant biotechnology</li>
                                                <li>Advanced Pharmacognosy-II</li>
                                                <li>Indian system of medicine</li>
                                                <li>Herbal cosmetics</li>
                                                <li>Pharmacognosy Practical II</li>
                                                <li>Seminar/Assignment</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab4-accordionheading3">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab4-collapse3" aria-expanded="false" aria-controls="tab4-collapse3">
                                           <span>Semester 3</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab4-collapse3" class="accordion-collapse collapse" aria-labelledby="tab4-accordionheading3" data-bs-parent="#accordionstab4">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Research Methodology and Biostatistics*   </li>
                                                <li>Journal club</li>
                                                <li>Discussion / Presentation (Proposal Presentation)</li>
                                                <li>Research Work</li>
                                            </ul>
                                             <P class="notes-text">* Non University Exam</P>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab4-accordionheading4">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab4-collapse4" aria-expanded="false" aria-controls="tab4-collapse4">
                                           <span>Semester 4</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab4-collapse4" class="accordion-collapse collapse" aria-labelledby="tab4-accordionheading4" data-bs-parent="#accordionstab4">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Journal Club</li>
                                                <li>Research Work</li>
                                                <li>Discussion / Final Presentation</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    </div>
                                </div>
                                          
                                 </div>

                                  <div class="tab-mb-btn  tab-mb-btn1 justify-content-between d-lg-none d-flex align-items-center " data-tab="ctab5" >
                                    <p class="mb-0">Pharmacology</p>      <i class="bi bi-plus-circle-fill"></i>   <i class="bi bi-dash-circle-fill"></i>
                             </div>
                             
                          <div class="course-list" id="ctab5">
                                   <div>
                                  <div class="accordion accordion-flush custom-accordion" id="accordionstab5">
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab4-accordionheading1">
                                        <button class="accordion-button " type="button" data-bs-toggle="collapse" data-bs-target="#tab4-collapse1" aria-expanded="true" aria-controls="tab4-collapse1">
                                          <span>Semester 1</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab4-collapse1" class="accordion-collapse collapse show" aria-labelledby="tab4-accordionheading1" data-bs-parent="#accordionstab5">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Modern Pharmaceutical Analytical Techniques</li>
                                                <li>Advanced Pharmacology - I </li>
                                                <li>Pharmacological & Toxicological Screening Methods -I</li>
                                                <li>Cellular and Molecular Pharmacology</li>
                                                <li>Pharmacology Practical I </li>
                                                <li>Seminar/Assignment  </li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab4-accordionheading2">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab4-collapse2" aria-expanded="false" aria-controls="tab4-collapse2">
                                           <span>Semester 2</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab4-collapse2" class="accordion-collapse collapse" aria-labelledby="tab4-accordionheading2" data-bs-parent="#accordionstab5">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Advanced Pharmacology II</li>
                                                <li>Pharmacological and Toxicological Screening  Methods - II</li>
                                                <li>Principles of Drug Discovery</li>
                                                <li>Experimental Pharmacology practical - II</li>
                                                <li>Pharmacology Practical II</li>
                                                <li>Seminar/Assignment</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab4-accordionheading3">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab4-collapse3" aria-expanded="false" aria-controls="tab4-collapse3">
                                           <span>Semester 3</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab4-collapse3" class="accordion-collapse collapse" aria-labelledby="tab4-accordionheading3" data-bs-parent="#accordionstab5">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Research Methodology and Biostatistics*   </li>
                                                <li>Journal club</li>
                                                <li>Discussion / Presentation (Proposal Presentation)</li>
                                                <li>Research Work</li>
                                            </ul>
                                             <P class="notes-text">* Non University Exam</P>
                                        </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="tab4-accordionheading4">
                                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#tab4-collapse4" aria-expanded="false" aria-controls="tab4-collapse4">
                                           <span>Semester 4</span> 
                                          <i class="bi bi-chevron-down"></i>
                                        </button>
                                        </h2>
                                        <div id="tab4-collapse4" class="accordion-collapse collapse" aria-labelledby="tab4-accordionheading4" data-bs-parent="#accordionstab5">
                                        <div class="accordion-body">
                                            <ul>
                                                <li>Journal Club</li>
                                                <li>Research Work</li>
                                                <li>Discussion / Final Presentation</li>
                                            </ul>
                                        </div>
                                        </div>
                                    </div>
                                    </div>
                                </div>
                              </div>
                              
                           
                            
                               
                            
                              
                                </div>
                                
                            </div>
                        </div>
                    </div>
                  </div>
          </div>
       
       
       
          <uc4:academic_highlights ID="academic_highlights" runat="server" />
        </div>
        <uc2:footer ID="footer" runat="server" />
        
         
    <script src="assets-new/js/jquery.min.js"></script> 
    <script src="assets-new/js/aos.js"></script>
    <script src="assets-new/js/bootstrap-bundle.min.js"></script>
    <script src="assets-new/js/jquery.fancybox.min.js"></script>
    <script src="assets-new/js/swiper.min.js"></script>
<script src="assets-new/js/script.js"></script>

    <script>
    //    Accordion script
$(document).ready(function(){
            const tabs = document.querySelectorAll('.tabs-btn-list li');

tabs.forEach((tab, index) => {
    tab.addEventListener('click', () => {
        // Remove active class from all tabs
        tabs.forEach((t) => t.classList.remove('active'));

        // Add active class to the clicked tab
        tab.classList.add('active');
       
        // Get the data-tab value and index
        const dataTabValue = tab.getAttribute('data-tab');
        $('.course-list').hide();
        $('#'+dataTabValue).show();
        // console.log('Data-tab value:', dataTabValue);
        console.log('Index value:', index);

        for(let j=0;j<tabs.length;j++){
            tabs[j].classList.remove('line');
        }

        for(let i=0;i<index;i++){
                tabs[i].classList.add('line');
               
        }
        
    });
});
              
});
 $('.tab-mb-btn:not(.active) i.bi-dash-circle-fill').hide();
 $('.tab-mb-btn.active i.bi-plus-circle-fill').hide();
$('.tab-mb-btn').click(function(){
    
    if ($(this).hasClass('active')) {
     
    }
    else{
        $('.tab-mb-btn').removeClass('active');
        
    $(this).addClass('active');
    $('.tab-mb-btn i.bi-dash-circle-fill').hide();
    $('.tab-mb-btn i.bi-plus-circle-fill').show();
    $(this).children('i.bi-dash-circle-fill').show();
    $(this).children('i.bi-plus-circle-fill').hide();

    
    // $('.tab-mb-btn i').removeClass('bi-plus-circle-fill');
    // $(this).children('i').addClass('bi-dash-circle-fill');
    var getdatatabvalue = $(this).attr('data-tab');
    $('.course-list').hide('slow'); 
    $('#'+getdatatabvalue).show('slow');
    }
    
});
    </script>
</body>
</html>