<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="Web_signUp.aspx.cs" Inherits="signUp" %>

<%--website sign up content--%>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <%--panel--%>
    <asp:Panel ID="panel_login" runat="server" Style="display:flex; gap:90px; max-width:850px; min-height:430px; margin:110px auto 80px; padding:40px 48px; box-sizing:border-box; background-color:#6cfee7;" >

        <%--left side--%>
        <div style="flex:1; min-width:0;">
            <asp:Image ID="image_logo_signIn" runat="server" ImageUrl="images/longduit%20logo.jpeg" Style="width:180px; height:180px;"/>
            <h3>Already Register?</h3>

            <%--text box email--%>
            <asp:TextBox ID="txt_email" runat="server" placeholder="Email" Width="100%" Style="border:1px solid #ccc; border-radius:20px; padding:12px; margin-bottom:20px;" />

            <%--text box password--%>
            <asp:TextBox ID="txt_password" runat="server" placeholder="Password" TextMode="Password" Width="100%" Style="border:1px solid #ccc; border-radius:20px; padding:12px; margin-bottom:20px;" />

            <div style="display:flex; justify-content:space-between; align-items:center; gap:12px; margin-top:65px;">

                <%--hyperlink reset password--%>
                <asp:HyperLink ID="hyperlink_reset" runat="server" NavigateUrl="web_reset.aspx" Text="Reset your password" ForeColor="Black" />
                
                <%--button sign in--%>
                <asp:Button ID="btn_signIn" runat="server" Text="Sign In" OnClick="btn_signin_Click" Width="108px" Height="38px" BackColor="Black" ForeColor="White" />

                <%--login message label--%>
                <asp:Label ID="lbl_loginMessage" runat="server" ForeColor="Red"/>
            </div>
        </div>

        <%--right side--%>
        <div style="flex:1; min-width:0; display:flex; flex-direction:column; justify-content:center;">
            <h2 style="font-size:26px;">First Visit?</h2>
            <p style="font-size:17px; line-height:1.4; text-align:justify;">Create a free LongDuit account to start learning about interest in a simple and practical way. Access lessons, complete quizzes, and track your progress through your personal dashboard.</p>

            <asp:Button ID="btn_create" runat="server" Text="Create an Account" PostBackUrl="web_register.aspx" Width="180px" Height="38px" BackColor="Black" ForeColor="White" Style="border:none; cursor:pointer; align-self:center; margin-top:25px"/>
        </div>

    </asp:Panel>

</asp:Content>
