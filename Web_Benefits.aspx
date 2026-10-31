<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="Web_Benefits.aspx.cs" Inherits="Web_Benefits" %>

<%--sign up benefits content--%>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <%--panel--%>
    <asp:Panel ID="panel_features" runat="server" Style="display:flex; gap:80px; padding:40px 80px; background-color:#ffffff;" >

        <%--interactive learning--%>
        <div style="flex:1; min-width:0;">
            <asp:Image ID="img_learning" runat="server" ImageUrl="images/learning.png" Style="width:100%; height:350px; object-fit:cover;"/>
                <h2 style="font-size:32px; margin-top:35px;">Interactive Learning</h2>
                <p style="font-size:24px; line-height:1.5;">Create and manage your budget with our interactive tools.</p>
        </div>

        <%--quiz--%>
        <div style="flex:1; min-width:0;">
            <asp:Image ID="img_quiz" runat="server" ImageUrl="images/quiz.png" Style="width:100%; height:350px; object-fit:cover;"/>
                <h2 style="font-size:32px; margin-top:35px;">Knowledge Quizzes</h2>
                <p style="font-size:24px; line-height:1.5;">Test your understanding after each lesson.</p>
        </div>

    </asp:Panel>

    <%--panel 2--%>
    <asp:Panel ID="panel2" runat="server" Style="display:flex; gap:80px; padding:40px 80px; background-color:#ffffff;" >

        <%--track progress--%>
        <div style="flex:1; min-width:0;">
            <asp:Image ID="image_trackProgress" runat="server" ImageUrl="images/track_progress.png" Style="width:100%; height:350px; object-fit:cover;"/>
                <h2 style="font-size:32px; margin-top:35px;">Track your progress</h2>
                <p style="font-size:24px; line-height:1.5;">Monitor completed lessons and quiz scores.</p>
        </div>

        <%--personal progress--%>
        <div style="flex:1; min-width:0;">
            <asp:Image ID="image_personalProgress" runat="server" ImageUrl="images/personal_progress.png" Style="width:100%; height:350px; object-fit:cover;"/>
                <h2 style="font-size:32px; margin-top:35px;">Personal Progress</h2>
                <p style="font-size:24px; line-height:1.5;">Access your learning activities in one place.</p>
        </div>

    </asp:Panel>

</asp:Content>