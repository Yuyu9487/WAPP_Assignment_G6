using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class dashboard : System.Web.UI.Page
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
        if (!IsPostBack)
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (DatabaseHelper db = new DatabaseHelper())
            {
                DataTable dt = db.GetUserByID(userId);
                //get user info from database

                if (dt.Rows.Count == 0)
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
        }
    }
    protected void btn_edit_email_Click(object sender, EventArgs e)
    {
        panel_edit_email.Visible = true;
        panel_edit_password.Visible = false;

        txt_edit_email.Text = lbl_email_profile.Text;
    }

    protected void btn_edit_password_Click(object sender, EventArgs e)
    {
        panel_edit_email.Visible = false;
        panel_edit_password.Visible = true;

        txt_new_password.Text = "";
        txt_confirm_password.Text = "";
    }

    protected void btn_save_email_Click(object sender, EventArgs e)
    {
        panel_edit_email.Visible = true;

        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Web_signUp.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }

        int userId = Convert.ToInt32(Session["UserId"]);
        string newEmail = txt_edit_email.Text.Trim();
        string currentPassword = txt_email_password.Text;
        using (DatabaseHelper db = new DatabaseHelper())
        {
            //find current user
            DataTable dt = db.GetUserByID(userId);

            string storedHash = dt.Rows[0]["Password"].ToString();

            //verify current password
            if (!PasswordHasher.Verify(currentPassword, storedHash))
            {
                return;
            }

            //update email
            int updated = db.UpdateUserEmail(userId, newEmail);

            if (updated == 1)
            {
                Session["UserEmail"] = newEmail;
                lbl_email_profile.Text = newEmail;
                panel_edit_email.Visible = false;
                txt_email_password.Text = "";
            }
        }
    }


    protected void btn_save_password_Click(object sender, EventArgs e)
    {
        panel_edit_password.Visible = true;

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

        // Confirm new password
        if (newPassword != confirmPassword)
        {
            return;
        }

        using (DatabaseHelper db = new DatabaseHelper())
        {
            DataTable dt = db.GetUserByID(userId);

            if (dt.Rows.Count == 0)
            {
                return;
            }

            string storedHash = dt.Rows[0]["Password"].ToString();

            // Hash and save new password
            string newHash = PasswordHasher.Hash(newPassword);

            int updated = db.UpdateUserPassword(userId, newHash);

            if (updated == 1)
            {
                panel_edit_password.Visible = false;

                txt_current_password.Text = "";
                txt_new_password.Text = "";
                txt_confirm_password.Text = "";
            }
        }
    }

    protected void btn_cancel_password_Click(object sender, EventArgs e)
    {
        panel_edit_password.Visible = false;
        txt_current_password.Text = "";
        txt_new_password.Text = "";
        txt_confirm_password.Text = "";
    }

    protected void btn_cancel_email_Click(object sender, EventArgs e)
    {
        panel_edit_email.Visible = false;
        txt_edit_email.Text = "";
        txt_email_password.Text = "";
    }

    protected void valid_collide_email_ServerValidate(object source, ServerValidateEventArgs args)
    {

    }
}