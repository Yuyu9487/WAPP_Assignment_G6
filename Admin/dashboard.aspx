<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="dashboard.aspx.cs" Inherits="dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="panel_dashboard" runat="server" Style="background-color:#CAD3DB; border-radius: 35px; padding:30px 25px; margin: 30px 15px;">
        <h3>My Dashboard</h3>
        <h1> Welcome Back, <asp:Label ID="lbl_welcomeName" runat="server" /></h1>
    </asp:Panel>

    <asp:Panel ID="panel_profile" runat="server" Style="padding:10px 40px; margin-top:20px;">

        <h2 style="font-size:28px;">My Profile</h2>
        <div style="display:flex; align-items:center; gap:20px;">
            <asp:Image ID="img_profile" runat="server" ImageUrl= "images/signin_icon.png" Width="55px" Height="60px" />
            <div>
                <asp:Label ID="lbl_username_profile" runat="server" Text="User Name" Font-Size="20px" />
                <p>LongDuit Learner</p>

            </div>
        </div>
        
        <%--edit email--%>
        <h3>Email</h3>
        <div style="display:flex; align-items:center; gap:100px;">
            <asp:Label ID="lbl_email_profile" runat="server" Text="email" />
            <asp:Button ID="btn_edit_email" runat="server" Text="Edit" Width="85px" Height="38px" BackColor="#CAD3DB" class="custom-button" OnClick="btn_edit_email_Click" />
        </div>

        <asp:Panel ID="panel_edit_email" runat="server" Visible="false" Style="margin-top:15px;">
            <table>
                <tr>
                    <td class="right">New Email</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="txt_edit_email" runat="server" TextMode="Email" placeholder="New Email" Width="500px" />
                        <asp:RequiredFieldValidator ID="require_edit_Email" runat="server" ControlToValidate="txt_edit_email" ErrorMessage="*Missing new email" ForeColor="Red" ValidationGroup="EditEmail"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="validForm_email" runat="server" ErrorMessage="*Invalid email" ForeColor="Red" ValidationGroup="EditEmail" ControlToValidate="txt_edit_email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                        <asp:CustomValidator ID="valid_collide_email" runat="server" ControlToValidate="txt_edit_email" ErrorMessage="*Email has been use" ForeColor="Red" OnServerValidate="valid_collide_email_ServerValidate" ValidationGroup="EditEmail"></asp:CustomValidator>
                    </td>
                </tr>
                <tr>
                    <td class="right">Password</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="txt_email_password" runat="server" TextMode="Password" placeholder="Current Password" OnTextChanged="txt_email_password_TextChanged" Width="500px" />
                        <asp:RequiredFieldValidator ID="require_email_password" runat="server" ControlToValidate="txt_email_password" ErrorMessage="*Missing password" ForeColor="Red" ValidationGroup="EditEmail"></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="valid_email_password" runat="server" ErrorMessage="*Incorrect password" ForeColor="Red" ValidationGroup="EditEmail" ControlToValidate="txt_email_password" OnServerValidate="valid_email_password_ServerValidate"></asp:CustomValidator>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td></td>
                    <td>
                        <asp:Button ID="btn_save_email" runat="server" Text="Save Email" class="custom-button" OnClick="btn_save_email_Click" ValidationGroup="EditEmail" />
                        <asp:Button ID="btn_cancel_email" runat="server" Text="Cancel" CausesValidation="false" class="custom-button" OnClick="btn_cancel_email_Click" />
                    </td>
                </tr>
            </table>
        </asp:Panel>

        <%--edit password--%>
        <h3>Password</h3>
        <div style="display:flex; align-items:center; gap:100px">
            <asp:Label ID="lbl_password_display" runat="server" Text="password" />
            <asp:Button ID="btn_edit_password" runat="server" Text="Edit" Width="85px" Height="38px" BackColor="#CAD3DB" class="custom-button" OnClick="btn_edit_password_Click" />
        </div>

        <asp:Panel ID="panel_edit_password" runat="server" Visible="false" Style="margin-top:15px;" >
            <table>
                <tr>
                    <td class="right">Old Password</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="txt_old_password" runat="server" TextMode="Password" placeholder="Current Password" Width="500px" />
                        <asp:RequiredFieldValidator ID="require_edit_oldPassword" runat="server" ControlToValidate="txt_old_password" ErrorMessage="*Missing old password" ForeColor="Red" ValidationGroup="EditPassword"></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="valid_edit_oldPassword" runat="server" ControlToValidate="txt_old_password" ErrorMessage="*Incorrect password" ForeColor="Red" OnServerValidate="valid_edit_oldPassword_ServerValidate" ValidationGroup="EditPassword"></asp:CustomValidator>
                    </td>
                </tr>
                <tr>
                    <td class="right">New Password</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="txt_new_password" runat="server" placeholder="New Password" TextMode="Password" Width="500px" />
                        <asp:RequiredFieldValidator ID="require_edit_newPassword" runat="server" ControlToValidate="txt_new_password" ErrorMessage="*Missing new password" ForeColor="Red" ValidationGroup="EditPassword"></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="valid_edit_newPasswordLen" runat="server" ControlToValidate="txt_old_password" ErrorMessage="*Password length must above 12" ForeColor="Red" OnServerValidate="valid_edit_newPasswordLen_ServerValidate" ValidationGroup="EditPassword"></asp:CustomValidator>
                    </td>
                </tr>
                <tr>
                    <td class="right">New Re-type Password</td>
                    <td>:</td>
                    <td>
                        <asp:TextBox ID="txt_confirm_password" runat="server" TextMode="Password" placeholder="Confirm New Password" Width="500px" />
                        <asp:RequiredFieldValidator ID="require_edit_newPassword2" runat="server" ControlToValidate="txt_confirm_password" ErrorMessage="*Missing re-type password" ForeColor="Red" ValidationGroup="EditPassword"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="valid_password_match" runat="server" ControlToCompare="txt_new_password" ControlToValidate="txt_confirm_password" ErrorMessage="*Passwords are no match" ForeColor="Red" ValidationGroup="EditPassword"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td></td>
                    <td>
                        <asp:Button ID="btn_save_password" runat="server" Text="Save Password" class="custom-button" OnClick="btn_save_password_Click" ValidationGroup="EditPassword" />
                        <asp:Button ID="btn_cancel_password" runat="server" Text="Cancel" CaauseValidation="false" class="custom-button" OnClick="btn_cancel_password_Click" />
                    </td>
                </tr>
            </table>
            <br />
        </asp:Panel>

    </asp:Panel>

</asp:Content>