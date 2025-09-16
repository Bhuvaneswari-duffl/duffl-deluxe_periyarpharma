<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PrintPage.aspx.cs" Inherits="PrintPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head><meta charset="UTF-8" /><meta name="viewport" content="width=device-width, initial-scale=1.0" /><title>
	Admission 2025 - 2026
</title>
    <!-- Style Sheets  -->
<link href="css/bootstrap.min.css" rel="stylesheet" type="text/css" /><link href="css-print/style.css" rel="stylesheet" type="text/css" />




<style>
    .width-60 {
        width: 60%;
    }
    .w-29 {
        width: 29%;
    }
    .w-40 {
        width: 40%;
        display: flex;
    }

    @media print {
.noPrint{
display:none;
}
}
</style>
</head>
<body class="customContainer">
<form id="form1" runat="server">
    <div id="printTable">

    
   <div class="pt-1 pb-3">
 <div class="d-flex justify-content-between">
     <div class="col-lg-4 d-flex">
         <img src="http://periyarpharma.in/images/logo1.png" class="pmuLogo" />
     </div>
    
    
     <div class="col-lg-6 d-flex justify-content-end align-items-end">
         <div class="f-13 text-center pl-5">
             <div class="fw-700 f-12 "> Periyar College of Pharmaceutical Sciences</div>
             <div class="">Periyar Centenary Educational Complex<br>
                K. Sathanoor Main Road,
                Tiruchirappalli</div>
             <div class="">Tamil Nadu, India.  <span class="pl-2">Phone :  +91 - 77083 68880</span></div>
             <div class="">Email : <span class="lowerCase"> periyarcps@gmail.com </span></div>
             <div class="">Web : <span class="lowerCase">www.periyarpharma.in</span></div>
         </div>
     </div>
 </div>
</div>

<div class="pb-3 pt-2">
    <h5 class="text-center mb-0">
        <span class="redBg">Application form for admission 2025 - 2026</span>
        </h5><br />
        <h5 class="text-center mb-0"><asp:Label ID="lblbranchname" runat="server"></asp:Label></h5>
</div>

<div class="row my-3 bottomBorder">
    <div class="col-lg-4 d-flex">
        <div class="fontBold">
          Application No.
        </div>
        <div class="pl-3 text-center" data-html2canvas-ignore="true">
            :
        </div>
        <div class="pl-3">
            <asp:Label ID="lblApplicationNo" runat="server"></asp:Label>
           
        </div>
    </div>
    <div class="col-lg-4 d-flex justify-content-end">
        <div class="fontBold">
          Payment Date
        </div>
        <div class="pl-3 text-center" data-html2canvas-ignore="true">
            :
        </div>
        <div class="pl-3">
            <asp:Label ID="lblApplnPaymentDate" runat="server"></asp:Label>
        </div>
    </div>
    <div class="col-lg-4 d-flex justify-content-center">
        <div class="fontBold">
          Bill No.
        </div>
        <div class="pl-3 text-center" data-html2canvas-ignore="true">
            :
        </div>
        <div class="pl-3">
           <asp:Label ID="lblBillNo" runat="server"></asp:Label>
        </div>
    </div>
    

</div>


<div class="row bottomBorder position-relative">
    <div class="col-lg-9">
        <div>
            <div class="d-flex">
                <div class="w-25 fontBold">
                    1. Name Of the Candidate
                </div>
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblApplicantName" runat="server"></asp:Label>
                </div>
            </div>
            <div class="d-flex pt-2">
                <div class="w-25 fontBold">
                    2. Application For
                </div>
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblApplicationFor" runat="server"></asp:Label>
                </div>
            </div>
           
            <div class="d-flex pt-2">
                <div class="w-25 fontBold">
                    3. Course Type
                </div>
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblCourseType" runat="server"></asp:Label>
                </div>
            </div>
            <div class="d-flex pt-2">
                <div class="w-25 fontBold">
                    4. Course Mode
                </div>
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblCourseMode" runat="server"></asp:Label>
                </div>
            </div>
            <div class="d-flex pt-2">
                <div class="w-25 fontBold">
                    5. Choice of Branch
                </div>
                <div class="width-60" style="display: flex;">
                    : 
                    <div class="pl-4">
                        <span class=" ">  <asp:Label ID="lblChoice1" runat="server"></asp:Label></span>
                        <!-- <span class="d-block">b . <asp:Label ID="lblChoice2" runat="server"></asp:Label></span>
                        <span class="d-block">c . <asp:Label ID="lblChoice3" runat="server"></asp:Label></span> -->
                    </div>
                </div>
            </div>
            <div class="d-flex pt-2">
                <div class="w-25 fontBold">
                    6. Mobile Number
                </div>
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblMobileNo" runat="server"></asp:Label>
                </div>
            </div>
            <div class="d-flex pt-2">
                <div class="w-25 fontBold">
                    7. WhatsApp Number
                </div>
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblWhatsAppNo" runat="server"></asp:Label>
                </div>
            </div>
            <div class="d-flex pt-2">
                <div class="w-25 fontBold">
                    8. Email ID
                </div>
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblEmailId" CssClass="lowerCase" runat="server"></asp:Label>
                   
                </div>
            </div>

        </div>
        <div>
            <asp:Image ID="imgPhoto" runat="server" CssClass="profileImage border-0" Width="200px" Height="200px"/>
          
            </div>
    </div>
    <!-- <div class="col-lg-3 d-flex justify-content-end position-relative">
       
    </div> -->
</div>
<div class="bottomBorder">
    <div class="d-flex pt-2">
        <div class="w-25 boldFont pl-3">
            9. Personal Details
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Date of Birth
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblDateOfBirth" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-35 fontBold">
                Gender
            </div>
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
               <asp:Label ID="lblGender" runat="server"></asp:Label>
            </div>
        </div>
    </div>
   
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Nationality
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblNationality" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-35 fontBold">
                Religion
            </div>
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                 <asp:Label ID="lblReligion" runat="server"></asp:Label>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Community
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblCommunity" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-35 fontBold">
                Caste
            </div>
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                <asp:Label ID="lblCaste" runat="server"></asp:Label>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Differently Abled Person
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                     <asp:Label ID="lblDisable" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-35 fontBold">
                Percentage of Disability
            </div>
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                   <asp:Label ID="lblpercentagedisability" runat="server"></asp:Label>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Blood Group
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                      <asp:Label ID="lblBloodGroup" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

     
    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Aadhar Number / Passport Number
            </div>
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                 <asp:Label ID="lblaadhar" runat="server"></asp:Label>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Father's Name
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblFatherName" runat="server"></asp:Label>
                </div>
            </div>
           

        </div>

        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-35 fontBold">
                Father's Occupation
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                      <asp:Label ID="lblFOccupation" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="row">
       

    
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Mother's Name
            </div>
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                 <asp:Label ID="lblMotherName" runat="server"></asp:Label>
            </div>
        </div>
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-35 fontBold">
                Mother's Occupation
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblMOccupation" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>
    </div>
  
</div>
<!-- <div class=" "> -->
<div class="bottomBorder">
    <div class="d-flex pt-3 pl-3">
        <div class="w-25 boldFont">
            10. Communication Address
        </div>

    </div>
    <div class="d-flex pt-2 pl-3">
        <div class="w-29 fontBold">
            Address
        </div>
        <div class="text-center" data-html2canvas-ignore="true">
            :
        </div>
        <div class="pl-4">
            <asp:Label ID="lblAddressLine"  runat="server"></asp:Label>
           
        </div>
    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Village
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblVillage" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                District
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblDistrict" runat="server"></asp:Label>
                </div>
            </div>
           
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                City
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblCity" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                State
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblState" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Pincode
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                     <asp:Label ID="lblpincode"  runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="d-flex pt-2 pl-3">
        <div class="w-25 boldFont">
            11. Permanent Address
        </div>

    </div>
    <div class="d-flex pt-2 pl-3">
        <div class="w-29 fontBold">
            Address
        </div>
        <div class="text-center" data-html2canvas-ignore="true">
            :
        </div>
        <div class="pl-4">
            <asp:Label ID="lblAddressLine1"  runat="server"></asp:Label>
           
        </div>
    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Village
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                   <asp:Label ID="lblVillage1"  runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                District
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                   <asp:Label ID="lblDistrict1"  runat="server"></asp:Label>
                </div>
            </div>
           
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                City
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblCity1"  runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                State
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblState1"  runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Pincode
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblpincode1"  runat="server"></asp:Label>
                </div>
            </div>
           
        </div>

    </div>
</div>
<div class="bottomBorder">
    <div class="d-flex pt-2 pl-3">
        <div class="w-25 boldFont">
            12. Mobile Number
        </div>

    </div>
    <div class="row">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Father's / Guardian's Number
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblParentMobileNo"  runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
                Parent's Telephone Number
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblParentMobileNo1" runat="server"></asp:Label>
                </div>
            </div>
           
        </div>

    </div>

</div>
<div class=" col-lg-9 d-flex py-3 px-0">
    <div class="w-25 fontBold pl-3">
        13. Parent's Annual Income
    </div>
    <div class="text-center" data-html2canvas-ignore="true">
        :
    </div>
    <div class="pl-4">
       <asp:Label ID="lblParentIncome" runat="server"></asp:Label>
    </div>

</div>

    <div class="w-25 pt-5 boldFont px-2">
        14. Educational Details
    </div>
    <div class="pt-3 px-2">
        <table class="table  table-bordered">
            <tr class="text-center">
                <th>
                    Exam
                </th>
                <th>
                    School Name
                </th>
                <th>
                    Board / University
                </th>
                <th>
                    Medium of Instruction
                </th>
                <th>
                    Registration Number
                </th>
                <th>
                    No of Attempts
                </th>
                <th>
                    Month and Year of Passing
                </th>
                <th>
                    % of Marks / Grade
                </th>
            </tr>
            <tr class="vertical-middle">
                <th>
                    SSLC
                </th>
                <td>
                   <asp:Label ID="lblSSLCName" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblSSlcBoard" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblSMediumOfInstruction" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblsRegistration" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblSSLCAttempt" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblSSlCMonth" runat="server"></asp:Label>
                </td>
                <td>
                    <asp:Label ID="lblSSLcPercentage" runat="server"></asp:Label>
                </td>
            </tr>
            <tr class="vertical-middle">
                <th>
                    HSC
                </th>
                <td>
                    <asp:Label ID="lblHSCName" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblHScBoard" runat="server"></asp:Label>
                </td>
                <td>
                    <asp:Label ID="lblHScMediumOfInstruction" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblHscRegistrationNo" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblHSCAttempt" runat="server"></asp:Label>
                </td>
                <td>
                    <asp:Label ID="lblHSCMonth" runat="server"></asp:Label>
                </td>
                <td>
                    <asp:Label ID="lblHScPercentage" runat="server"></asp:Label>
                </td>
            </tr>
        </table>

    </div>
    

<!-- </div> -->
<div class="bottomBorder">
    <div class="w-25 pt-2 boldFont pl-3">
        12th Standard Mark Details
    </div>
    <div class="pt-2 px-2">
        <asp:GridView ID="gridHscMarks" runat="server" CssClass="table table-bordered" AutoGenerateColumns="false" AllowPaging="true" PageSize="12">
                <Columns>
                      <asp:BoundField DataField="RegistrationNo" HeaderText="RegistrationNo" />                        

                    <asp:BoundField DataField="SubjectName" HeaderText="Subject Name" />
                    <asp:BoundField DataField="SubjectMark" HeaderText="Subject Mark" />
                    <asp:BoundField DataField="Board" HeaderText="Board" />
                  
                </Columns>
            </asp:GridView>
        <div>

</div>
        
    </div>
    

</div>
<!-- <div class="row pt-3">
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
         Cut off Marks 
        </div>
        <div class="text-center" data-html2canvas-ignore="true">
            :
        </div>
        <div class="pl-4">
           <asp:Label ID="lblCuttoff" runat="server"></asp:Label>
        </div>
    </div>
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
         Eligibility 
        </div>
        <div class="text-center" data-html2canvas-ignore="true">
            :
        </div>
        <div class="pl-4">
            <asp:Label ID="lblEligiblity" runat="server"></asp:Label>
        </div>
    </div>

</div> -->
<div class="row">
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
         Total Marks 
        </div>
        <div class="w-40">
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                 <asp:Label ID="lblTotalHSCMarks" runat="server"></asp:Label>
               
            </div>
        </div>
        
    </div>
    <!-- <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
            Have You Qualified
        </div>
        <div class="w-40">
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
               <asp:Label ID="lbldegqualified" runat="server"></asp:Label>
            </div>
        </div>
        
    </div> -->

</div>
<div class="row">
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
         Serial No.
        </div>
        <div class="w-40">
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                <asp:Label ID="lbldegSerialNo" runat="server"></asp:Label>
               
            </div>
        </div>
        
    </div>
    <!-- <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
            Score
        </div>
        <div class="w-40">
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
              <asp:Label ID="lbldegScore" runat="server"></asp:Label>
            </div>
        </div>
       
    </div> -->
    

</div>
<div class="" id="div_degree" runat="server" style="display:none">
    <div class=" pt-3 boldFont pl-3">
        Lateral / Degree / PG Program Details
    </div>
    <div class="pt-2 px-2">
        <table class="table table-bordered">
            <tr class="text-center">
                <th>
                    Degree
                </th>
                <th>
                    College Name
                </th>
                <th>
                    Board / University
                </th>
                <th>
                    Medium
                </th>
                <th>
                    Registration Number
                </th>
                
                <th>
                    Month and Year of Passing
                </th>
                <th>
                    Aggregate % of
                    Marks/Grade
                </th>
            </tr>
            <tr class="vertical-middle">
                <td>
                  <asp:Label ID="lblDegree" runat="server"></asp:Label>
                </td>
               
                <td>
                   <asp:Label ID="lblInstitute" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblBoard" runat="server"></asp:Label>
                </td>
                <td>
                    <asp:Label ID="lblDegreemedium" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblRegistrationNo" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblYearPassing" runat="server"></asp:Label>
                </td>
                <td>
                   <asp:Label ID="lblPercentage" runat="server"></asp:Label>
                </td>
            </tr>
           
        </table>

    </div>
    

</div>
<div class="row bottomBorder">
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
           15. Hostel Accommodation
        </div>
        <div class="w-40">
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
              <asp:Label ID="lblHostel" runat="server"></asp:Label>
            </div>
        </div>
        
        
    </div>

</div>
<div class="row pt-2">
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
           16. Achievements in Sports 
        </div>
        <div class="w-40">
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                <asp:Label ID="lblAchievementsSports" runat="server"></asp:Label>
            </div>
        </div>
        
    </div>

</div>
<div class="row">
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
         Level 
        </div>
        <div class="w-40">
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
              <asp:Label ID="lblLevel" runat="server"></asp:Label>
            </div>
        </div>
        
    </div>
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
         Game 
        </div>
        <div class="w-40">
            <div class="text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-4">
                <asp:Label ID="lblGame" runat="server"></asp:Label>
            </div>
        </div>
    </div>

</div>
<div class="row bottomBorder">
    <div class="col-lg-6 pt-2 d-flex">
        <div class="w-38 fontBold">
         Medal List 
        </div>
        <div class="w-40">
        <div class="text-center" data-html2canvas-ignore="true">
            :
        </div>
        <div class="pl-4">
           <asp:Label ID="lblMedal" runat="server"></asp:Label>
        </div>
    </div>
    </div>
    </div>
    <div class="row bottomBorder pt-3 ">
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
               17. Mode of Payment 
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                    <asp:Label ID="lblPaymentMode" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>
        <div class="col-lg-6 pt-2 d-flex">
            <div class="w-38 fontBold">
               Amount 
            </div>
            <div class="w-40">
                <div class="text-center" data-html2canvas-ignore="true">
                    :
                </div>
                <div class="pl-4">
                   <asp:Label ID="lblAmount" runat="server"></asp:Label>
                </div>
            </div>
            
        </div>

    </div>
    <div class="pt-3 pl-3"> 
        <div class="boldFont">18. Declaration</div>
        <div class="pt-2 text-initial">
            <p style="text-transform: unset;">
                I / We do hereby declare that the particulars given above are true and correct to the best of my / our knowledge and that I / We shall render ourselves liable for any action to be taken, if the statement is found to be incorrect / false. 
            </p>

            <p style="text-transform: unset;">
                I / We shall abide by the rules and regulations of the college. I / We understand that fees once paid to the college will not be refunded. We undertake that I / We will not claim refund of fees in the event of voluntary discontinuation of my ward from the college.
            </p>
     
        </div>
    </div>
    <div class="row">
        <div class="pt-5 pb-4 text-left col-lg-6"> 
            <div class="boldFont">Signature of the Parent</div>
           
        </div>
        <div class="pt-5 pb-4 text-right col-lg-6"> 
            <div class="boldFont">Signature of the Candidate</div>
           
        </div>
    </div>
    <hr>
    <div class="clock" style="display: flex; justify-content: space-between; margin-bottom: 10px;font-size: 14px;
    font-weight: 600;">
        <div class="col-lg-4 d-flex">
            <div class="fontBold">
              Date
            </div>
            <div class="pl-1 text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-1">
                <asp:Label ID="lbltodaydate" runat="server"></asp:Label>
            </div>
        </div>
        <div class="col-lg-4 d-flex justify-content-end">
            <div class="fontBold">
              Time
            </div>
            <div class="pl-1 text-center" data-html2canvas-ignore="true">
                :
            </div>
            <div class="pl-1">
               <%--<asp:Label ID="lblTime" runat="server"></asp:Label>--%><span id="time"></span>
            </div>
        </div>
    </div>
</div>
<div class="col-lg-12 text-center mt-3 mb-4">
    <input class="py-1 print-btn btn btn-dark noPrint" onclick="window.print();" type="button" value="Print Application">
    <input class="py-1 btn btn-dark noPrint" onclick="generateResume()" id="dwn-btn" type="button" value="Download Application">
</div>
</form> 

<script src="https://code.jquery.com/jquery-3.4.1.js"></script>  
<script src="js/html2pdf.bundle.min.js"></script>

 <script>
function Timer() {
var dt = new Date()
if (dt.getHours() >= 12){
    ampm = "PM";
} else {
    ampm = "AM";
}
if (dt.getHours() < 10) {
    hour = "0" + dt.getHours();
} else {
    hour = dt.getHours();
}
if (dt.getMinutes() < 10) {
    minute = "0" + dt.getMinutes();
} else {
    minute = dt.getMinutes();
}
if (dt.getSeconds() < 10) {
    second = "0" + dt.getSeconds();
} else {
    second = dt.getSeconds();
}
if (dt.getHours() > 12) {
    hour = dt.getHours() - 12;
} else {
    hour = dt.getHours();
}
if (hour < 10) {
    hour = "0" + hour;
} else {
    hour = hour;
}
document.getElementById('time').innerHTML = hour + ":" + minute + ":" + second + " " + ampm;
setTimeout("Timer()", 1000);
}
Timer()
</script>

<script>
    let areaCv = document.getElementById('printTable');
var element = document.getElementById('element-to-print');

function generateResume() {
    html2pdf(areaCv, opt)
}
var opt = {
margin:      [10, 0, 10, 0],
filename:     'APPLICATION-FORM.pdf',
image:        { type: 'jpeg', quality: 1 },
html2canvas:  { scale: 2 },

// pagebreak: { avoid: "boldFont", mode: "css", before: "#nextpage2, #nextpage1" },
//   pagebreak: { avoid: "table, div, boldFont", mode: "css"},
pagebreak: { mode: ['avoid-all', 'css', 'legacy'] }
// jsPDF:        { unit: 'in', format: 'letter', orientation: 'portrait' }
};

html2pdf().set(opt).from(element).save();

html2pdf(element, opt);


// const btn = document.getElementById("dwn-btn");

// btn.addEventListener("click", function(){
// var element = document.getElementById('printTable');
// var opt = {
//   margin:      [10, 10, 10, 10],
//   image:        { type: 'jpeg', quality: 0.98 },
//   html2canvas:  { scale: 1 },
//   pagebreak: { mode: ['avoid-all'] }
// };
// html2pdf().from(element).save('Application-Form.pdf');
// });
</script>
</body>
</html>
