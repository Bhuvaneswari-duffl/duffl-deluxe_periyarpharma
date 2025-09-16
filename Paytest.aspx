<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Paytest.aspx.cs" Inherits="Paytest" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
    <!-- <script type="module" src="https://uat.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.esm.js"></script>
    <script nomodule="" src="https://uat.billdesk.com/jssdk/v1/dist/billdesksdk.js"></script>
    <link href="https://uat.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.css" rel="stylesheet"> -->
    <script type="module" src="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.esm.js"></script>
    <script nomodule="" src="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk.js"></script>
    <link href="https://pay.billdesk.com/jssdk/v1/dist/billdesksdk/billdesksdk.css" rel="stylesheet">
    <script src="js/jquery.min.js"></script>
    <script src="js/popper.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script src="js/lean-slider.js"></script>
    <script src="js/slick.min.js"></script>
    <script src="js/js.js" type="text/javascript"></script>


    <!-- Plugins js -->
    <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>


    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.6.1/jquery.js"></script>
    <script>
        function callbill(borderID, authID, ApplnNo) {
            //alert(borderID);
            //alert(authID);

            var flow_config = {
                responseHandler: responseHandler,
                merchantId: "PRYRMISTEC",
                bdOrderId: borderID,
                authToken: authID,
                childWindow: true,
                //returnUrl: "https://periyarpharma.in/Returnurl.aspx",
                crossButtonHandling: 'Y',
                retryCount: 0
            };
            var responseHandler = function (txn) {
                if (txn.response) {
                    //alert("callback received status:: ", txn.status);
                    //alert("callback received response:: ", txn.response);
                }
            };

            var config = {
                flowConfig: flow_config,
                flowType: "payments"
            };
            window.loadBillDeskSdk(config);

        }
        //window.onload = function () {
        //    alert(config);
        //    window.loadBillDeskSdk(config);
        //};
        $(document).ready(function () {
            var stApplnNo = document.getElementById("hdnAppln").value;
            var borderID = document.getElementById("hdbdorderid").value;
            var authID = document.getElementById("hdauthorization").value;

            callbill(borderID, authID, stApplnNo);
            //window.loadBillDeskSdk(config);
        });

    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="hdbdorderid" runat="server" ClientIDMode="Static"></asp:HiddenField>
        <asp:HiddenField ID="hdauthorization" runat="server" ClientIDMode="Static"></asp:HiddenField>
        <asp:HiddenField ID="hdnAppln" runat="server" ClientIDMode="Static"></asp:HiddenField>
        <asp:TextBox ID="hdntraceid" runat="server" ClientIDMode="Static"></asp:TextBox>
        <asp:TextBox ID="hdntimestamp" runat="server" ClientIDMode="Static"></asp:TextBox>
        <asp:TextBox ID="hdnencrypted" TextMode="MultiLine" runat="server" ClientIDMode="Static"></asp:TextBox>
        <asp:TextBox ID="hdnpgresponse" TextMode="MultiLine" runat="server" ClientIDMode="Static"></asp:TextBox>

        <asp:HiddenField ID="hdnmerchantID" runat="server"></asp:HiddenField>
        <asp:HiddenField ID="HiddenField1" runat="server"></asp:HiddenField>
        <asp:HiddenField ID="HiddenField2" runat="server"></asp:HiddenField>
        <asp:HiddenField ID="HiddenField3" runat="server" ClientIDMode="Static"></asp:HiddenField>


    </form>

</body>
</html>
