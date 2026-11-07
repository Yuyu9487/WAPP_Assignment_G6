<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="manageUser.aspx.cs" Inherits="manageUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div>
        <div class="header">
            <h1>Admin</h1>
            <h3>Manage Users</h3>
        </div>
        <div>
            <br />
            <h2>Users Table</h2>
            <p>User Name:
                <asp:TextBox ID="NameFilter" runat="server" OnTextChanged="NameFilter_TextChanged" Width="20%"></asp:TextBox>
&nbsp;User Email:
                <asp:TextBox ID="EmailFilter" runat="server" OnTextChanged="EmailFilter_TextChanged" Width="40%"></asp:TextBox>
            </p>
            <p>User Role:
                <asp:RadioButtonList ID="RoleFilter" runat="server" OnSelectedIndexChanged="RoleFilter_SelectedIndexChanged">
                    <asp:ListItem>Student</asp:ListItem>
                    <asp:ListItem>Admin</asp:ListItem>
                </asp:RadioButtonList>
            </p>
            <p>
                <asp:Button ID="SearchButton" runat="server" OnClick="SearchButton_Click" Text="Search" class="custom-button" />
                <asp:Button ID="ResetFilterButton" runat="server" OnClick="ResetFilterButton_Click" Text="Reset" class="custom-button" />
            </p>
            <asp:GridView ID="UserTable" runat="server" AutoGenerateColumns="False" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" DataKeyNames="UserId" DataSourceID="SqlDataSource1" Width="100%" AllowPaging="True" AllowSorting="True" OnSelectedIndexChanged="UserTable_SelectedIndexChanged">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="UserId" HeaderText="UserId" InsertVisible="False" ReadOnly="True" SortExpression="UserId" />
                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                    <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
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
            <asp:Button ID="AddCardButton" runat="server" Text="Add" OnClick="AddCardButton_Click" class="custom-button" />
            <asp:Button ID="EditCardButton" runat="server" Text="Edit" OnClick="EditCardButton_Click" class="custom-button" />
            <asp:Button ID="DeleteUser" runat="server" Text="Delete" OnClick="DeleteUser_Click" class="custom-button" OnClientClick="return confirm('Do you want to delete this user?')" />
            <br />
            <br />
            
            <asp:Panel ID="AddUserCard" runat="server" CssClass ="card" BackColor="#CCFFFF" BorderColor="#66FFFF" BorderStyle="Solid" BorderWidth="4px" Visible="False">
                <asp:Label ID="AddUserCardTitle" runat="server" Text="Add User" CssClass="center" Font-Bold="True"></asp:Label>
                <table border="0" style="width: 96%">
                    <tr>
                        <td class="right">User Name</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddUserNameText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddUserName" runat="server" ControlToValidate="AddUserNameText" ErrorMessage="*Missing Name" ForeColor="Red" ValidationGroup="AddUser"></asp:RequiredFieldValidator>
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
                            <asp:RequiredFieldValidator ID="valid_AddUserRole" runat="server" ControlToValidate="AddUserRuleRBL" ErrorMessage="*Missing Role" ForeColor="Red" ValidationGroup="AddUser"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Password</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddUserPasswordText" runat="server" Width="70%" BorderStyle="Solid" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddUserPassword" runat="server" ControlToValidate="AddUserPasswordText" ErrorMessage="*Missing Password" ForeColor="Red" ValidationGroup="AddUser"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Re-type Password</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddUserPassword2Text" runat="server" Width="70%" BorderStyle="Solid" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddUserPassword2" runat="server" ControlToValidate="AddUserPassword2Text" ErrorMessage="*Missing Re-type Password" ForeColor="Red" ValidationGroup="AddUser"></asp:RequiredFieldValidator>
                            <asp:CompareValidator ID="valid_password_match" runat="server" ControlToCompare="AddUserPasswordText" ControlToValidate="AddUserPassword2Text" ErrorMessage="*Passwords are no match" ForeColor="Red" ValidationGroup="AddUser"></asp:CompareValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style1">User Email</td>
                        <td class="auto-style2">:</td>
                        <td class="auto-style3">
                            <asp:TextBox ID="AddUserEmailText" runat="server" Width="70%" BorderStyle="Solid" TextMode="Email"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddUserEmail" runat="server" ControlToValidate="AddUserEmailText" ErrorMessage="*Missing Email" ForeColor="Red" ValidationGroup="AddUser"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="valid_format_AddUserEmail" runat="server" ControlToValidate="AddUserEmailText" ErrorMessage="*Invalid Email" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="AddUser"></asp:RegularExpressionValidator>
                            <asp:CustomValidator ID="valid_collide_AddUserEmail" runat="server" ErrorMessage="*Email has been use" ForeColor="Red" OnServerValidate="valid_collide_AddUserEmail_ServerValidate" ValidationGroup="AddUser"></asp:CustomValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">
                            <asp:Button ID="AddResetButton" runat="server" Text="Reset" OnClick="AddResetButton_Click" class="custom-button" />
                        </td>
                        <td></td>
                        <td class="left">
                            <asp:Button ID="AddSubmitButton" runat="server" Text="Submit" OnClick="AddSubmitButton_Click" ValidationGroup="AddUser" class="custom-button" OnClientClick="return confirm('Do you want to add new user?')" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>

            <asp:Panel ID="EditUserCard" runat="server" CssClass ="card" BackColor="#CCFFFF" BorderColor="#66FFFF" BorderStyle="Solid" BorderWidth="4px" Visible="False">
                <asp:Label ID="EditUserCardTitle" runat="server" Text="Edit User" CssClass="center" Font-Bold="True"></asp:Label>
                <table border="0" style="width: 96%">
                    <tr>
                        <td class="right">User ID</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditUserIdText" runat="server" Width="70%" BorderStyle="Solid" ReadOnly="True"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">User Name</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditUserNameText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_EditUserName" runat="server" ControlToValidate="EditUserNameText" ErrorMessage="*Missing Name" ForeColor="Red" ValidationGroup="EditUser"></asp:RequiredFieldValidator>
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
                            <asp:RequiredFieldValidator ID="valid_EditUserRole" runat="server" ControlToValidate="EditUserRuleRBL" ErrorMessage="*Missing Role" ForeColor="Red" ValidationGroup="EditUser"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style1">User Email</td>
                        <td class="auto-style2">:</td>
                        <td class="auto-style4">
                            <asp:TextBox ID="EditUserEmailText" runat="server" Width="70%" BorderStyle="Solid" TextMode="Email"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_EditUserEmail" runat="server" ControlToValidate="EditUserEmailText" ErrorMessage="*Missing Email" ForeColor="Red" ValidationGroup="EditUser"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="valid_format_EditUserEmail" runat="server" ControlToValidate="EditUserEmailText" ErrorMessage="*Invalid Email" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="EditUser"></asp:RegularExpressionValidator>
                            <asp:CustomValidator ID="valid_collide_EditUserEmail" runat="server" ErrorMessage="*Email has been use" ForeColor="Red" OnServerValidate="valid_collide_EditUserEmail_ServerValidate" ValidationGroup="EditUser"></asp:CustomValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">
                            <asp:Button ID="EditResetButton" runat="server" Text="Reset" OnClick="EditResetButton_Click" class="custom-button" />
                        </td>
                        <td></td>
                        <td class="left">
                            <asp:Button ID="EditSubmitButton" runat="server" Text="Submit" OnClick="EditSubmitButton_Click" ValidationGroup="EditUser" class="custom-button" OnClientClick="return confirm('Do you want to edit this user?')" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </div>
    </div>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [UserId], [Name], [Email], [Role] FROM [User] WHERE (([Email] LIKE '%' + @Email + '%') AND ([Name] LIKE '%' + @Name + '%') AND ([Role] LIKE '%' + @Role + '%'))">
        <SelectParameters>
            <asp:ControlParameter ControlID="EmailFilter" ConvertEmptyStringToNull="False" DefaultValue="" Name="Email" PropertyName="Text" Type="String" />
            <asp:ControlParameter ControlID="NameFilter" ConvertEmptyStringToNull="False" Name="Name" PropertyName="Text" Type="String" />
            <asp:ControlParameter ControlID="RoleFilter" ConvertEmptyStringToNull="False" Name="Role" PropertyName="SelectedValue" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style1 {
            text-align: right;
            height: 49px;
        }
        .auto-style2 {
            height: 49px;
        }
        .auto-style3 {
            text-align: left;
            height: 49px;
        }
        .auto-style4 {
            width: 90%;
            height: 49px;
        }
    </style>
</asp:Content>
