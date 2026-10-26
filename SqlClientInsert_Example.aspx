<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SqlClientInsert_Example.aspx.cs" Inherits="SqlClientInsert" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SqlClient (Insert)</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Adding Data in a Table with SqlClient</h1>

            <%
                // Handle Insert POST
                string insertStr = Request.Form["Insert"];
                if (!string.IsNullOrEmpty(insertStr))
                {
                    string email = Request.Form["Email"];
                    string password = Request.Form["Password"];
                    string userType = Request.Form["UserType"]; // hidden, default "member"
                    string name = Request.Form["Name"];
                    string gender = Request.Form["Gender"]; // radio button value
                    string mobile = Request.Form["Mobile"];
                    string address = Request.Form["Address"]; // textarea value

                    System.Data.SqlClient.SqlConnection conn = new System.Data.SqlClient.SqlConnection(
                        @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database.mdf;Integrated Security=True");

                    System.Data.SqlClient.SqlCommand insertCmd = new System.Data.SqlClient.SqlCommand(
                        "INSERT INTO [Users] (Email, Password, UserType, Name, Gender, Mobile, Address) " +
                        "VALUES (@Email, @Password, @UserType, @Name, @Gender, @Mobile, @Address)", conn);

                    insertCmd.Parameters.AddWithValue("@Email", email);
                    insertCmd.Parameters.AddWithValue("@Password", password);
                    insertCmd.Parameters.AddWithValue("@UserType", userType);
                    insertCmd.Parameters.AddWithValue("@Name", name);
                    insertCmd.Parameters.AddWithValue("@Gender", gender);
                    insertCmd.Parameters.AddWithValue("@Mobile", mobile);
                    insertCmd.Parameters.AddWithValue("@Address", address);

                    conn.Open();
                    insertCmd.ExecuteNonQuery();
                    conn.Close();                }

                // Insert Form
                Response.Write("<h3>Add New User</h3>");
                Response.Write("<table border='0'>");
                Response.Write("<tr><td>Email:</td><td><input type='text' name='Email' /></td></tr>");
                Response.Write("<tr><td>Password:</td><td><input type='text' name='Password' /></td></tr>");
                Response.Write("<input type='hidden' name='UserType' value='member' />");
                Response.Write("<tr><td>Name:</td><td><input type='text' name='Name' /></td></tr>");
                Response.Write("<tr><td>Gender:</td><td>");
                Response.Write("<input type='radio' name='Gender' value='M' /> Male ");
                Response.Write("<input type='radio' name='Gender' value='F' /> Female ");
                Response.Write("</td></tr>");
                Response.Write("<tr><td>Mobile:</td><td><input type='text' name='Mobile' /></td></tr>");
                Response.Write("<tr><td>Address:</td><td><textarea name='Address' rows='5'></textarea></td></tr>");
                Response.Write("<tr><td colspan='2'><button type='submit' name='Insert' value='1'>Insert</button></td></tr>");
                Response.Write("</table>");

                // Display existing users below the form
                //System.Data.SqlClient.SqlConnection conn2 = new System.Data.SqlClient.SqlConnection(
                //    @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database.mdf;Integrated Security=True");

                // Alternately, reading connection string from Web.config
                System.Data.SqlClient.SqlConnection conn2 = new System.Data.SqlClient.SqlConnection(
                    System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
   

                System.Data.SqlClient.SqlCommand cmd = conn2.CreateCommand();
                cmd.CommandText = "SELECT * FROM [Users]";
                conn2.Open();
                System.Data.SqlClient.SqlDataReader dr = cmd.ExecuteReader();

                Response.Write("<h3>Existing Users</h3>");
                Response.Write("<table border='1'>");
                Response.Write("<tr>");
                Response.Write("<th>UID</th><th>Email</th><th>Password</th><th>UserType</th><th>Name</th><th>Gender</th><th>Mobile</th><th>Address</th>");
                Response.Write("</tr>");

                while (dr.Read())
                {
                    Response.Write("<tr>");
                    Response.Write("<td>" + dr["UID"] + "</td>");
                    Response.Write("<td>" + dr["Email"] + "</td>");
                    Response.Write("<td>" + dr["Password"] + "</td>");
                    Response.Write("<td>" + dr["UserType"] + "</td>");
                    Response.Write("<td>" + dr["Name"] + "</td>");
                    Response.Write("<td>" + dr["Gender"] + "</td>");
                    Response.Write("<td>" + dr["Mobile"] + "</td>");
                    Response.Write("<td>" + dr["Address"] + "</td>");
                    Response.Write("</tr>");
                }

                Response.Write("</table>");
                dr.Close();
                conn2.Close();
            %>

            <br />
            <br />
            <a href="Default.aspx">Data Processing</a>
        </div>
    </form>
</body>
</html>
