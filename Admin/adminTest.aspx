<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adminTest.aspx.cs" Inherits="Admin_adminTest" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Manage Users</title>
    <link href="Admin.css" rel="stylesheet" />
    <style type="text/css">
        .auto-style1 {
            width: 77px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div class="header">
                <h1> Admin</h1>
                <h3> Manage Users</h3>
                <br />
            </div>
            <div>
                <br />
                <h2>Users Table</h2>
                <asp:GridView ID="UserGridView" runat="server" AutoGenerateColumns="False" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" DataKeyNames="UserId" DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:BoundField DataField="UserId" HeaderText="UserId" InsertVisible="False" ReadOnly="True" SortExpression="UserId" />
                        <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                        <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                        <asp:BoundField DataField="Password" HeaderText="Password" SortExpression="Password" />
                        <asp:BoundField DataField="Role" HeaderText="Role" SortExpression="Role" />
                    </Columns>
                    <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
                    <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
                    <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
                    <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
                    <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#FFF1D4" />
                    <SortedAscendingHeaderStyle BackColor="#B95C30" />
                    <SortedDescendingCellStyle BackColor="#F1E5CE" />
                    <SortedDescendingHeaderStyle BackColor="#93451F" />
                </asp:GridView>
                <br />

                <asp:Panel ID="EditPanel" runat="server" CssClass ="card" BackColor="#333399" BorderColor="#000066" BorderStyle="Solid" BorderWidth="4px" HorizontalAlign="Center">
                    <h2>Edit User</h2>
                    <table border="0" style="width: 96%">
                        <tr>
                            <td style="width: 20%">User ID</td>
                            <td>:</td>
                            <td style="width: 80%">
                                <asp:TextBox ID="IdText" runat="server" Width="100%" BorderStyle="Solid"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 20%">User Name</td>
                            <td>:</td>
                            <td style="width: 80%">
                                <asp:TextBox ID="NameText" runat="server" Width="100%" BorderStyle="Solid"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 20%">User Role</td>
                            <td>:</td>
                            <td style="width: 80%">
                                <asp:TextBox ID="RoleText" runat="server" Width="100%" BorderStyle="Solid"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 20%">User Email</td>
                            <td>:</td>
                            <td style="width: 80%">
                                <asp:TextBox ID="EmailText" runat="server" Width="100%" BorderStyle="Solid"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 20%"></td>
                            <td></td>
                            <td style="width: 80%">
                                <asp:Button ID="EditResetButton" runat="server" Text="Reset" />
                                <asp:Button ID="EditSubmitButton" runat="server" Text="Submit" />
                            </td>
                        </tr>
                    </table>
                </asp:Panel>
                
            </div>
        </div>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MyDatabase %>" SelectCommand="SELECT * FROM [User]"></asp:SqlDataSource>
    </form>
</body>
</html>
