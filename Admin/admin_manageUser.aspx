<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="admin_manageUser.aspx.cs" Inherits="admin_manageUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div>
        <div class="header">
            <h1>Admin</h1>
            <h3>Manage Users</h3>
        </div>
        <div>
            <br />
            <h2>Users Table</h2>
            <asp:GridView ID="UserTable" runat="server" AutoGenerateColumns="False" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" DataKeyNames="UserId" DataSourceID="SqlDataSource1" Width="100%">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="UserId" HeaderText="UserId" InsertVisible="False" ReadOnly="True" SortExpression="UserId" />
                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                    <asp:BoundField DataField="Role" HeaderText="Role" SortExpression="Role" />
                    <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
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
            <asp:Button ID="AddButton" runat="server" Text="Add" OnClick="AddButton_Click" />
            <asp:Button ID="EditButton" runat="server" Text="Edit" OnClick="EditButton_Click" />
            <asp:Button ID="Delete" runat="server" Text="Delete" OnClick="Delete_Click" />
            <br />
            <br />
            
            <asp:Panel ID="AddUserCard" runat="server" CssClass ="card" BackColor="#CCFFFF" BorderColor="#66FFFF" BorderStyle="Solid" BorderWidth="4px" HorizontalAlign="Center" Visible="False">
                <asp:Label ID="AddUserCardTitle" runat="server" Text="Add User"></asp:Label>
                <table border="0" style="width: 96%">
                    <tr>
                        <td class="right">User ID</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddUserIdText" runat="server" Width="100%" BorderStyle="Solid" ReadOnly="True"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Name</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddUserNameText" runat="server" Width="100%" BorderStyle="Solid"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Role</td>
                        <td>:</td>
                        <td style="width: 90%" class="left">
                            <asp:RadioButtonList ID="AddUserRuleRBL" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem>Student</asp:ListItem>
                                <asp:ListItem>Admin</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Password</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddUserPasswordText" runat="server" Width="100%" BorderStyle="Solid" TextMode="Password"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Re-type Password</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddUserPassword2Text" runat="server" Width="100%" BorderStyle="Solid" TextMode="Password"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Email</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddUserEmailText" runat="server" Width="100%" BorderStyle="Solid"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">
                            <asp:Button ID="AddResetButton" runat="server" Text="Reset" OnClick="AddResetButton_Click" />
                        </td>
                        <td></td>
                        <td  class="right">
                            <asp:Button ID="AddSubmitButton" runat="server" Text="Submit" OnClick="AddSubmitButton_Click" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>

            <asp:Panel ID="EditUserCard" runat="server" CssClass ="card" BackColor="#CCFFFF" BorderColor="#66FFFF" BorderStyle="Solid" BorderWidth="4px" HorizontalAlign="Center" Visible="False">
                <asp:Label ID="EditUserCardTitle" runat="server" Text="Edit User"></asp:Label>
                <table border="0" style="width: 96%">
                    <tr>
                        <td class="right">User ID</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditUserIdText" runat="server" Width="100%" BorderStyle="Solid" ReadOnly="True"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Name</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditUserNameText" runat="server" Width="100%" BorderStyle="Solid"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Role</td>
                        <td>:</td>
                        <td style="width: 90%" class="left">
                            <asp:RadioButtonList ID="EditUserRuleRBL" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem>Student</asp:ListItem>
                                <asp:ListItem>Admin</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Email</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditUserEmailText" runat="server" Width="100%" BorderStyle="Solid"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">
                            <asp:Button ID="EditResetButton" runat="server" Text="Reset" OnClick="EditResetButton_Click" />
                        </td>
                        <td></td>
                        <td  class="right">
                            <asp:Button ID="EditSubmitButton" runat="server" Text="Submit" OnClick="EditSubmitButton_Click" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </div>
    </div>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [Email], [Name], [UserId], [Role] FROM [User]"></asp:SqlDataSource>
</asp:Content>