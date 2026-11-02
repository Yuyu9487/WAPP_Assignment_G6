

using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

// All lesson, course and question content is stored in this C# file.
// No CurriculumData.sql or extra ASP.NET page is required.
public partial class createTestData : System.Web.UI.Page
{
    protected void btnSeed_Click(object sender, EventArgs e)
    {
        try
        {
            var config = ConfigurationManager.ConnectionStrings["ConnectionString"];
            if (config == null) throw new Exception("ConnectionString is missing from Web.config.");

            using (SqlConnection connection = new SqlConnection(config.ConnectionString))
            {
                connection.Open();
                using (SqlTransaction transaction = connection.BeginTransaction())
                {
                    try
                    {
                        // This resets curriculum and associated progress only.
                        // User, Badge and HaveBadge data are left untouched.
                        Execute(connection, transaction, "DELETE FROM dbo.UserAnswer;");
                        Execute(connection, transaction, "DELETE FROM dbo.Question;");
                        Execute(connection, transaction, "DELETE FROM dbo.Course;");
                        Execute(connection, transaction, "DELETE FROM dbo.Lesson;");

                        // Allow exact LessonId = 1..4 and CourseId = 1..12.
                        Execute(connection, transaction, "SET IDENTITY_INSERT dbo.Lesson ON;");
                        try
                        {
                            using (SqlCommand command = new SqlCommand(
                                "INSERT INTO dbo.Lesson (LessonId, Name) VALUES (@Id, @Name);", connection, transaction))
                            {
                                command.Parameters.Add("@Id", SqlDbType.Int);
                                command.Parameters.Add("@Name", SqlDbType.NVarChar, 100);
                                string[] names = new string[] {
                                    "Simple Interest", "Compound Interest",
                                    "Growing Savings with Monthly Deposits", "Future Value"
                                };
                                for (int i = 0; i < names.Length; i++)
                                {
                                    command.Parameters["@Id"].Value = i + 1;
                                    command.Parameters["@Name"].Value = names[i];
                                    command.ExecuteNonQuery();
                                }
                            }
                        }
                        finally
                        {
                            Execute(connection, transaction, "SET IDENTITY_INSERT dbo.Lesson OFF;");
                        }

                        Execute(connection, transaction, "SET IDENTITY_INSERT dbo.Course ON;");
                        try
                        {
                            using (SqlCommand command = new SqlCommand(
                                "INSERT INTO dbo.Course (CourseId, LessonId, Title) VALUES (@Id, @LessonId, @Title);", connection, transaction))
                            {
                                command.Parameters.Add("@Id", SqlDbType.Int);
                                command.Parameters.Add("@LessonId", SqlDbType.Int);
                                command.Parameters.Add("@Title", SqlDbType.NVarChar, 100);
                                CourseData[] courses = GetCourses();
                                foreach (CourseData course in courses)
                                {
                                    command.Parameters["@Id"].Value = course.Id;
                                    command.Parameters["@LessonId"].Value = course.LessonId;
                                    command.Parameters["@Title"].Value = course.Title;
                                    command.ExecuteNonQuery();
                                }
                            }
                        }
                        finally
                        {
                            Execute(connection, transaction, "SET IDENTITY_INSERT dbo.Course OFF;");
                        }

                        using (SqlCommand command = new SqlCommand(@"
                            INSERT INTO dbo.Question
                                (CourseId, QuestionText, OptionA, OptionB, OptionC, OptionD, Answer)
                            VALUES (@CourseId, @QuestionText, @A, @B, @C, @D, @Answer);", connection, transaction))
                        {
                            command.Parameters.Add("@CourseId", SqlDbType.Int);
                            command.Parameters.Add("@QuestionText", SqlDbType.NVarChar, -1);
                            command.Parameters.Add("@A", SqlDbType.NVarChar, 500);
                            command.Parameters.Add("@B", SqlDbType.NVarChar, 500);
                            command.Parameters.Add("@C", SqlDbType.NVarChar, 500);
                            command.Parameters.Add("@D", SqlDbType.NVarChar, 500);
                            command.Parameters.Add("@Answer", SqlDbType.Char, 1);

                            QuestionData[] questions = GetQuestions();
                            if (questions.Length != 120)
                                throw new Exception("Expected exactly 120 questions.");
                            foreach (QuestionData question in questions)
                            {
                                command.Parameters["@CourseId"].Value = question.CourseId;
                                command.Parameters["@QuestionText"].Value = question.Text;
                                command.Parameters["@A"].Value = question.A;
                                command.Parameters["@B"].Value = question.B;
                                command.Parameters["@C"].Value = question.C;
                                command.Parameters["@D"].Value = question.D;
                                command.Parameters["@Answer"].Value = question.Answer;
                                command.ExecuteNonQuery();
                            }
                        }
                        SeedBadges(connection, transaction);

                        transaction.Commit();
                    }
                    catch
                    {
                        transaction.Rollback();
                        throw;
                    }
                }
            }
            AddDemoUsers(); // create missing users
            GrantRegistrationBadges(); // give badge 1 only, without duplicates

            statusLabel.Text = "Success! Set up 4 lessons, 12 courses, 120 questions, 6 badges and 3 demo users with First Step badges.";
        }
        catch (Exception ex)
        {
            statusLabel.Text = "Import failed: " + Server.HtmlEncode(ex.Message);
        }
    }

    private static void Execute(SqlConnection connection, SqlTransaction transaction, string sql)
    {
        using (SqlCommand cmd = new SqlCommand(sql, connection, transaction))
            cmd.ExecuteNonQuery();
    }

    // Create/update the six predefined badges; preserve existing HaveBadge links.
    // BadgeId is explicit because 1 = the registration badge.
    private static void SeedBadges(SqlConnection connection, SqlTransaction transaction)
    {
        string[] titles = {
            "First Step", "So Simple!", "Compounding Champion",
            "Monthly Savings Master", "Future Planner", "Conqueror of Courses"
        };
        string[] descriptions = {
            "Register an account.",
            "Complete all Simple Interest courses.",
            "Complete all Compound Interest courses.",
            "Complete all Growing Savings with Monthly Deposits courses.",
            "Complete all Future Value courses.",
            "Complete all 12 courses across the four lessons."
        };

        Execute(connection, transaction, "SET IDENTITY_INSERT dbo.Badge ON;");
        try
        {
            using (SqlCommand cmd = new SqlCommand(@"
                IF EXISTS (SELECT 1 FROM dbo.Badge WHERE BadgeId = @Id)
                    UPDATE dbo.Badge SET Title = @Title, Description = @Description WHERE BadgeId = @Id;
                ELSE
                    INSERT INTO dbo.Badge (BadgeId, Title, Description)
                    VALUES (@Id, @Title, @Description);", connection, transaction))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int);
                cmd.Parameters.Add("@Title", SqlDbType.NVarChar, 100);
                cmd.Parameters.Add("@Description", SqlDbType.NVarChar, 500);

                for (int i = 0; i < titles.Length; i++)
                {
                    cmd.Parameters["@Id"].Value = i + 1;
                    cmd.Parameters["@Title"].Value = titles[i];
                    cmd.Parameters["@Description"].Value = descriptions[i];
                    cmd.ExecuteNonQuery();
                }
            }
        }
        finally
        {
            Execute(connection, transaction, "SET IDENTITY_INSERT dbo.Badge OFF;");
        }
    }

    // Grant First Step to the three demo accounts
    private static void GrantRegistrationBadges()
    {
        var setting = ConfigurationManager.ConnectionStrings["ConnectionString"];
        using (SqlConnection conn = new SqlConnection(setting.ConnectionString))
        {
            conn.Open();
            using (SqlCommand cmd = new SqlCommand(@"
                INSERT INTO dbo.HaveBadge (UserId, BadgeId, [Date])
                SELECT u.UserId, 1, @Now
                FROM dbo.[User] u
                WHERE u.Email IN (@Email1, @Email2, @Email3)
                  AND NOT EXISTS (
                      SELECT 1 FROM dbo.HaveBadge hb
                      WHERE hb.UserId = u.UserId AND hb.BadgeId = 1
                  );", conn))
            {
                cmd.Parameters.Add("@Now", SqlDbType.DateTime2).Value = DateTime.Now;
                cmd.Parameters.Add("@Email1", SqlDbType.NVarChar, 100).Value = "kaw@gmail.com";
                cmd.Parameters.Add("@Email2", SqlDbType.NVarChar, 100).Value = "guan@gmail.com";
                cmd.Parameters.Add("@Email3", SqlDbType.NVarChar, 100).Value = "yuyu@gmail.com";
                cmd.ExecuteNonQuery();
            }
        }
    }

    private class CourseData
    {
        public int Id, LessonId;
        public string Title;
        public CourseData(int id, int lessonId, string title)
        { Id = id; LessonId = lessonId; Title = title; }
    }
    private void AddDemoUsers()
    {
        using (DatabaseHelper db = new DatabaseHelper())
        {
            if (!db.UserExists("kaw@gmail.com"))
            {
                db.AddUser("kaw", "kaw@gmail.com",
                    PasswordHasher.Hash("123456789012"), "Student");
            }

            if (!db.UserExists("guan@gmail.com"))
            {
                db.AddUser("guan", "guan@gmail.com",
                    PasswordHasher.Hash("123456789012"), "Student");
            }

            if (!db.UserExists("yuyu@gmail.com"))
            {
                db.AddUser("yuyu", "yuyu@gmail.com",
                    PasswordHasher.Hash("123456789012"), "Student");
            }
        }
    }


    private static CourseData[] GetCourses()
    {
        return new CourseData[] {
            new CourseData(1, 1, @"Understanding Simple Interest"),
            new CourseData(2, 1, @"Calculating Simple Interest"),
            new CourseData(3, 1, @"Applying Simple Interest"),
            new CourseData(4, 2, @"Understanding Compound Interest"),
            new CourseData(5, 2, @"Calculating Compound Interest"),
            new CourseData(6, 2, @"Applying Compound Interest"),
            new CourseData(7, 3, @"Build a Savings Habit"),
            new CourseData(8, 3, @"Calculate Growing Savings"),
            new CourseData(9, 3, @"Plan Real Savings Goals"),
            new CourseData(10, 4, @"Understanding Future Value"),
            new CourseData(11, 4, @"Calculating Future Value"),
            new CourseData(12, 4, @"Planning With Future Value"),
        };
    }

    private class QuestionData
    {
        public int CourseId;
        public string Text, A, B, C, D, Answer;
        public QuestionData(int courseId, string text, string a, string b,
                            string c, string d, string answer)
        { CourseId = courseId; Text = text; A = a; B = b; C = c; D = d; Answer = answer; }
    }

    private static QuestionData[] GetQuestions()
    {
        return new QuestionData[] {
                new QuestionData(1, @"What is interest?", @"The original amount saved", @"Extra money earned or paid for the use of money", @"The account holder's name", @"The duration of a savings account", @"B"),
                new QuestionData(1, @"What does principal mean?", @"The original amount saved or borrowed", @"The interest earned after one year", @"The total interest rate", @"The final amount after interest", @"A"),
                new QuestionData(1, @"What does an interest rate of 5% per year mean in simple interest?", @"The principal increases by RM5 each year", @"Interest is always RM5", @"5% of the original principal is earned or charged each year", @"Interest is paid only every five years", @"C"),
                new QuestionData(1, @"Simple interest is calculated based on which amount?", @"The previous year's total balance", @"The interest earned so far", @"The largest balance reached", @"The original principal", @"D"),
                new QuestionData(1, @"RM1,000 earns 5% simple interest for one year. How much interest is earned?", @"RM5", @"RM50", @"RM100", @"RM500", @"B"),
                new QuestionData(1, @"What is the total balance after one year in Question 5?", @"RM950", @"RM1,000", @"RM1,050", @"RM1,500", @"C"),
                new QuestionData(1, @"How much total interest will RM1,000 earn at 5% simple interest after two years?", @"RM100", @"RM102.50", @"RM50", @"RM200", @"A"),
                new QuestionData(1, @"When someone borrows money, interest is usually...", @"A reward received by the borrower", @"An additional borrowing cost", @"A reduction of the principal", @"Always equal to zero", @"B"),
                new QuestionData(1, @"Which of these does NOT determine simple interest?", @"Principal", @"Interest rate", @"Time", @"Colour of the bank's logo", @"D"),
                new QuestionData(1, @"Which statement best describes simple interest growth when the rate and principal stay fixed?", @"Interest increases by the same amount each year", @"Interest doubles every year", @"Interest earns more interest each year", @"The principal disappears after one year", @"A"),
                new QuestionData(2, @"Which formula correctly calculates simple interest?", @"I = P + r + t", @"I = P x r x t", @"I = P / r x t", @"I = P x r / t", @"B"),
                new QuestionData(2, @"What is 5% expressed as a decimal?", @"5.0", @"0.5", @"0.05", @"0.005", @"C"),
                new QuestionData(2, @"Six months is equivalent to how many years?", @"0.5", @"0.25", @"1.5", @"6", @"A"),
                new QuestionData(2, @"RM2,000 is invested at 4% simple interest for 3 years. How much interest is earned?", @"RM80", @"RM160", @"RM200", @"RM240", @"D"),
                new QuestionData(2, @"What is the final amount in Question 4?", @"RM2,000", @"RM2,240", @"RM2,400", @"RM2,600", @"B"),
                new QuestionData(2, @"Calculate the simple interest on RM1,500 at 6% per year for 2 years.", @"RM90", @"RM150", @"RM180", @"RM360", @"C"),
                new QuestionData(2, @"RM800 earns 5% simple interest per year for 9 months. Find the interest.", @"RM20", @"RM30", @"RM40", @"RM60", @"B"),
                new QuestionData(2, @"Calculate the simple interest on RM2,400 at 2.5% annually for 4 years.", @"RM240", @"RM120", @"RM260", @"RM600", @"A"),
                new QuestionData(2, @"An investment earns RM360 simple interest at 6% annually over 2 years. What was the principal?", @"RM1,080", @"RM2,160", @"RM2,500", @"RM3,000", @"D"),
                new QuestionData(2, @"RM1,000 earns RM120 simple interest over 3 years. What is the annual rate?", @"3%", @"6%", @"4%", @"12%", @"C"),
                new QuestionData(3, @"Sarah deposits RM4,000 at 3% simple interest per year for 2 years. How much interest will she earn?", @"RM120", @"RM180", @"RM240", @"RM400", @"C"),
                new QuestionData(3, @"What is Sarah's total balance after 2 years?", @"RM4,240", @"RM4,120", @"RM4,400", @"RM4,800", @"A"),
                new QuestionData(3, @"John borrows RM5,000 at 8% annual simple interest for 6 months. How much interest must he pay?", @"RM400", @"RM200", @"RM800", @"RM100", @"B"),
                new QuestionData(3, @"Assuming no fees or interim repayments, what is John's total repayment?", @"RM5,400", @"RM5,800", @"RM5,100", @"RM5,200", @"D"),
                new QuestionData(3, @"Option A offers 4% for 3 years, while Option B offers 5% for 2 years. Both use RM2,000 and simple interest. Which earns more total interest?", @"Option A earns RM40 more", @"Option B earns RM40 more", @"Both earn the same", @"Option B earns RM100 more", @"A"),
                new QuestionData(3, @"RM1,200 is invested at 6% simple interest per year for 18 months. Calculate the interest.", @"RM72", @"RM90", @"RM144", @"RM108", @"D"),
                new QuestionData(3, @"An investment of RM3,000 earns RM450 at 5% annual simple interest. How long was it invested?", @"2 years", @"3 years", @"4 years", @"5 years", @"B"),
                new QuestionData(3, @"A savings account offers 3% simple interest for 4 years on RM2,500. What is the final balance?", @"RM2,800", @"RM2,575", @"RM3,000", @"RM2,300", @"A"),
                new QuestionData(3, @"Why is simple interest different from compound interest?", @"Simple interest always has a higher rate", @"Simple interest increases the principal every year", @"Simple interest is calculated on the original principal only", @"Simple interest can only be used for loans", @"C"),
                new QuestionData(3, @"A student saves RM1,800 at 4% simple interest annually for 2.5 years. How much interest is earned?", @"RM144", @"RM180", @"RM200", @"RM360", @"B"),
                new QuestionData(4, @"What is compound interest?", @"Interest calculated only on the original principal", @"Interest calculated on the principal and accumulated interest", @"A one-time bank fee", @"Money deposited every month", @"B"),
                new QuestionData(4, @"In compound interest, what happens to interest earned in earlier periods?", @"It is ignored in future calculations", @"It is subtracted from the principal", @"It may earn additional interest", @"It is always withdrawn", @"C"),
                new QuestionData(4, @"What is the principal?", @"The original amount invested or borrowed", @"The amount of interest earned in year 2", @"The annual percentage rate", @"The last payment", @"A"),
                new QuestionData(4, @"What does a 5% annual interest rate mean when compounded yearly?", @"RM5 is added regardless of balance", @"The account earns 50% each year", @"The deposit is multiplied by 5 every year", @"Each year the balance is multiplied by 1.05", @"D"),
                new QuestionData(4, @"RM1,000 earns 10% compounded annually. What is the balance after year 1?", @"RM1,010", @"RM1,100", @"RM1,200", @"RM1,210", @"B"),
                new QuestionData(4, @"For the same account, how much interest is earned during year 2?", @"RM100", @"RM200", @"RM110", @"RM210", @"C"),
                new QuestionData(4, @"What is the final balance after 2 years at 10% compounded annually on RM1,000?", @"RM1,210", @"RM1,200", @"RM1,110", @"RM1,020", @"A"),
                new QuestionData(4, @"Under a positive fixed annual rate and no withdrawals, what usually happens to the interest earned each year?", @"It becomes zero", @"It stays equal every year", @"It decreases each year", @"It increases as the balance grows", @"D"),
                new QuestionData(4, @"Which situation describes compounding?", @"Interest stays in the account and earns interest later", @"All interest is calculated from the starting balance only", @"The rate is always 0%", @"The principal is removed after year 1", @"A"),
                new QuestionData(4, @"Why can compound interest exceed simple interest for the same principal, positive rate and time beyond one annual period?", @"It charges a different currency", @"It includes interest on earlier interest", @"It ignores the principal", @"It always uses a higher stated rate", @"B"),
                new QuestionData(5, @"Which formula gives future value with annual compounding?", @"A = P + r + t", @"A = P(1 + rt)", @"A = P(1 + r)^t", @"A = P/r/t", @"C"),
                new QuestionData(5, @"What decimal represents an annual rate of 6%?", @"0.6", @"0.06", @"6.0", @"0.006", @"B"),
                new QuestionData(5, @"Find the balance of RM1,000 after 2 years at 5% compounded annually.", @"RM1,100.00", @"RM1,105.00", @"RM1,110.00", @"RM1,102.50", @"D"),
                new QuestionData(5, @"How much compound interest is earned in Question 3?", @"RM102.50", @"RM105.00", @"RM100.00", @"RM1,102.50", @"A"),
                new QuestionData(5, @"RM2,000 grows at 10% compounded annually for 2 years. Find the final balance.", @"RM2,200", @"RM2,400", @"RM2,420", @"RM2,440", @"C"),
                new QuestionData(5, @"What is the compound interest on RM2,000 at 10% for 2 years?", @"RM200", @"RM420", @"RM400", @"RM2,420", @"B"),
                new QuestionData(5, @"RM1,500 is invested at 4% compounded annually for 3 years. Approximate the balance to two decimals.", @"RM1,680.00", @"RM1,687.30", @"RM1,700.00", @"RM1,680.96", @"B"),
                new QuestionData(5, @"How much compound interest was earned in Question 7 (rounded to cents)?", @"RM180.96", @"RM180.00", @"RM187.30", @"RM195.00", @"C"),
                new QuestionData(5, @"What is the value of n for 3 years of monthly compounding?", @"3", @"12", @"36", @"48", @"C"),
                new QuestionData(5, @"RM1,200 at 6% nominal annual interest compounded monthly for 1 year has an approximate final balance of:", @"RM1,272.00", @"RM1,274.01", @"RM1,280.00", @"RM1,260.00", @"B"),
                new QuestionData(6, @"RM3,000 is invested at 5% compounded annually for 3 years. What is the final balance (rounded)?", @"RM3,450.00", @"RM3,472.88", @"RM3,500.00", @"RM3,600.00", @"B"),
                new QuestionData(6, @"How much interest is earned in Question 1 (rounded)?", @"RM450.00", @"RM500.00", @"RM472.88", @"RM472.50", @"C"),
                new QuestionData(6, @"Two accounts offer 5% annually for 2 years on RM2,000. A uses simple interest, B compounds annually. Which earns more?", @"B earns RM5 more", @"A earns RM5 more", @"Both earn RM200 interest", @"A earns RM10 more", @"A"),
                new QuestionData(6, @"RM1,000 at 12% nominal annual interest compounded monthly: what is the rate per month?", @"12%", @"1%", @"0.12%", @"6%", @"B"),
                new QuestionData(6, @"For the same RM1,000, what is its approximate value after 12 months at 1% monthly?", @"RM1,120.00", @"RM1,121.00", @"RM1,126.83", @"RM1,200.00", @"C"),
                new QuestionData(6, @"Which account produces more after one year, with the same principal and 6% nominal annual rate?", @"Compounded annually", @"Both are equal", @"Simple interest always wins", @"Compounded monthly", @"D"),
                new QuestionData(6, @"Why should you compare effective annual rates when choosing savings accounts?", @"They reflect the effect of compounding frequency", @"They measure account opening fees only", @"They are always lower than the nominal rate", @"They do not depend on compounding", @"A"),
                new QuestionData(6, @"RM2,500 grows at 4% compounded annually for 2 years. Approximate its balance.", @"RM2,700.00", @"RM2,704.00", @"RM2,600.00", @"RM2,708.00", @"B"),
                new QuestionData(6, @"You want RM1,210 in 2 years at 10% compounded annually. How much must you deposit today?", @"RM1,100", @"RM1,050", @"RM1,000", @"RM900", @"C"),
                new QuestionData(6, @"Which statement about a loan with compound interest is most accurate?", @"Interest never increases the debt", @"The balance always decreases automatically", @"Compounding makes borrowing free", @"Unpaid interest can increase future interest charges", @"D"),
                new QuestionData(7, @"What is a monthly deposit?", @"A fee charged once a year", @"Money added to savings each month", @"The annual interest rate", @"The final account balance", @"B"),
                new QuestionData(7, @"Which statement best describes compound interest?", @"Interest is always zero", @"Only monthly deposits earn interest", @"Interest can be earned on previous interest", @"Interest is fixed at RM10 each year", @"C"),
                new QuestionData(7, @"A student deposits RM100 each month for 12 months, starting from RM0. How much money did the student deposit?", @"RM1,000", @"RM1,100", @"RM1,200", @"RM1,300", @"C"),
                new QuestionData(7, @"Which value is an example of a principal or starting balance?", @"RM800 already in the account", @"4% per year", @"24 months", @"RM50 earned as interest", @"A"),
                new QuestionData(7, @"When a bank quotes 6% nominal annual interest compounded monthly, which monthly rate is used in this lesson?", @"6%", @"0.5%", @"12%", @"72%", @"B"),
                new QuestionData(7, @"A person deposits RM200 at the END of every month. When does the first deposit occur?", @"At the beginning of month 1", @"At the end of month 1", @"At the beginning of month 2 only after interest", @"At the end of month 12", @"B"),
                new QuestionData(7, @"With a positive interest rate, which payment usually earns more interest by the end of the year?", @"A deposit made in January", @"A deposit made in December", @"Both always earn the same", @"Neither deposit can earn interest", @"A"),
                new QuestionData(7, @"If RM150 is deposited each month for 8 months, what is the total contribution before interest?", @"RM1,050", @"RM1,200", @"RM1,350", @"RM1,500", @"B"),
                new QuestionData(7, @"Why does a savings balance usually rise faster with interest than with deposits alone?", @"The interest rate becomes negative", @"The money automatically doubles monthly", @"Interest adds to the deposits and can itself earn interest", @"Monthly contributions are ignored", @"C"),
                new QuestionData(7, @"Which assumption are we using for most calculations in this lesson?", @"Random deposit dates and fees", @"End-of-month deposits and monthly compounding", @"Daily withdrawals and no interest", @"Simple interest on the original principal only", @"B"),
                new QuestionData(8, @"What is the monthly interest rate if the nominal annual rate is 12%, compounded monthly?", @"12%", @"1%", @"0.12%", @"0.01%", @"B"),
                new QuestionData(8, @"How many monthly deposit periods are there in 3 years?", @"12", @"24", @"36", @"48", @"C"),
                new QuestionData(8, @"RM100 is deposited at the end of each month for 3 months at 0% interest. What is the balance?", @"RM100", @"RM200", @"RM300", @"RM400", @"C"),
                new QuestionData(8, @"At 1% monthly interest, what is the balance after two end-of-month deposits of RM100, starting from RM0?", @"RM200.00", @"RM201.00", @"RM202.00", @"RM210.00", @"B"),
                new QuestionData(8, @"RM200 is deposited at the end of each month for 12 months at 6% nominal interest compounded monthly. Approximately how much is saved?", @"RM2,400.00", @"RM2,455.12", @"RM2,467.11", @"RM2,600.00", @"C"),
                new QuestionData(8, @"For Question 5, approximately how much of the balance is interest?", @"RM67.11", @"RM200.00", @"RM400.00", @"RM2,467.11", @"A"),
                new QuestionData(8, @"If RM1,000 is already saved, RM100 is added at each month end, and the monthly rate is 1%, what is the balance after ONE month?", @"RM1,100", @"RM1,101", @"RM1,110", @"RM1,111", @"C"),
                new QuestionData(8, @"Which expression correctly gives the future value of end-of-month deposits when the monthly rate j is nonzero?", @"D x n", @"D[(1+j)^n - 1]/j", @"D/(1+j)^n", @"D x j / n", @"B"),
                new QuestionData(8, @"Which is the total amount you deposited if you save RM250 monthly for 2 years?", @"RM3,000", @"RM5,000", @"RM6,000", @"RM12,000", @"C"),
                new QuestionData(8, @"Which statement is correct when the interest rate is 0%?", @"The formula requires dividing by zero anyway", @"There is always a loss", @"The future value of monthly deposits is D x n", @"The deposit value becomes zero", @"C"),
                new QuestionData(9, @"You save RM150 per month for 24 months at 0% interest. What will you have?", @"RM1,800", @"RM3,000", @"RM3,600", @"RM4,200", @"C"),
                new QuestionData(9, @"You have RM1,000 initially and save RM100 per month for 12 months at 0% interest. What is the total?", @"RM1,200", @"RM2,000", @"RM2,200", @"RM2,400", @"C"),
                new QuestionData(9, @"You want to save RM2,400 in 12 months without interest or an opening balance. What monthly amount is needed?", @"RM100", @"RM150", @"RM200", @"RM240", @"C"),
                new QuestionData(9, @"Which strategy gives the higher final balance if all else is equal and interest is positive?", @"Depositing RM100 at the start of each month", @"Depositing RM100 at the end of each month", @"Both are always equal", @"Waiting until the last month to deposit everything", @"A"),
                new QuestionData(9, @"If you deposit RM100 per month for 12 months at 12% nominal annual interest compounded monthly, approximately what is the ending balance?", @"RM1,200.00", @"RM1,268.25", @"RM1,300.00", @"RM1,400.00", @"B"),
                new QuestionData(9, @"You deposit RM100 monthly for 12 months at 12% nominal annual interest compounded monthly, plus an initial RM500. Approximately what is the ending balance?", @"RM1,768.25", @"RM1,831.66", @"RM1,900.00", @"RM2,000.00", @"B"),
                new QuestionData(9, @"At 0% interest, how much must you deposit at each month end to save RM3,600 over 18 months?", @"RM150", @"RM180", @"RM200", @"RM360", @"C"),
                new QuestionData(9, @"Which is MOST important when comparing savings products with different compounding rules?", @"Only the colour of the bank logo", @"Only the largest advertised percentage", @"Comparable effective rates, fees, and deposit timing", @"Whether the account name is short", @"C"),
                new QuestionData(9, @"Someone misses one RM100 monthly deposit. Compared with making every payment, the final balance will usually be...", @"Lower, because the contribution and its potential interest are missing", @"Exactly the same", @"Higher because less was deposited", @"Negative in all cases", @"A"),
                new QuestionData(9, @"A student has a savings target. Which approach is most reliable?", @"Assume high returns are guaranteed", @"Calculate a feasible monthly contribution and review progress regularly", @"Ignore unexpected expenses", @"Deposit only when interest rates rise", @"B"),
                new QuestionData(10, @"In finance, what does future value (FV) mean?", @"Money already spent", @"The value of money at a specified future date", @"Only the interest earned", @"The original deposit", @"B"),
                new QuestionData(10, @"Which amount is called present value (PV)?", @"Money available or invested today", @"The balance in ten years", @"Interest received next year", @"A monthly fee", @"A"),
                new QuestionData(10, @"Which factors directly affect the future value of a single invested sum?", @"Account colour, bank logo, and branch", @"Only the original amount", @"Principal, growth rate, and time", @"Only the number of deposits", @"C"),
                new QuestionData(10, @"RM1,000 grows to RM1,100. How much growth occurred?", @"RM10", @"RM100", @"RM1,000", @"RM1,100", @"B"),
                new QuestionData(10, @"What generally happens to FV if the positive return rate rises and all else stays constant?", @"FV decreases", @"FV stays unchanged", @"FV becomes zero", @"FV increases", @"D"),
                new QuestionData(10, @"What generally happens when the investment duration increases at a positive compound rate?", @"FV increases", @"FV decreases", @"The principal becomes negative", @"The annual rate must decrease", @"A"),
                new QuestionData(10, @"Which statement correctly describes compounding?", @"Interest is calculated on the initial principal only", @"The deposit is removed every year", @"Previously earned interest can also earn interest", @"Every account guarantees the same return", @"C"),
                new QuestionData(10, @"If RM2,000 stays unchanged with a 0% return for 5 years, what is its future value?", @"RM0", @"RM2,000", @"RM2,500", @"RM10,000", @"B"),
                new QuestionData(10, @"Which is the best example of a future-value question?", @"How much do I have now?", @"How much did the phone cost yesterday?", @"What is the current tax rate?", @"How much might my savings be worth in five years?", @"D"),
                new QuestionData(10, @"Why does inflation matter when interpreting a future amount?", @"It can reduce what that amount can buy", @"It always raises account interest", @"It removes all investment risk", @"It guarantees a higher FV", @"A"),
                new QuestionData(11, @"Which formula gives FV for one lump sum with annual compound growth?", @"FV = PV + r + n", @"FV = PV(1 + r)^n", @"FV = PV/rn", @"FV = r(PV + n)", @"B"),
                new QuestionData(11, @"RM1,000 earns 5% annually compounded for 2 years. Find FV.", @"RM1,100.00", @"RM1,105.00", @"RM1,102.50", @"RM1,150.00", @"C"),
                new QuestionData(11, @"RM2,000 grows at 4% annually for 3 years. What is FV (nearest cent)?", @"RM2,249.73", @"RM2,240.00", @"RM2,080.00", @"RM2,400.00", @"A"),
                new QuestionData(11, @"For annual compound growth, 7% should be entered as which r value?", @"7", @"0.7", @"0.007", @"0.07", @"D"),
                new QuestionData(11, @"RM1,500 earns 6% compounded annually for 1 year. FV is:", @"RM1,506", @"RM1,590", @"RM1,650", @"RM1,900", @"B"),
                new QuestionData(11, @"What does the exponent n represent in FV = PV(1+r)^n when compounding annually?", @"The amount of interest in RM", @"The present value", @"The number of years", @"The annual percentage", @"C"),
                new QuestionData(11, @"RM1,200 grows at 3% per year for 2 years. Interest earned is:", @"RM73.08", @"RM72.00", @"RM1,273.08", @"RM36.00", @"A"),
                new QuestionData(11, @"RM1,000 earns 6% nominal annual interest compounded monthly for 1 year. Which expression is correct?", @"1000(1.06)^12", @"1000(1+0.06/12)", @"1000(1.12)^6", @"1000(1+0.06/12)^12", @"D"),
                new QuestionData(11, @"At a 5% positive annual compound return, which earns the larger FV on RM1,000?", @"2 years", @"4 years", @"Both have equal FV", @"Neither grows", @"B"),
                new QuestionData(11, @"For a single lump sum with a positive fixed compound rate, how does the balance usually grow over time?", @"By a fixed RM amount every year", @"Only during the first year", @"By a fixed percentage of its current balance each year", @"It never changes", @"C"),
                new QuestionData(12, @"You want RM5,000 in 3 years. At 5% compounded annually, approximately how much must you invest today?", @"RM4,319.19", @"RM4,750.00", @"RM5,250.00", @"RM5,788.13", @"A"),
                new QuestionData(12, @"At 4% compounded annually, what is the FV of RM3,000 after 5 years (nearest cent)?", @"RM3,600.00", @"RM3,649.96", @"RM3,500.00", @"RM3,000.04", @"B"),
                new QuestionData(12, @"Two savings offers compound annually: A at 3% and B at 5%, both for 4 years with the same deposit. Which offers higher FV?", @"A", @"Both are equal", @"B", @"Cannot tell without the bank name", @"C"),
                new QuestionData(12, @"RM2,000 grows to RM2,420 after 2 years. What is the total growth?", @"RM210", @"RM2,420", @"RM4,420", @"RM420", @"D"),
                new QuestionData(12, @"Which expression finds the PV needed for a target FV with annual compounding?", @"PV = FV/(1+r)^n", @"PV = FV(1+r)^n", @"PV = FV + rn", @"PV = FV/r", @"A"),
                new QuestionData(12, @"A target of RM10,000 is due in 2 years. At 0% growth, how much must be saved now?", @"RM5,000", @"RM10,000", @"RM10,200", @"RM20,000", @"B"),
                new QuestionData(12, @"An investment earns 5% per year compounded annually. About how long does it take to double?", @"5 years", @"10 years", @"15 years", @"25 years", @"C"),
                new QuestionData(12, @"RM2,500 is invested at 4% annually compounded for 3 years. FV (nearest cent) is:", @"RM2,800.00", @"RM2,650.00", @"RM2,812.16", @"RM2,500.12", @"C"),
                new QuestionData(12, @"If an account quotes a future balance of RM6,000 after 5 years, what does this number by itself NOT guarantee?", @"The nominal target balance", @"That inflation will not reduce purchasing power", @"That it is a future amount", @"That the calculation uses a later date", @"B"),
                new QuestionData(12, @"Which is the most responsible way to use a calculated future value for planning?", @"Treat every assumed return as guaranteed", @"Ignore fees and inflation", @"Use the projection as an estimate and check its assumptions", @"Assume returns can never be negative", @"C"),
        };
    }
}
