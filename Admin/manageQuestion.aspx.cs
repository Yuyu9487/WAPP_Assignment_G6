using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class manageQuestion : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            Response.Redirect("~/Default.aspx");
            Context.ApplicationInstance.CompleteRequest();
    }

    protected bool isCourseSelected()
    {
        if (courseIdFilterRBL.SelectedIndex > -1 && courseIdFilterRBL.SelectedIndex < courseIdFilterRBL.Items.Count) return true;
        return false;
    }

    protected bool isTableSelected()
    {
        if (QuestionTable.SelectedIndex > -1 && QuestionTable.SelectedIndex < QuestionTable.Rows.Count) return true;
        return false;
    }

    protected void resetAddQuestionCard()
    {
        AddQuestionTextText.Text = "";
        AddQuestionAText.Text = "";
        AddQuestionBText.Text = "";
        AddQuestionCText.Text = "";
        AddQuestionDText.Text = "";
        AddQuestionAnswerRBL.SelectedIndex = -1;
    }

    protected void resetEditQuestionCard()
    {
        if (isTableSelected())
        {
            EditQuestionIdText.Text = HttpUtility.HtmlDecode(QuestionTable.SelectedRow.Cells[1].Text);
            EditQuestionTextText.Text = HttpUtility.HtmlDecode(QuestionTable.SelectedRow.Cells[2].Text);
            EditQuestionAText.Text = HttpUtility.HtmlDecode(QuestionTable.SelectedRow.Cells[3].Text);
            EditQuestionBText.Text = HttpUtility.HtmlDecode(QuestionTable.SelectedRow.Cells[4].Text);
            EditQuestionCText.Text = HttpUtility.HtmlDecode(QuestionTable.SelectedRow.Cells[5].Text);
            EditQuestionDText.Text = HttpUtility.HtmlDecode(QuestionTable.SelectedRow.Cells[6].Text);
            switch (QuestionTable.SelectedRow.Cells[7].Text)
            {
                case "A":
                    EditQuestionAnswerRBL.SelectedIndex = 0;
                    break;
                case "B":
                    EditQuestionAnswerRBL.SelectedIndex = 1;
                    break;
                case "C":
                    EditQuestionAnswerRBL.SelectedIndex = 2;
                    break;
                case "D":
                    EditQuestionAnswerRBL.SelectedIndex = 3;
                    break;
                default:
                    EditQuestionAnswerRBL.SelectedIndex = -1;
                    break;

            }
        }
    }

    protected void AddCardButton_Click(object sender, EventArgs e)
    {
        // show add user card and hide edit user card
        AddQuestionCard.Visible = true;
        EditQuestionCard.Visible = false;
        resetAddQuestionCard();
    }

    protected void EditCardButton_Click(object sender, EventArgs e)
    {
        // show edit user card and hide add user card
        AddQuestionCard.Visible = false;
        EditQuestionCard.Visible = true;
        resetEditQuestionCard();
    }

    protected void DeleteQuestion_Click(object sender, EventArgs e)
    {
        if(isTableSelected())
        {
            int questionId = Convert.ToInt32(QuestionTable.SelectedRow.Cells[1].Text);
            using (DatabaseHelper db = new DatabaseHelper())
            {
                db.DeleteQuestion(questionId);
            }
            QuestionTable.DataBind();

            AddQuestionCard.Visible = false;
            EditQuestionCard.Visible = false;
        }
    }

    protected void AddResetButton_Click(object sender, EventArgs e)
    {
        resetAddQuestionCard();
    }
    protected void EditResetButton_Click(object sender, EventArgs e)
    {
        resetEditQuestionCard();
    }

    protected void AddSubmitButton_Click(object sender, EventArgs e)
    {
        // validate the form before add a new user in database
        Page.Validate("AddQuestion");
        if (!Page.IsValid) return;

        if (!isCourseSelected()) return;

        int courseId = Convert.ToInt32(courseIdFilterRBL.SelectedValue);

        using (DatabaseHelper db = new DatabaseHelper())
        {
            db.AddQuestion(
                courseId,
                AddQuestionTextText.Text.Trim(),
                AddQuestionAText.Text.Trim(),
                AddQuestionBText.Text.Trim(),
                AddQuestionCText.Text.Trim(),
                AddQuestionDText.Text.Trim(),
                AddQuestionAnswerRBL.SelectedValue
            );
        }
        QuestionTable.DataBind();
    }

    protected void EditSubmitButton_Click(object sender, EventArgs e)
    {
        // validate the form before edit user in database
        Page.Validate("EditQuestion");
        if (!Page.IsValid) return;

        if (!isCourseSelected() || !isTableSelected()) return;

        int questionId = Convert.ToInt32(EditQuestionIdText.Text);
        int courseId = Convert.ToInt32(courseIdFilterRBL.SelectedValue);

        using (DatabaseHelper db = new DatabaseHelper())
        {
            db.UpdateQuestion(
                questionId,
                courseId,
                EditQuestionTextText.Text.Trim(),
                EditQuestionAText.Text.Trim(),
                EditQuestionBText.Text.Trim(),
                EditQuestionCText.Text.Trim(),
                EditQuestionDText.Text.Trim(),
                EditQuestionAnswerRBL.SelectedValue
            );
        }
        QuestionTable.DataBind();
    }

    protected void SearchButton_Click(object sender, EventArgs e)
    {
        QuestionTable.DataBind();
    }

    protected void ResetFilterButton_Click(object sender, EventArgs e)
    {
        courseIdFilterRBL.SelectedIndex = 0;
        QuestionTable.DataBind();
    }

    protected void courseIdFilterRBL_SelectedIndexChanged(object sender, EventArgs e)
    {
        QuestionTable.DataBind();
    }

    protected void QuestionTable_SelectedIndexChanged(object sender, EventArgs e)
    {
        if(EditQuestionCard.Visible == true)
        {
            resetEditQuestionCard();
        }
    }
}