using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

public partial class ManageUser : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // 如果你们系统有登录功能，可以取消注释，限制只有 Admin 能进入
        // if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
        //     Response.Redirect("Default.aspx");
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        sdsUsers.InsertParameters["Name"].DefaultValue = txtName.Text.Trim();
        sdsUsers.InsertParameters["Email"].DefaultValue = txtEmail.Text.Trim();
        sdsUsers.InsertParameters["Password"].DefaultValue = txtPassword.Text;
        sdsUsers.InsertParameters["Role"].DefaultValue = ddlRole.SelectedValue;
        sdsUsers.Insert();
    }

    protected void sdsUsers_Inserted(object sender, SqlDataSourceStatusEventArgs e)
    {
        if (e.Exception != null)
        {
            ShowMessage("Failed to add user: " + e.Exception.Message, false);
            e.ExceptionHandled = true;
        }
        else
        {
            ShowMessage("User added successfully.", true);
            txtName.Text = txtEmail.Text = "";
            ddlRole.SelectedIndex = 0;
            gvUsers.DataBind();
        }
    }

    protected void sdsUsers_Updated(object sender, SqlDataSourceStatusEventArgs e)
    {
        if (e.Exception != null)
        {
            ShowMessage("Failed to update user: " + e.Exception.Message, false);
            e.ExceptionHandled = true;
        }
        else ShowMessage("User updated successfully.", true);
    }

    protected void sdsUsers_Deleted(object sender, SqlDataSourceStatusEventArgs e)
    {
        if (e.Exception != null)
        {
            ShowMessage("Failed to delete user: " + e.Exception.Message, false);
            e.ExceptionHandled = true;
        }
        else ShowMessage("User deleted successfully.", true);
    }

    private void ShowMessage(string text, bool success)
    {
        lblMessage.Text = text;
        lblMessage.CssClass = success ? "message success" : "message fail";
        lblMessage.Visible = true;
    }
}