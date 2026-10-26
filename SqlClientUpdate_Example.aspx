<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SqlClientUpdate_Example.aspx.cs" Inherits="SqlClientUpdate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SqlClient (Update)</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Modifying Data in a Table with SqlClient</h1>

            <%
                // --- Define connection string to local SQL Server database ---
                //string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database.mdf;Integrated Security=True";

                // Alternatively, reading connection string from Web.config
                string connectionString =
                    System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString();

                System.Data.SqlClient.SqlConnection conn = new System.Data.SqlClient.SqlConnection(connectionString);

                // --- Check if POST request contains 'Update' parameter (button clicked) ---
                string uidStr = Request.Form["Update"]; // Button value carries UID (primary key)
                if (!string.IsNullOrEmpty(uidStr))
                {
                    int uid = int.Parse(uidStr); // Convert UID string to integer

                    // --- Retrieve updated field values from form inputs ---
                    string email = Request.Form["Email_" + uid];
                    string password = Request.Form["Password_" + uid];
                    string userType = Request.Form["UserType_" + uid];
                    string name = Request.Form["Name_" + uid];
                    string gender = Request.Form["Gender_" + uid];
                    string mobile = Request.Form["Mobile_" + uid];
                    string address = Request.Form["Address_" + uid];

                    // --- Prepare SQL UPDATE command with parameters ---
                    System.Data.SqlClient.SqlCommand updateCmd = new System.Data.SqlClient.SqlCommand(
                        "UPDATE [Users] SET Email=@Email, Password=@Password, UserType=@UserType, Name=@Name, Gender=@Gender, Mobile=@Mobile, Address=@Address WHERE UID=@UID", conn);

                    // --- Bind parameters to prevent SQL injection ---
                    updateCmd.Parameters.Add("@UID", System.Data.SqlDbType.Int).Value = uid;
                    updateCmd.Parameters.AddWithValue("@Email", email);
                    updateCmd.Parameters.AddWithValue("@Password", password);
                    updateCmd.Parameters.AddWithValue("@UserType", userType);
                    updateCmd.Parameters.AddWithValue("@Name", name);
                    updateCmd.Parameters.AddWithValue("@Gender", gender);
                    updateCmd.Parameters.AddWithValue("@Mobile", mobile);
                    updateCmd.Parameters.AddWithValue("@Address", address);

                    // --- Execute UPDATE query ---
                    conn.Open();
                    updateCmd.ExecuteNonQuery();
                    conn.Close();
                }

                // --- Display Users table with editable fields ---
                System.Data.SqlClient.SqlCommand cmd = conn.CreateCommand();
                cmd.CommandText = "SELECT * FROM [Users]";
                conn.Open();
                System.Data.SqlClient.SqlDataReader dr = cmd.ExecuteReader();

                // --- Render HTML table header ---
                Response.Write("<table border='1'>");
                Response.Write("<tr>");
                Response.Write("<th>UID</th><th>Email</th><th>Password</th><th>UserType</th><th>Name</th><th>Gender</th><th>Mobile</th><th>Address</th><th>Action</th>");
                Response.Write("</tr>");

                // --- Loop through each user record and render editable fields ---
                while (dr.Read())
                {
                    string uid = dr["UID"].ToString();

                    Response.Write("<tr>");
                    Response.Write("<td>" + uid + "</td>");
                    Response.Write("<td><input type='text' name='Email_" + uid + "' value='" + dr["Email"] + "' /></td>");
                    Response.Write("<td><input type='text' name='Password_" + uid + "' value='" + dr["Password"] + "' /></td>");
                    Response.Write("<td><input type='text' name='UserType_" + uid + "' value='" + dr["UserType"] + "' /></td>");
                    Response.Write("<td><input type='text' name='Name_" + uid + "' value='" + dr["Name"] + "' /></td>");
                    Response.Write("<td><input type='text' name='Gender_" + uid + "' value='" + dr["Gender"] + "' /></td>");
                    Response.Write("<td><input type='text' name='Mobile_" + uid + "' value='" + dr["Mobile"] + "' /></td>");
                    Response.Write("<td><input type='text' name='Address_" + uid + "' value='" + dr["Address"] + "' /></td>");
                    Response.Write("<td><button type='submit' name='Update' value='" + uid + "'>Update</button></td>");
                    Response.Write("</tr>");
                }

                // --- Close table and database objects ---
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
