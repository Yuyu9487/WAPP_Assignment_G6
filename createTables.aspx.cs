
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;

public partial class createTables : System.Web.UI.Page
{
    private string connectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            var setting = ConfigurationManager
                .ConnectionStrings["MyDatabase"];

            if (setting == null)
            {
                throw new Exception(
                    "Connection string 'MyDatabase' is missing from Web.config!");
            }

            connectionString = setting.ConnectionString;

            CreateDatabase();
            CreateTables();

            statusLabel.Text =
                "Database setup completed successfully! All 8 tables are ready.";
        }
        catch (Exception ex)
        {
            statusLabel.Text =
                "Database setup failed: " + Server.HtmlEncode(ex.Message);
        }
    }

    private void CreateDatabase()
    {
        string folder = Server.MapPath("~/App_Data");
        Directory.CreateDirectory(folder);

        string mdfPath = Path.Combine(folder, "Database.mdf");
        string logPath = Path.Combine(folder, "Database_log.ldf");

        string masterConnection =
            @"Data Source=(LocalDB)\MSSQLLocalDB;
              Initial Catalog=master;
              Integrated Security=True";

        using (SqlConnection conn = new SqlConnection(masterConnection))
        {
            conn.Open();

            // Check whether database already exists
            using (SqlCommand check = new SqlCommand(
                "SELECT DB_ID('TeamQuizDB')", conn))
            {
                if (check.ExecuteScalar() != DBNull.Value)
                {
                    return;
                }
            }

            string safeMdf = mdfPath.Replace("'", "''");
            string safeLog = logPath.Replace("'", "''");

            string sql;

            if (File.Exists(mdfPath))
            {
                // Attach existing MDF file
                sql = @"
                    CREATE DATABASE [TeamQuizDB]
                    ON (FILENAME = N'" + safeMdf + @"')
                    FOR ATTACH_REBUILD_LOG;";
            }
            else
            {
                // Create new database files
                sql = @"
                    CREATE DATABASE [TeamQuizDB]
                    ON PRIMARY
                    (
                        NAME = N'TeamQuizDB_Data',
                        FILENAME = N'" + safeMdf + @"'
                    )
                    LOG ON
                    (
                        NAME = N'TeamQuizDB_Log',
                        FILENAME = N'" + safeLog + @"'
                    );";
            }

            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.ExecuteNonQuery();
            }
        }
    }

    private void CreateTables()
    {
        string[] queries =
        {
            // 1. USER TABLE
            @"
            IF OBJECT_ID('dbo.[User]', 'U') IS NULL
            BEGIN
                CREATE TABLE dbo.[User]
                (
                    UserId INT IDENTITY(1,1) PRIMARY KEY,
                    Name NVARCHAR(100) NOT NULL,
                    Email NVARCHAR(100) NOT NULL UNIQUE,
                    Password NVARCHAR(255) NOT NULL,
                    Role NVARCHAR(30) NOT NULL
                );
            END",

            // 2. BADGE TABLE
            @"
            IF OBJECT_ID('dbo.Badge', 'U') IS NULL
            BEGIN
                CREATE TABLE dbo.Badge
                (
                    BadgeId INT IDENTITY(1,1) PRIMARY KEY,
                    Title NVARCHAR(100) NOT NULL,
                    Description NVARCHAR(500)
                );
            END",

            // 3. LESSON TABLE
            @"
            IF OBJECT_ID('dbo.Lesson', 'U') IS NULL
            BEGIN
                CREATE TABLE dbo.Lesson
                (
                    LessonId INT IDENTITY(1,1) PRIMARY KEY,
                    Name NVARCHAR(100) NOT NULL,
                    Difficulty INT NOT NULL,
                    ImagePath NVARCHAR(255),

                    CONSTRAINT CK_Lesson_Difficulty
                        CHECK (Difficulty > 0)
                );
            END",

            // 4. COURSE TABLE
            @"
            IF OBJECT_ID('dbo.Course', 'U') IS NULL
            BEGIN
                CREATE TABLE dbo.Course
                (
                    CourseId INT IDENTITY(1,1) PRIMARY KEY,
                    LessonId INT NOT NULL,
                    Title NVARCHAR(100) NOT NULL,
                    Description NVARCHAR(500),

                    FOREIGN KEY (LessonId)
                        REFERENCES dbo.Lesson(LessonId)
                );
            END",

            // 5. QUESTION TABLE
            @"
            IF OBJECT_ID('dbo.Question', 'U') IS NULL
            BEGIN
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

                    FOREIGN KEY (CourseId)
                        REFERENCES dbo.Course(CourseId),

                    CONSTRAINT CK_Question_Answer
                        CHECK (Answer IN ('A', 'B', 'C', 'D'))
                );
            END",

            // 6. HAVE BADGE TABLE
            @"
            IF OBJECT_ID('dbo.HaveBadge', 'U') IS NULL
            BEGIN
                CREATE TABLE dbo.HaveBadge
                (
                    HaveBadgeId INT IDENTITY(1,1) PRIMARY KEY,
                    UserId INT NOT NULL,
                    BadgeId INT NOT NULL,
                    Date DATETIME2 NOT NULL
                        DEFAULT SYSUTCDATETIME(),

                    FOREIGN KEY (UserId)
                        REFERENCES dbo.[User](UserId),

                    FOREIGN KEY (BadgeId)
                        REFERENCES dbo.Badge(BadgeId)
                );
            END",

            // 7. USER ANSWER TABLE
            @"
            IF OBJECT_ID('dbo.UserAnswer', 'U') IS NULL
            BEGIN
                CREATE TABLE dbo.UserAnswer
                (
                    UserAnswerId INT IDENTITY(1,1) PRIMARY KEY,
                    QuestionId INT NOT NULL,
                    UserId INT NOT NULL,
                    EnteredAnswer CHAR(1) NOT NULL,
                    Attempt INT NOT NULL DEFAULT 1,

                    FOREIGN KEY (QuestionId)
                        REFERENCES dbo.Question(QuestionsID),

                    FOREIGN KEY (UserId)
                        REFERENCES dbo.[User](UserId),

                    CONSTRAINT CK_UserAnswer_Answer
                        CHECK (EnteredAnswer IN ('A', 'B', 'C', 'D')),

                    CONSTRAINT CK_UserAnswer_Attempt
                        CHECK (Attempt > 0)
                );
            END",

            // 8. SCORE TABLE
            @"
            IF OBJECT_ID('dbo.Score', 'U') IS NULL
            BEGIN
                CREATE TABLE dbo.Score
                (
                    ScoreId INT IDENTITY(1,1) PRIMARY KEY,
                    CourseId INT NOT NULL,
                    UserId INT NOT NULL,
                    ScoreAmount INT NOT NULL DEFAULT 0,

                    FOREIGN KEY (CourseId)
                        REFERENCES dbo.Course(CourseId)
                    ,
                    FOREIGN KEY (UserId)
                        REFERENCES dbo.[User](UserId)
                );
            END"
        };

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            conn.Open();

            foreach (string sql in queries)
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}
