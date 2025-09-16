<%@ Page Language="C#" AutoEventWireup="true" CodeFile="enrollment-form.aspx.cs" Inherits="enrollment_form" %>
<%@ Register src="includes-new/header.ascx"  TagPrefix="uc" TagName="header" %>
<%@ Register src="includes-new/footer.ascx"  TagPrefix="uc2" TagName="footer" %>

    <!DOCTYPE html
      PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
    <html xmlns="http://www.w3.org/1999/xhtml">

    <head>
      <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
      <title>Enrollment Form</title>
      <link href="images/fav.png" rel="shortcut icon" />
      <meta name="viewport" content="width=device-width, user-scalable=no" />

      <meta name="title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
      <meta name="description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
      
        <link rel="canonical" href="https://periyarpharma.in/enrollment-form.aspx" />
      <!-- Open Graph / Facebook -->
      <meta property="og:type" content="website">
      <meta property="og:url" content="https://periyarpharma.in/enrollment-form.aspx">
      <meta property="og:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
      <meta property="og:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
      <meta property="og:image" content="https://periyarpharma.in/assets-new/img/Meta-img.jpg">
      
      <!-- Twitter -->
      <meta property="twitter:card" content="summary_large_image">
      <meta property="twitter:url" content="https://periyarpharma.in/enrollment-form.aspx">
      <meta property="twitter:title" content="Periyar College of Pharmaceutical Sciences - Excellence in Pharmacy Education">
      <meta property="twitter:description" content="Periyar College of Pharmaceutical Sciences empowers future pharmacists with quality education, research, and innovation for a thriving healthcare career.">
      

      <link rel="stylesheet " type="text/css" href="assets-new/css/bootstrap5-3-2.min.css">
      <link rel="stylesheet" type="text/css" href="assets-new/css/bootstrap-icons.min.css">
      <link href="assets-new/css/style.css" rel="stylesheet" />
      <link rel="stylesheet" type="text/css" href="assets-new/css/header.css">
  

      <link href="assets-new/css/proud-alumni.css" rel="stylesheet" />


     
      <link href="css/font-awesome.css" rel="stylesheet" />

      <!--lean slider start-->
      <link rel="stylesheet" href="css/lean.css" type="text/css" />
      <!--lean slider end-->



      <link href="assets-new/css/enrollment-form.css" rel="stylesheet" />
      
      <style>
        .overlay::after{
      background: linear-gradient(196deg, #ffffff36 0%, #183054 100%)
        }
        .popup-close-btn1{
          border: 0px;
    outline: 0px;
    font-size: 22px;
    background: transparent;
        }
      </style>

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
          <img src="assets-new/img/entrolment-banner.jpg" class="img-fluid">
          <div class="overlay"></div>
          <div class="banner-container ">
              <div class="banner-content " data-aos="slide-up" data-aos-duration="2000">
                  <h1 class="mb-0 text-white" >Enrollment Form</h1>
                 
              </div>
          </div>
           </div>
         </section>
       

        <div class="col-lg-9 col-xl-7 col-md-10 col-sm-10 mx-auto create-account mt-5 mb-5">
          <div class="card shadow">
            <div class="card-header">
              <h5 class="pt-0 pb-0">Welcome to Periyar Pharma Alumni</h5>
              <p class="mb-0 text-white">Already have an account? <a href="login.aspx">Login</a></p>
              <div class="bottom-line"></div>

            </div>
            <div class="card-body">

              <!-- <p class="mt-3 mb-2 f-14">You can also log in using any of the below methods</p> -->

              <div class="row mx-0 tag-btn mb-3 mt-4 d-flex justify-content-center">
                <div class="enroll col-xl-3 col-lg-4 col-sm-4 col-5 active">
                  <input name="EO2" type="button" id="EO2" class="btn btn-dark book-btn-slot-new E02"
                    onclick="window.location.href='enrollment-form.aspx'" value="Enrollment Form">
                </div>
                <span id="EPline2" class="col-sm-1 E02 E02_1 col-1"><span class="line"></span></span>
                <div class="share-rec col-xl-3 col-lg-4 col-sm-4 col-5">
                  <input name="PO3" type="button" id="PO3" class="btn btn-dark book-btn-slot-new P03"
                    onclick="window.location.href='share-recruitment.aspx'" value="Share Recruitment">
                </div>
              </div>

              <div id="login22" class="col-xl-12 col-lg-12 mx-auto login2 mt-4 px-0">
                <div class="form-group row mx-0">
                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>University / Board Registration Number</label>
                    <asp:TextBox ID="txtRegistrationNo" runat="server" CssClass="form-control" autocomplete="off">
                    </asp:TextBox>
                  </div>


                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Name <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" ClientIDMode="Static"
                      autocomplete="off"></asp:TextBox>
                    <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ValidationGroup="btn"
                        Display="Dynamic" ControlToValidate="txtName" ErrorMessage="Enter your Name">
                      </asp:RequiredFieldValidator>
                    </span>
                  </div>

                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Mobile Number <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtMobileNo" runat="server" CssClass="form-control" maxlength="10"
                      autocomplete="off"></asp:TextBox>
                    <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ValidationGroup="btn"
                        Display="Dynamic" ControlToValidate="txtMobileNo" ErrorMessage="Enter your mobile number">
                      </asp:RequiredFieldValidator>
                    </span>
                  </div>

                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Whatsapp Number <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtWhatsappNo" runat="server" CssClass="form-control" maxlength="10"
                      autocomplete="off"></asp:TextBox>
                    <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator31" runat="server" ValidationGroup="btn"
                        Display="Dynamic" ControlToValidate="txtWhatsappNo" ErrorMessage="Enter your WhatsApp number">
                      </asp:RequiredFieldValidator>
                    </span>
                  </div>
                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>E-mail Id <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtEmailId" runat="server" CssClass="form-control" autocomplete="off">
                    </asp:TextBox>
                    <span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ValidationGroup="btn"
                        Display="Dynamic" ControlToValidate="txtEmailId" ErrorMessage="Enter your Email Id">
                      </asp:RequiredFieldValidator>
                      <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                        ValidationGroup="btn" Display="Dynamic"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ControlToValidate="txtEmailId" ErrorMessage="Please Enter Valid Email Id">
                      </asp:RegularExpressionValidator>
                    </span>
                  </div>

                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Courses <span class="text-danger">*</span></label>

                    <asp:DropDownList ID="ddlDepartment" runat="server" class="custom-select">
                      <asp:ListItem Value="Select Department">Select Courses</asp:ListItem>
                      <asp:ListItem Value="DMLT">DMLT</asp:ListItem>
                      <asp:ListItem Value="D. Pharm">D. Pharm</asp:ListItem>
                      <asp:ListItem Value="B. Pharm">B. Pharm</asp:ListItem>
                      <asp:ListItem Value="M. Pharm">M. Pharm</asp:ListItem>
                      <asp:ListItem Value="Ph.D">Ph.D</asp:ListItem>
                  </asp:DropDownList>
                 <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                       ValidationGroup="btn" Display="Dynamic"
                     ControlToValidate="ddlDepartment" InitialValue="Select Department" ErrorMessage="Select Department">
                   </asp:RequiredFieldValidator></span>

                  </div>


                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Year of Admission</label>

                    <asp:DropDownList ID="ddlAdmissionyear" runat="server" class="custom-select">
                      <asp:ListItem Value="Select">Select</asp:ListItem>
                      <asp:ListItem Value="1982">1982</asp:ListItem>
                      <asp:ListItem Value="1983">1983</asp:ListItem>
                      <asp:ListItem Value="1984">1984</asp:ListItem>
                      <asp:ListItem Value="1985">1985</asp:ListItem>
                      <asp:ListItem Value="1986">1986</asp:ListItem>
                      <asp:ListItem Value="1987">1987</asp:ListItem>
                      <asp:ListItem Value="1988">1988</asp:ListItem>
                      <asp:ListItem Value="1989">1989</asp:ListItem>
                      <asp:ListItem Value="1990">1990</asp:ListItem>
                      <asp:ListItem Value="1991">1991</asp:ListItem>
                      <asp:ListItem Value="1992">1992</asp:ListItem>
                      <asp:ListItem Value="1993">1993</asp:ListItem>
                      <asp:ListItem Value="1994">1994</asp:ListItem>
                      <asp:ListItem Value="1995">1995</asp:ListItem>
                      <asp:ListItem Value="1996">1996</asp:ListItem>
                      <asp:ListItem Value="1997">1997</asp:ListItem>
                      <asp:ListItem Value="1998">1998</asp:ListItem>
                      <asp:ListItem Value="1999">1999</asp:ListItem>
                      <asp:ListItem Value="2000">2000</asp:ListItem>
                      <asp:ListItem Value="2001">2001</asp:ListItem>
                      <asp:ListItem Value="2002">2002</asp:ListItem>
                      <asp:ListItem Value="2003">2003</asp:ListItem>
                      <asp:ListItem Value="2004">2004</asp:ListItem>
                      <asp:ListItem Value="2005">2005</asp:ListItem>
                      <asp:ListItem Value="2006">2006</asp:ListItem>
                      <asp:ListItem Value="2007">2007</asp:ListItem>
                      <asp:ListItem Value="2008">2008</asp:ListItem>
                      <asp:ListItem Value="2009">2009</asp:ListItem>
                      <asp:ListItem Value="2010">2010</asp:ListItem>
                      <asp:ListItem Value="2011">2011</asp:ListItem>
                      <asp:ListItem Value="2012">2012</asp:ListItem>
                      <asp:ListItem Value="2013">2013</asp:ListItem>
                      <asp:ListItem Value="2014">2014</asp:ListItem>
                      <asp:ListItem Value="2015">2015</asp:ListItem>
                      <asp:ListItem Value="2016">2016</asp:ListItem>
                      <asp:ListItem Value="2017">2017</asp:ListItem>
                      <asp:ListItem Value="2018">2018</asp:ListItem>
                      <asp:ListItem Value="2019">2019</asp:ListItem>
                      <asp:ListItem Value="2020">2020</asp:ListItem>
                      <asp:ListItem Value="2021">2021</asp:ListItem>
                      <asp:ListItem Value="2022">2022</asp:ListItem>
                    </asp:DropDownList>
                                            
                                          <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                                    ValidationGroup="btn" Display="Dynamic"
                                                    ControlToValidate="ddlAdmissionyear" InitialValue="Select your Year of Admission"
                                              ErrorMessage="Select your Year of Admission">
                                                </asp:RequiredFieldValidator></span>
                  </div>



                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Year of Passing</label>
                    <asp:DropDownList ID="ddlPassingyear" runat="server" class="custom-select">
                      <asp:ListItem Value="Select">Select</asp:ListItem>
                      <asp:ListItem Value="1982">1982</asp:ListItem>
                      <asp:ListItem Value="1983">1983</asp:ListItem>
                      <asp:ListItem Value="1984">1984</asp:ListItem>
                      <asp:ListItem Value="1985">1985</asp:ListItem>
                      <asp:ListItem Value="1986">1986</asp:ListItem>
                      <asp:ListItem Value="1987">1987</asp:ListItem>
                      <asp:ListItem Value="1988">1988</asp:ListItem>
                      <asp:ListItem Value="1989">1989</asp:ListItem>
                      <asp:ListItem Value="1990">1990</asp:ListItem>
                      <asp:ListItem Value="1991">1991</asp:ListItem>
                      <asp:ListItem Value="1992">1992</asp:ListItem>
                      <asp:ListItem Value="1993">1993</asp:ListItem>
                      <asp:ListItem Value="1994">1994</asp:ListItem>
                      <asp:ListItem Value="1995">1995</asp:ListItem>
                      <asp:ListItem Value="1996">1996</asp:ListItem>
                      <asp:ListItem Value="1997">1997</asp:ListItem>
                      <asp:ListItem Value="1998">1998</asp:ListItem>
                      <asp:ListItem Value="1999">1999</asp:ListItem>
                      <asp:ListItem Value="2000">2000</asp:ListItem>
                      <asp:ListItem Value="2001">2001</asp:ListItem>
                      <asp:ListItem Value="2002">2002</asp:ListItem>
                      <asp:ListItem Value="2003">2003</asp:ListItem>
                      <asp:ListItem Value="2004">2004</asp:ListItem>
                      <asp:ListItem Value="2005">2005</asp:ListItem>
                      <asp:ListItem Value="2006">2006</asp:ListItem>
                      <asp:ListItem Value="2007">2007</asp:ListItem>
                      <asp:ListItem Value="2008">2008</asp:ListItem>
                      <asp:ListItem Value="2009">2009</asp:ListItem>
                      <asp:ListItem Value="2010">2010</asp:ListItem>
                      <asp:ListItem Value="2011">2011</asp:ListItem>
                      <asp:ListItem Value="2012">2012</asp:ListItem>
                      <asp:ListItem Value="2013">2013</asp:ListItem>
                      <asp:ListItem Value="2014">2014</asp:ListItem>
                      <asp:ListItem Value="2015">2015</asp:ListItem>
                      <asp:ListItem Value="2016">2016</asp:ListItem>
                      <asp:ListItem Value="2017">2017</asp:ListItem>
                      <asp:ListItem Value="2018">2018</asp:ListItem>
                      <asp:ListItem Value="2019">2019</asp:ListItem>
                      <asp:ListItem Value="2020">2020</asp:ListItem>
                      <asp:ListItem Value="2021">2021</asp:ListItem>
                      <asp:ListItem Value="2022">2022</asp:ListItem>
                      <asp:ListItem Value="2023">2023</asp:ListItem>
                      <asp:ListItem Value="2024">2024</asp:ListItem>
                      <asp:ListItem Value="2025">2025</asp:ListItem>
                    </asp:DropDownList>
                                            
                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator61" runat="server"
                              ValidationGroup="btn" Display="Dynamic"
                              ControlToValidate="ddlPassingyear" InitialValue="Select your Year of passing"
                        ErrorMessage="Select your Year of passing">
                          </asp:RequiredFieldValidator></span>
                  </div>


                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Designation <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtJobDesignation" runat="server" CssClass="form-control" autocomplete="off">
                    </asp:TextBox>
                    <span class="error">
                      <asp:RequiredFieldValidator runat="server" ValidationGroup="btn" Display="Dynamic"
                        ControlToValidate="txtJobDesignation" ErrorMessage="Enter your designation">
                      </asp:RequiredFieldValidator>
                    </span>
                  </div>
                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Organisation</label>
                    <asp:TextBox ID="txtOrganisation" runat="server" CssClass="form-control" 
                    autocomplete="off"></asp:TextBox>
                        <%--<span class="error"><asp:RequiredFieldValidator runat="server"
                        ValidationGroup="btn" Display="Dynamic"
                        ControlToValidate="txtOrganisation" ErrorMessage="Enter your Organisation Name">
                    </asp:RequiredFieldValidator></span>--%>
                  </div>
                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Official Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" autocomplete="off">
                    </asp:TextBox>
                    <%--<span class="error">
                      <asp:RequiredFieldValidator runat="server" ValidationGroup="btn" Display="Dynamic"
                        ControlToValidate="txtAddress" ErrorMessage="Enter Official Address">
                      </asp:RequiredFieldValidator></span>--%>
                  </div>
                 


                  

                  <div class="form-list__row col-md-12 col-lg-6">
                    <label>Upload Photo</label>
                    <div class="custom-file">
                      <asp:HiddenField ID="hdnPhoto" runat="server" />
                      <%-- <input type="file" class="custom-file-input" id="customFile" name="filename">--%>
                        <asp:FileUpload id="flPhoto" runat="server" CssClass="form-control"
                          onchange="return fileValidation()" />
                       
                    </div>
                    <span style="font-size: 12px;
              font-style: italic;">(.jpg/.jpeg/.png format size not more than 5mb)</span>
                    <%--<span class="error">
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator17" runat="server" ValidationGroup="btn"
                        Display="Dynamic" ControlToValidate="flPhoto" ErrorMessage="Upload your photo">
                      </asp:RequiredFieldValidator>
                    </span>--%>
                    <asp:PlaceHolder ID="phPhoto" runat="server"></asp:PlaceHolder>


                  </div>
                  <div class="form-list__row col-md-12 col-lg-12">
                    <label>Testimonial </label>
                    <asp:TextBox ID="txtTestimonial" runat="server" CssClass="form-control" TextMode="MultiLine"
                      autocomplete="off"></asp:TextBox>
                    <%-- <textarea class="form-control"></textarea>--%>
                      <%-- <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server" ValidationGroup="btn"
                          Display="Dynamic" ControlToValidate="txtTestimonial"
                          ErrorMessage="Enter your testimonial content"></asp:RequiredFieldValidator></span>--%>
                  </div>

                  <div class="form-list__row col-md-12 text-center">
                    <!-- <input type="button" class="btn btn-dark col-sm-3 successPopup"  value="Submit"> -->
                    <asp:Button ID="btnSend" runat="server" CssClass="submit-btn " Text="Submit" ValidationGroup="btn"
                      OnClientClick="return valid();" CausesValidation="true" OnClick="btnSend_Click"
                      ClientIDMode="Static" />
                  </div>


                </div>
              </div>




            </div>
          </div>
        </div>

        <div class="modal fade overlay-popup-bg" id="thankyouModal" tabindex="-1" role="dialog" aria-labelledby="thankyouModalLabel"
          aria-hidden="true" runat="server">
          <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content pt-3" style="background: #fff;">
              <div class="mx-3 text-end">
                <button type="button" class="close popup-close-btn1 " id="close" data-dismiss="modal" aria-label="Close" >
                  <i class="bi bi-x-circle-fill"></i>
                </button>
              </div>
              <div class="modal-body text-center font-weight-bold mb-3">
                <h5>Thank you for enrolling with us.</h5> 
               
                <a href="login.aspx" class="btn btn-dark btn-sm button py-1">Click here to login</a>
              </div>
            </div>
          </div>
        </div>

        <div class="modal fade overlay-popup-bg" id="dvUpdateModel" tabindex="-1" role="dialog" aria-labelledby="thankyouModalLabel"
          aria-hidden="true" runat="server">
          <div class="modal-dialog modal-dialog-centered " role="document">
            <div class="modal-content pt-3 bg-white" style="background: #fff;">
              <div class="mx-3 text-end">
                <button type="button" class="close popup-close-btn1" id="close1" data-dismiss="modal" aria-label="Close">
                  <i class="bi bi-x-circle-fill"></i>
                </button>
              </div>
              <div class="modal-body text-center font-weight-bold mb-3">
                <h4>Thank you!</h4>
                <p>Your enrollment has been successfully updated.</p>
              </div>
            </div>
          </div>
        </div>



        <div id="thankyou" class="overlay-popup-bg">
          <div class="popupform col-lg-4 col-sm-5 col-11">
            <a class="close" id="closethankyou">&times;</a>
            <div class="content font-weight-bold my-30">
              <h3>Your form has been submitted!</h3>
            </div>
          </div>
        </div>
        <uc2:footer ID="footer" runat="server" />

        <script src="js/jquery.min.js"></script>
        <script src="js/lean-slider.js"></script>
        <script src="assets-new/js/bootstrap-bundle.min.js"></script>
        <script src="assets-new/js/aos.js"></script>
        <script src="js/slick.min.js"></script>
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
          $('#close').click(function () {
             $("#thankyouModal").attr("style", "display:none");
            
             });
            
           
      </script>
       <script> 
        function fileValidation() { 
            var fileInput =  
                document.getElementById('flPhoto'); 
              
            var filePath = fileInput.value; 
          
            // Allowing file type 
            var allowedExtensions =  
                    /(\.jpg|\.JPG|\.gif|\.GIF|\.png|\.PNG|\.jpeg|\.JPEG)$/i; 
              
            if (!allowedExtensions.exec(filePath)) { 
                // document.getElementById("lblResErr").innerText = "Please upload resume in doc or pdf format";
                alert('Please upload file in valid format');
                fileInput.value = ''; 
                return false; 
            }  
            else  
            { 
              var files = fileInput.files;
               var file = files[0];
                var size = parseFloat(files[0].size / 1024).toFixed(2);
                var r = (size / 1024).toFixed(2);
                if (r >= 4) {
                    alert("File size is too high , please select file lesser than 5 MB");
                    document.getElementById("flPhoto").value = null;
                   return false; 
                }
                else {
                    return false; 
                    
                }
            } 
        } 
        </script>

<script>
  function validatePage() {
    var flag = window.Page_ClientValidate('btn');
     return flag;
 } 
  function valid() {

      if (!validatePage()) {
          return false;
     }
     else {
        
         if (validatePage()) {
               $("#btnSend").val("Please wait..");
                //this.value = 'Please wait..'; this.style.display = 'none'; getElementById('bWait').style.display = '';
                 return true;
             }
             else {
                 return false;

             }
     }
 }
 $('#btnForgotSend').click(function (e) {
   
     if (!Forgotvalidate()) {
           e.preventDefault();
         $("#forgotpasswordModal").attr("class", "");
         $("#forgotpasswordModal").attr("class", "modal fade show");
         $("#forgotpasswordModal").removeAttribute("aria-hidden");
         $("#forgotpasswordModal").attr("aria-modal", "true");
         $("#forgotpasswordModal").attr("style", "display: block;");
         return false;
     }
     else {
          $("#forgotpasswordModal").attr("class", "");
         $("#forgotpasswordModal").attr("class", "modal fade show");
         $("#forgotpasswordModal").removeAttribute("aria-hidden");
         $("#forgotpasswordModal").attr("aria-modal", "true");
         $("#forgotpasswordModal").attr("style", "display: block;");
         $('#btnForgotSend').val("Please Wait...");
          
         return true;
     }
 });
 
 function Loginvalid() {

     if (!validate()) {
         return false;
     }
     else {
        $("#btnLogin").val("Please wait..");
        return true;
     }
 }
 function validateNumber(event) {
    
         var key = window.event ? event.keyCode : event.which;

         if (event.keyCode == 8 || event.keyCode == 46
|| event.keyCode == 37 || event.keyCode == 39) {
             return true;
         }
         else if (key < 48 || key > 57) {
             return false;
         }
         else return true;
 };
 function isAlfa(evt) {
     evt = (evt) ? evt : window.event;
     var charCode = (evt.which) ? evt.which : evt.keyCode;
    
     if (charCode == 46)
         return true;
     if (charCode > 32 && (charCode < 65 || charCode > 90) && (charCode < 97 || charCode > 122)) {
         return false;
     }
     
     return true;
 }
 $('[id^=txtMobileNo]').keypress(validateNumber);
 $('[id^=txtJobDesignation]').keypress(isAlfa);
 $('[id^=txtJobPlace]').keypress(isAlfa);
 $('[id^=txtPlace]').keypress(isAlfa);
 $('[id^=txtCourse]').keypress(isAlfa);
 $('[id^=txtInstituteName]').keypress(isAlfa);
 $('[id^=txtEntrDesignation]').keypress(isAlfa);
 $('[id^=txtEntrPlace]').keypress(isAlfa);
</script>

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

$('#close1').click(function(){
              $("#dvUpdateModel").attr("style", "display:none");
             })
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