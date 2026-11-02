<%@ Page Language="C#" %>
<%
    Response.Redirect("Lesson1.aspx?course=3#course-content", false);
    Context.ApplicationInstance.CompleteRequest();
%>
