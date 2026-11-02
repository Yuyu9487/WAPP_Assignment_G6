using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

// Save in App_Code/BadgeProgress.cs.
public static class BadgeProgress
{
    // Returns true only when a new badge was actually awarded.
    public static bool TryAwardBadge(int userId, int badgeId, int firstCourseId, int lastCourseId, int expectedQuestions)
    {
        if (userId <= 0) return false;
        var config = ConfigurationManager.ConnectionStrings["ConnectionString"];
        if (config == null) throw new InvalidOperationException("Missing ConnectionString in Web.config.");

        using (SqlConnection connection = new SqlConnection(config.ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction(IsolationLevel.Serializable))
            {
                try
                {
                    const string sql = @"
                        INSERT INTO dbo.HaveBadge (UserId, BadgeId, [Date])
                        SELECT @UserId, @BadgeId, GETDATE()
                        WHERE EXISTS (SELECT 1 FROM dbo.Badge WHERE BadgeId = @BadgeId)
                          AND (SELECT COUNT(*) FROM dbo.Question
                               WHERE CourseId BETWEEN @FirstCourse AND @LastCourse) = @Expected
                          AND (SELECT COUNT(DISTINCT q.QuestionsID)
                               FROM dbo.Question q
                               INNER JOIN dbo.UserAnswer ua
                                   ON ua.QuestionId = q.QuestionsID
                                  AND ua.UserId = @UserId
                                  AND ua.EnteredAnswer = q.Answer
                               WHERE q.CourseId BETWEEN @FirstCourse AND @LastCourse) = @Expected
                          AND NOT EXISTS
                          (
                              SELECT 1 FROM dbo.HaveBadge WITH (UPDLOCK, HOLDLOCK)
                              WHERE UserId = @UserId AND BadgeId = @BadgeId
                          );";
                    int inserted;
                    using (SqlCommand command = new SqlCommand(sql, connection, transaction))
                    {
                        command.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                        command.Parameters.Add("@BadgeId", SqlDbType.Int).Value = badgeId;
                        command.Parameters.Add("@FirstCourse", SqlDbType.Int).Value = firstCourseId;
                        command.Parameters.Add("@LastCourse", SqlDbType.Int).Value = lastCourseId;
                        command.Parameters.Add("@Expected", SqlDbType.Int).Value = expectedQuestions;
                        inserted = command.ExecuteNonQuery();
                    }
                    transaction.Commit();
                    return inserted > 0;
                }
                catch (SqlException ex)
                {
                    transaction.Rollback();
                    if (ex.Number == 2601 || ex.Number == 2627) return false;
                    throw;
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }
    }

    // Award Badge 1 (First Step) once to any registered user.
    // Returns true only if this call grants the badge.
    public static bool TryAwardFirstStepBadge(int userId)
    {
        if (userId <= 0) return false;
        var config = ConfigurationManager.ConnectionStrings["ConnectionString"];
        if (config == null) throw new InvalidOperationException("Missing ConnectionString in Web.config.");

        using (SqlConnection connection = new SqlConnection(config.ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction(IsolationLevel.Serializable))
            {
                try
                {
                    const string sql = @"
                        INSERT INTO dbo.HaveBadge (UserId, BadgeId, [Date])
                        SELECT @UserId, 1, GETDATE()
                        WHERE EXISTS (SELECT 1 FROM dbo.[User] WHERE UserId = @UserId)
                          AND EXISTS (SELECT 1 FROM dbo.Badge WHERE BadgeId = 1)
                          AND NOT EXISTS
                          (
                              SELECT 1 FROM dbo.HaveBadge WITH (UPDLOCK, HOLDLOCK)
                              WHERE UserId = @UserId AND BadgeId = 1
                          );";
                    int inserted;
                    using (SqlCommand command = new SqlCommand(sql, connection, transaction))
                    {
                        command.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                        inserted = command.ExecuteNonQuery();
                    }
                    transaction.Commit();
                    return inserted > 0;
                }
                catch (SqlException ex)
                {
                    transaction.Rollback();
                    if (ex.Number == 2601 || ex.Number == 2627) return false;
                    throw;
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }
    }

    // Award Badge 6 when the student owns all four lesson-completion badges (2, 3, 4, 5).
    // Returns true only when Badge 6 is newly awarded.
    public static bool TryAwardAllCoursesBadge(int userId)
    {
        if (userId <= 0) return false;
        var config = ConfigurationManager.ConnectionStrings["ConnectionString"];
        if (config == null) throw new InvalidOperationException("Missing ConnectionString in Web.config.");

        using (SqlConnection connection = new SqlConnection(config.ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction(IsolationLevel.Serializable))
            {
                try
                {
                    const string sql = @"
                        INSERT INTO dbo.HaveBadge (UserId, BadgeId, [Date])
                        SELECT @UserId, 6, GETDATE()
                        WHERE EXISTS (SELECT 1 FROM dbo.Badge WHERE BadgeId = 6)
                          AND (SELECT COUNT(DISTINCT BadgeId)
                               FROM dbo.HaveBadge
                               WHERE UserId = @UserId AND BadgeId IN (2, 3, 4, 5)) = 4
                          AND NOT EXISTS
                          (
                              SELECT 1 FROM dbo.HaveBadge WITH (UPDLOCK, HOLDLOCK)
                              WHERE UserId = @UserId AND BadgeId = 6
                          );";
                    int inserted;
                    using (SqlCommand command = new SqlCommand(sql, connection, transaction))
                    {
                        command.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                        inserted = command.ExecuteNonQuery();
                    }
                    transaction.Commit();
                    return inserted > 0;
                }
                catch (SqlException ex)
                {
                    transaction.Rollback();
                    if (ex.Number == 2601 || ex.Number == 2627) return false;
                    throw;
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }
    }
}
