<%@ Page Language="C#" AutoEventWireup="true" CodeFile="createTables.aspx.cs" Inherits="createTables" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Database Setup</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Database Setup</h2>
                
            <asp:Label
                ID="statusLabel"
                runat="server"
                Text="Preparing database...">
            </asp:Label>
        </div>
    </form>
</body>
</html>
