using System;
using System.Collections.Generic;
using System.Data;
using System.Web;
using System.Web.SessionState;

// Shared controller for Lesson1.aspx through Lesson4.aspx (ASP.NET Web Site, C# 5).
public sealed class LessonQuizState
{
    public int CourseIdStart;
    public int UserId;
    public bool IsLoggedIn;
    public Dictionary<int, string> CompletedAnswers = new Dictionary<int, string>();
    public string[] OptionColumns = { "OptionA", "OptionB", "OptionC", "OptionD" };
    public DataTable[] Questions = new DataTable[3];
    public string QuestionLoadError;
    public int ActiveCourse;
    public int QuestionIndex;
    public int AnsweredCourse = -1;
    public int AnsweredIndex = -1;
    public bool WasCorrect;
    public bool HasSubmitted;
    public bool ShowAnswer;
    public bool IsContinuing;
    public string CurrentSelectedLetter;
    public bool BadgeAwarded;
    public bool AllCoursesBadgeAwarded;
    public int CurrentQuestionCount;
    public bool CourseComplete;
    public DataRow CurrentQuestion;
    public string FeedbackCorrectLetter = "";
    public string FeedbackCorrectOption = "";

    public LessonQuizState(HttpRequest request, HttpSessionState session, int firstCourseId, int badgeId)
    {
        CourseIdStart = firstCourseId;
        IsLoggedIn = session["UserId"] != null &&
            Int32.TryParse(Convert.ToString(session["UserId"]), out UserId) && UserId > 0;
        if (!IsLoggedIn) UserId = 0;

        try
        {
            using (DatabaseHelper db = new DatabaseHelper())
                for (int i = 0; i < Questions.Length; i++)
                    Questions[i] = db.GetQuestionsByCourse(firstCourseId + i);

            for (int i = 0; i < Questions.Length; i++)
                if (Questions[i] == null || Questions[i].Rows.Count == 0)
                {
                    QuestionLoadError = "No quiz questions were found in the database. Please use the learning test-data setup first.";
                    break;
                }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Trace.TraceError(ex.ToString());
            QuestionLoadError = "Quiz questions could not be loaded from the database. Please check the database setup and try again.";
        }

        if (QuestionLoadError == null)
        {
            try
            {
                if (IsLoggedIn)
                    CompletedAnswers = PlayerProgress.GetCompletedAnswers(UserId, firstCourseId, firstCourseId + 2);
                else
                    for (int c = 0; c < Questions.Length; c++)
                        for (int q = 0; q < Questions[c].Rows.Count; q++)
                        {
                            string saved = Convert.ToString(session["lessonQuizCorrect_" + (firstCourseId + c) + "_" + q]);
                            if (!String.IsNullOrEmpty(saved))
                                CompletedAnswers[Convert.ToInt32(Questions[c].Rows[q]["QuestionsID"])] = saved;
                        }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(ex.ToString());
                QuestionLoadError = "Unable to load saved quiz progress. Please try again.";
            }
        }

        if (request.HttpMethod == "GET")
        {
            int selectedCourse;
            if (Int32.TryParse(request.QueryString["course"], out selectedCourse) && selectedCourse >= 1 && selectedCourse <= 3)
                ActiveCourse = selectedCourse - 1;
        }
        else if (request.HttpMethod == "POST")
        {
            int postedCourse;
            int postedQuestion;
            string action = request.Form["action"];
            if (Int32.TryParse(request.Form["course"], out postedCourse) && postedCourse >= 0 && postedCourse < 3)
            {
                ActiveCourse = postedCourse;
                if (action == "continue" && postedCourse < 2)
                {
                    ActiveCourse++;
                    IsContinuing = true;
                }
                else if (QuestionLoadError == null && Int32.TryParse(request.Form["question"], out postedQuestion) &&
                    postedQuestion >= 0 && postedQuestion < Questions[ActiveCourse].Rows.Count)
                {
                    if (action == "previous") QuestionIndex = Math.Max(0, postedQuestion - 1);
                    else if (action == "next")
                    {
                        int questionId = Convert.ToInt32(Questions[ActiveCourse].Rows[postedQuestion]["QuestionsID"]);
                        if (CompletedAnswers.ContainsKey(questionId)) QuestionIndex = postedQuestion + 1;
                    }
                    else if (action == "show")
                    {
                        HasSubmitted = ShowAnswer = true;
                        AnsweredCourse = ActiveCourse;
                        AnsweredIndex = QuestionIndex = postedQuestion;
                    }
                    else if (action == "check")
                    {
                        int postedAnswer;
                        if (Int32.TryParse(request.Form["answer"], out postedAnswer) && postedAnswer >= 0 && postedAnswer < 4)
                        {
                            HasSubmitted = true;
                            AnsweredCourse = ActiveCourse;
                            AnsweredIndex = QuestionIndex = postedQuestion;
                            CurrentSelectedLetter = ((char)('A' + postedAnswer)).ToString();
                            DataRow row = Questions[ActiveCourse].Rows[postedQuestion];
                            WasCorrect = CurrentSelectedLetter == Convert.ToString(row["Answer"]).Trim().ToUpperInvariant();
                            if (WasCorrect)
                            {
                                int questionId = Convert.ToInt32(row["QuestionsID"]);
                                if (IsLoggedIn)
                                {
                                    try
                                    {
                                        PlayerProgress.SaveCorrectAnswer(UserId, questionId, CurrentSelectedLetter);
                                        CompletedAnswers[questionId] = CurrentSelectedLetter;
                                        try
                                        {
                                            BadgeAwarded = BadgeProgress.TryAwardBadge(UserId, badgeId, firstCourseId, firstCourseId + 2, 30);
                                            AllCoursesBadgeAwarded = BadgeProgress.TryAwardAllCoursesBadge(UserId);
                                        }
                                        catch (Exception ex)
                                        {
                                            System.Diagnostics.Trace.TraceError("Badge award failed: " + ex);
                                        }
                                    }
                                    catch (Exception ex)
                                    {
                                        System.Diagnostics.Trace.TraceError(ex.ToString());
                                        WasCorrect = false;
                                        QuestionLoadError = "Your answer could not be saved. Please try again.";
                                    }
                                }
                                else
                                {
                                    session["lessonQuizCorrect_" + (firstCourseId + ActiveCourse) + "_" + postedQuestion] = CurrentSelectedLetter;
                                    CompletedAnswers[questionId] = CurrentSelectedLetter;
                                }
                            }
                        }
                    }
                }
            }
        }

        CurrentQuestionCount = QuestionLoadError == null && Questions[ActiveCourse] != null ? Questions[ActiveCourse].Rows.Count : 0;
        CourseComplete = CurrentQuestionCount > 0 && QuestionIndex >= CurrentQuestionCount;
        CurrentQuestion = CurrentQuestionCount > 0 && QuestionIndex < CurrentQuestionCount ? Questions[ActiveCourse].Rows[QuestionIndex] : null;
        if (!HasSubmitted && CurrentQuestion != null)
        {
            int questionId = Convert.ToInt32(CurrentQuestion["QuestionsID"]);
            string completed;
            if (CompletedAnswers.TryGetValue(questionId, out completed) && !String.IsNullOrEmpty(completed))
            {
                CurrentSelectedLetter = completed;
                WasCorrect = HasSubmitted = true;
                AnsweredCourse = ActiveCourse;
                AnsweredIndex = QuestionIndex;
            }
        }
        if (AnsweredCourse >= 0 && AnsweredIndex >= 0 && Questions[AnsweredCourse] != null &&
            AnsweredIndex < Questions[AnsweredCourse].Rows.Count)
        {
            DataRow feedback = Questions[AnsweredCourse].Rows[AnsweredIndex];
            FeedbackCorrectLetter = Convert.ToString(feedback["Answer"]).Trim().ToUpperInvariant();
            int option = FeedbackCorrectLetter.Length == 1 ? FeedbackCorrectLetter[0] - 'A' : -1;
            if (option >= 0 && option < OptionColumns.Length)
                FeedbackCorrectOption = Convert.ToString(feedback[OptionColumns[option]]);
        }
    }
}
