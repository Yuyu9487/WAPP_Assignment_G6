<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="Web_Dashboard.aspx.cs" Inherits="Web_Dashboard" %>

<%--website dashboard content--%>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <%--dashboard panel--%>
    <asp:Panel ID="panel_dashboard" runat="server" Style="background-color:#CAD3DB; border-radius: 35px; padding:30px 25px; margin: 30px 15px;">
    <h3>My Dashboard</h3>
        <%--dashboard change name --%>
        <h1 style="font-size: 40px; font-weight:normal;"> Welcome Back, <asp:Label ID="lbl_welcomeName" runat="server" /></h1>

        <p style="font-size:18px; margin-top:30px;">Your financial learning journey starts here!</p>

        <div style="display:flex; justify-content:space-between; margin-top:30px"> 
            <span>Learning Progress</span>

            <asp:Label ID="lbl_progress" runat="server" Text="4/7 Lessons" />

        </div>

        <%--progress bar--%>
        <div style="background-color:#E7EAED; height:20px; border-radius:20px; overflow:hidden; margin-top:10px">

            <div style="background-color:black; width:57.14%; height:100%; border-radius:20px;"></div>

        </div>
    </asp:Panel>

    <%--my profile panel--%>
    <asp:Panel ID="panel_profile" runat="server" Style="padding:10px 40px; margin-top:20px;">

        <h2 style="font-size:28px;">My Profile</h2>

        <%--profile info--%>
        <div style="display:flex; align-items:center; gap:20px;">
            <asp:Image ID="img_profile" runat="server" ImageUrl= "images/signin_icon.png" Width="55px" Height="60px" />
            <div>
                <%--change username--%>
                <asp:Label ID="lbl_username_profile" runat="server" Text="Guan Wui Xuan" Font-Size="20px" />

                <%--change identity--%>
                <p>LongDuit Learner</p>

            </div>
        </div>

        <%--Edit Email--%>
        <h3>Edit Email</h3>

        <asp:TextBox ID="txt_editEmail" runat="server" TextMode="Email" placeholder="New Email"/>
        <asp:TextBox ID="txt_email" runat="server" TextMode="Password" placeholder="Current Password" />
        <asp:Button ID="btn_saveEmail" runat="server" Text="Save Email" OnClick="btn_saveEmail_Click" />
        <asp:Label ID="lbl_emailMessage" runat="server" ForeColor="Red" />

        <%--Edit Password--%>
        <h3>Edit Password</h3>

        <asp:TextBox ID="txt_currentPassword" runat="server" TextMode="Password" placeholder="Current Password"/>
        <asp:TextBox ID="txt_newPassword" runat="server" TextMode="Password" placeholder="Confirm New Password" />
        <asp:Button ID="btn_savePassword" runat="server" Text="Save Password" OnClick="btn_savePassword_Click" />
        <asp:Label ID="lbl_passwordMessage" runat="server" ForeColor="Red" />

        <%--email--%>
        <h3>Email</h3>

        <div style="display:flex; align-items:center; gap:100px;">
            <asp:Label ID="lbl_email_profile" runat="server" Text="*********" />
            <asp:Button ID="Button1" runat="server" Text="Edit" Width="85px" Height="38px" BackColor="#CAD3DB" Style="border:none; border-radius:25px; cursor:pointer;" />
        </div>

        <%--password--%>
        <h3>Password</h3>

        <div style="display:flex; align-items:center; gap:100px;">
            <asp:Label ID="lbl_name_profile" runat="server" Text="*********" />
            <asp:Button ID="lbl_password_profile" runat="server" Text="Edit" Width="85px" Height="38px" BackColor="#CAD3DB" Style="border:none; border-radius:25px; cursor:pointer;" />
        </div>
    </asp:Panel>

    <%--My achievement section--%>
    <asp:Panel ID="panel_achievement" runat="server" Style="padding:60px 75px; background-color:#F8F2EC;" >

        <h2 style="font-size:36px; font-weight:bold; margin:0;">My Achievement</h2>

    </asp:Panel>

</asp:Content>
