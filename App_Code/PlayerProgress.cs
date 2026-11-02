using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

// Put this file in App_Code/PlayerProgress.cs
// Requires UNIQUE(UserId, QuestionId) on dbo.UserAnswer.
public static class PlayerProgress
{
    private static string ConnectionString
    {
        get
        {
            var setting = ConfigurationManager.ConnectionStrings["ConnectionString"];
            if (setting == null)
                throw new InvalidOperationException("Missing ConnectionString in Web.config.");
            return setting.ConnectionString;
        }
    }

    // Retrieve saved, CORRECT answers for this user and lesson's course range.
    public static Dictionary<int, string> GetCompletedAnswers(int userId, int firstCourseId, int lastCourseId)
    {
        Dictionary<int, string> answers = new Dictionary<int, string>();
        using (SqlConnection conn = new SqlConnection(ConnectionString))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT ua.QuestionId, ua.EnteredAnswer
            FROM dbo.UserAnswer AS ua
            INNER JOIN dbo.Question AS q ON q.QuestionsID = ua.QuestionId
            WHERE ua.UserId = @UserId
              AND q.CourseId BETWEEN @FirstCourseId AND @LastCourseId
              AND ua.EnteredAnswer = q.Answer;", conn))
        {
            cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
            cmd.Parameters.Add("@FirstCourseId", SqlDbType.Int).Value = firstCourseId;
            cmd.Parameters.Add("@LastCourseId", SqlDbType.Int).Value = lastCourseId;
            conn.Open();
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                    answers[reader.GetInt32(0)] = reader.GetString(1).Trim();
            }
        }
        return answers;
    }

    // Saves only a verified correct answer. Updates an existing row, or inserts a new one.
    public static void SaveCorrectAnswer(int userId, int questionId, string enteredAnswer)
    {
        if (userId <= 0) throw new ArgumentOutOfRangeException("userId");
        if (questionId <= 0) throw new ArgumentOutOfRangeException("questionId");
        if (enteredAnswer == null || enteredAnswer.Length != 1 || "ABCD".IndexOf(enteredAnswer) < 0)
            throw new ArgumentException("Answer must be A, B, C or D.", "enteredAnswer");

        using (SqlConnection conn = new SqlConnection(ConnectionString))
        {
            conn.Open();
            using (SqlTransaction tx = conn.BeginTransaction(IsolationLevel.Serializable))
            {
                try
                {
                    using (SqlCommand cmd = new SqlCommand(@"
                        IF NOT EXISTS
                        (
                            SELECT 1 FROM dbo.Question
                            WHERE QuestionsID = @QuestionId AND Answer = @Answer
                        )
                            THROW 50001, 'The submitted answer is not correct.', 1;

                        UPDATE dbo.UserAnswer WITH (UPDLOCK, SERIALIZABLE)
                        SET EnteredAnswer = @Answer
                        WHERE UserId = @UserId AND QuestionId = @QuestionId;

                        IF @@ROWCOUNT = 0
                            INSERT INTO dbo.UserAnswer (UserId, QuestionId, EnteredAnswer)
                            VALUES (@UserId, @QuestionId, @Answer);", conn, tx))
                    {
                        cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                        cmd.Parameters.Add("@QuestionId", SqlDbType.Int).Value = questionId;
                        cmd.Parameters.Add("@Answer", SqlDbType.Char, 1).Value = enteredAnswer;
                        cmd.ExecuteNonQuery();
                    }
                    tx.Commit();
                }
                catch
                {
                    tx.Rollback();
                    throw;
                }
            }
        }
    }
}
