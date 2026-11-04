<%@ Page Language="C#" MasterPageFile="~/siteMaster.master" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<%
    // Lesson-specific content remains here; quiz logic lives in App_Code/LessonQuizState.cs.
    string[] courseNames = { "Build a Savings Habit", "Calculate Growing Savings", "Plan Real Savings Goals" };
    string[] courseDescriptions = {
        "Understand monthly contributions, compound growth, and deposit timing.",
        "Calculate monthly rates, deposit growth, and future balances.",
        "Compare savings options, plan targets, and set a realistic monthly budget."
    };
    LessonQuizState quiz = new LessonQuizState(Request, Session, 7, 4);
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
            max-width: 100%;
            margin: 8px 0;
            color: #3f536a;
            line-height: 1.65;
            overflow-wrap: anywhere;
        }
        .note-callout {
            padding: 12px 16px;
            border-left: 4px solid #4c8fe8;
            border-radius: 4px;
            background: #f3f8fe;
            color: #3f536a;
        }
        .formula {
            max-width: 100%;
            margin: 16px 0;
            padding: 18px;
            border-radius: 9px;
            background: #f3f8fe;
            color: #174f80;
            font-size: 1.25rem;
            font-weight: 700;
            line-height: 1.45;
            text-align: center;
            overflow-wrap: anywhere;
        }
        .savings-chart-wrap {
            margin: 18px 0;
            padding: 12px;
            overflow-x: auto;
            border-radius: 10px;
            background: #eef7fa;
        }
        .savings-chart {
            display: block;
            width: 100%;
            min-width: 560px;
            height: auto;
        }
        .savings-chart text {
            fill: #53677e;
            font: 12px Arial, sans-serif;
        }
        .savings-chart .gridline {
            stroke: #d8e5eb;
            stroke-width: 1;
        }
        .savings-chart .axis {
            stroke: #91a7b4;
            stroke-width: 1.5;
        }
        .savings-chart .total-line {
            fill: none;
            stroke: #14717d;
            stroke-width: 3.5;
        }
        .savings-chart .deposits-line {
            fill: none;
            stroke: #d18a2d;
            stroke-width: 3;
            stroke-dasharray: 6 5;
        }
        .savings-chart .total-point { fill: #14717d; }
        .savings-chart .legend-total { fill: #14717d; }
        .savings-chart .legend-deposits { fill: #b8751e; }
        .chart-caption {
            margin: 8px 2px 0;
            color: #60758a;
            font-size: .85rem;
            line-height: 1.5;
        }
        .table-wrap {
            margin: 14px 0;
            overflow-x: auto;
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
                <div class="eyebrow">Lesson 3 | Course <%= activeCourse + 1 %> of 3</div>
                <h1><%= Server.HtmlEncode(courseNames[activeCourse]) %></h1>
                <p class="intro">Learn how regular monthly contributions and compound growth can support a savings goal. Each course includes a tutorial and 10 practice questions.</p>
                <p class="intro"><%= isLoggedIn ? "Signed in: correct answers are saved to your account." : "Guest mode: progress is only saved for this browser session." %></p>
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
                <p>Build a savings habit by making regular contributions and understand how deposit timing and interest affect the balance.</p>
                <ul><li>Distinguish your deposits from interest earned.</li><li>Explain why earlier deposits can earn more interest.</li><li>Understand the end-of-month deposit assumption.</li></ul>
            <% } else if (activeCourse == 1) { %>
                <p>Calculate the future value of regular deposits using a monthly rate, the number of deposit periods, and an annuity formula.</p>
                <ul><li>Convert nominal annual rates to monthly rates.</li><li>Calculate savings with and without an opening balance.</li><li>Handle the zero-interest case and round final amounts.</li></ul>
            <% } else { %>
                <p>Plan realistic savings goals, find monthly contributions, compare deposit timing, and assess savings products.</p>
                <ul><li>Calculate a contribution for a future target.</li><li>Compare effective rates, fees, and account conditions.</li><li>Adjust a savings plan for missed payments and real-life costs.</li></ul>
            <% } %>
        </section>

        <% if (activeCourse == 0) { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course1-title">
            <h2 id="course1-title">Course 1: Build a Savings Habit</h2>
            <section class="note-section">
                <h3>1. What are monthly deposits?</h3>
                <p>A monthly deposit is money you add to savings every month. Saving RM100 each month means contributing RM1,200 in one year, even before interest. Small, consistent contributions can build a larger amount over time.</p>
            </section>
            <section class="note-section">
                <h3>2. Deposits and interest</h3>
                <p>Deposits are contributions from your own money. Interest is additional money credited under the account terms. Your balance combines opening savings, deposits, and interest credited.</p>
                <div class="formula">Balance = opening savings + deposits + interest credited</div>
                <div class="savings-chart-wrap">
                    <svg class="savings-chart" viewBox="0 0 700 330" role="img" aria-labelledby="savings-chart-title savings-chart-description">
                        <title id="savings-chart-title">Savings growth with monthly deposits</title>
                        <desc id="savings-chart-description">Total savings with 6 percent nominal annual interest compounded monthly rises above deposits alone from zero to five years.</desc>
                        <line class="gridline" x1="74" y1="250" x2="660" y2="250" /><line class="gridline" x1="74" y1="210" x2="660" y2="210" />
                        <line class="gridline" x1="74" y1="170" x2="660" y2="170" /><line class="gridline" x1="74" y1="130" x2="660" y2="130" />
                        <line class="gridline" x1="74" y1="90" x2="660" y2="90" /><line class="gridline" x1="74" y1="50" x2="660" y2="50" />
                        <line class="axis" x1="74" y1="50" x2="74" y2="250" /><line class="axis" x1="74" y1="250" x2="660" y2="250" />
                        <text x="16" y="254">0</text>
                        <text x="16" y="214">1,500</text>
                        <text x="16" y="174">3,000</text>
                        <text x="16" y="134">4,500</text>
                        <text x="16" y="94">6,000</text>
                        <text x="16" y="54">7,500</text>
                        <polyline class="deposits-line" points="74,250 191,218 308,186 425,154 542,122 659,90" />
                        <polyline class="total-line" points="74,250 191,217.1 308,182.2 425,145.1 542,105.7 659,64.0" />
                        <circle class="total-point" cx="74" cy="250" r="3.5" />
                        <circle class="total-point" cx="191" cy="217.1" r="3.5" />
                        <circle class="total-point" cx="308" cy="182.2" r="3.5" />
                        <circle class="total-point" cx="425" cy="145.1" r="3.5" />
                        <circle class="total-point" cx="542" cy="105.7" r="3.5" />
                        <circle class="total-point" cx="659" cy="64" r="3.5" />
                        <text x="68" y="270">0</text>
                        <text x="185" y="270">1</text>
                        <text x="302" y="270">2</text>
                        <text x="419" y="270">3</text>
                        <text x="536" y="270">4</text>
                        <text x="653" y="270">5</text>
                        <text x="342" y="294">Years</text>
                        <line x1="430" y1="22" x2="460" y2="22" stroke="#14717d" stroke-width="3.5" /><text class="legend-total" x="466" y="26">Total savings</text>
                        <line x1="555" y1="22" x2="585" y2="22" stroke="#d18a2d" stroke-width="3" stroke-dasharray="6 5" /><text class="legend-deposits" x="591" y="26">Deposits only</text>
                    </svg>
                    <p class="chart-caption">Illustration: RM100 deposited at the end of each month, with 6% nominal annual interest compounded monthly. No starting balance.</p>
                </div>
            </section>
            <section class="note-section">
                <h3>3. What does compound interest do?</h3>
                <p>Interest already credited can earn more interest in later months. A contribution made earlier may earn interest for more months than one made later, so the timing of savings matters.</p>
            </section>
            <section class="note-section">
                <h3>4. When do deposits happen?</h3>
                <p>Most examples in this pack assume payments happen at the end of each month. This is called an ordinary annuity. If payments happen at the beginning of each month, they have one extra month to earn interest; this is called an annuity due.</p>
                <p class="note-callout"><strong>Worked example:</strong> Aisha saves RM150 per month for 8 months at 0% interest. Her contributions total RM150 x 8 = RM1,200.</p>
                <p>At a positive rate, the balance would normally be higher. Do not calculate interest as if every monthly contribution had been deposited at the start, because each contribution enters at a different time.</p>
            </section>
        </article>
        <% } else if (activeCourse == 1) { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course2-title">
            <h2 id="course2-title">Course 2: Calculate Growing Savings</h2>
            <section class="note-section">
                <h3>1. Convert the annual rate and time</h3>
                <p>For a nominal annual interest rate r compounded monthly, the monthly rate is j = r / 12. For 6%, j = 0.06 / 12 = 0.005, or 0.5% per month.</p>
                <p>For t years, the number of monthly deposits is n = 12 x t. Three years gives 36 deposits; 18 months gives 18 deposits.</p>
            </section>
            <section class="note-section">
                <h3>2. Future value of end-of-month deposits</h3>
                <p>For a constant deposit D made at the end of each month and a positive monthly rate j, use:</p>
                <div class="formula">FV = D &times; [(1 + j)<sup>n</sup> &minus; 1] &divide; j</div>
                <div class="table-wrap"><table><thead><tr><th scope="col">Symbol</th><th scope="col">Meaning</th><th scope="col">Example</th></tr></thead><tbody>
                    <tr><td>D</td><td>Deposit at each month end</td><td>RM200</td></tr>
                    <tr><td>j</td><td>Interest rate per month</td><td>0.005</td></tr>
                    <tr><td>n</td><td>Number of monthly deposits</td><td>12</td></tr>
                    <tr><td>FV</td><td>Total value at the end</td><td>Unknown</td></tr>
                </tbody></table></div>
                <p class="note-callout"><strong>If the monthly rate is 0:</strong> use FV = D x n. Do not divide by zero.</p>
            </section>
            <section class="note-section">
                <h3>3. Worked example: RM200 each month for a year</h3>
                <p>Jia contributes RM200 at the end of every month for 12 months. The account earns 6% nominal annual interest compounded monthly, so j = 0.005 and n = 12.</p>
                <div class="formula">FV = 200 &times; [(1.005)<sup>12</sup> &minus; 1] &divide; 0.005 = RM2,467.11</div>
                <p>Jia contributed RM2,400, so approximately RM67.11 of the final savings came from interest.</p>
            </section>
            <section class="note-section">
                <h3>4. Add an opening balance</h3>
                <p>An existing balance grows separately while monthly deposits are added. Combine the future value of both parts:</p>
                <div class="formula">Total FV = P(1 + j)<sup>n</sup> + D &times; [(1 + j)<sup>n</sup> &minus; 1] &divide; j</div>
                <p>If RM1,000 is already saved, it earns RM10 at 1% for the first month; adding a RM100 month-end deposit gives RM1,110.</p>
                <p class="note-callout"><strong>Exam tip:</strong> Do not treat all monthly deposits as if they were saved at the start. Keep full precision and round the final amount to cents.</p>
            </section>
        </article>
        <% } else { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course3-title">
            <h2 id="course3-title">Course 3: Plan Real Savings Goals</h2>
            <section class="note-section">
                <h3>1. Build a savings target</h3>
                <p>To save RM3,600 over 18 months without interest, divide the goal by the number of months: RM3,600 / 18 = RM200 per month. This gives you a baseline budget.</p>
            </section>
            <section class="note-section">
                <h3>2. Find the monthly deposit for a target</h3>
                <p>For a positive monthly rate j and no opening balance, rearrange the deposit future-value formula:</p>
                <div class="formula">Required D = FV &times; j &divide; [(1 + j)<sup>n</sup> &minus; 1]</div>
                <p>To reach RM5,000 after 24 months at 6% nominal annual interest compounded monthly, j = 0.005. The required end-of-month deposit is about RM196.60.</p>
            </section>
            <section class="note-section">
                <h3>3. Compare deposit timing</h3>
                <p>A beginning-of-month deposit earns interest for one additional month compared with the same deposit at month end.</p>
                <div class="formula">Beginning-of-month FV = End-of-month FV &times; (1 + j)</div>
            </section>
            <section class="note-section">
                <h3>4. Plan for missed payments and real-life terms</h3>
                <p>Missing a contribution makes the final balance lower because the contribution and its potential interest are missing. Include flexibility for real-life expenses.</p>
                <p>When comparing products, check the effective annual rate, deposit timing, fees, withdrawal restrictions, and other terms. Rates can change, returns are not guaranteed for every product, and inflation reduces purchasing power.</p>
            </section>
            <section class="note-section">
                <h3>5. Worked example: opening savings plus deposits</h3>
                <p>You already have RM500 and add RM100 at each month end for one year. The nominal annual rate is 12%, compounded monthly, so j = 0.01.</p>
                <div class="formula">FV = 500(1.01)<sup>12</sup> + 100 &times; [(1.01)<sup>12</sup> &minus; 1] &divide; 0.01 = RM1,831.66</div>
                <p>This total combines growth on the opening RM500 with growth on all twelve monthly contributions.</p>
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
                    <% if (activeCourse < 2) { %><p>You answered all 10 questions correctly. Continue to Course <%= activeCourse + 2 %> below.</p><% } else { %><p>You completed all three monthly-deposit savings courses. Great work!</p><% } %>
                </div>
            <% } %>
            <% if (badgeAwarded) { %>
                <div class="completion" role="status" style="margin-top:18px;">
                    <h3>Badge unlocked: Monthly Savings Master</h3>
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
                <a class="back-link" href="Lesson3.aspx?course=1#course-top">&larr; Back to Course 1</a>
            <% } else if (questionLoadError == null && activeCourse == 2) { %>
                <a class="back-link" href="Lesson3.aspx?course=2#course-top">&larr; Back to Course 2</a>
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
                <a class="continue-button" href="Lesson3.aspx?course=<%= activeCourse + 2 %>#course-top">Go to Course <%= activeCourse + 2 %> &rarr;</a>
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
