<%@ Page Language="C#" %>
<%
    Response.Redirect("Lesson1.aspx?course=1#quick-review", false);
    Context.ApplicationInstance.CompleteRequest();
%>
