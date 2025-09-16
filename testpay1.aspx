<%@ Page Language="C#" AutoEventWireup="true" CodeFile="testpay1.aspx.cs" Inherits="testpay1" Async="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
            <asp:ScriptManager ID="ScriptManager2" runat="server">
 </asp:ScriptManager>
        <div>
            <asp:TextBox ID="txtbdorderid" runat="server" Visible="false"></asp:TextBox>
            <asp:TextBox ID="txtauthorization" runat="server" Visible="false"></asp:TextBox>
           <asp:Button ID="btnpay" runat="server" CssClass="submit-btn mr-2 w-auto px-2 f-15" Text="Pay" OnClick="btnPay_Click" />

        </div>
    </form>

</body>
</html>
