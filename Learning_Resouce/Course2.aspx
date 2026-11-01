<%@ Page Language="C#" %>
<%
    Response.Redirect("Lesson1.aspx?course=2#course-content", false);
    Context.ApplicationInstance.CompleteRequest();
%>
