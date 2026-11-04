using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Web_Dashboard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //check whether the user is signed in
        if (Session["UserId"] == null)
        {
            //redirect to sign in page
            Response.Redirect("~/Web_signUp.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;

        }
        if(!IsPostBack)
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (DatabaseHelper db = new DatabaseHelper())
            {
                DataTable dt = db.GetUserByID(userId);
                //get user info from database

                if (dt.Rows.Count == 0l)
                {
                    Session.Clear();
                    Session.Abandon();
                    Response.Redirect("~/Web_signUp.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                DataRow user = dt.Rows[0];

                //display user info
                lbl_welcomeName.Text = user["Name"].ToString() + "!";
                lbl_username_profile.Text = user["Name"].ToString();
                lbl_email_profile.Text = user["Email"].ToString();

                Session["UserName"] = user["Name"].ToString();
                Session["UserEmail"] = user["Email"].ToString();
            }
            LoadProgress();
            LoadBadges();
        }
    }

    protected void btn_edit_email_Click(object sender, EventArgs e)
    {
        panel_edit_email.Visible=true;
        panel_edit_password.Visible=false;

        txt_edit_email.Text=lbl_email_profile.Text;
    }

    protected void btn_edit_password_Click(object sender, EventArgs e)
    {
        panel_edit_email.Visible=false;
        panel_edit_password.Visible=true;

        txt_confirm_password.Text="";
        txt_new_password.Text="";
        txt_confirm_password.Text="";

        lbl_password_message.Text="";
        lbl_email_message.Text="";
    }

    protected void btn_save_email_Click(object sender, EventArgs e)
    {
        panel_edit_email.Visible = true;
        lbl_email_message.ForeColor = System.Drawing.Color.Red;

        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Web_signUp.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        int userId= Convert.ToInt32(Session["UserId"]);
        string newEmail = txt_edit_email.Text.Trim();
        string currentPassword = txt_email_password.Text;

        //check empty field
        if(string.IsNullOrWhiteSpace(newEmail) || string.IsNullOrEmpty(currentPassword))
        {
            lbl_email_message.Text = "Please fill in all fields.";
            return;
        }

        //validat email
        if(newEmail.Length>100 || !System.Text.RegularExpressions.Regex.IsMatch(newEmail, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
        {
            lbl_email_message.Text = "Please enter a valid email address.";
            return;
        }
        try
        {
            using(DatabaseHelper db = new DatabaseHelper())
            {
                //find current user
                DataTable dt = db.GetUserByID(userId);

                if (dt.Rows.Count == 0)
                {
                    lbl_email_message.Text = "User not found.";
                    return;
                }

                string storedHash= dt.Rows[0]["Password"].ToString();

                //verify current password
                if(!PasswordHasher.Verify(currentPassword, storedHash))
                {
                    lbl_email_message.Text = "Incorrect password.";
                    return;
                }

                //update email
                int updated = db.UpdateUserEmail(userId, newEmail);

                if (updated == 1)
                {
                    Session["UserEmail"] = newEmail;
                    lbl_email_profile.Text = newEmail;
                    lbl_email_message.ForeColor = System.Drawing.Color.Green;
                    lbl_email_message.Text = "Email updated successfully.";
                    panel_edit_email.Visible = false;
                    txt_email_password.Text = "";
                }
                else
                {
                    lbl_email_message.Text = "Failed to update email. Please try again.";
                }
            }
        }catch(System.Data.SqlClient.SqlException ex)
        {
            System.Diagnostics.Trace.TraceError(ex.ToString());

            if(ex.Number==2601 || ex.Number==2627)
            {
                lbl_email_message.Text = "This email address is already in use.";
            }
            else
            {
                lbl_email_message.Text = "An error occurred while updating the email. Please try again later.";
            }
        }catch(Exception ex)
        {
            System.Diagnostics.Trace.TraceError(ex.ToString());
            lbl_email_message.Text = "Unable to update Email.";
        }
    }


    protected void btn_save_password_Click(object sender, EventArgs e)
    {
        panel_edit_password.Visible = true;
        lbl_password_message.ForeColor = System.Drawing.Color.Red;

        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Web_signUp.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        int userId = Convert.ToInt32(Session["UserId"]);

        string currentPassword = txt_current_password.Text;
        string newPassword = txt_new_password.Text;
        string confirmPassword = txt_confirm_password.Text;

        // Check empty fields
        if (string.IsNullOrEmpty(currentPassword) ||
            string.IsNullOrEmpty(newPassword) ||
            string.IsNullOrEmpty(confirmPassword))
        {
            lbl_password_message.Text = "Please fill in all fields.";
            return;
        }

        // Check password length
        if (newPassword.Length < 12)
        {
            lbl_password_message.Text =
                "Password must be at least 12 characters.";
            return;
        }

        // Confirm new password
        if (newPassword != confirmPassword)
        {
            lbl_password_message.Text = "Passwords do not match.";
            return;
        }

        try
        {
            using (DatabaseHelper db = new DatabaseHelper())
            {
                DataTable dt = db.GetUserByID(userId);

                if (dt.Rows.Count == 0)
                {
                    lbl_password_message.Text = "User not found.";
                    return;
                }

                string storedHash = dt.Rows[0]["Password"].ToString();

                // Verify current password
                if (!PasswordHasher.Verify(currentPassword, storedHash))
                {
                    lbl_password_message.Text =
                        "Current password is incorrect.";
                    return;
                }

                // Ensure new password is different
                if (PasswordHasher.Verify(newPassword, storedHash))
                {
                    lbl_password_message.Text =
                        "New password must be different.";
                    return;
                }

                // Hash and save new password
                string newHash = PasswordHasher.Hash(newPassword);

                int updated = db.UpdateUserPassword(userId, newHash);

                if (updated == 1)
                {
                    lbl_password_message.ForeColor =
                        System.Drawing.Color.Green;

                    lbl_password_message.Text =
                        "Password updated successfully!";

                    panel_edit_password.Visible = false;

                    txt_current_password.Text = "";
                    txt_new_password.Text = "";
                    txt_confirm_password.Text = "";
                }
                else
                {
                    lbl_password_message.Text =
                        "Unable to update password.";
                }
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Trace.TraceError(ex.ToString());
            lbl_password_message.Text = "Unable to update password.";
        }
    }

    private void LoadProgress()
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        using(DatabaseHelper db = new DatabaseHelper())
        {
            DataTable dt = db.GetLessonProgress(userId);

            int totalLessons = Convert.ToInt32(dt.Rows[0]["TotalLessons"]);
            int completedLessons = Convert.ToInt32(dt.Rows[0]["CompletedLessons"]);
            double percentage = 0;

            if(totalLessons > 0)
            {
                percentage = (double)completedLessons / totalLessons * 100;
            }

            lbl_progress.Text = completedLessons + "/" + totalLessons + " Lessons";

            progress_fill.Style["width"] = percentage.ToString("0.##", System.Globalization.CultureInfo.InvariantCulture) + "%";
        }
    }

    private void LoadBadges()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        using (DatabaseHelper db = new DatabaseHelper())
        {
            DataTable dt = db.GetUserBadges(userId);
            rpt_badges.DataSource = dt;
            rpt_badges.DataBind();

            //display if no badge
            lbl_no_badges.Visible = dt.Rows.Count == 0;
        }
    }

    protected void btn_cancel_password_Click(object sender, EventArgs e)
    {
        panel_edit_password.Visible = false;
        lbl_password_message.Text = "";
        txt_current_password.Text = "";
        txt_new_password.Text = "";
        txt_confirm_password.Text = "";
    }

    protected void btn_cancel_email_Click(object sender, EventArgs e)
    {
        panel_edit_email.Visible = false;
        lbl_email_message.Text = "";
        txt_edit_email.Text = "";
        txt_email_password.Text = "";
    }
}