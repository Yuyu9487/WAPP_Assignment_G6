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

        } else if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
        {
            Response.Redirect("~/Default.aspx");
            Context.ApplicationInstance.CompleteRequest();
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
        Page.Validate("EditEmail");
        if (!Page.IsValid) return;

        int userId = Convert.ToInt32(Session["UserId"]);
        string newEmail = txt_edit_email.Text.Trim();
        using (DatabaseHelper db = new DatabaseHelper())
        {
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
        Page.Validate("EditPassword");
        if (!Page.IsValid) return;

        int userId = Convert.ToInt32(Session["UserId"]);

        string newPassword = txt_new_password.Text.Trim();
        string confirmPassword = txt_confirm_password.Text.Trim();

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

                txt_old_password.Text = "";
                txt_new_password.Text = "";
                txt_confirm_password.Text = "";
            }
        }
    }

    protected void btn_cancel_password_Click(object sender, EventArgs e)
    {
        panel_edit_password.Visible = false;
        txt_old_password.Text = "";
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
        using (DatabaseHelper db = new DatabaseHelper())
        {
            int count = db.SelectUserWithEmail(txt_edit_email.Text.Trim());
            if (count > 0) args.IsValid = false;
            else args.IsValid = true;
        }
    }

    protected void valid_email_password_ServerValidate(object source, ServerValidateEventArgs args)
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        string password = txt_email_password.Text.Trim();
        using (DatabaseHelper db = new DatabaseHelper())
        {
            DataTable dt = db.GetUserByID(userId);

            string storedHash = dt.Rows[0]["Password"].ToString();

            if (PasswordHasher.Verify(password, storedHash)) args.IsValid = true;
            else args.IsValid = false;
        }
    }

    protected void valid_edit_oldPassword_ServerValidate(object source, ServerValidateEventArgs args)
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        string password = txt_old_password.Text.Trim();
        using (DatabaseHelper db = new DatabaseHelper())
        {
            DataTable dt = db.GetUserByID(userId);

            string storedHash = dt.Rows[0]["Password"].ToString();

            if (PasswordHasher.Verify(password, storedHash)) args.IsValid = true;
            else args.IsValid = false;
        }
    }

    protected void valid_edit_newPasswordLen_ServerValidate(object source, ServerValidateEventArgs args)
    {
        string password = txt_old_password.Text.Trim();
        if(password.Length >= 12) args.IsValid = true;
        else args.IsValid = false;
    }
}