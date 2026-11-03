using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class adminTest : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void resetAddUserCard()
    {
        userCardTitle.Text = "Add User";
        IdText.Text = "Auto";
        NameText.Text = "";
        EmailText.Text = "";
        ruleRadioButtonList.SelectedIndex = -1;
    }

    protected void resetEditUserCard()
    {
        userCardTitle.Text = "Edit User";
        if (UserTable.SelectedIndex != -1)
        {
            IdText.Text = UserTable.SelectedRow.Cells[1].Text;
            NameText.Text = UserTable.SelectedRow.Cells[2].Text;
            if (UserTable.SelectedRow.Cells[3].Text == "Student")
                ruleRadioButtonList.SelectedIndex = 0;
            else if (UserTable.SelectedRow.Cells[3].Text == "Admin")
                ruleRadioButtonList.SelectedIndex = 1;
            else ruleRadioButtonList.SelectedIndex = -1;
            EmailText.Text = UserTable.SelectedRow.Cells[4].Text;
        }
    }

    protected void AddButton_Click(object sender, EventArgs e)
    {
        resetAddUserCard();
    }

    protected void EditButton_Click(object sender, EventArgs e)
    {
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

    protected void ResetButton_Click(object sender, EventArgs e)
    {
        if (userCardTitle.Text == "Add User")
            resetAddUserCard();
        else if (userCardTitle.Text == "Edit User")
            resetEditUserCard();
    }

    protected void SubmitButton_Click(object sender, EventArgs e)
    {

    }
}