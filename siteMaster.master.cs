using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class siteMaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] != null)
        {
            //user is signed in
            hyperlink_dashboard.NavigateUrl = "~/Web_Dashboard.aspx";
            profile_icon.NavigateUrl = "~/Web_Dashboard.aspx";
            btn_logOut.Visible = true;
            if (Session["UserRole"].ToString() == "Admin")
            {
                hyperlink_dashboard.NavigateUrl = "~/Admin/Web_Dashboard.aspx";
                profile_icon.NavigateUrl = "~/Admin/Web_Dashboard.aspx";
                hyperlink_manageUser.Visible = true;
                hyperlink_manageQuestion.Visible = true;
            }
        }
        else
        {
            //user is not signed in
            profile_icon.NavigateUrl = "~/Web_signUp.aspx";
            btn_logOut.Visible = false;
        }
    }

    protected void btn_logOut_Click(object sender, EventArgs e)
    {
        //clear session variables
        Session.Clear();
        Session.Abandon();
        //redirect to sign in page
        Response.Redirect("~/Web_signUp.aspx", false);

        Context.ApplicationInstance.CompleteRequest();
    }
}
