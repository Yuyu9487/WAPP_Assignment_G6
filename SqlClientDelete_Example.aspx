<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SqlClientDelete_Example.aspx.cs" Inherits="SqlClientDelete" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SqlClient (Delete)</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Removing Data in a Table with SqlClient</h1>

            <%
                // --- Define connection string to local SQL Server database ---
                //string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database.mdf;Integrated Security=True";

                // Alternatively, reading connection string from Web.config
                string connectionString =
                    System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString();

                System.Data.SqlClient.SqlConnection conn = new System.Data.SqlClient.SqlConnection(connectionString);

                // Check if POST request contains 'Delete' parameter (button clicked)
                string uidStr = Request.Form["Delete"]; // Button value carries UID (primary key)
                if (!string.IsNullOrEmpty(uidStr))
                {
                    int uid = int.Parse(uidStr); // Convert UID string to integer

                    // Prepare SQL DELETE command with parameter
                    System.Data.SqlClient.SqlCommand deleteCmd = new System.Data.SqlClient.SqlCommand(
                        "DELETE FROM [Users] WHERE UID=@UID", conn);

                    deleteCmd.Parameters.Add("@UID", System.Data.SqlDbType.Int).Value = uid;

                    // Execute DELETE query
                    conn.Open();
                    deleteCmd.ExecuteNonQuery();
                    conn.Close();
                }

                // Display Users table
                System.Data.SqlClient.SqlCommand cmd = conn.CreateCommand();
                cmd.CommandText = "SELECT * FROM [Users]";
                conn.Open();
                System.Data.SqlClient.SqlDataReader dr = cmd.ExecuteReader();

                // Render HTML table header
                Response.Write("<table border='1'>");
                Response.Write("<tr>");
                Response.Write("<th>UID</th><th>Email</th><th>Password</th><th>UserType</th><th>Name</th><th>Gender</th><th>Mobile</th><th>Address</th><th>Action</th>");
                Response.Write("</tr>");

                // Loop through each user record and render rows with Delete button
                while (dr.Read())
                {
                    string uid = dr["UID"].ToString();

                    Response.Write("<tr>");
                    Response.Write("<td>" + uid + "</td>");
                    Response.Write("<td>" + dr["Email"] + "</td>");
                    Response.Write("<td>" + dr["Password"] + "</td>");
                    Response.Write("<td>" + dr["UserType"] + "</td>");
                    Response.Write("<td>" + dr["Name"] + "</td>");
                    Response.Write("<td>" + dr["Gender"] + "</td>");
                    Response.Write("<td>" + dr["Mobile"] + "</td>");
                    Response.Write("<td>" + dr["Address"] + "</td>");
                    Response.Write("<td><button type='submit' name='Delete' value='" + uid + "'>Delete</button></td>");
                    Response.Write("</tr>");
                }

                // Close table and database objects
                Response.Write("</table>");
                dr.Close();
                conn.Close();            
            %>

            <br />
            <br />
            <a href="Default.aspx">Data Processing</a>
        </div>
    </form>
</body>
</html>
