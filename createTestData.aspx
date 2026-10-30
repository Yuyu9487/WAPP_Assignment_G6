<%@ Page Language="C#" AutoEventWireup="true" CodeFile="createTestData.aspx.cs" Inherits="createTestData" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>Create Lesson Data</title></head>
<body>
<form id="form1" runat="server">
    <h2>Insert Curriculum Data</h2>
    <p>This replaces existing lessons, courses, questions, scores and user answers.
       User accounts and badges are preserved. Back up first.</p>
    <asp:Button ID="btnSeed" runat="server" Text="Replace with 120 Questions"
        OnClick="btnSeed_Click"
        OnClientClick="return confirm('Replace all current lessons, courses, questions AND delete existing scores and answers?');" />
    <p><asp:Label ID="statusLabel" runat="server" /></p>
</form>
</body>
</html>
