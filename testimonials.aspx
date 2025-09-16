<%@ Page Language="C#" AutoEventWireup="true" CodeFile="testimonials.aspx.cs" Inherits="testimonials" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>

    <!DOCTYPE html
      PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
    <html xmlns="http://www.w3.org/1999/xhtml">

    <head>
      <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
      <title>Testimonials - Periyar Pharma</title>
      <link href="images/fav.png" rel="shortcut icon" />
      <meta name="viewport" content="width=device-width, user-scalable=no" />


      <meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
      <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
      
              <link rel="canonical" href="https://periyarpharma.in/testimonials.aspx" />
      <!-- Open Graph / Facebook -->
      <meta property="og:type" content="website">
      <meta property="og:url" content="https://periyarpharma.in/testimonials.aspx">
      <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
      <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
      <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
      
      <!-- Twitter -->
      <meta property="twitter:card" content="summary_large_image">
      <meta property="twitter:url" content="https://periyarpharma.in/testimonials.aspx">
      <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
      <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
      

      <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
      <link href="css/style.css" rel="stylesheet" />
      <link href="assets/css/style.css" rel="stylesheet" />
     
  
      <link href="css/webinars.css" rel="stylesheet" />

      <link href="css/proud-alumni.css" rel="stylesheet" />
      <link rel="stylesheet" type="text/css" href="assets/css/magnific-popup.css" />
      <link href="css/responsive.css" rel="stylesheet" />
     
      <link href="css/font-awesome.css" rel="stylesheet" />

      <!--lean slider start-->
      <link rel="stylesheet" href="css/lean.css" type="text/css" />
      <!--lean slider end-->

      <link href="css/slick.css" rel="stylesheet" />

      
      <link href="css/enrollment-form.css" rel="stylesheet" />
      <link href="assets-new/css/style.css" rel="stylesheet" />
      <link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
      <link rel="stylesheet" type="text/css" href="assets-new/css/testimonials.css">
    </head>

    <body>
      <form id="form1" runat="server">
        <uc:header ID="header" runat="server" />   
        <section class="banner-section" data-aos="fade-in" data-aos-duration="1500">
          <div class="banner-section-inner">
          <img src="assets-new/img/tesimonial-banner.jpg" class="img-fluid">
          <div class="overlay"></div>
          <div class="banner-container ">
              <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
                  <h1 class="mb-0 text-white" >Testimonals</h1>
                 
              </div>
          </div>
           </div>
         </section>
  


        <div class="col-lg-11 mx-auto">
          <div class="overall-testimonials my-5 pt-4">


            <asp:Repeater ID="rprTestimonial" runat="server">
              <ItemTemplate>
                <div class="col-lg-4 px-0 brd-rad-7">
                  <figure class="snip1197">
                    <figcaption>
                      <blockquote><%#Eval("TestimonialContent")%> </blockquote>
                      <div class="arrow"></div>
                    </figcaption>
                    <div class="rgt-cont">
                      <img src="alumnipdf/<%#Eval("PhotoUrl")%>"
                        alt="sq-sample10" />
                      <h3 class="testimonial-title"><%#Eval("Name")%></h3>
                      <span class="f-13"><%#Eval("Department")%><br> (Batch : <%#Eval("Batch")%>)</span>
                    </div>

                  </figure>
                </div>

              </ItemTemplate>
            </asp:Repeater>

            <div class="col-lg-10 col-10 row mx-auto shadow upcoming-event animated fadeInUp" style="animation-delay: .3s">
              <h5 class="w-100 text-center">No Records</h5>
            </div> 

      
       <!-- <div class="col-lg-4 col-sm-6 col-12 px-0 brd-rad-7">
              <figure class="snip1197">
                <figcaption>
                  <blockquote>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt
                    ut labore et dolore magna aliqua. </blockquote>
                  <div class="arrow"></div>
                </figcaption>
                <div class="rgt-cont">
                  <img src="https://s3-us-west-2.amazonaws.com/s.cdpn.io/331810/sq-sample10.jpg" alt="sq-sample10" />
                  <h3 class="testimonial-title">Pavitra Kailash</h3>
                  <span class="f-13">Alumnus of CSE,<br> (Batch: 2012-16)</span>
                </div>
             
              </figure>
            </div>  -->

   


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

          function copyTextValue() {

            if (document.getElementById('check1').checked) {
              let text1 = document.getElementById('txtMobileNo').value;
              document.getElementById('txtWhatsApp').value = text1;
              $('#txtMobileNo').change(function () {
                $('#txtWhatsApp').val($(this).val());
              });
            }
            else {
              document.getElementById('txtWhatsApp').value = "";
            }
          }


          $(".custom-file-input").on("change", function () {
            var fileName = $(this).val().split("\\").pop();
            $(this).siblings(".custom-file-label").addClass("selected").html(fileName);
          });
        </script>
        <script>


          $(document).ready(function () {

            // add this code after popup JS file is included

            $.magnificPopup.instance.next = function () {

              // if index is not last, call parent method

              if ($.magnificPopup.instance.index < $.magnificPopup.instance.items.length - 1) {

                // You may call parent ("original") method like so:

                $.magnificPopup.proto.next.call(this /*, optional arguments */);

              }

            };

            $.magnificPopup.instance.prev = function () {

              // if index is not first, call parent method

              if ($.magnificPopup.instance.index > 0) {

                // You may call parent ("original") method like so:

                $.magnificPopup.proto.prev.call(this /*, optional arguments */);

              }

            };



            $.magnificPopup.instance.toggleArrows = function () {

              // if index is not last, show the Next-Image Arrow Button:

              if ($.magnificPopup.instance.index < $.magnificPopup.instance.items.length - 1) {

                $(".mfp-arrow-right").show();

              }

              // if index is last, hide the Next-Image Arrow Button:

              if ($.magnificPopup.instance.index == $.magnificPopup.instance.items.length - 1) {

                $(".mfp-arrow-right").hide();

              }



              // if index is not first, show the Previous-Image Arrow Button:

              if ($.magnificPopup.instance.index > 0) {

                $(".mfp-arrow-left").show();

              }

              // if index is first, hide the Previous-Image Arrow Button:

              if ($.magnificPopup.instance.index == 0) {

                $(".mfp-arrow-left").hide();

              }

            };



            $.magnificPopup.instance.updateItemHTML = function () {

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

                opener: function (element) {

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

                opener: function (element) {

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
                opener: function (element) {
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
                opener: function (element) {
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
                opener: function (element) {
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
                opener: function (element) {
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
          jQuery(function ($) {

            // Function which adds the 'animated' class to any '.animatable' in view
            var doAnimations = function () {

              // Calc current offset and get all animatables
              var offset = $(window).scrollTop() + $(window).height(),
                $animatables = $('.animatable');

              // Unbind scroll handler if we have no animatables
              if ($animatables.length == 0) {
                $(window).off('scroll', doAnimations);
              }

              // Check all animatables and animate them if necessary
              $animatables.each(function (i) {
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