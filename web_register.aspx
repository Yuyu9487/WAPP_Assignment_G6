<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="web_register.aspx.cs" Inherits="web_register" %>

<%--website brief content--%>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <%--panel--%>
    <asp:Panel ID="panel_register" runat="server" Style="display:flex; flex-direction:column; align-items:center; gap:20px; max-width:850px; min-height:430px; margin:110px auto 80px; padding:40px 48px; box-sizing:border-box; background-color:#6cfee7;" >
        <div style="display:flex; flex-direction:column; gap:8px;">
            <%--label name--%>
            <asp:Label ID="lbl_name" runat="server" Text="Name:" AssociatedControlID="txt_name_register" Width="100px" />

            <asp:TextBox ID="txt_name_register" runat="server" placeholder="Name" Width="300px" Style="padding:12px; border-radius:20px;" />
        </div>

        <%--email--%>
        <div style="display:flex; flex-direction:column; gap:8px;">
            <%--label name--%>
            <asp:Label ID="lbl_email" runat="server" Text="Email:" AssociatedControlID="txt_email_register" Width="100px" />

            <asp:TextBox ID="txt_email_register" runat="server" placeholder="Email" Width="300px" Style="padding:12px; border-radius:20px;" />
        </div>

        <%--password--%>
        <div style="display:flex; flex-direction:column; gap:8px;">
            <%--label password--%>
            <asp:Label ID="lbl_password" runat="server" Text="Password:" AssociatedControlID="txt_password_register" Width="100px" />

            <asp:TextBox ID="txt_password_register" runat="server" placeholder="Password" Width="300px" TextMode="Password" Style="padding:12px; border-radius:20px;" />
        </div>

        <%--register button--%>
        <asp:Button ID="btn_register" runat="server" Text="Register" Width="200px" Height="50px" BackColor="Black" ForeColor="White" OnClick="btnRegister_Click" Style="border:none; border-radius:20px; cursor:pointer; margin-top:20px;" />
        <asp:Label ID="lbl_message" runat="server" ForeColor="Red" />

    </asp:Panel>

</asp:Content>
