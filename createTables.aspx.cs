
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

public partial class createTables : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;

        try
        {
            var setting = ConfigurationManager.ConnectionStrings["ConnectionString"];

            if (setting == null)
                throw new Exception("Missing ConnectionString in Web.config.");

            CreateDatabase();
            CreateTables(setting.ConnectionString);

            statusLabel.Text = "Database ready. All 7 tables are available.";
        }
        catch (Exception ex)
        {
            statusLabel.Text = "Database setup failed: " +
                Server.HtmlEncode(ex.Message);
        }
    }

    // =========================================
    // CREATE DATABASE IF IT DOES NOT EXIST
    // =========================================

    private void CreateDatabase()
    {
        string folder = Server.MapPath("~/App_Data");
        Directory.CreateDirectory(folder);

        string mdf = Path.Combine(folder, "Database.mdf");
        string ldf = Path.Combine(folder, "Database_log.ldf");

        string masterCs =
            @"Data Source=(LocalDB)\MSSQLLocalDB;
              Initial Catalog=master;
              Integrated Security=True";

        using (SqlConnection conn = new SqlConnection(masterCs))
        {
            conn.Open();

            // Check whether the database already exists
            using (SqlCommand check = new SqlCommand(
                "SELECT DB_ID(N'TeamQuizDB')", conn))
            {
                if (check.ExecuteScalar() != DBNull.Value)
                    return;
            }

            string safeMdf = mdf.Replace("'", "''");
            string safeLdf = ldf.Replace("'", "''");

            string sql;

            if (File.Exists(mdf))
            {
                // Attach existing database
                sql = "CREATE DATABASE [TeamQuizDB] " +
                      "ON (FILENAME = N'" + safeMdf + "') " +
                      "FOR ATTACH_REBUILD_LOG;";
            }
            else
            {
                if (File.Exists(ldf))
                {
                    throw new Exception(
                        "Database_log.ldf exists without Database.mdf. " +
                        "Resolve the old file before setup.");
                }

                // Create new database
                sql = "CREATE DATABASE [TeamQuizDB] " +
                      "ON PRIMARY " +
                      "(NAME=N'TeamQuizDB_Data', FILENAME=N'" +
                      safeMdf + "') " +
                      "LOG ON " +
                      "(NAME=N'TeamQuizDB_Log', FILENAME=N'" +
                      safeLdf + "');";
            }

            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.CommandTimeout = 120;
                cmd.ExecuteNonQuery();
            }
        }
    }

    // =========================================
    // CREATE ALL 7 TABLES
    // =========================================

    private void CreateTables(string cs)
    {
        string[] statements = new string[]
        {
            // 1. USER
            @"IF OBJECT_ID(N'dbo.[User]', N'U') IS NULL
              CREATE TABLE dbo.[User]
              (
                  UserId INT IDENTITY(1,1) PRIMARY KEY,
                  Name NVARCHAR(100) NOT NULL,
                  Email NVARCHAR(100) NOT NULL UNIQUE,
                  [Password] NVARCHAR(255) NOT NULL,
                  [Role] NVARCHAR(30) NOT NULL
              );",

            // 2. BADGE
            @"IF OBJECT_ID(N'dbo.Badge', N'U') IS NULL
              CREATE TABLE dbo.Badge
              (
                  BadgeId INT IDENTITY(1,1) PRIMARY KEY,
                  Title NVARCHAR(100) NOT NULL,
                  Description NVARCHAR(500) NULL
              );",

            // 3. LESSON
            @"IF OBJECT_ID(N'dbo.Lesson', N'U') IS NULL
              CREATE TABLE dbo.Lesson
              (
                  LessonId INT IDENTITY(1,1) PRIMARY KEY,
                  Name NVARCHAR(100) NOT NULL
              );",

            // 4. COURSE
            @"IF OBJECT_ID(N'dbo.Course', N'U') IS NULL
              CREATE TABLE dbo.Course
              (
                  CourseId INT IDENTITY(1,1) PRIMARY KEY,
                  LessonId INT NOT NULL,
                  Title NVARCHAR(100) NOT NULL,

                  CONSTRAINT FK_Course_Lesson
                      FOREIGN KEY (LessonId)
                      REFERENCES dbo.Lesson(LessonId)
              );",

            // 5. QUESTION
            @"IF OBJECT_ID(N'dbo.Question', N'U') IS NULL
              CREATE TABLE dbo.Question
              (
                  QuestionsID INT IDENTITY(1,1) PRIMARY KEY,
                  CourseId INT NOT NULL,
                  QuestionText NVARCHAR(MAX) NOT NULL,
                  OptionA NVARCHAR(500) NOT NULL,
                  OptionB NVARCHAR(500) NOT NULL,
                  OptionC NVARCHAR(500) NOT NULL,
                  OptionD NVARCHAR(500) NOT NULL,
                  Answer CHAR(1) NOT NULL,

                  CONSTRAINT FK_Question_Course
                      FOREIGN KEY (CourseId)
                      REFERENCES dbo.Course(CourseId),

                  CONSTRAINT CK_Question_Answer
                      CHECK (Answer IN ('A', 'B', 'C', 'D'))
              );",

            // 6. HAVE BADGE
            @"IF OBJECT_ID(N'dbo.HaveBadge', N'U') IS NULL
              CREATE TABLE dbo.HaveBadge
              (
                  HaveBadgeId INT IDENTITY(1,1) PRIMARY KEY,
                  UserId INT NOT NULL,
                  BadgeId INT NOT NULL,
                  [Date] DATETIME2 NOT NULL
                      DEFAULT SYSUTCDATETIME(),

                  CONSTRAINT FK_HaveBadge_User
                      FOREIGN KEY (UserId)
                      REFERENCES dbo.[User](UserId),

                  CONSTRAINT FK_HaveBadge_Badge
                      FOREIGN KEY (BadgeId)
                      REFERENCES dbo.Badge(BadgeId)
              );",

            // 7. USER ANSWER
            @"IF OBJECT_ID(N'dbo.UserAnswer', N'U') IS NULL
              CREATE TABLE dbo.UserAnswer
              (
                  UserAnswerId INT IDENTITY(1,1) PRIMARY KEY,
                  QuestionId INT NOT NULL,
                  UserId INT NOT NULL,
                  EnteredAnswer CHAR(1) NOT NULL,

                  CONSTRAINT FK_UserAnswer_Question
                      FOREIGN KEY (QuestionId)
                      REFERENCES dbo.Question(QuestionsID),

                  CONSTRAINT FK_UserAnswer_User
                      FOREIGN KEY (UserId)
                      REFERENCES dbo.[User](UserId),

                  CONSTRAINT CK_UserAnswer_Answer
                      CHECK (EnteredAnswer IN ('A', 'B', 'C', 'D')),

                  CONSTRAINT UQ_UserAnswer_UserQuestion
                      UNIQUE (UserId, QuestionId)
              );"
        };

        using (SqlConnection conn = new SqlConnection(cs))
        {
            conn.Open();

            foreach (string statement in statements)
            {
                using (SqlCommand cmd = new SqlCommand(statement, conn))
                {
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}
