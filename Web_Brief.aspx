<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="Web_Brief.aspx.cs" Inherits="Default2" %>

<%--website brief content--%>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <%--main brief section--%>
    <div style="display:flex; gap:40px;align-items:center;margin:50px 40px;">
        <%--left: website brief--%>
        <div style="width: 781px"flex:1; min-width:0;">
            <h1 style="font-size:60px; margin:0;">
                Master Your
            </h1>

            <h1 style="font-size:60px; margin:0;">
                Finances With
            </h1>

            <h1 style="font-size:60px; color:mediumseagreen; margin:0;">
                Interactive Learning
            </h1>

        <p style="width: 679px; font-size:20px">
            Join our community and learn financial literacy through engaging games, simulations, and interactive tools. </p>
            <p style="width: 679px; font-size:20px">
                Start your journey to financial freedom today!</p>
        <asp:Button ID="button_startlearning" runat="server" Text="Start Learning" PostBackUrl="~/Web_register.aspx" Height="64px" style="margin-left: 45px; border-radius:20px" Width="260px" />

        <asp:Button ID="button_learningResource" runat="server" Text="View Resources" PostBackUrl="~/Learning_Resouce/LearningResource.aspx" Height="64px" style="margin-left: 45px; border-radius:20px" Width="260px" />


        

    </div>

    <%--right four details--%>
    <div style="flex:1; display:grid; grid-template-columns:1fr 1fr; gap:20px; min-width:0;">
        <div style="background:#808080; padding:25px; border-radius:20px; text-align:center;">
            <h2>Budget Builder</h2>
            <p>Create and manage your budget with our interactive tools.</p>
        </div>

        <div style="background:#808080; padding:25px; border-radius:20px; text-align:center;">
            <h2>Goal Setting</h2>
            <p>Set and track your financial goals with visual progress.</p>
        </div>

        <div style="background:#808080; padding:25px; border-radius:20px; text-align:center;">
            <h2>Investment Simulator</h2>
            <p>Practice investing with virtual money in real time.</p>
        </div>

        <div style="background:#808080; padding:25px; border-radius:20px; text-align:center;">
            <h2>Learn & Earn</h2>
            <p>Earn points and badgets as you master new concepts.</p>
        </div>

    </div>

</asp:Content>