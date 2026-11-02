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
            Response.Redirect("~/Web_signUp.aspx");
            Context.ApplicationInstance.CompleteRequest();
            return;

        }
        if(!IsPostBack)
        {
            int userid = Convert.ToInt32(Session["UserId"]);

            using(DatabaseHelper db = new DatabaseHelper())
            {
                DataTable dt = db = new DatabaseHelper();
                //get user info from database

                if(dt.Rows.Count == 0l)
                {
                    Session.Clear();
                    Session.Abandon();
                    Response.Redirect("~/Web_signUp.aspx");
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }
            }

            DataRow user = dt.Rows[0];

            //display user info
            lbl_welcomeName.Text = Session["UserName"].ToString() + "!";
            lbl_username_profile.Text = Session["UserName"].ToString();
            lbl_email_profile.Text = Session["UserEmail"].ToString();

            Session["UserName"] = user["Name"].ToString();
            Session["UserEmail"] = user["Email"].ToString();
        }
    }

    protected void btn_saveEmail_Click(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Web_signUp.aspx");
            return;
        }

        int userId = Convert.ToInt32(Session["UserId"]);
        string newEmail = txt_email_profile.Text.Trim();
        string currentPassword = txt_emailPassword;
    }
}