<%@ Page Language="C#" AutoEventWireup="true" CodeFile="events.aspx.cs" Inherits="Event_frontent_integration" %>

<%@ Register Src="includes-new/header.ascx" TagPrefix="uc" TagName="header" %>
<%@ Register Src="includes-new/footer.ascx" TagPrefix="uc2" TagName="footer" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Events</title>
    <link rel="icon" href="assets-new/img/fav.png">
    <meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <!-- Open Graph / Facebook -->
    <link rel="canonical" href="http://www.periyarpharma.in/events" />
    <meta property="og:type" content="website">
    <meta property="og:url" content="http://www.periyarpharma.in/events">
    <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
    <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">

    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image">
    <meta property="twitter:url" content="http://www.periyarpharma.in/events">
    <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
    <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">

    <link rel="stylesheet" type="text/css" href="assets-new/css/aos.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/jquery.fancybox.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/swiper.min.css">
    <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/style.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
    <link rel="stylesheet" type="text/css" href="assets-new/css/events.css">
    <!-- <link rel="stylesheet" type="text/css" href="assets-new/css/index.css"> -->
    <!-- <link rel="stylesheet" type="text/css" href="assets-new/css/academic.css"> -->
</head>
<body>
    <uc:header ID="header" runat="server" />
    <section class="banner-section">
        <div class="banner-section-inner">
            <img src="assets-new/img/Event-banner.jpg" class="img-fluid">
            <div class="overlay"></div>
            <div class="banner-container ">
                <div class="banner-content ">
                    <h1 class="mb-0">Events</h1>

                </div>
            </div>
        </div>
    </section>

    <div class="col-11 mx-auto grievance-container px-4 py-5 mb-5">
        <div class="event-group col-12 pb-4 pt-3">
            <div class="row  pb-2 row-gap">





                <asp:Repeater ID="rptAlbums" runat="server" OnItemDataBound="rptAlbums_ItemDataBound">
                    <ItemTemplate>
                        <div class="col-lg-4 col-md-6 mb-lg-0 mb-3  albumset">
                            <div class="event-box">
                                <div class="event-img-box" onclick="openGallery('<%# Eval("Sno") %>')">
                                    <div class="img-box-inner">
                                        <a id='cover-<%# Eval("Sno") %>' class="event-img-box-linear"
                                            href='<%# BindURL(Eval("EventImage").ToString(), Eval("Sno").ToString()) %>'
                                            data-fancybox='gallery-<%# Eval("Sno") %>'
                                            data-caption='<%# GetFancyCaption(Eval("AlbumName")) %>'
                                            data-options='{"buttons":["close"], "infobar":false, "arrows":true, "thumbs":false}'>
                                            <img src='<%# BindURL(Eval("EventImage").ToString(), Eval("Sno").ToString()) %>'
                                                class="img-fluid event-thumbimg" alt="image" />
                                                 <img src="assets-new/img/image-icon.svg" class="img-icon" alt="album-icon">
                                        </a>
                                    </div>
                                </div>
                                <div class="event-content">
                                    <p class="mb-2"><%# Eval("Albumname") %></p>
                                    <hr class="col-10 m-0">
                                                                        <span class="event-date mt-1"><%# 
                                    (Eval("EventEndDate") != DBNull.Value 
                                        && Convert.ToDateTime(Eval("EventEndDate")) > new DateTime(1753,1,1) 
                                        && Convert.ToDateTime(Eval("EventEndDate")) < new DateTime(9999,12,31)) 
                                    ? string.Format("{0:dd-MM-yyyy} to {1:dd-MM-yyyy}", Eval("EventFromDate"), Eval("EventEndDate")) 
                                    : string.Format("{0:dd-MM-yyyy}", Eval("EventFromDate")) 
                                    %></span>
                                </div>
                                <!-- Nested Repeater for Lightbox Images -->
                                <asp:Repeater ID="rptLightboxImages" runat="server">
                                    <ItemTemplate>
                                        <a id='cover-<%# Eval("Sno") %>'
                                            href='<%# BindURL(Eval("EventImage").ToString(), Eval("Sno").ToString()) %>'
                                            data-fancybox='gallery-<%# Eval("Sno") %>'
                                            data-caption='<%# GetFancyCaption(Eval("AlbumName")) %>'
                                            style="display: none;"></a>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>




            </div>

            <div id="pagination-container"></div>
        </div>
    </div>


    <uc2:footer ID="footer" runat="server" />

    <script src="assets-new/js/jquery.min.js"></script>
    <script src="assets-new/js/aos.js"></script>
    <script src="assets-new/js/bootstrap-bundle.min.js"></script>
    <script src="assets-new/js/jquery.fancybox.min.js"></script>
    <script src="assets-new/js/swiper.min.js"></script>
    <script src="assets-new/js/script.js"></script>
    <script src="assets-new/js/simplepagination.js"></script>



    <script>
        const swiper = new Swiper('.gallery-slide', {
            // Optional parameters
            allowTouchMove: false, // Disables touch swipe
            slidesPerView: 1.2,
            spaceBetween: 10,
            centeredSlides: true,
            loop: true,
            autoplay: true,
            speed: 3000,
            autoplay: {
                delay: 4000, // No delay between slides

                disableOnInteraction: false
            },
            // If we need pagination
            pagination: {
                el: '.gallery-swiper-pagination',
                clickable: true,
            },

            // Navigation arrows
            navigation: {
                nextEl: '.gallery-swiper-next',
                prevEl: '.gallery-swiper-prev ',
            },
            breakpoints: {
                600: {
                    slidesPerView: 1.7,

                }
            }

        });

        const couseslide1 = new Swiper('.courseslide1', {
            // Optional parameters
            direction: 'horizontal',
            slidesPerView: 2,
            spaceBetween: 10,
            loop: true,
            speed: 5000,
            autoplay: true,
            autoplay: {
                delay: 0, // No delay between slides

                disableOnInteraction: false
            },
            allowTouchMove: false, // Prevent manual swipe
            breakpoints: {
                992: {
                    direction: 'vertical',
                    slidesPerView: 2,
                    spaceBetween: 10,
                    loop: true,
                    speed: 5000,
                    autoplay: true,
                    autoplay: {
                        delay: 0, // No delay between slides

                        disableOnInteraction: false
                    },
                    allowTouchMove: false, // Prevent manual swipe

                },
                868: {
                    direction: 'horizontal',
                    slidesPerView: 2,
                    spaceBetween: 10,
                    loop: true,
                    speed: 5000,
                    autoplay: true,
                    autoplay: {
                        delay: 0, // No delay between slides

                        disableOnInteraction: false
                    },
                    allowTouchMove: false, // Prevent manual swipe

                },
                768: {
                    direction: 'horizontal',
                    slidesPerView: 1,
                    spaceBetween: 10,
                    loop: true,
                    speed: 5000,
                    autoplay: true,
                    autoplay: {
                        delay: 0, // No delay between slides

                        disableOnInteraction: false
                    },
                    allowTouchMove: false, // Prevent manual swipe

                }
            }

        });
        const couseslide2 = new Swiper('.courseslide2', {
            // Optional parameters
            direction: 'horizontal',
            slidesPerView: 2,
            spaceBetween: 10,
            loop: true,
            speed: 10000,

            autoplay: {
                delay: 1000, // No delay between slides
                reverseDirection: true, // Swiper 3.3.1 does not support this, so we use CSS instead
                disableOnInteraction: false
            },
            allowTouchMove: false, // Prevent manual swipe
            breakpoints: {
                992: {
                    direction: 'vertical',
                    slidesPerView: 2,
                    spaceBetween: 10,
                    loop: true,
                    speed: 10000,

                    autoplay: {
                        delay: 1000, // No delay between slides
                        reverseDirection: true, // Swiper 3.3.1 does not support this, so we use CSS instead
                        disableOnInteraction: false
                    },
                    allowTouchMove: false, // Prevent manual swipe
                },

                868: {
                    direction: 'horizontal',
                    slidesPerView: 2,
                    spaceBetween: 10,
                    loop: true,
                    speed: 10000,

                    autoplay: {
                        delay: 1000, // No delay between slides
                        reverseDirection: true, // Swiper 3.3.1 does not support this, so we use CSS instead
                        disableOnInteraction: false
                    },
                    allowTouchMove: false, // Prevent manual swipe
                },
                768: {
                    direction: 'horizontal',
                    slidesPerView: 1,
                    spaceBetween: 10,
                    loop: true,
                    speed: 10000,

                    autoplay: {
                        delay: 1000, // No delay between slides
                        reverseDirection: true, // Swiper 3.3.1 does not support this, so we use CSS instead
                        disableOnInteraction: false
                    },
                    allowTouchMove: false, // Prevent manual swipe
                }
            }


        });





        function event1poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/awareness-programme/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "Awareness Programme on 'Women Safety'"
                },
                {
                    src: "assets-new/img/awareness-programme/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "Awareness Programme on 'Women Safety'"
                },
                {
                    src: "assets-new/img/awareness-programme/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "Awareness Programme on 'Women Safety'"
                },
                {
                    src: "assets-new/img/awareness-programme/img-4.jpg", // Your image URL
                    type: "image",
                    caption: "Awareness Programme on 'Women Safety'"
                }
            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }


        function event2poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/periyar-146th-bday/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-4.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-5.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-6.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-7.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-8.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-9.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-10.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                },
                {
                    src: "assets-new/img/periyar-146th-bday/img-11.jpg", // Your image URL
                    type: "image",
                    caption: "Periyar's 146th Birthday "
                }

            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }



        function event3poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/scientific-conference-exhibition/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "Scientific Conference & Exhibition"
                },
                {
                    src: "assets-new/img/scientific-conference-exhibition/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "Scientific Conference & Exhibition"
                },
                {
                    src: "assets-new/img/scientific-conference-exhibition/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "Scientific Conference & Exhibition"
                }
            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }

        function event4poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/sports-cultural-meet/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-4.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-5.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-6.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-7.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-8.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-9.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-10.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-11.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-12.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-13.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-14.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-15.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-16.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-17.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-18.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-19.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-20.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-21.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-22.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                },
                {
                    src: "assets-new/img/sports-cultural-meet/img-23.jpg", // Your image URL
                    type: "image",
                    caption: "Sports & Cultural Meet"
                }

            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }

        function event5poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/national-deworming-day/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "National Deworming Day"
                },
                {
                    src: "assets-new/img/national-deworming-day/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "National Deworming Day"
                },
                {
                    src: "assets-new/img/national-deworming-day/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "National Deworming Day"
                }
            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }


        function event6poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/national-seminar/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "National Seminar"
                },
                {
                    src: "assets-new/img/national-seminar/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "National Seminar"
                },
                {
                    src: "assets-new/img/national-seminar/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "National Seminar"
                },
                {
                    src: "assets-new/img/national-seminar/img-4.jpg", // Your image URL
                    type: "image",
                    caption: "National Seminar"
                },
                {
                    src: "assets-new/img/national-seminar/img-5.jpg", // Your image URL
                    type: "image",
                    caption: "National Seminar"
                },
                {
                    src: "assets-new/img/national-seminar/img-6.jpg", // Your image URL
                    type: "image",
                    caption: "National Seminar"
                },
                {
                    src: "assets-new/img/national-seminar/img-7.jpg", // Your image URL
                    type: "image",
                    caption: "National Seminar"
                }
            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }

        function event7poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/world-population-day/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "World Population Day"
                },
                {
                    src: "assets-new/img/world-population-day/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "World Population Day"
                },
                {
                    src: "assets-new/img/world-population-day/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "World Population Day"
                }
            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }



        function event8poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/cancer-awareness/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-4.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-5.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-6.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-7.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-8.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-9.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-10.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                },
                {
                    src: "assets-new/img/cancer-awareness/img-11.jpg", // Your image URL
                    type: "image",
                    caption: "Cancer Awareness & Detection Camp"
                }
            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }



        function event9poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/world-no-tobacco-day-awareness/img-1.jpg", // Your image URL
                    type: "image",
                    caption: "World No Tobacco Day Awareness"
                },
                {
                    src: "assets-new/img/world-no-tobacco-day-awareness/img-2.jpg", // Your image URL
                    type: "image",
                    caption: "World No Tobacco Day Awareness"
                },
                {
                    src: "assets-new/img/world-no-tobacco-day-awareness/img-3.jpg", // Your image URL
                    type: "image",
                    caption: "World No Tobacco Day Awareness"
                },
                {
                    src: "assets-new/img/world-no-tobacco-day-awareness/img-4.jpg", // Your image URL
                    type: "image",
                    caption: "World No Tobacco Day Awareness"
                },

            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }



        function event10poupimage() {
            $.fancybox.open([
                {
                    src: "assets-new/img/international-yoga-day/img-1.jpg", // Your image URL
                    type: "image",
                    caption: " International Yoga Day"
                },
                {
                    src: "assets-new/img/international-yoga-day/img-2.jpg", // Your image URL
                    type: "image",
                    caption: " International Yoga Day"
                },
                {
                    src: "assets-new/img/international-yoga-day/img-3.jpg", // Your image URL
                    type: "image",
                    caption: " International Yoga Day"
                },
                {
                    src: "assets-new/img/international-yoga-day/img-4.jpg", // Your image URL
                    type: "image",
                    caption: "International Yoga Day"
                },

            ], {

                buttons: ['close'],         // Disable all buttons
                infobar: false,      // Hide image index info (e.g., "1 / 2")
                loop: false           // Allow continuous image scrolling
            });
        }
    </script>








    <script>
        var items = $(".albumset");
        var numItems = items.length;
        var perPage = 9;

        items.slice(perPage).hide();

        $('#pagination-container').pagination({
            items: numItems,
            itemsOnPage: perPage,
            prevText: "&laquo;",
            nextText: " &raquo;",
            onPageClick: function (pageNumber) {
                var showFrom = perPage * (pageNumber - 1);
                var showTo = showFrom + perPage;
                items.hide().slice(showFrom, showTo).show();
            }
        });
    </script>
</body>
</html>
