<%@ Page Language="C#" AutoEventWireup="true" CodeFile="new-gallery.aspx.cs" Inherits="new_gallery" %>

<%@ Register Src="~/includes/Footer.ascx" TagPrefix="uc1" TagName="Footer" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>News &amp; Events</title>
<link href="images/fav.png" rel="shortcut icon" />
<meta name="viewport" content="width=device-width, user-scalable=no" />

<link href="css/style.css" rel="stylesheet" />
<link href="css/responsive.css" rel="stylesheet" />

<link href="https://fonts.googleapis.com/css?family=Montserrat:400,700" rel="stylesheet">
<link href="https://fonts.googleapis.com/css?family=Oswald:400,700" rel="stylesheet">

<link href="css/font-awesome.css" rel="stylesheet" />

<!--lean slider start-->
<link rel="stylesheet" href="css/lean.css" type="text/css" />
<!--lean slider end-->

<link href="css/slick.css" rel="stylesheet" />

<link rel="stylesheet" href="css/jquery.fancybox.css" />
 
 <script>
  (function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){
  (i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o),
  m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m)
  })(window,document,'script','https://www.google-analytics.com/analytics.js','ga');

  ga('create', 'UA-87758058-1', 'auto');
  ga('send', 'pageview');

</script>
 

</head>

<body>


<div class="header-new">
	<div class="">
    	<div class="header-new-inner">
            <div class="logo-new">
                <span><a href="index.aspx"><img src="images/logo1.png" /></a></span>
            </div>
            <div class="wid-100">
            	<div class="r-menu">
                	<div class="top-menu">
                    	<ul class="tt-menu">
                        	<li><a href="index.aspx"><i class="fa fa-home"></i></a></li>
                        	<li><a href="about.aspx">About</a></li>
                            <li><a href="hightlights.aspx">Highlights</a></li>
                           <!-- <li><a href="#">News & Events</a></li>-->
                            <li><a href="Contact.aspx">Contact</a></li>
                        </ul>
                        <p class="social">
                            <a href="#"><img src="images/fb.png" /></a>
                            <a href="#"><img src="images/tw.png" /></a>
                            <a href="#"><img src="images/gp.png" /></a>
                        </p>
                    </div>
                    <div class="clear"></div>
                    <div class="bt-menu">
                    	<div class="res-menu"><a href="javascript:void(0);"><i class="fa fa-bars"></i></a></div>
                    	<ul class="bb-menu">
                        	<li><a href="javascript:void(0);" class="sub ">ACADEMIC <i class="fa fa-angle-down hvr-hang" aria-hidden="true"></i></a>
                                <ul class="submenu">
                                	<li><a href="DPHARM.aspx">D.PHARM</a></li>	
                                	<li><a href="BPHARM.aspx">B.PHARM</a></li>
                                    <li><a href="MPHARM.aspx">M.PHARM</a></li>
                                    <li><a href="phd.aspx" class="sm">Ph.D</a></li>
                                    <li><a href="DMLT.aspx">DMLT</a></li>
                                   
                                </ul>
                            </li>
                            <li><a href="javascript:void(0);">Departments <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                                <ul class="submenu">
                                    <li><a href="pharmaceutics.aspx">PHARMACEUTICS</a></li>	
                                    <li><a href="pharmaceuticalchemistry.aspx">PHARMACEUTICAL CHEMISTRY</a></li>	
                                    <li><a href="pharmacognosy.aspx">PHARMACOGNOSY</a></li>	
                                    <li><a href="pharmacology.aspx">PHARMACOLOGY</a></li>
                                    <li><a href="pharmacypractice.aspx">PHARMACY PRACTICE</a></li>
                                    <li><a href="medicallaboratorytechnology.aspx">MEDICAL LABORATORY TECHNOLOGY</a></li>
                                </ul>
                            </li>
                            <li><a href="javascript:void(0);">FACILITIES <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                                <ul class="submenu">
                                    <li><a href="javascript:void(0);">STUDENT FACILITIES <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                                        <ul class="dropmenu">
                                            <li><a href="trainingandplacement.aspx">TRAINING & PLACEMENT CELL</a></li>
                                            <li><a href="centralauditorium.aspx">CENTRAL AUDITORIUM</a></li>
                                            <li><a href="counseling-services.aspx">COUNSELING SERVICES</a></li>
                                            <li><a href="physicaleducation.aspx">PHYSICAL EDUCATION</a></li>
                                            <li><a href="gymnastics.aspx">GYMNASIUM</a></li>
                                    		<li><a href="korean-karate.aspx">Taek-wondo (Korean Karate)</a></li>	
                                            <li><a href="hostel.aspx">PERIYAR HOSTEL</a></li>
                                            <li><a href="dispensary.aspx">PERIYAR MANIAMMAI Dispensary</a></li>	
                                        </ul>
                                    </li>	
                                    <li><a href="javascript:void(0);">CENTRAL FACILITIES <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                                        <ul class="dropmenu">
                                            <li><a href="Analyticallaboratory.aspx">ANALYTICAL LABORATORY</a></li>
                                            <li><a href="centralinstrumentationlaboratory.aspx">CENTRAL INSTRUMENTATION LABORATORY</a></li>
                                            <li><a href="computercentre.aspx">PERIYAR COMPUTER CENTRE</a></li>
                                             <li><a href="kalaignar-karunanidhi-library.aspx" class="sm">KALAIGNAR Dr. M. KARUNANIDHI LIBRARY</a></li>										 <li><a href="druginformationcenter.aspx">PERIYAR DRUG INFORMATION CENTRE</a></li>
                                              <li><a href="centralfacilities.aspx">EMD CENTRE</a></li>
                                            <li><a href="herbalfarm.aspx">HERBAL FARM</a></li>
                                            <li><a href="Animalhouse.aspx">ANIMAL HOUSE</a></li>
                                        </ul>
                                    </li>	
                                </ul>
                            </li>
                            <li><a href="javascript:void(0);">RESEARCH & Development <i class="fa fa-angle-down" aria-hidden="true"></i></a>
                                <ul class="submenu">
                                    <li><a href="mou.aspx" class="sm">MoU</a></li>	
                                    <li><a href="ppcs.aspx">PPCS</a></li>
                                    <li><a href="RD-cell.aspx">R & D Cell</a></li>
                                    <li><a href="newsletter.aspx">CAMPUS NEWSLETTERS</a></li>
                                    
                                </ul>
                            </li>
                            <li><a href="student-resources.aspx">STUDENTS RESOURCES </a></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div> 
</div>

<div class="inner-research-1">
	<div class="container">
    	<div class="in-menu">
        	<h3>NEWS & EVENTS</h3>
            <div class="clear"></div>
            <ul class="b-menu">
            	<li><a href="index.aspx">Home</a></li>
                <li><a href="student-resources.aspx">NEWS & EVENTS</a></li>
            </ul>
        </div>
    </div>
</div>

<div class="abt">
	<div class="container">
    	<div class="abt-inner">
            <div class="wid-80">
                <div class="abt-con">
                <div class="wid-3 show">
                <ul class="gallery-part">
                        	<li><a href="images/news/5/1.jpg" class="grly-0" title="World AIDS Day -2016" rel="1"><img src="images/news/5/1-small.jpg"   /></a></li>
                            <li><a href="images/news/5/2.jpg" class="grly-0" title="World AIDS Day -2016" rel="1"></a></li>
                            <li><a href="images/news/5/3.jpg" class="grly-0" title="World AIDS Day -2016" rel="1"></a></li>
                            <li><a href="images/news/5/4.jpg" class="grly-0" title="World AIDS Day -2016" rel="1"></a></li>
                            <li><a href="images/news/5/5.jpg" class="grly-0" title="World AIDS Day -2016" rel="1"></a></li>
                            <h2> World AIDS Day - 2016</h2>
                        </ul>
                </div>
                <div class="wid-3 show">
                <ul class="gallery-part">
                        	<li><a href="images/news/6/1.jpg" class="grly-01" title="Student Award - Centenary Celebrations of Tamil Short Story " rel="1"><img src="images/news/6/1-small.jpg"   /></a></li>
                            <h2> Student Award - Centenary Celebrations of Tamil Short Story </h2>
                        </ul>
                </div>
                    <div class="wid-3 show">
                <ul class="gallery-part">
                        	<li><a href="images/news/2/1.jpg" class="grly-1" title="National Pharmacy Week -2016" rel="1"><img src="images/news/2/1-small.jpg"   /></a></li>
                            <li><a href="images/news/2/2.jpg" class="grly-1" title="National Pharmacy Week -2016" rel="1"></a></li>
                            <li><a href="images/news/2/3.jpg" class="grly-1" title="National Pharmacy Week -2016" rel="1"></a></li>
                            <li><a href="images/news/2/4.jpg" class="grly-1" title="National Pharmacy Week -2016" rel="1"></a></li>
                            <li><a href="images/news/2/5.jpg" class="grly-1" title="National Pharmacy Week -2016" rel="1"></a></li>
                            <li><a href="images/news/2/6.jpg" class="grly-1" title="National Pharmacy Week -2016" rel="1"></a></li>
                            <h2>National Pharmacy Week - 2016</h2>
                        </ul>
                </div>
                	<div class="wid-3 show">
                    
                    	<ul class="gallery-part">
                        	<li><a href="images/news/1/1.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"><img src="images/news/1/1-small.jpg"   /></a></li>
                            <li><a href="images/news/1/2.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/3.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/4.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/5.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/6.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/7.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/8.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/9.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/10.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/11.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <li><a href="images/news/1/12.jpg" class="grly-2" title="Culturals and Events - 2016" rel="2"></a></li>
                            <h2>Culturals and Events - 2016</h2>
                        </ul>
                    </div>
                    
                    <div class="wid-3 show">
                    <ul class="gallery-part">
                        	<li><a href="images/news/3/1.jpg" class="grly-3" title="Cancer Campaign" rel="3"><img src="images/news/3/1-small.jpg"   /></a></li>
                            <li><a href="images/news/3/2.jpg" class="grly-3" title="Cancer Campaign" rel="3"></a></li>
                            <li><a href="images/news/3/3.jpg" class="grly-3" title="Cancer Campaign" rel="3"></a></li>
                            <li><a href="images/news/3/4.jpg" class="grly-3" title="Cancer Campaign" rel="3"></a></li>
                            <li><a href="images/news/3/5.jpg" class="grly-3" title="Cancer Campaign" rel="3"></a></li>
                            <li><a href="images/news/3/6.jpg" class="grly-3" title="Cancer Campaign" rel="3"></a></li>
                            <h2>CANCER CAMPAIGN</h2>
                        </ul>
                    </div>
                    
                    <div class="wid-3 show">
                    <ul class="gallery-part">
                        	<li><a href="images/news/4/1.jpg" class="grly-4" title="Sports Events" rel="4"><img src="images/news/4/1-small.jpg"   /></a></li>
                            <li><a href="images/news/4/2.jpg" class="grly-4" title="Sports Events" rel="4"></a></li>
                            <li><a href="images/news/4/3.jpg" class="grly-4" title="Sports Events" rel="4"></a></li>
                            <li><a href="images/news/4/4.jpg" class="grly-4" title="Sports Events" rel="4"></a></li>
                            <li><a href="images/news/4/5.jpg" class="grly-4" title="Sports Events" rel="4"></a></li>
                            <li><a href="images/news/4/6.jpg" class="grly-4" title="Sports Events" rel="4"></a></li>
                            <h2>Sports Events</h2>
                        </ul>
                    </div>
                    
                	
                  
                    
                </div>
            </div>
            <div class="wid-20">
            	<div class="m-menu">
                	<h2>ACADEMIC</h2>
                    <span class="cir"><img src="images/cc.png" /></span>
                    <ul class="q-link">
                        <li><a href="DPHARM.aspx">D.PHARM</a></li>	
                                	<li><a href="BPHARM.aspx">B.PHARM</a></li>
                                    <li><a href="MPHARM.aspx">M.PHARM</a></li>
                                    <li><a href="phd.aspx" class="sm">Ph.D</a></li>
                                    <li><a href="DMLT.aspx">DMLT</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>


    <form id="form1" runat="server">

        <uc1:Footer runat="server" ID="Footer" />
    </form>

</body>
</html>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.2/jquery.min.js"></script>

<script src="js/lean-slider.js"></script>
<script src="js/slick.min.js"></script>
<script src="js/responsiveslides.min.js"></script>
<script type="text/javascript" src="js/jquery.fancybox.pack.js"></script>
<script>
    $(function () {
             $(".grly-0").fancybox({ rel: 'grly-0' });
            $(".grly-01").fancybox({ rel: 'grly-01' });
			$(".grly-1").fancybox({rel:'grly-1'});
			$(".grly-2").fancybox({rel:'grly-2'});
			$(".grly-3").fancybox({rel:'grly-3'});
			$(".grly-4").fancybox({rel:'grly-4'});
        });
 </script>
	<script>
		$(function () {
		  $("#slider").responsiveSlides({
			auto: true,
			nav: true,
			speed: 500,
			namespace: "callbacks",
			pager: true,
		  });
		});
		
		
		var accordData = $(".tab_cont");
    var listItems = $(".abt-accord");
    $(".abt-accord").click(function () {

        if ($(this).hasClass("open")) {
            $(this).next().slideUp();
            listItems.removeClass("open");
            $(this).children(".arrow-pick").removeClass("pick-col");
            $(this).children(".type").removeClass("grey");

        }
        else {
            accordData.slideUp();
            listItems.removeClass("open");
            $(this).addClass("open");
            $(this).next().slideDown();
            $(this).children(".arrow-pick").addClass("pick-col");
            $(this).children(".type").addClass("grey");
        }
        return false;
    });
	
	</script>
<script src="js/js.js" type="text/javascript"></script>

