<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="Web_About.aspx.cs" Inherits="About" %>

<%--website brief content--%>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <%--about us panel--%>
    <asp:Panel ID="panel_aboutUs" runat="server" Style="display:flex; align-items:center; gap:50px; padding:60px 25px; background-color:#ffffff">

        <%--left side--%>
        <div style="flex:1; min-width:0;">
            <asp:Image ID="img_aboutUs" runat="server" ImageUrl="images/aboutUs.png" Style="width:100%; height:470px; object-fit:cover;"/>
        </div>

        <%--right side--%>
        <div style="flex:1; min-width:0;">

            <h1 style="font-size:64px; line-height:1.4; margin:0;">Your Financial <br /> Helper</h1>
            <p style="font-size:24px; line-height:1.4; margin-top:45px;">
                LongDuit is a financial literacy learning platform designed to help the public understand how interest works in everyday financial situations.
            </p>
        </div>
    </asp:Panel>

    <%--mission, vision, obj--%>
    <asp:Panel ID="panel_mission" runat="server" Style="background-color:antiquewhite; padding:60px 100px;">
        <div style="margin-bottom:65px">
            <%--mission--%>
            <h2 style="font-size:18px; line-height:1.5; margin:0;">
                Our Mission
            </h2>

            <p style="font-size:18px; line-height:1.5; margin:0;">
                To make interest-related financial knowledge simple, accessible and understandable for everyone.
            </p>
        </div>

        <%--vission--%>
        <div style="margin-bottom:65px">
            <h2 style="font-size:18px; line-height:1.5; margin:0;">
                Our Vission
            </h2>

            <p style="font-size:18px; line-height:1.5; margin:0;">
                To build a society that can make more informed financial decisions through better financial education.
            </p>
        </div>

        <%--obj--%>
        <div style="margin-bottom:65px">
            <h2 style="font-size:18px; line-height:1.5; margin:0;">
                Our Objectives
            </h2>

            <ul style="font-size:18px; line-height:1.5; padding-left:20px">
                <li>Educate users about seven key interest-related concepts.</li>
                <li>Improve understanding through structured lessons.</li>
                <li>Evaluate learning through quizzes.</li>
                <li>Encourage continuous learning through progress tracking.</li>
            </ul>
        </div>

    </asp:Panel>

</asp:Content>
