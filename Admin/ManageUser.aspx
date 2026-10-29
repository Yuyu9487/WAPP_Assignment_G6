<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ManageUser.aspx.cs" Inherits="ManageUser" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Users</title>
    <link href="AdminTest.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">

            <div class="page-header">
                <h1>Manage Users</h1>
                <span class="subtitle">Admin Panel</span>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label>

            <!-- Add New User -->
            <div class="card">
                <h2>Add New User</h2>
                <div class="form-grid">
                    <div class="field">
                        <label for="txtName">Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="input" MaxLength="100"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                            ErrorMessage="Name is required" CssClass="error" Display="Dynamic" ValidationGroup="Add" />
                    </div>
                    <div class="field">
                        <label for="txtEmail">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="input" TextMode="Email" MaxLength="100"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required" CssClass="error" Display="Dynamic" ValidationGroup="Add" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Invalid email format" CssClass="error" Display="Dynamic" ValidationGroup="Add"
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" />
                    </div>
                    <div class="field">
                        <label for="txtPassword">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" MaxLength="100"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                            ErrorMessage="Password is required" CssClass="error" Display="Dynamic" ValidationGroup="Add" />
                    </div>
                    <div class="field">
                        <label for="ddlRole">Role</label>
                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="input">
                            <asp:ListItem Text="User" Value="User" />
                            <asp:ListItem Text="Admin" Value="Admin" />
                        </asp:DropDownList>
                    </div>
                </div>
                <asp:Button ID="btnAdd" runat="server" Text="Add User" CssClass="btn btn-primary"
                    ValidationGroup="Add" OnClick="btnAdd_Click" />
            </div>

            <!-- User List -->
            <div class="card">
                <div class="list-header">
                    <h2>User List</h2>
                    <div class="search-box">
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="input" placeholder="Search name or email..."></asp:TextBox>
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-secondary" CausesValidation="false" Height="36px" Width="104px" />
                    </div>
                </div>

                <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" DataKeyNames="UserID"
                    DataSourceID="sdsUsers" CssClass="grid" GridLines="None"
                    AllowPaging="True" PageSize="10"
                    EmptyDataText="No users found.">
                    <PagerStyle CssClass="pager" />
                    <Columns>
                        <asp:BoundField DataField="UserID" HeaderText="ID" ReadOnly="True" />

                        <asp:TemplateField HeaderText="Name">
                            <ItemTemplate><%# Eval("Name") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditName" runat="server" CssClass="input" Text='<%# Bind("Name") %>'></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Email">
                            <ItemTemplate><%# Eval("Email") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditEmail" runat="server" CssClass="input" Text='<%# Bind("Email") %>'></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Password">
                            <ItemTemplate>••••••••</ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditPassword" runat="server" CssClass="input" TextMode="Password"
                                    placeholder="Leave blank to keep" Text='<%# Bind("Password") %>'></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Role">
                            <ItemTemplate>
                                <span class='badge <%# Eval("Role").ToString() == "Admin" ? "badge-admin" : "badge-user" %>'>
                                    <%# Eval("Role") %>
                                </span>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlEditRole" runat="server" CssClass="input"
                                    SelectedValue='<%# Bind("Role") %>'>
                                    <asp:ListItem Text="User" Value="User" />
                                    <asp:ListItem Text="Admin" Value="Admin" />
                                </asp:DropDownList>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="link-btn" CausesValidation="false" />
                                <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="link-btn danger"
                                    CausesValidation="false" OnClientClick="return confirm('Are you sure you want to delete this user?');" />
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:LinkButton ID="lnkUpdate" runat="server" CommandName="Update" Text="Save" CssClass="link-btn" CausesValidation="false" />
                                <asp:LinkButton ID="lnkCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="link-btn muted" CausesValidation="false" />
                            </EditItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <asp:SqlDataSource ID="sdsUsers" runat="server"
                ConnectionString="<%$ ConnectionStrings:UserDB %>"
                SelectCommand="SELECT UserID, Name, Email, Password, Role FROM [Users]
                               WHERE Name LIKE '%' + @Search + '%' OR Email LIKE '%' + @Search + '%'
                               ORDER BY UserID"
                InsertCommand="INSERT INTO [Users] (Name, Email, Password, Role) VALUES (@Name, @Email, @Password, @Role)"
                UpdateCommand="UPDATE [Users] SET Name = @Name, Email = @Email, Role = @Role,
                               Password = CASE WHEN @Password IS NULL OR @Password = '' THEN Password ELSE @Password END
                               WHERE UserID = @UserID"
                DeleteCommand="DELETE FROM [Users] WHERE UserID = @UserID"
                OnInserted="sdsUsers_Inserted" OnUpdated="sdsUsers_Updated" OnDeleted="sdsUsers_Deleted">
                <SelectParameters>
                    <asp:ControlParameter ControlID="txtSearch" Name="Search" PropertyName="Text"
                        Type="String" DefaultValue="" ConvertEmptyStringToNull="false" />
                </SelectParameters>
                <InsertParameters>
                    <asp:Parameter Name="Name" Type="String" />
                    <asp:Parameter Name="Email" Type="String" />
                    <asp:Parameter Name="Password" Type="String" />
                    <asp:Parameter Name="Role" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="Name" Type="String" />
                    <asp:Parameter Name="Email" Type="String" />
                    <asp:Parameter Name="Password" Type="String" />
                    <asp:Parameter Name="Role" Type="String" />
                    <asp:Parameter Name="UserID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="UserID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>