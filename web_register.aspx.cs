using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class web_register : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        string name = txt_name_register.Text.Trim();
        string email = txt_email_register.Text.Trim();
        string password = txt_password_register.Text;
        //check empty
        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
        {
            lbl_message.Text = "Please fill in all fields.";
            return;
        }
        //basic email validation
        if(!System.Text.RegularExpressions.Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
        {
            lbl_message.Text = "Please enter a valid email address.";
            return;
        }
        //set safety password
        if(password.Length < 12)
        {
            lbl_message.Text = "Password must be at least 12 characters long.";
            return;
        }
        try
        {
            using (DatabaseHelper db = new DatabaseHelper())
            {
                if (db.UserExists(email))
                {
                    lbl_message.Text = "Email already registered. Please use a different email.";
                    return;
                }
                string passwordHash = PasswordHasher.Hash(password);
                db.AddUser(name, email, passwordHash, "Student");
                lbl_message.Text = "Registration successful! You can now log in.";
                Response.Redirect("~/Web_signUp.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }
        catch(System.Data.SqlClient.SqlException ex)
        {
            //duplicate email unique constraint
            if(ex.Number==2601 || ex.Number==2627)
            {
                lbl_message.Text = "Email already registered. Please use a different email.";
            }
            else
            {
                // Log the exception (ex) here for debugging purposes
                lbl_message.Text = ex.Message;
                System.Diagnostics.Trace.TraceError(ex.ToString());
            }
        }
        catch(Exception ex)
        {
            // Log the exception (ex) here for debugging purposes
            //lbl_message.Text = "An unexpected error occurred. Please try again later.";
            //System.Diagnostics.Trace.TraceError(ex.ToString());
            lbl_message.Text = ex.Message;
        }
    }
}