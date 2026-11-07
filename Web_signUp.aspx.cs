using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class signUp : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    //sign in button
    protected void btn_signin_Click(object sender, EventArgs e)
    {
        lbl_loginMessage.Text = "Button clicked";
        //get user input
        string email = txt_email.Text.Trim();
        string password = txt_password.Text.Trim();

        //check empty fields
        if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
        {
            lbl_loginMessage.Text = "Please enter your email and password";
            return;
        }
        try
        {
            using (DatabaseHelper db = new DatabaseHelper())
            {
                //find user by email
                DataTable dt = db.GetDataTable(email);

                //check if user exists
                if (dt.Rows.Count == 0)
                {
                    lbl_loginMessage.Text = "Email not found";
                    return;
                }
                //get user info
                DataRow user = dt.Rows[0];

                string storedHash = user["Password"].ToString();

                //verify entered password
                if (PasswordHasher.Verify(password, storedHash))
                {
                    int userId = Convert.ToInt32(user["UserId"]);

                    //sign in successful
                    Session["UserId"] = Convert.ToInt32(user["UserId"]);

                    Session["UserRole"] = user["Role"].ToString();

                    Session["UserName"] = user["Name"].ToString();

                    Session["UserEmail"] = user["Email"].ToString();
                    try
                    {
                        BadgeProgress.TryAwardFirstStepBadge(userId);
                    }
                    catch (Exception badgeEx)
                    {
                        System.Diagnostics.Trace.TraceError("First Step badge: " + badgeEx);
                    }
                    //go to dashboard
                    if (user["Role"].ToString() == "Admin")
                        Response.Redirect("~/Admin/dashboard.aspx", false);
                    else
                        Response.Redirect("~/Web_Dashboard.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else
                {
                    lbl_loginMessage.Text = "Password verification failed.";
                }
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Trace.TraceError(ex.ToString());

            lbl_loginMessage.Text = "An error occurred: " + ex.Message;
        }
    }
}