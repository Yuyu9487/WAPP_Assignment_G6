<%@ Page Language="C#" MasterPageFile="~/siteMaster.master" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<%
    // Lesson-specific content remains here; quiz logic lives in App_Code/LessonQuizState.cs.
    string[] courseNames = { "Understanding Simple Interest", "Calculating Simple Interest", "Applying Simple Interest" };
    string[] courseDescriptions = {
        "Learn the key terms and how simple interest grows.",
        "Use the formula with percentages, months, and worked examples.",
        "Apply simple interest to savings, borrowing, and comparisons."
    };
    LessonQuizState quiz = new LessonQuizState(Request, Session, 1, 2);
    int activeCourse = quiz.ActiveCourse;
    int questionIndex = quiz.QuestionIndex;
    int answeredCourse = quiz.AnsweredCourse;
    int answeredIndex = quiz.AnsweredIndex;
    bool wasCorrect = quiz.WasCorrect;
    bool hasSubmitted = quiz.HasSubmitted;
    bool showAnswer = quiz.ShowAnswer;
    bool isContinuing = quiz.IsContinuing;
    bool isLoggedIn = quiz.IsLoggedIn;
    bool badgeAwarded = quiz.BadgeAwarded;
    bool allCoursesBadgeAwarded = quiz.AllCoursesBadgeAwarded;
    bool courseComplete = quiz.CourseComplete;
    string questionLoadError = quiz.QuestionLoadError;
    string currentSelectedLetter = quiz.CurrentSelectedLetter;
    string feedbackCorrectLetter = quiz.FeedbackCorrectLetter;
    string feedbackCorrectOption = quiz.FeedbackCorrectOption;
    int currentQuestionCount = quiz.CurrentQuestionCount;
    int completedQuestionCount = 0;
    if (questionLoadError == null && quiz.Questions[activeCourse] != null)
        for (int i = 0; i < quiz.Questions[activeCourse].Rows.Count; i++)
            if (quiz.CompletedAnswers.ContainsKey(Convert.ToInt32(quiz.Questions[activeCourse].Rows[i]["QuestionsID"])))
                completedQuestionCount++;
    string[] optionColumns = quiz.OptionColumns;
    System.Data.DataRow currentQuestion = quiz.CurrentQuestion;
%>

<style>
        * { box-sizing: border-box; }
        .lesson-page {
            margin: 0;
            padding: 28px;
            background: #f4f7fb;
            color: #243247;
            font-family: Arial, sans-serif;
        }
        .lesson-page main {
            max-width: 1100px;
            margin: 0 auto;
            padding: 42px;
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 8px 28px #17365d12;
        }
        .eyebrow, .panel-label {
            color: #65809b;
            font-size: .78rem;
            font-weight: 700;
            letter-spacing: .1em;
            text-transform: uppercase;
        }
        .hero {
            display: grid;
            grid-template-columns: minmax(0, 1fr) 280px;
            gap: 32px;
            align-items: center;
            padding-bottom: 30px;
            border-bottom: 1px solid #e2eaf2;
        }
        .lesson-page h1 {
            margin: 10px 0 14px;
            color: #1e5b91;
            font-size: clamp(2rem, 4vw, 2.7rem);
            line-height: 1.15;
        }
        .intro {
            max-width: 680px;
            margin: 0;
            color: #53677e;
            font-size: 1.08rem;
            line-height: 1.65;
        }
        .course-panel {
            min-height: 170px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 24px;
            border: 1px solid #cfe2f5;
            border-radius: 12px;
            background: linear-gradient(145deg, #edf6ff, #f7fbff);
        }
        .course-panel strong {
            margin: 10px 0 6px;
            color: #174f80;
            font-size: 1.25rem;
        }
        .course-panel span:last-child {
            color: #53677e;
            line-height: 1.5;
        }
        .lesson-content { padding: 28px 0; }
        .lesson-page h2 {
            margin: 0 0 14px;
            color: #243b56;
            font-size: 1.55rem;
        }
        .lesson-content p {
            max-width: 900px;
            color: #53677e;
            font-size: 1rem;
            line-height: 1.7;
        }
        .lesson-page ul {
            margin: 14px 0 0;
            padding-left: 24px;
            color: #3f536a;
            line-height: 1.8;
        }
        .lesson-note {
            padding: 28px;
            border: 1px solid #dce7f1;
            border-radius: 12px;
            background: #fff;
        }
        .lesson-note > .lesson-page h2 { margin-bottom: 22px; }
        .note-section { margin-top: 24px; }
        .note-section h3 {
            margin: 0 0 10px;
            color: #1e5b91;
            font-size: 1.2rem;
        }
        .note-section p {
            margin: 8px 0;
            color: #3f536a;
            line-height: 1.65;
        }
        .note-callout {
            padding: 12px 16px;
            border-left: 4px solid #4c8fe8;
            border-radius: 4px;
            background: #f3f8fe;
            color: #3f536a;
        }
        .formula {
            margin: 16px 0;
            padding: 18px;
            border-radius: 9px;
            background: #f3f8fe;
            color: #174f80;
            font-size: 1.25rem;
            font-weight: 700;
            text-align: center;
        }
        .chart-wrap, .table-wrap {
            margin: 14px 0;
            overflow-x: auto;
        }
        .interest-chart {
            display: block;
            width: 100%;
            min-width: 520px;
            height: auto;
        }
        .interest-chart text {
            fill: #52677f;
            font: 13px Arial, sans-serif;
        }
        .interest-chart .amount {
            fill: #174f80;
            font-weight: bold;
        }
        .interest-chart .axis {
            stroke: #9aabba;
            stroke-width: 1.5;
        }
        .interest-chart .growth {
            fill: none;
            stroke: #2c66e8;
            stroke-width: 3;
        }
        .interest-chart .point { fill: #2c66e8; }
        .interest-chart .bar { fill: #2c66e8; }
        .interest-chart .bar-label {
            fill: #174f80;
            font-weight: bold;
        }
        .lesson-note table {
            width: 100%;
            border-collapse: collapse;
            color: #3f536a;
            font-size: .95rem;
        }
        .lesson-note th, .lesson-note td {
            padding: 12px 14px;
            border: 1px solid #d8e2ec;
            text-align: left;
        }
        .lesson-note th {
            background: #edf4fa;
            color: #243b56;
        }
        .lesson-note tbody tr:nth-child(even) { background: #f8fbfe; }
        .question-panel {
            padding: 26px 28px;
            border: 1px solid #cfe2f5;
            border-radius: 12px;
            background: #f3f8fe;
            scroll-margin-top: 20px;
        }
        .question-panel .lesson-page h2 { margin: 8px 0 10px; }
        .question-panel > p {
            margin: 0 0 16px;
            color: #53677e;
            line-height: 1.6;
        }
        .question-progress {
            height: 8px;
            margin: 20px 0 8px;
            overflow: hidden;
            border-radius: 99px;
            background: #e2ebf4;
        }
        .question-progress span {
            display: block;
            height: 100%;
            border-radius: inherit;
            background: #3b82d0;
        }
        .progress-copy, .question-number {
            color: #65809b;
            font-size: .85rem;
            font-weight: 700;
        }
        .question-number {
            text-transform: uppercase;
            letter-spacing: .08em;
        }
        .question-options label {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin: 10px 0;
            padding: 14px 16px;
            border: 1px solid #d8e5f1;
            border-radius: 9px;
            background: #fff;
            cursor: pointer;
            line-height: 1.5;
        }
        .question-options label:hover { border-color: #8ebde8; }
        .question-options input {
            margin: 3px 0 0;
            accent-color: #1e5b91;
        }
        .choice-letter {
            color: #65809b;
            font-weight: 700;
        }
        .quiz-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-top: 8px;
        }
        .question-navigation {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            margin-top: 14px;
        }
        .question-navigation button:disabled {
            opacity: .5;
            cursor: not-allowed;
        }
        .answer-button, .continue-button {
            display: inline-block;
            margin-top: 8px;
            padding: 12px 18px;
            border: 1px solid #1e5b91;
            border-radius: 8px;
            background: #1e5b91;
            color: #fff;
            font-size: .95rem;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
        }
        .answer-button:hover, .continue-button:hover { background: #174f80; }
        .show-answer-button {
            border-color: #1e5b91;
            background: #fff;
            color: #174f80;
        }
        .show-answer-button:hover { background: #e8f3ff; }
        .feedback {
            margin-top: 18px;
            padding: 16px 18px;
            border-radius: 9px;
            line-height: 1.55;
        }
        .feedback.correct {
            border: 1px solid #a9dfc0;
            background: #effaf3;
            color: #215f3b;
        }
        .feedback.retry {
            border: 1px solid #f0d29b;
            background: #fff8e9;
            color: #76520b;
        }
        .feedback.revealed {
            border: 1px solid #b7d8f4;
            background: #f0f7ff;
            color: #174f80;
        }
        .feedback strong {
            display: block;
            margin-bottom: 4px;
        }
        .completion {
            padding: 24px;
            border: 1px solid #a9dfc0;
            border-radius: 10px;
            background: #effaf3;
            color: #215f3b;
        }
        .completion h3 {
            margin: 0 0 8px;
            color: #215f3b;
        }
        .page-nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            margin-top: 26px;
        }
        .back-link {
            color: #1769aa;
            font-weight: 700;
            text-decoration: none;
        }
        .back-link:hover { text-decoration: underline; }
        .page-nav form { margin: 0; }
        @media (max-width: 720px) {
            .lesson-page { padding: 14px; }
            .lesson-page main { padding: 26px 22px; }
            .hero { grid-template-columns: 1fr; gap: 22px; }
            .course-panel { min-height: 130px; }
        }
        @media (max-width: 480px) {
            .page-nav { align-items: stretch; flex-direction: column; }
            .page-nav .continue-button { width: 100%; }
            .quiz-actions { align-items: stretch; flex-direction: column; }
            .quiz-actions button { width: 100%; }
        }    </style>

<div class="lesson-page">

    <main>
        <input type="hidden" name="course" value="<%= activeCourse %>" />
        <input type="hidden" name="question" value="<%= questionIndex %>" />
        <header class="hero" id="course-top">
            <div>
                <div class="eyebrow">Lesson 1 · Course <%= activeCourse + 1 %> of 3</div>
                <h1>Introduction to Simple Interest</h1>
                <p class="intro">Study each course tutorial and complete its 10 questions. Continue to the next course without leaving Lesson 1.</p>
                <p class="intro"><%= isLoggedIn ? "Signed in: correct answers are saved to your account." : "Guest mode: answers are saved only during this browser session. Sign in to save permanently." %></p>
            </div>
            <aside class="course-panel">
                <span class="panel-label">Course <%= activeCourse + 1 %></span>
                <strong><%= Server.HtmlEncode(courseNames[activeCourse]) %></strong>
                <span><%= Server.HtmlEncode(courseDescriptions[activeCourse]) %></span>
            </aside>
        </header>

        <section class="lesson-content">
            <h2>What you will learn</h2>
            <% if (activeCourse == 0) { %>
                <p>Explain simple interest, identify principal, rate, and time, and understand how interest grows by a fixed amount each year.</p>
            <% } else if (activeCourse == 1) { %>
                <p>Use the simple interest formula, convert rates and time to the right units, and calculate interest or a final amount.</p>
            <% } else { %>
                <p>Apply simple interest to savings, borrowing, comparing options, and finding an unknown value in the formula.</p>
            <% } %>
        </section>

        <% if (activeCourse == 0) { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course1-title">
            <h2 id="course1-title">Course 1: Understanding Simple Interest</h2>
            <section class="note-section">
                <h3>1. What is interest?</h3>
                <p>Imagine saving RM1,000 in a bank. After one year, the bank gives you an additional RM50 as a reward for keeping your money there. That additional RM50 is called interest.</p>
                <p class="note-callout"><strong>Saving:</strong> You may earn interest from a bank. <strong>Borrowing:</strong> You may have to pay interest to a lender.</p>
            </section>
            <section class="note-section">
                <h3>2. What is simple interest?</h3>
                <p>Simple interest is calculated using only the original amount of money, called the principal. If RM1,000 earns 5% simple interest per year, it earns RM50 every year provided the principal and rate remain unchanged.</p>
                <p class="note-callout"><strong>Key idea:</strong> Simple interest grows by the same amount each year.</p>
                <div class="chart-wrap">
                    <svg class="interest-chart" viewBox="0 0 620 250" role="img" aria-label="RM1,000 grows by RM50 each year to RM1,200 after Year 4">
                        <line class="axis" x1="55" y1="195" x2="590" y2="195" /><line class="axis" x1="55" y1="28" x2="55" y2="195" />
                        <polyline class="growth" points="55,195 185,155 315,115 445,75 575,35" />
                        <circle class="point" cx="55" cy="195" r="5" />
                        <circle class="point" cx="185" cy="155" r="5" />
                        <circle class="point" cx="315" cy="115" r="5" />
                        <circle class="point" cx="445" cy="75" r="5" />
                        <circle class="point" cx="575" cy="35" r="5" />
                        <text class="amount" x="34" y="181">RM1,000</text>
                        <text class="amount" x="158" y="139">RM1,050</text>
                        <text class="amount" x="288" y="99">RM1,100</text>
                        <text class="amount" x="418" y="59">RM1,150</text>
                        <text class="amount" x="547" y="20">RM1,200</text>
                        <text x="42" y="220">Start</text>
                        <text x="166" y="220">Year 1</text>
                        <text x="296" y="220">Year 2</text>
                        <text x="426" y="220">Year 3</text>
                        <text x="556" y="220">Year 4</text>
                    </svg>
                </div>
            </section>
            <section class="note-section">
                <h3>3. Three important terms</h3>
                <div class="table-wrap"><table><thead><tr><th scope="col">Term</th><th scope="col">Meaning</th><th scope="col">Example</th></tr></thead><tbody>
                    <tr><td>Principal (P)</td><td>The original amount saved or borrowed</td><td>RM1,000</td></tr>
                    <tr><td>Annual interest rate (r)</td><td>The yearly percentage used to calculate interest</td><td>5%</td></tr>
                    <tr><td>Time (t)</td><td>How long the money is saved or borrowed</td><td>3 years</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>4. Worked example</h3>
                <p>Sarah deposits RM1,000 at 5% simple interest per year. She earns RM50 every year.</p>
                <div class="table-wrap"><table><thead><tr><th scope="col">Year</th><th scope="col">Interest this year</th><th scope="col">Total balance</th></tr></thead><tbody>
                    <tr><td>Start</td><td>RM0</td><td>RM1,000</td></tr>
                    <tr><td>1</td><td>RM50</td><td>RM1,050</td></tr>
                    <tr><td>2</td><td>RM50</td><td>RM1,100</td></tr>
                    <tr><td>3</td><td>RM50</td><td>RM1,150</td></tr>
                </tbody></table></div>
                <p class="note-callout"><strong>Key takeaway:</strong> After 3 years, Sarah earns RM150 in interest. The amount earned each year does not increase.</p>
            </section>
        </article>
        <% } else if (activeCourse == 1) { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course2-title">
            <h2 id="course2-title">Course 2: Calculating Simple Interest</h2>
            <section class="note-section">
                <h3>1. The simple interest formula</h3>
                <div class="formula">I = P &times; r &times; t</div>
                <div class="table-wrap"><table><thead><tr><th scope="col">Symbol</th><th scope="col">Meaning</th><th scope="col">Example</th></tr></thead><tbody>
                    <tr><td>I</td><td>Simple interest earned or charged</td><td>Unknown</td></tr>
                    <tr><td>P</td><td>Original principal</td><td>RM2,000</td></tr>
                    <tr><td>r</td><td>Annual interest rate as a decimal</td><td>0.04</td></tr>
                    <tr><td>t</td><td>Time expressed in years</td><td>3</td></tr>
                </tbody></table></div>
                <p class="note-callout"><strong>Example:</strong> RM2,000 &times; 0.04 &times; 3 = RM240 interest.</p>
            </section>
            <section class="note-section">
                <h3>2. Converting percentages</h3>
                <p>Divide the percentage by 100 before applying it to the formula. Using 4 instead of 0.04 gives an answer 100 times too large.</p>
                <div class="table-wrap"><table><thead><tr><th scope="col">Rate</th><th scope="col">Decimal</th></tr></thead><tbody>
                    <tr><td>2%</td><td>0.02</td></tr>
                    <tr><td>4%</td><td>0.04</td></tr>
                    <tr><td>5%</td><td>0.05</td></tr>
                    <tr><td>7.5%</td><td>0.075</td></tr>
                    <tr><td>10%</td><td>0.10</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>3. Converting months into years</h3>
                <div class="formula">Time in years = Number of months &divide; 12</div>
                <div class="table-wrap"><table><thead><tr><th scope="col">Duration</th><th scope="col">Years</th></tr></thead><tbody>
                    <tr><td>3 months</td><td>0.25</td></tr>
                    <tr><td>6 months</td><td>0.5</td></tr>
                    <tr><td>9 months</td><td>0.75</td></tr>
                    <tr><td>12 months</td><td>1</td></tr>
                    <tr><td>18 months</td><td>1.5</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>4. Worked example: interest and total amount</h3>
                <p>Ali deposits RM2,000 at 4% simple interest per year for 3 years. Identify P = 2,000, r = 0.04, and t = 3.</p>
                <div class="formula">I = 2,000 &times; 0.04 &times; 3 = RM240</div>
                <p>The total amount is the original principal plus interest:</p>
                <div class="formula">A = P + I = RM2,000 + RM240 = RM2,240</div>
            </section>
            <section class="note-section">
                <h3>5. Worked example: six months</h3>
                <p>Mei deposits RM800 at 5% simple interest per year for 6 months. Convert 6 months to 0.5 years first.</p>
                <div class="formula">I = 800 &times; 0.05 &times; 0.5 = RM20</div>
                <p class="note-callout"><strong>Key takeaway:</strong> When rates are annual, convert the time to years before calculating.</p>
            </section>
        </article>
        <% } else { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course3-title">
            <h2 id="course3-title">Course 3: Applying Simple Interest</h2>
            <section class="note-section">
                <h3>1. Saving and borrowing</h3>
                <p><strong>Savings:</strong> RM4,000 at 3% annual simple interest for 2 years earns RM240. The final amount is RM4,240.</p>
                <p><strong>Borrowing:</strong> RM5,000 at 8% annual simple interest for 6 months incurs RM200 interest. The total owed is RM5,200, assuming no fees and no interim repayments.</p>
            </section>
            <section class="note-section">
                <h3>2. Time matters</h3>
                <p>At 6% simple interest, RM1,200 earns RM72 over a full year. Shorter or longer periods earn interest in direct proportion to time.</p>
                <div class="chart-wrap"><svg class="interest-chart" viewBox="0 0 620 230" role="img" aria-label="Interest grows from RM18 after 3 months to RM72 after 12 months">
                    <line class="axis" x1="28" y1="190" x2="600" y2="190" />
                    <rect class="bar" x="80" y="150" width="90" height="40" rx="4" /><rect class="bar" x="220" y="110" width="90" height="80" rx="4" /><rect class="bar" x="360" y="70" width="90" height="120" rx="4" /><rect class="bar" x="500" y="30" width="90" height="160" rx="4" />
                    <text class="bar-label" x="102" y="140">RM18</text>
                        <text class="bar-label" x="242" y="100">RM36</text>
                        <text class="bar-label" x="382" y="60">RM54</text>
                        <text class="bar-label" x="522" y="20">RM72</text>
                    <text x="80" y="215">3 months</text>
                        <text x="220" y="215">6 months</text>
                        <text x="360" y="215">9 months</text>
                        <text x="500" y="215">12 months</text>
                </svg></div>
            </section>
            <section class="note-section">
                <h3>3. Comparing two savings options</h3>
                <div class="table-wrap"><table><thead><tr><th scope="col">Measure</th><th scope="col">Option A</th><th scope="col">Option B</th></tr></thead><tbody>
                    <tr><td>Principal</td><td>RM2,000</td><td>RM2,000</td></tr>
                    <tr><td>Annual simple interest rate</td><td>4%</td><td>5%</td></tr>
                    <tr><td>Duration</td><td>3 years</td><td>2 years</td></tr>
                    <tr><td>Total interest</td><td>RM240</td><td>RM200</td></tr>
                    <tr><td>Final amount</td><td>RM2,240</td><td>RM2,200</td></tr>
                </tbody></table></div>
                <p>Although Option B has the higher annual rate, Option A earns RM40 more total interest because the duration is longer. Compare both rate and time.</p>
            </section>
            <section class="note-section">
                <h3>4. Rearranging the formula</h3>
                <p>When simple interest is known, solve for a missing principal, rate, or time:</p>
                <div class="table-wrap"><table><thead><tr><th scope="col">Unknown value</th><th scope="col">Rearranged formula</th></tr></thead><tbody>
                    <tr><td>Principal</td><td>P = I &divide; (r &times; t)</td></tr>
                    <tr><td>Rate</td><td>r = I &divide; (P &times; t)</td></tr>
                    <tr><td>Time</td><td>t = I &divide; (P &times; r)</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>5. Worked example: finding time</h3>
                <p>A student invests RM3,000 at 5% annual simple interest and receives RM450 interest.</p>
                <div class="formula">t = 450 &divide; (3,000 &times; 0.05) = 3 years</div>
            </section>
            <section class="note-section">
                <h3>6. Three common mistakes</h3>
                <p><strong>Percentages:</strong> Write 5% as 0.05, not 5.</p>
                <p><strong>Time units:</strong> Write 6 months as 0.5 years when using an annual rate.</p>
                <p><strong>Interest vs. amount:</strong> Interest is the extra money; the total amount includes principal plus interest.</p>
                <p class="note-callout">These examples use simplified simple-interest arrangements. Real financial products may include fees, compounding, different rate conventions, or repayment schedules.</p>
            </section>
        </article>
        <% } %>

        <section class="question-panel" id="quick-review">
            <div class="panel-label">Course <%= activeCourse + 1 %> practice</div>
            <h2>Check your understanding</h2>
            <p>Answer all 10 questions. Correct answers unlock the next question; incorrect answers let you retry. You can reveal an answer without moving on.</p>
            <% if (!String.IsNullOrEmpty(questionLoadError)) { %>
                <div class="feedback retry" role="alert"><strong>Quiz unavailable.</strong> <%= Server.HtmlEncode(questionLoadError) %></div>
            <% } else if (!courseComplete) { %>
                <div class="question-progress" aria-label="Course progress"><span style="width:<%= (completedQuestionCount * 100 / currentQuestionCount) %>%"></span></div>
                <div class="progress-copy">Question <%= questionIndex + 1 %> of <%= currentQuestionCount %></div>
                <div class="question-number">Question <%= questionIndex + 1 %></div>
                <h3><%= Server.HtmlEncode(Convert.ToString(currentQuestion["QuestionText"])) %></h3>
                <div class="question-options">
                    <% for (int i = 0; i < 4; i++) { %>
                        <label>
                            <input type="radio"
                                   name="answer"
                                   value="<%= i %>"
                                   <%= currentSelectedLetter == ((char)(65 + i)).ToString() ? "checked=\"checked\"" : "" %>
                                   <%= wasCorrect ? "disabled=\"disabled\"" : "" %>
                                   />
                            <span>
                                <span class="choice-letter"><%= (char)('A' + i) %>.</span>
                                <%= Server.HtmlEncode(Convert.ToString(currentQuestion[optionColumns[i]])) %>
                            </span>
                        </label>
                    <% } %>
                    <% if (!wasCorrect) { %>
                    <div class="quiz-actions">
                        <button class="answer-button" type="submit" name="action" value="check" onclick="return checkAnswerSelection(this);"><% if (hasSubmitted && !wasCorrect && !showAnswer) { %>Try again<% } else { %>Check answer<% } %></button>
                        <button class="answer-button show-answer-button" type="submit" name="action" value="show" formnovalidate="formnovalidate">Show answer</button>
                    </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="completion" role="status">
                    <h3>Course <%= activeCourse + 1 %> complete!</h3>
                    <% if (activeCourse < 2) { %><p>You answered all 10 questions correctly. Continue to Course <%= activeCourse + 2 %> below.</p><% } else { %><p>You completed all three courses. Great work!</p><% } %>
                </div>
            <% } %>
            <% if (badgeAwarded) { %>
                <div class="completion" role="status" style="margin-top:18px;">
                    <h3>Badge unlocked: So Simple!</h3>
                    <p>You've correctly answered all 30 questions across this lesson's three courses!</p>
                </div>
            <% } %>
            <% if (allCoursesBadgeAwarded) { %>
                <div class="completion" role="status" style="margin-top:18px;">
                    <h3>Badge unlocked: Completed All Courses</h3>
                    <p>You've completed all 12 courses across the four lessons!</p>
                </div>
            <% } %>
            <% if (hasSubmitted && answeredCourse == activeCourse) { %>
                <div class="feedback <%= showAnswer ? "revealed" : (wasCorrect ? "correct" : "retry") %>" role="status">
                    <% if (showAnswer) { %>
                        <strong>Answer revealed. This question is still open for you to answer.</strong>
                        <span>Correct answer: <strong><%= Server.HtmlEncode(feedbackCorrectLetter) %>. <%= Server.HtmlEncode(feedbackCorrectOption) %></strong></span>
                    <% } else if (wasCorrect) { %>
                        <strong>Correct. Use Next question when you are ready.</strong>
                        <span>Correct answer: <strong><%= Server.HtmlEncode(feedbackCorrectLetter) %>. <%= Server.HtmlEncode(feedbackCorrectOption) %></strong></span>
                    <% } else { %>
                        <strong>Not quite. Try this question again.</strong>
                    <% } %>
                </div>
            <% } %>
            <% if (!courseComplete && String.IsNullOrEmpty(questionLoadError)) { %>
                <div class="question-navigation">
                    <button class="answer-button" type="submit" name="action" value="previous" formnovalidate="formnovalidate" <% if (questionIndex == 0) { %>disabled="disabled"<% } %>>Previous question</button>
                    <button class="answer-button" type="submit" name="action" value="next"
                            formnovalidate="formnovalidate" <% if (!wasCorrect) { %>disabled="disabled"<% } %>>
                        <% if (questionIndex == currentQuestionCount - 1) { %>
                            Finish course
                        <% } else { %>
                            Next question
                        <% } %>
                    </button>
                </div>
            <% } %>
        </section>

        <nav class="page-nav" aria-label="Lesson navigation">
            <% if (activeCourse == 1) { %>
                <a class="back-link" href="Lesson1.aspx?course=1#course-top">&larr; Back to Course 1</a>
            <% } else if (questionLoadError == null && activeCourse == 2) { %>
                <a class="back-link" href="Lesson1.aspx?course=2#course-top">&larr; Back to Course 2</a>
            <% } else { %>
                <a class="back-link" href="LearningResource.aspx">&larr; Back to learning resources</a>
            <% } %>
            <% if (questionLoadError == null && courseComplete && activeCourse < 2) { %>
                <div class="course-continue">
                    <button class="continue-button" type="submit" name="action" value="continue" formnovalidate="formnovalidate">Go to Course <%= activeCourse + 2 %> &rarr;</button>
                </div>
            <% } else if (questionLoadError == null && courseComplete) { %>
                <a class="continue-button" href="LearningResource.aspx">Finish and return to resources</a>
            <% } else if (questionLoadError == null && activeCourse == 2) { %>
                <a class="continue-button" href="LearningResource.aspx">Finish and return to resources</a>
            <% } else if (questionLoadError == null) { %>
                <a class="continue-button" href="Lesson1.aspx?course=<%= activeCourse + 2 %>#course-top">Go to Course <%= activeCourse + 2 %> &rarr;</a>
            <% } %>
        </nav>
    </main>
    <% if (hasSubmitted || isContinuing || (Request.HttpMethod == "POST" && (Request.Form["action"] == "next" || Request.Form["action"] == "previous"))) { %>
    <script>
        window.addEventListener('load', function () {
            var targetId = '<%= isContinuing ? "course-content" : "quick-review" %>';
            var target = document.getElementById(targetId);
            if (target) {
                target.scrollIntoView();
            }
        });
    </script>
    <% } %>

<script>
    function checkAnswerSelection(button) {
        if (button.form.querySelector('input[name=answer]:checked')) {
            return true;
        }

        window.alert('Please choose an answer before checking.');
        return false;
    }
</script>
</div>

</asp:Content>
