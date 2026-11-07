using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class manageUser : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            Response.Redirect("~/Default.aspx");
            Context.ApplicationInstance.CompleteRequest();
    }

    protected bool isTableSelected()
    {
        if (UserTable.SelectedIndex != -1 && UserTable.SelectedIndex < UserTable.Rows.Count) return true;
        return false;
    }

    protected void resetAddUserCard()
    {
        AddUserNameText.Text = "";
        AddUserRuleRBL.SelectedIndex = -1;
        AddUserPasswordText.Text = "";
        AddUserPassword2Text.Text = "";
        AddUserEmailText.Text = "";
    }

    protected void resetEditUserCard()
    {
        if (isTableSelected())
        {
            EditUserIdText.Text = UserTable.SelectedRow.Cells[1].Text;
            EditUserNameText.Text = UserTable.SelectedRow.Cells[2].Text;
            EditUserEmailText.Text = UserTable.SelectedRow.Cells[3].Text;
            if (UserTable.SelectedRow.Cells[4].Text == "Student")
                EditUserRuleRBL.SelectedIndex = 0;
            else if (UserTable.SelectedRow.Cells[4].Text == "Admin")
                EditUserRuleRBL.SelectedIndex = 1;
            else EditUserRuleRBL.SelectedIndex = -1;
        }
    }

    protected void AddCardButton_Click(object sender, EventArgs e)
    {
        // show add user card and hide edit user card
        AddUserCard.Visible = true;
        EditUserCard.Visible = false;
        resetAddUserCard();
    }

    protected void EditCardButton_Click(object sender, EventArgs e)
    {
        // show edit user card and hide add user card
        AddUserCard.Visible = false;
        EditUserCard.Visible = true;
        resetEditUserCard();
    }

    protected void DeleteUser_Click(object sender, EventArgs e)
    {
        if(isTableSelected())
        {
            int userID = Convert.ToInt32(UserTable.SelectedRow.Cells[1].Text);
            using (DatabaseHelper db = new DatabaseHelper())
            {
                db.DeleteUser(userID);
            }
            UserTable.DataBind();

            AddUserCard.Visible = false;
            EditUserCard.Visible = false;
        }
    }

    protected void AddResetButton_Click(object sender, EventArgs e)
    {
        resetAddUserCard();
    }
    protected void EditResetButton_Click(object sender, EventArgs e)
    {
        resetEditUserCard();
    }

    protected void AddSubmitButton_Click(object sender, EventArgs e)
    {
        // validate the form before add a new user in database
        Page.Validate("AddUser");
        if (!Page.IsValid) return;

        using (DatabaseHelper db = new DatabaseHelper())
        {
            db.AddUser(
                AddUserNameText.Text.Trim(),
                AddUserEmailText.Text.Trim(),
                PasswordHasher.Hash(AddUserPasswordText.Text),
                AddUserRuleRBL.SelectedItem.Text
                );
        }
        UserTable.DataBind();
    }

    protected void EditSubmitButton_Click(object sender, EventArgs e)
    {
        // validate the form before edit user in database
        Page.Validate("EditUser");
        if (!Page.IsValid) return;

        if (!isTableSelected()) return;
        int userID = Convert.ToInt32(EditUserIdText.Text);
        using (DatabaseHelper db = new DatabaseHelper())
        {
            db.UpdateUser(
                userID,
                EditUserNameText.Text.Trim(),
                EditUserEmailText.Text.Trim(),
                EditUserRuleRBL.SelectedItem.Text);
        }
        UserTable.DataBind();
    }

    protected void valid_collide_AddUserEmail_ServerValidate(object source, ServerValidateEventArgs args)
    {
        using (DatabaseHelper db = new DatabaseHelper())
        {
            int count = db.SelectUserWithEmail(AddUserEmailText.Text.Trim());
            if (count > 0) args.IsValid = false;
            else args.IsValid = true;
        }
    }

    protected void valid_collide_EditUserEmail_ServerValidate(object source, ServerValidateEventArgs args)
    {
        int userID = Convert.ToInt32(EditUserIdText.Text);
        using (DatabaseHelper db = new DatabaseHelper())
        {
            int count = db.SelectUserWithEmail(userID, EditUserEmailText.Text.Trim());
            if (count > 0) args.IsValid = false;
            else args.IsValid = true;
        }
    }

    protected void NameFilter_TextChanged(object sender, EventArgs e)
    {
        UserTable.DataBind();
    }

    protected void EmailFilter_TextChanged(object sender, EventArgs e)
    {
        UserTable.DataBind();
    }

    protected void RoleFilter_SelectedIndexChanged(object sender, EventArgs e)
    {
        UserTable.DataBind();
    }

    protected void SearchButton_Click(object sender, EventArgs e)
    {
        UserTable.DataBind();
    }

    protected void ResetFilterButton_Click(object sender, EventArgs e)
    {
        NameFilter.Text = "";
        EmailFilter.Text = "";
        RoleFilter.ClearSelection();
        UserTable.DataBind();
    }

    protected void UserTable_SelectedIndexChanged(object sender, EventArgs e)
    {
        if(EditUserCard.Visible == true)
        {
            resetEditUserCard();
        }
    }
}