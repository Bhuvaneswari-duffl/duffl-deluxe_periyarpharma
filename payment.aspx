<%@ Page Language="C#" AutoEventWireup="true" CodeFile="payment.aspx.cs" Inherits="payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title></title>
    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
    <script type="module" src="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.esm.js"></script>
    <script nomodule="" src="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk.js"></script>
    <link href="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.css" rel="stylesheet">
  
<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.6.1/jquery.js"></script>
<script>
    function callbill(borderID, authID,stApplnNo,merchantID) {
       //alert(borderID);
        //alert(authID);

        var flow_config = {
            responseHandler: responseHandler,
            merchantId: merchantID,
            bdOrderId: borderID,
            authToken: authID,
            childWindow: false,
            returnUrl: "https://periyarpharma.in/thankyou.aspx?id="+ stApplnNo,
            crossButtonHandling: 'Y',
            retryCount: 0
        };
        var responseHandler = function (txn) {
            if (txn.response) {
                alert("callback received status:: ", txn.status);
                alert("callback received response:: ", txn.response);
            }
        };

        var config = {
            flowConfig: flow_config,
            flowType: "payments"
        };
        window.loadBillDeskSdk(config);

    }
        
      $( document ).ready(function() {
        var stApplnNo = document.getElementById("hdnAppln").value; 
         var borderID = document.getElementById("hdbdorderid").value; 
          var authID = document.getElementById("hdauthorization").value; 
          var merchantID = document.getElementById("hdnmerchantID").value; 
        //alert(stApplnNo);
        //alert(merchantID);
        callbill(borderID,authID,stApplnNo,merchantID);
    });

    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager2" runat="server">
 </asp:ScriptManager>
        <asp:HiddenField ID="hdnmerchantID" runat="server"></asp:HiddenField>
          <asp:HiddenField ID="hdbdorderid" runat="server"></asp:HiddenField>
        <asp:HiddenField ID="hdauthorization" runat="server"></asp:HiddenField>
        <asp:HiddenField ID="hdnAppln" runat="server" ClientIDMode="Static"></asp:HiddenField>
        <div>
        </div>
    </form>
</body>
</html>
