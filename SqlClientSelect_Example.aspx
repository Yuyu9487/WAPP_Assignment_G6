<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SqlClientSelect_Example.aspx.cs" Inherits="SqlClientSelect" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SqlClient (Select)</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Displaying Data in a Table with SqlClient</h1>

            <%
                // Define the connection string for the local database
                string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database.mdf;Integrated Security=True";

                // Initialize a SqlConnection to establish the database connection
                System.Data.SqlClient.SqlConnection conn = new System.Data.SqlClient.SqlConnection(connectionString);

                // Create a SqlCommand object associated with the connection
                System.Data.SqlClient.SqlCommand cmd = conn.CreateCommand();

                // Specify the SQL SELECT statement to be executed
                cmd.CommandText = "SELECT * FROM [Users]";

                // Open the database connection
                conn.Open();

                // Execute the SQL query and obtain results using a SqlDataReader
                System.Data.SqlClient.SqlDataReader dr = cmd.ExecuteReader();

                // Begin rendering the results as an HTML table
                Response.Write("<table border='1'>");
                Response.Write("<tr>");                    
                Response.Write("<td>UID</td><td>Email</td><td>Password</td><td>UserType</td><td>Name</td><td>Gender</td><td>Mobile</td><td>Address</td>");
                Response.Write("</tr>");    

                // Iterate through each row returned by the SqlDataReader
                while (dr.Read())
                {
                    Response.Write("<tr>");
                    Response.Write("<td>" + dr["UID"].ToString() + "</td>"
                        + "<td>" + dr["Email"].ToString() + "</td>"
                        + "<td>" + dr["Password"].ToString() + "</td>"
                        + "<td>" + dr["UserType"].ToString() + "</td>"
                        + "<td>" + dr["Name"].ToString() + "</td>"
                        + "<td>" + dr["Gender"].ToString() + "</td>"
                        + "<td>" + dr["Mobile"].ToString() + "</td>"
                        + "<td>" + dr["Address"].ToString() + "</td>");
                    Response.Write("</tr>");
                }
                Response.Write("</table>");

                // Close the SqlDataReader
                dr.Close();

                // Close the database connection
                conn.Close();
            %>

            <br />
            <br />
            <a href="Default.aspx">Form Processing</a>
        </div>
    </form>
</body>
</html>
