<%@ Page Language="C#" AutoEventWireup="true" CodeFile="createTestData.aspx.cs" Inherits="createTestData" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>Insert Demo Data</title></head>
<body>
    <form id="form1" runat="server">
        <h2>Insert Demo Data</h2>
        <p>Run createTables.aspx first. Only use this page during development.</p>
        <asp:Button ID="btnSeed" runat="server" Text="Generate Test Data" OnClick="btnSeed_Click" />
        <p><asp:Label ID="statusLabel" runat="server" /></p>
    </form>
</body>
</html>
