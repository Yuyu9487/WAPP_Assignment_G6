<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Data Processing</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Data Processing via ASP.NET and MS SQL Database</h1>

            <h2>SqlClient</h2>

            <ul>
                <li><a href="SqlClientSelect_Example.aspx">Displaying Data in a Table with SqlClient</a></li>
                <li><a href="SqlClientInsert_Example.aspx">Adding Data in a Table with SqlClient</a></li>
                <li><a href="SqlClientUpdate_Example.aspx">Modifying Data in a Table with SqlClient</a></li>
                <li><a href="SqlClientDelete_Example.aspx">Removing Data in a Table with SqlClient</a></li>
            </ul>
            
            <a href="Trace.aspx">Creating a Web Form with Page-Level Tracing </a>
        </div>
    </form>
</body>
</html>
