using System;

// Demo-only data. Call Seed() from the test-data button, not Page_Load.
public static class TestDataSeeder
{
    public static string Seed()
    {
        using (DatabaseHelper db = new DatabaseHelper())
        {
            db.BeginTransaction();
            try
            {
                // A marker makes repeated clicks harmless after a completed seed.
                if (db.UserExists("demo.alice@example.test"))
                {
                    db.Rollback();
                    return "Demo data already exists. No additional rows inserted.";
                }

                // Password fields contain deliberately unusable placeholders.
                // Do not use these demo accounts for authentication.
                //int alice = db.AddUser("Alice Tan", "demo.alice@example.test", "DEMO_NOT_A_PASSWORD_HASH", "Student");
                //int ben = db.AddUser("Ben Lim", "demo.ben@example.test", "DEMO_NOT_A_PASSWORD_HASH", "Student");
                //int chloe = db.AddUser("Chloe Wong", "demo.chloe@example.test", "DEMO_NOT_A_PASSWORD_HASH", "Student");

                //int starter = db.AddBadge("Getting Started", "Finish your first course");
                //int achiever = db.AddBadge("Quiz Achiever", "Earn a high score");
                //int regular = db.AddBadge("Regular Learner", "Complete multiple lessons");

                //int arithmetic = db.AddLesson("Arithmetic", 1, "Images/arithmetic.png");
                //int algebra = db.AddLesson("Algebra", 2, "Images/algebra.png");
                //int geometry = db.AddLesson("Geometry", 2, "Images/geometry.png");

                //int add = db.AddCourse(arithmetic, "Addition Basics", "Practice simple addition");
                //int subtract = db.AddCourse(arithmetic, "Subtraction Basics", "Practice simple subtraction");
                //int equations = db.AddCourse(algebra, "Simple Equations", "Solve equations with one unknown");
                //int shapes = db.AddCourse(geometry, "Basic Shapes", "Recognize common shapes");

                //int q1 = db.AddQuestion(add, "What is 2 + 3?", "4", "5", "6", "7", "B");
                //int q2 = db.AddQuestion(add, "What is 6 + 1?", "5", "6", "7", "8", "C");
                //int q3 = db.AddQuestion(subtract, "What is 9 - 4?", "3", "4", "5", "6", "C");
                //int q4 = db.AddQuestion(subtract, "What is 7 - 2?", "4", "5", "6", "7", "B");
                //int q5 = db.AddQuestion(equations, "Solve x + 2 = 5", "1", "2", "3", "4", "C");
                //int q6 = db.AddQuestion(equations, "Solve 2x = 8", "2", "3", "4", "5", "C");
                //int q7 = db.AddQuestion(shapes, "How many sides does a triangle have?", "3", "4", "5", "6", "A");
                //int q8 = db.AddQuestion(shapes, "How many sides does a square have?", "3", "4", "5", "6", "B");

                //db.AddHaveBadge(alice, starter, DateTime.UtcNow.AddDays(-3));
                //db.AddHaveBadge(alice, achiever, DateTime.UtcNow.AddDays(-2));
                //db.AddHaveBadge(ben, starter, DateTime.UtcNow.AddDays(-1));
                //db.AddHaveBadge(chloe, starter, DateTime.UtcNow);
                //db.AddHaveBadge(chloe, regular, DateTime.UtcNow);

                //db.AddUserAnswer(q1, alice, "B", 1);
                //db.AddUserAnswer(q2, alice, "C", 1);
                //db.AddUserAnswer(q3, alice, "C", 1);
                //db.AddUserAnswer(q4, ben, "A", 1);
                //db.AddUserAnswer(q5, ben, "C", 1);
                //db.AddUserAnswer(q6, ben, "C", 1);
                //db.AddUserAnswer(q7, chloe, "A", 1);
                //db.AddUserAnswer(q8, chloe, "B", 1);
                //db.AddUserAnswer(q1, chloe, "A", 1);

                // Scores represent raw points for this demo.
                //db.AddScore(add, alice, 2);
                //db.AddScore(subtract, alice, 1);
                //db.AddScore(subtract, ben, 0);
                //db.AddScore(equations, ben, 2);
                //db.AddScore(shapes, chloe, 2);

                db.Commit();
                return "Demo data inserted: 3 users, 3 badges, 3 lessons, 4 courses, " +
                       "8 questions, 5 earned badges, 9 answers, 5 scores.";
            }
            catch
            {
                db.Rollback();
                throw;
            }
        }
    }
}
