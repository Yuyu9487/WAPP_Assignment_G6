<%@ Page Language="C#" MasterPageFile="~/siteMaster.master" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<%
    // Lesson-specific content remains here; quiz logic lives in App_Code/LessonQuizState.cs.
    string[] courseNames = { "Understanding Future Value", "Calculating Future Value", "Planning With Future Value" };
    string[] courseDescriptions = {
        "Distinguish present and future value, and see how time and growth affect money.",
        "Use annual and monthly compounding to calculate a future value.",
        "Work backward from a goal and compare future-value projections carefully."
    };
    LessonQuizState quiz = new LessonQuizState(Request, Session, 10, 5);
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
                <div class="eyebrow">Lesson 4 | Course <%= activeCourse + 1 %> of 3</div>
                <h1><%= Server.HtmlEncode(courseNames[activeCourse]) %></h1>
                <p class="intro">Learn how money can grow over time, calculate future values, and plan toward a financial goal. Each course includes a tutorial and 10 practice questions.</p>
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
                <p>Understand what future value means and how a starting amount can grow through compound interest.</p>
                <ul><li>Distinguish present value from future value.</li><li>Explain how starting amount, rate, and time affect growth.</li><li>Consider how inflation changes purchasing power.</li></ul>
            <% } else if (activeCourse == 1) { %>
                <p>Calculate the future value of one initial deposit using annual or monthly compounding.</p>
                <ul><li>Use the future-value formula and match rates to compounding periods.</li><li>Convert annual percentages and count periods correctly.</li><li>Round only the final result.</li></ul>
            <% } else { %>
                <p>Use future value to plan toward a target, compare assumptions, and understand what a projection does not promise.</p>
                <ul><li>Calculate the amount to invest today for a future goal.</li><li>Compare projected outcomes at different rates.</li><li>Check assumptions, inflation, fees, and risk.</li></ul>
            <% } %>
        </section>

        <% if (activeCourse == 0) { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course1-title">
            <h2 id="course1-title">Course 1: Understanding Future Value</h2>
            <section class="note-section">
                <h3>1. Present value and future value</h3>
                <p>Present value (PV) is money measured today. Future value (FV) is what that money could become at a chosen later date after growth or interest.</p>
                <div class="formula">Today: RM1,000 (PV) &rarr; After 3 years: RM1,157.63 (FV)</div>
            </section>
            <section class="note-section">
                <h3>2. Why future value matters</h3>
                <p>Future-value estimates can help you plan for education, travel, a purchase, or an emergency fund. They also show how time and an assumed return affect a savings goal.</p>
                <p class="note-callout"><strong>Remember:</strong> The amount shown in an account and what that amount can buy are different questions.</p>
            </section>
            <section class="note-section">
                <h3>3. What makes future value change?</h3>
                <div class="table-wrap"><table><thead><tr><th scope="col">Factor</th><th scope="col">Effect</th></tr></thead><tbody>
                    <tr><td>Starting amount (PV)</td><td>A larger initial amount generally creates a larger future value.</td></tr>
                    <tr><td>Growth rate (r)</td><td>A higher positive rate produces faster growth.</td></tr>
                    <tr><td>Time (n)</td><td>More growth periods can increase value through compounding.</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>4. Worked example: growth over time</h3>
                <p>RM1,000 is invested at 5% compounded annually. Interest is added to the current balance each year.</p>
                <div class="savings-chart-wrap">
                    <svg class="savings-chart" viewBox="0 0 700 300" role="img" aria-label="RM1,000 grows to RM1,157.63 after three years at 5 percent compounded annually">
                        <line class="gridline" x1="78" y1="236" x2="650" y2="236" /><line class="gridline" x1="78" y1="190" x2="650" y2="190" /><line class="gridline" x1="78" y1="144" x2="650" y2="144" /><line class="gridline" x1="78" y1="98" x2="650" y2="98" /><line class="gridline" x1="78" y1="52" x2="650" y2="52" />
                        <line class="axis" x1="78" y1="52" x2="78" y2="236" /><line class="axis" x1="78" y1="236" x2="650" y2="236" />
                        <text x="15" y="240">1,000</text>
                        <text x="15" y="194">1,050</text>
                        <text x="15" y="148">1,100</text>
                        <text x="15" y="102">1,150</text>
                        <text x="15" y="56">1,200</text>
                        <polyline class="total-line" points="100,236 280,190 460,142 640,89" />
                        <circle class="total-point" cx="100" cy="236" r="5" />
                        <circle class="total-point" cx="280" cy="190" r="5" />
                        <circle class="total-point" cx="460" cy="142" r="5" />
                        <circle class="total-point" cx="640" cy="89" r="5" />
                        <text x="80" y="262">Today</text>
                        <text x="264" y="262">Year 1</text>
                        <text x="444" y="262">Year 2</text>
                        <text x="624" y="262">Year 3</text>
                        <text class="legend-total" x="505" y="28">Balance at 5% annually</text>
                    </svg>
                    <p class="chart-caption">The balance grows from RM1,000 to approximately RM1,157.63 in three years.</p>
                </div>
            </section>
            <section class="note-section">
                <h3>5. Nominal value and purchasing power</h3>
                <p>If savings grow from RM1,000 to RM1,100, their nominal value has increased. If prices also rise, that future RM1,100 may buy less than expected.</p>
                <p class="note-callout"><strong>Planning tip:</strong> Consider inflation when setting long-term financial goals.</p>
            </section>
        </article>
        <% } else if (activeCourse == 1) { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course2-title">
            <h2 id="course2-title">Course 2: Calculating Future Value</h2>
            <section class="note-section">
                <h3>1. The future-value formula</h3>
                <div class="formula">FV = PV &times; (1 + r)<sup>n</sup></div>
                <div class="table-wrap"><table><thead><tr><th scope="col">Symbol</th><th scope="col">Meaning</th><th scope="col">Example</th></tr></thead><tbody>
                    <tr><td>FV</td><td>Future amount</td><td>Unknown</td></tr>
                    <tr><td>PV</td><td>Money invested today</td><td>RM2,000</td></tr>
                    <tr><td>r</td><td>Rate per compounding period</td><td>0.04</td></tr>
                    <tr><td>n</td><td>Number of compounding periods</td><td>3 annual periods</td></tr>
                </tbody></table></div>
                <p>For annual compounding, r is the annual rate as a decimal and n is the number of years. For monthly compounding, divide the nominal annual rate by 12 and multiply the years by 12.</p>
            </section>
            <section class="note-section">
                <h3>2. Worked example: annual compounding</h3>
                <p>Invest RM2,000 for 3 years at 4% compounded annually. Convert 4% to 0.04, then substitute the values:</p>
                <div class="formula">FV = 2,000 &times; (1.04)<sup>3</sup> = RM2,249.73</div>
                <p>Interest earned = RM2,249.73 &minus; RM2,000 = RM249.73.</p>
            </section>
            <section class="note-section">
                <h3>3. Compare durations</h3>
                <p>With the same RM2,000 starting amount and 4% annual compound growth, a longer time produces a larger projected future value.</p>
                <div class="table-wrap"><table><thead><tr><th scope="col">Duration</th><th scope="col">Future value</th></tr></thead><tbody>
                    <tr><td>Start</td><td>RM2,000.00</td></tr>
                    <tr><td>1 year</td><td>RM2,080.00</td></tr>
                    <tr><td>3 years</td><td>RM2,249.73</td></tr>
                    <tr><td>5 years</td><td>RM2,433.31</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>4. Worked example: monthly compounding</h3>
                <p>RM1,000 earns a 6% nominal annual rate compounded monthly for one year. The monthly rate is 0.06 &divide; 12 = 0.005, with 12 periods.</p>
                <div class="formula">FV = 1,000 &times; (1 + 0.06/12)<sup>12</sup> &asymp; RM1,061.68</div>
                <p>This example uses one initial deposit, not a series of monthly deposits.</p>
            </section>
            <section class="note-section">
                <h3>5. Calculation checklist</h3>
                <ul><li>Identify whether the problem has one deposit or repeated deposits.</li><li>Match the rate to the compounding period.</li><li>Use the correct number of periods in the exponent.</li><li>Round the final result, not intermediate calculations.</li></ul>
            </section>
        </article>
        <% } else { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course3-title">
            <h2 id="course3-title">Course 3: Planning With Future Value</h2>
            <section class="note-section">
                <h3>1. Start with a target</h3>
                <p>Future value asks what today's money may become. Planning can also ask how much you need to invest today to reach a future goal. Rearrange the formula:</p>
                <div class="formula">PV = FV &divide; (1 + r)<sup>n</sup></div>
            </section>
            <section class="note-section">
                <h3>2. Worked example: save for a RM5,000 goal</h3>
                <p>You want RM5,000 in 3 years and assume a fixed annual compound rate of 5%. Set FV = RM5,000, r = 0.05, and n = 3.</p>
                <div class="formula">PV = 5,000 &divide; (1.05)<sup>3</sup> &asymp; RM4,319.19</div>
                <p>Under these assumptions, investing approximately RM4,319.19 today would grow to RM5,000.</p>
            </section>
            <section class="note-section">
                <h3>3. Compare different return assumptions</h3>
                <p>These projections show RM3,000 invested for 5 years at different fixed annual rates.</p>
                <div class="table-wrap"><table><thead><tr><th scope="col">Assumed annual rate</th><th scope="col">Projected future value</th></tr></thead><tbody>
                    <tr><td>0%</td><td>RM3,000.00</td></tr>
                    <tr><td>2%</td><td>RM3,312.24</td></tr>
                    <tr><td>4%</td><td>RM3,649.96</td></tr>
                    <tr><td>6%</td><td>RM4,014.68</td></tr>
                </tbody></table></div>
                <p class="note-callout"><strong>Important:</strong> A higher assumed rate gives a higher projection, but it is not a promise. Actual returns can differ.</p>
            </section>
            <section class="note-section">
                <h3>4. How long until money doubles?</h3>
                <p>At a fixed 5% annual compound rate, the doubling-time estimate is about 14.21 years. Because interest is credited annually in this example, the balance first exceeds twice its starting amount after 15 complete years.</p>
            </section>
            <section class="note-section">
                <h3>5. What future value does not tell you</h3>
                <ul><li>It does not automatically account for inflation or purchasing power.</li><li>It does not guarantee that an account will deliver the assumed rate.</li><li>It does not include recurring deposits unless a separate formula is used.</li><li>It does not include fees, taxes, or investment risk.</li></ul>
                <p>Use the result as an estimate, check the assumptions, and review the product terms.</p>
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
                    <h3>Badge unlocked: Future Planner</h3>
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
                <a class="back-link" href="Lesson4.aspx?course=1#course-top">&larr; Back to Course 1</a>
            <% } else if (questionLoadError == null && activeCourse == 2) { %>
                <a class="back-link" href="Lesson4.aspx?course=2#course-top">&larr; Back to Course 2</a>
            <% } else { %>
                <a class="back-link" href="Lesson3.aspx">&larr; Back to Lesson 3</a>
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
                <a class="continue-button" href="Lesson4.aspx?course=<%= activeCourse + 2 %>#course-top">Go to Course <%= activeCourse + 2 %> &rarr;</a>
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
