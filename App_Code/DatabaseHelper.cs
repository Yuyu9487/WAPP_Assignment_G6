using System;
using System.Activities.Statements;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public sealed class DatabaseHelper : IDisposable
{
    private readonly SqlConnection connection;
    private SqlTransaction transaction;

    public DatabaseHelper()
    {
        var setting = ConfigurationManager.ConnectionStrings["ConnectionString"];
        if (setting == null)
            throw new InvalidOperationException("Missing ConnectionString in Web.config.");
        connection = new SqlConnection(setting.ConnectionString);
        connection.Open();
    }

    public void BeginTransaction()
    {
        if (transaction != null) throw new InvalidOperationException("Transaction already active.");
        transaction = connection.BeginTransaction();
    }

    public void Commit()
    {
        if (transaction == null) throw new InvalidOperationException("No active transaction.");
        transaction.Commit();
        transaction.Dispose();
        transaction = null;
    }

    public void Rollback()
    {
        if (transaction == null) return;
        try { transaction.Rollback(); }
        finally { transaction.Dispose(); transaction = null; }
    }

    public void Dispose()
    {
        if (transaction != null) Rollback();
        connection.Dispose();
    }
    //create parameter without needing to write its size
    private static SqlParameter P(string name, SqlDbType type, object value)
    {
        return P(name, type, value, 0);
    }
    //with optional size
    private static SqlParameter P(string name, SqlDbType type, object value, int size)
    {
        SqlParameter p = new SqlParameter(name, type);
        if (size != 0) p.Size = size; //set if provided
        p.Value = value ?? DBNull.Value; //assign the value, or use DBNull.Value if it is null
        return p;
    }

    private SqlCommand Command(string sql, params SqlParameter[] parameters)
    {
        SqlCommand cmd = new SqlCommand(sql, connection, transaction);
        cmd.Parameters.AddRange(parameters);
        return cmd;
    }

    private int Insert(string sql, params SqlParameter[] parameters)
    {
        using (SqlCommand cmd = Command(sql, parameters))
            return Convert.ToInt32(cmd.ExecuteScalar());
    }

    private int Execute(string sql, params SqlParameter[] parameters)
    {
        using (SqlCommand cmd = Command(sql, parameters))
            return cmd.ExecuteNonQuery();
    }

    public bool UserExists(string email)
    {
        using (SqlCommand cmd = Command(
            "SELECT COUNT(*) FROM dbo.[User] WHERE Email = @Email",
            P("@Email", SqlDbType.NVarChar, email, 100)))
            return (int)cmd.ExecuteScalar() != 0;
    }

    // User: add (returns new identity ID)
    public int AddUser(string Name, string Email, string Password, string Role)
    {
        return Insert("INSERT INTO dbo.[User] ([Name], [Email], [Password], [Role]) VALUES (@Name, @Email, @Password, @Role); SELECT CAST(SCOPE_IDENTITY() AS int);",
            P("@Name", SqlDbType.NVarChar, Name, 100),
            P("@Email", SqlDbType.NVarChar, Email, 100),
            P("@Password", SqlDbType.NVarChar, Password, 255),
            P("@Role", SqlDbType.NVarChar, Role, 30));
    }

    // User: update (returns affected row count)
    public int UpdateUser(int id, string Name, string Email, string Password, string Role)
    {
        return Execute("UPDATE dbo.[User] SET [Name] = @Name, [Email] = @Email, [Password] = @Password, [Role] = @Role WHERE [UserId] = @Id",
            P("@Name", SqlDbType.NVarChar, Name, 100),
            P("@Email", SqlDbType.NVarChar, Email, 100),
            P("@Password", SqlDbType.NVarChar, Password, 255),
            P("@Role", SqlDbType.NVarChar, Role, 30),
            P("@Id", SqlDbType.Int, id));
    }

    // User: update without password (returns affected row count)
    public int UpdateUser(int id, string Name, string Email, string Role)
    {
        return Execute("UPDATE dbo.[User] SET [Name] = @Name, [Email] = @Email, [Role] = @Role WHERE [UserId] = @Id",
            P("@Name", SqlDbType.NVarChar, Name, 100),
            P("@Email", SqlDbType.NVarChar, Email, 100),
            P("@Role", SqlDbType.NVarChar, Role, 30),
            P("@Id", SqlDbType.Int, id));
    }

    // User: delete (returns affected row count)
    public int DeleteUser(int id)
    {
        DeleteUserAnswerByUserID(id);
        DeleteHaveBadgeByUserID(id);
        return Execute("DELETE FROM dbo.[User] WHERE [UserId] = @Id",
            P("@Id", SqlDbType.Int, id));
    }

    // User: select count by email (return count)
    public int SelectUserWithEmail(string email)
    {
        return Insert("SELECT COUNT(*) FROM dbo.[User] WHERE [Email] = @email",
            P("@email", SqlDbType.NVarChar, email, 100));
    }

    // User: select count by email and avoid specific id (return count)
    public int SelectUserWithEmail(int avoid_id, string email)
    {
        return Insert("SELECT COUNT(*) FROM dbo.[User] WHERE [Email] = @email AND [UserId] <> @avoid_id",
            P("@email", SqlDbType.NVarChar, email, 100),
            P("@avoid_id", SqlDbType.Int, avoid_id));
    }

    // Badge: add (returns new identity ID)
    public int AddBadge(string Title, string Description)
    {
        return Insert("INSERT INTO dbo.Badge ([Title], [Description]) VALUES (@Title, @Description); SELECT CAST(SCOPE_IDENTITY() AS int);",
            P("@Title", SqlDbType.NVarChar, Title, 100),
            P("@Description", SqlDbType.NVarChar, Description, 500));
    }

    // Badge: update (returns affected row count)
    public int UpdateBadge(int id, string Title, string Description)
    {
        return Execute("UPDATE dbo.Badge SET [Title] = @Title, [Description] = @Description WHERE [BadgeId] = @Id",
            P("@Title", SqlDbType.NVarChar, Title, 100),
            P("@Description", SqlDbType.NVarChar, Description, 500),
            P("@Id", SqlDbType.Int, id));
    }

    // Badge: delete (returns affected row count)
    public int DeleteBadge(int id)
    {
        return Execute("DELETE FROM dbo.Badge WHERE [BadgeId] = @Id",
            P("@Id", SqlDbType.Int, id));
    }

    // Lesson: add (returns new identity ID)

    // Lesson: add (returns new identity ID)
    public int AddLesson(string Name)
    {
        return Insert(
            "INSERT INTO dbo.Lesson ([Name]) VALUES (@Name); " +
            "SELECT CAST(SCOPE_IDENTITY() AS int);",
            P("@Name", SqlDbType.NVarChar, Name, 100));
    }

    // Lesson: update (returns affected row count)
    public int UpdateLesson(int id, string Name)
    {
        return Execute(
            "UPDATE dbo.Lesson SET [Name] = @Name WHERE [LessonId] = @Id",
            P("@Name", SqlDbType.NVarChar, Name, 100),
            P("@Id", SqlDbType.Int, id));
    }

    // Lesson: delete (returns affected row count)
    public int DeleteLesson(int id)
    {
        return Execute(
            "DELETE FROM dbo.Lesson WHERE [LessonId] = @Id",
            P("@Id", SqlDbType.Int, id));
    }

    // Course: add (returns new identity ID)
    public int AddCourse(int LessonId, string Title)
    {
        return Insert(
            "INSERT INTO dbo.Course ([LessonId], [Title]) " +
            "VALUES (@LessonId, @Title); " +
            "SELECT CAST(SCOPE_IDENTITY() AS int);",
            P("@LessonId", SqlDbType.Int, LessonId),
            P("@Title", SqlDbType.NVarChar, Title, 100));
    }

    // Course: update (returns affected row count)
    public int UpdateCourse(int id, int LessonId, string Title)
    {
        return Execute(
            "UPDATE dbo.Course " +
            "SET [LessonId] = @LessonId, [Title] = @Title " +
            "WHERE [CourseId] = @Id",
            P("@LessonId", SqlDbType.Int, LessonId),
            P("@Title", SqlDbType.NVarChar, Title, 100),
            P("@Id", SqlDbType.Int, id));
    }

    // Course: delete (returns affected row count)
    public int DeleteCourse(int id)
    {
        return Execute(
            "DELETE FROM dbo.Course WHERE [CourseId] = @Id",
            P("@Id", SqlDbType.Int, id));
    }


    // Question: fetch all choices and the correct letter for one course, in display order
    public DataTable GetQuestionsByCourse(int CourseId)
    {
        DataTable questions = new DataTable();
        using (SqlCommand cmd = Command(
            "SELECT [QuestionsID], [QuestionText], [OptionA], [OptionB], [OptionC], [OptionD], [Answer] " +
            "FROM dbo.Question WHERE [CourseId] = @CourseId ORDER BY [QuestionsID]",
            P("@CourseId", SqlDbType.Int, CourseId)))
        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
            adapter.Fill(questions);
        return questions;
    }

    // Question: add (returns new identity ID)
    public int AddQuestion(int CourseId, string QuestionText, string OptionA, string OptionB, string OptionC, string OptionD, string Answer)
    {
        return Insert("INSERT INTO dbo.Question ([CourseId], [QuestionText], [OptionA], [OptionB], [OptionC], [OptionD], [Answer]) VALUES (@CourseId, @QuestionText, @OptionA, @OptionB, @OptionC, @OptionD, @Answer); SELECT CAST(SCOPE_IDENTITY() AS int);",
            P("@CourseId", SqlDbType.Int, CourseId),
            P("@QuestionText", SqlDbType.NVarChar, QuestionText, -1),
            P("@OptionA", SqlDbType.NVarChar, OptionA, 500),
            P("@OptionB", SqlDbType.NVarChar, OptionB, 500),
            P("@OptionC", SqlDbType.NVarChar, OptionC, 500),
            P("@OptionD", SqlDbType.NVarChar, OptionD, 500),
            P("@Answer", SqlDbType.Char, Answer, 1));
    }

    // Question: update (returns affected row count)
    public int UpdateQuestion(int id, int CourseId, string QuestionText, string OptionA, string OptionB, string OptionC, string OptionD, string Answer)
    {
        return Execute("UPDATE dbo.Question SET [CourseId] = @CourseId, [QuestionText] = @QuestionText, [OptionA] = @OptionA, [OptionB] = @OptionB, [OptionC] = @OptionC, [OptionD] = @OptionD, [Answer] = @Answer WHERE [QuestionsID] = @Id",
            P("@CourseId", SqlDbType.Int, CourseId),
            P("@QuestionText", SqlDbType.NVarChar, QuestionText, -1),
            P("@OptionA", SqlDbType.NVarChar, OptionA, 500),
            P("@OptionB", SqlDbType.NVarChar, OptionB, 500),
            P("@OptionC", SqlDbType.NVarChar, OptionC, 500),
            P("@OptionD", SqlDbType.NVarChar, OptionD, 500),
            P("@Answer", SqlDbType.Char, Answer, 1),
            P("@Id", SqlDbType.Int, id));
    }

    // Question: delete (returns affected row count)
    public int DeleteQuestion(int id)
    {
        DeleteUserAnswerByQuestionID(id);
        return Execute("DELETE FROM dbo.Question WHERE [QuestionsID] = @Id",
            P("@Id", SqlDbType.Int, id));
    }

    // HaveBadge: add with the current web-server time (returns new identity ID)
    public int AddHaveBadge(int UserId, int BadgeId)
    {
        return Insert("INSERT INTO dbo.HaveBadge ([UserId], [BadgeId], [Date]) VALUES (@UserId, @BadgeId, @Date); SELECT CAST(SCOPE_IDENTITY() AS int);",
            P("@UserId", SqlDbType.Int, UserId),
            P("@BadgeId", SqlDbType.Int, BadgeId),
            P("@Date", SqlDbType.DateTime2, DateTime.Now));
    }


    // HaveBadge: update (returns affected row count)
    public int UpdateHaveBadge(int id, int UserId, int BadgeId, DateTime Date)
    {
        return Execute("UPDATE dbo.HaveBadge SET [UserId] = @UserId, [BadgeId] = @BadgeId, [Date] = @Date WHERE [HaveBadgeId] = @Id",
            P("@UserId", SqlDbType.Int, UserId),
            P("@BadgeId", SqlDbType.Int, BadgeId),
            P("@Date", SqlDbType.DateTime2, Date),
            P("@Id", SqlDbType.Int, id));
    }

    // HaveBadge: delete (returns affected row count)
    public int DeleteHaveBadge(int id)
    {
        return Execute("DELETE FROM dbo.HaveBadge WHERE [HaveBadgeId] = @Id",
            P("@Id", SqlDbType.Int, id));
    }

    public int DeleteHaveBadgeByUserID(int userId)
    {
        return Execute("DELETE FROM dbo.HaveBadge WHERE [UserId] = @userId",
            P("@userId", SqlDbType.Int, userId));
    }

    // UserAnswer: add (returns new identity ID)
    public int AddUserAnswer(int QuestionId, int UserId, string EnteredAnswer)
    {
        return Insert("INSERT INTO dbo.UserAnswer ([QuestionId], [UserId], [EnteredAnswer]) VALUES (@QuestionId, @UserId, @EnteredAnswer); SELECT CAST(SCOPE_IDENTITY() AS int);",
            P("@QuestionId", SqlDbType.Int, QuestionId),
            P("@UserId", SqlDbType.Int, UserId),
            P("@EnteredAnswer", SqlDbType.Char, EnteredAnswer, 1));
    }

    // UserAnswer: update (returns affected row count)
    public int UpdateUserAnswer(int id, int QuestionId, int UserId, string EnteredAnswer)
    {
        return Execute("UPDATE dbo.UserAnswer SET [QuestionId] = @QuestionId, [UserId] = @UserId, [EnteredAnswer] = @EnteredAnswer WHERE [UserAnswerId] = @Id",
            P("@QuestionId", SqlDbType.Int, QuestionId),
            P("@UserId", SqlDbType.Int, UserId),
            P("@EnteredAnswer", SqlDbType.Char, EnteredAnswer, 1),
            P("@Id", SqlDbType.Int, id));
    }

    // UserAnswer: delete (returns affected row count)
    public int DeleteUserAnswer(int id)
    {
        return Execute("DELETE FROM dbo.UserAnswer WHERE [UserAnswerId] = @Id",
            P("@Id", SqlDbType.Int, id));
    }

    public int DeleteUserAnswerByUserID(int userId)
    {
        return Execute("DELETE FROM dbo.UserAnswer WHERE [UserId] = @userId",
            P("@userId", SqlDbType.Int, userId));
    }

    public int DeleteUserAnswerByQuestionID(int questionId)
    {
        return Execute("DELETE FROM dbo.UserAnswer WHERE [QuestionId] = @questionId",
            P("@questionId", SqlDbType.Int, questionId));
    }

    //sign in by using email
    public DataTable GetDataTable(string email)
    {
        using (SqlCommand cmd = Command("SELECT UserId, Name, Email, Role, [Password] " + "FROM dbo.[User] WHERE Email=@Email", P("@Email", SqlDbType.NVarChar, email, 100)))
        {
            using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                return dt;
            }
        }
    }

    public int UpdateUserEmail(int userId, string newEmail)
    {
        return Execute("UPDATE dbo.[User] SET [Email] = @NewEmail WHERE [UserId] = @UserId",
            P("@NewEmail", SqlDbType.NVarChar, newEmail, 100),
            P("@UserId", SqlDbType.Int, userId));
    }

    public int UpdateUserPassword(int userId, string passwordHash)
    {
        return Execute("UPDATE dbo.[User] SET [Password] = @NewPassword WHERE [UserId] = @UserId",
            P("@NewPassword", SqlDbType.NVarChar, passwordHash, 255),
            P("@UserId", SqlDbType.Int, userId));
    }

    public DataTable GetUserByID(int userId)
    {
        using(SqlCommand cmd = Command("SELECT UserId, Name, Email, [Password], [Role] FROM dbo.[User] WHERE UserId=@UserId", P("@UserId", SqlDbType.Int, userId)))
        {
            using(SqlDataAdapter adapter = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                return dt;
            }
        }
    }

    public DataTable GetLessonProgress(int userId)
    {
        string sql = @"
        SELECT
            (SELECT COUNT(*)
             FROM dbo.Lesson) AS TotalLessons,

            (SELECT COUNT(*)
             FROM dbo.Lesson L
             WHERE EXISTS (
                 SELECT 1
                 FROM dbo.Course C
                 WHERE C.LessonId = L.LessonId
             )
             AND NOT EXISTS (
                 SELECT 1
                 FROM dbo.Course C
                 WHERE C.LessonId = L.LessonId
                 AND (
                     NOT EXISTS (
                         SELECT 1
                         FROM dbo.Question Q
                         WHERE Q.CourseId = C.CourseId
                     )
                     OR EXISTS (
                         SELECT 1
                         FROM dbo.Question Q
                         WHERE Q.CourseId = C.CourseId
                         AND NOT EXISTS (
                             SELECT 1
                             FROM dbo.UserAnswer UA
                             WHERE UA.QuestionId = Q.QuestionsID
                             AND UA.UserId = @UserId
                         )
                     )
                 )
             )) AS CompletedLessons";

        using (SqlCommand cmd = Command(sql, P("@UserId", SqlDbType.Int, userId)))
        {
            using(SqlDataAdapter adapter = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                return dt;
            }
        }
    }

    public DataTable GetUserBadges(int userId)
    {
        string sql = @"
        SELECT
            B.BadgeId,
            B.Title,
            B.Description,
            MAX(HB.[Date]) AS DateEarned
        FROM dbo.HaveBadge HB
        INNER JOIN dbo.Badge B
            ON HB.BadgeId = B.BadgeId
        WHERE HB.UserId = @UserId
        GROUP BY
            B.BadgeId,
            B.Title,
            B.Description
        ORDER BY B.BadgeId";

        using (SqlCommand cmd = Command(sql, P("@UserId", SqlDbType.Int, userId)))
        {
            using(SqlDataAdapter adapter = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                return dt;
            }
        }
    }

}
