using System;
using System.Collections.Generic;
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
            //display user info
            lbl_welcomeName.Text = Session["UserName"].ToString() + "!";
            lbl_username_profile.Text = Session["UserName"].ToString();
            lbl_email_profile.Text = Session["UserEmail"].ToString();
        }
    }
}