using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class admin_manageUser : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void resetAddUserCard()
    {
        AddUserIdText.Text = "Auto";
        AddUserNameText.Text = "";
        AddUserRuleRBL.SelectedIndex = -1;
        AddUserPasswordText.Text = "";
        AddUserPassword2Text.Text = "";
        AddUserEmailText.Text = "";
    }

    protected void resetEditUserCard()
    {
        if (UserTable.SelectedIndex != -1)
        {
            EditUserIdText.Text = UserTable.SelectedRow.Cells[1].Text;
            EditUserNameText.Text = UserTable.SelectedRow.Cells[2].Text;
            if (UserTable.SelectedRow.Cells[3].Text == "Student")
                EditUserRuleRBL.SelectedIndex = 0;
            else if (UserTable.SelectedRow.Cells[3].Text == "Admin")
                EditUserRuleRBL.SelectedIndex = 1;
            else EditUserRuleRBL.SelectedIndex = -1;
            EditUserEmailText.Text = UserTable.SelectedRow.Cells[4].Text;
        }
    }

    protected void AddButton_Click(object sender, EventArgs e)
    {
        AddUserCard.Visible = true;
        EditUserCard.Visible = false;
        resetAddUserCard();
    }

    protected void EditButton_Click(object sender, EventArgs e)
    {
        AddUserCard.Visible = false;
        EditUserCard.Visible = true;
        resetEditUserCard();
    }

    protected void Delete_Click(object sender, EventArgs e)
    {
        if(UserTable.SelectedIndex != -1)
        {
            int userID = Convert.ToInt32(UserTable.SelectedRow.Cells[1].Text);
            using (DatabaseHelper db = new DatabaseHelper())
            {
                db.DeleteUser(userID);
            }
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
        using (DatabaseHelper db = new DatabaseHelper())
        {
            db.AddUser(
                AddUserNameText.Text,
                AddUserEmailText.Text,
                AddUserPasswordText.Text,
                AddUserEmailText.Text
                );
        }
    }

    protected void EditSubmitButton_Click(object sender, EventArgs e)
    {
        int userID = Convert.ToInt32(EditUserIdText.Text);
        using (DatabaseHelper db = new DatabaseHelper())
        {
            db.UpdateUser(
                userID,
                EditUserNameText.Text,
                EditUserEmailText.Text,
                EditUserEmailText.Text);
        }
    }
}