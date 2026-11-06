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
            <asp:Label ID="lbl_email_profile" runat="server" Text="***" />
            <asp:Button ID="btn_edit_email" runat="server" Text="Edit" Width="85px" Height="38px" BackColor="#CAD3DB" class="custom-button" OnClick="btn_edit_email_Click" />
        </div>

        <asp:Panel ID="panel_edit_email" runat="server" Visible="false" Style="margin-top:15px;">
            New Email:
            <asp:TextBox ID="txt_edit_email" runat="server" TextMode="Email" placeholder="New Email" Width="500px" />
            <br />
            Password:&nbsp;&nbsp;
            <asp:TextBox ID="txt_email_password" runat="server" TextMode="Password" placeholder="Current Password" OnTextChanged="txt_email_password_TextChanged" Width="500px" />
            <br />
            <asp:Button ID="btn_save_email" runat="server" Text="Save Email" class="custom-button" OnClick="btn_save_email_Click" />
            <asp:Button ID="btn_cancel_email" runat="server" Text="Cancel" CausesValidation="false" class="custom-button" OnClick="btn_cancel_email_Click" />
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="RequiredFieldValidator"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="RegularExpressionValidator"></asp:RegularExpressionValidator>
            <asp:CustomValidator ID="CustomValidator1" runat="server" ErrorMessage="CustomValidator"></asp:CustomValidator>
            <asp:RangeValidator ID="RangeValidator1" runat="server" ErrorMessage="RangeValidator"></asp:RangeValidator>
        </asp:Panel>

        <%--edit password--%>
        <h3>Password</h3>
        <div style="display:flex; align-items:center; gap:100px">
            <asp:Label ID="lbl_password_display" runat="server" Text="************" />
            <asp:Button ID="btn_edit_password" runat="server" Text="Edit" Width="85px" Height="38px" BackColor="#CAD3DB" class="custom-button" OnClick="btn_edit_password_Click" />
        </div>

        <asp:Panel ID="panel_edit_password" runat="server" Visible="false" Style="margin-top:15px;" >
            Old Password:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:TextBox ID="txt_current_password" runat="server" TextMode="Password" placeholder="Current Password" Width="500px" />
            <br />
            New Password:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:TextBox ID="txt_new_password" runat="server" placeholder="New Password" TextMode="Password" Width="500px" />
            <br />
            New Re-type Password:
            <asp:TextBox ID="txt_confirm_password" runat="server" TextMode="Password" placeholder="Confirm New Password" Width="500px" />
            <br />
            <asp:Button ID="btn_save_password" runat="server" Text="Save Password" class="custom-button" OnClick="btn_save_password_Click" />
            <asp:Button ID="btn_cancel_password" runat="server" Text="Cancel" CaauseValidation="false" class="custom-button" OnClick="btn_cancel_password_Click" />
        </asp:Panel>

    </asp:Panel>

</asp:Content>