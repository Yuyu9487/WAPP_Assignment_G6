<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="web_reset.aspx.cs" Inherits="web_reset" %>

<%--website brief content--%>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <%--panel--%>
    <asp:Panel ID="panel_forgot" runat="server" Style="display:flex; flex-direction:column; align-items:center; gap:20px; max-width:850px; min-height:430px; margin:110px auto 80px; padding:40px 48px; box-sizing:border-box; background-color:#6cfee7;" >

        <h2>Forgot Password? </h2>

        <%--email--%>
        <div style="display:flex; flex-direction:column; gap:8px;">


            <asp:TextBox ID="txt_email_forgot" runat="server" placeholder="Email" Width="300px" Style="padding:12px; border-radius:20px;" />
        </div>

        <%--password--%>
        <div style="display:flex; flex-direction:column; gap:8px;">

            <asp:TextBox ID="txt_password_forgot" runat="server" placeholder="Password" Width="300px" Style="padding:12px; border-radius:20px;" />
        </div>

        <%--register button--%>
        <asp:Button ID="btn_submit" runat="server" Text="Submit" Width="200px" Height="50px" BackColor="Black" ForeColor="White" Style="border:none; border-radius:20px; cursor:pointer; margin-top:20px;" />

    </asp:Panel>

</asp:Content>