<%@ Page Language="C#" AutoEventWireup="true" CodeFile="createTestData.aspx.cs" Inherits="createTestData" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>Create Lesson Data</title></head>
<body>
<form id="form1" runat="server">
    <h2>Insert Curriculum Data</h2>
    <p>Generate Data? (Only run once)</p>
    <asp:Button ID="btnSeed" runat="server" Text="Generate!"
        OnClick="btnSeed_Click"
        OnClientClick="return confirm('Are you sure?');" />
    <p><asp:Label ID="statusLabel" runat="server" /></p>
</form>
</body>
</html>
