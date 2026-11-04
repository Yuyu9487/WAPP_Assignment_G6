<%@ Page Language="C#" MasterPageFile="~/siteMaster.master" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<%
    // Lesson-specific content remains here; quiz logic lives in App_Code/LessonQuizState.cs.
    string[] courseNames = { "Understanding Compound Interest", "Calculating Compound Interest", "Applying Compound Interest" };
    string[] courseDescriptions = {
        "Learn how interest on interest grows and how it differs from simple interest.",
        "Use annual and monthly formulas to calculate future value and interest.",
        "Apply compound interest to savings, borrowing, and comparing offers."
    };
    LessonQuizState quiz = new LessonQuizState(Request, Session, 4, 3);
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
                <div class="eyebrow">Lesson 2 · Course <%= activeCourse + 1 %> of 3</div>
                <h1><%= Server.HtmlEncode(courseNames[activeCourse]) %></h1>
                <p class="intro">Study each course tutorial, then answer its 10 questions. Continue through all three parts of the Compound Interest learning pack.</p>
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
                <p>Understand principal, compounding, and future value, and see how interest earned in one period can earn interest in the next.</p>
                <ul><li>Explain compound interest and interest on interest.</li><li>Compare compound interest with simple interest.</li><li>Follow a year-by-year worked example.</li></ul>
            <% } else if (activeCourse == 1) { %>
                <p>Calculate the future value and interest for annual or monthly compounding. Convert rates and periods carefully and round monetary answers at the end.</p>
                <ul><li>Use the annual and periodic compounding formulas.</li><li>Convert percentages to decimals and find the number of periods.</li><li>Separate the final balance from interest earned.</li></ul>
            <% } else { %>
                <p>Apply compound interest to savings and borrowing, compare account offers fairly, and calculate an initial deposit from a future goal.</p>
                <ul><li>Compare compounding frequencies using the effective annual rate.</li><li>Find a required starting principal.</li><li>Avoid common rate, period, and balance mistakes.</li></ul>
            <% } %>
        </section>

        <% if (activeCourse == 0) { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course1-title">
            <h2 id="course1-title">Course 1: Understanding Compound Interest</h2>
            <section class="note-section">
                <h3>1. What is interest?</h3>
                <p>Interest is money earned on savings or paid for borrowing. For example, if you deposit RM1,000 in an account that pays 5% interest, the account earns interest on your deposit.</p>
            </section>
            <section class="note-section">
                <h3>2. What is compound interest?</h3>
                <p>Compound interest is calculated on the original principal and on interest accumulated in earlier periods. When interest stays in the account, that interest can earn more interest. This is often called <strong>interest on interest</strong>.</p>
                <div class="table-wrap"><table><thead><tr><th scope="col">End of year</th><th scope="col">Starting balance</th><th scope="col">Interest earned</th><th scope="col">Ending balance</th></tr></thead><tbody>
                    <tr><td>1</td><td>RM1,000.00</td><td>RM50.00</td><td>RM1,050.00</td></tr>
                    <tr><td>2</td><td>RM1,050.00</td><td>RM52.50</td><td>RM1,102.50</td></tr>
                    <tr><td>3</td><td>RM1,102.50</td><td>RM55.13</td><td>RM1,157.63</td></tr>
                </tbody></table></div>
                <p>At 5% annually, year 2 interest is calculated on RM1,050, not only the original RM1,000. The interest amount therefore grows each year.</p>
            </section>
            <section class="note-section">
                <h3>3. Important terms</h3>
                <div class="table-wrap"><table><thead><tr><th scope="col">Term</th><th scope="col">Meaning</th></tr></thead><tbody>
                    <tr><td>Principal (P)</td><td>The original savings or loan amount</td></tr>
                    <tr><td>Interest rate (r)</td><td>The percentage earned or charged per compounding period</td></tr>
                    <tr><td>Compounding</td><td>Adding interest to the balance so future interest uses a larger amount</td></tr>
                    <tr><td>Time (t)</td><td>The length of the investment or loan, usually in years</td></tr>
                    <tr><td>Future value (A)</td><td>The total amount after interest has been added</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>4. Compound interest and simple interest</h3>
                <p>With simple interest, RM1,000 at 5% earns RM50 every year because each calculation uses the original principal. With annual compounding, previous interest stays in the balance, so the interest earned grows over time.</p>
                <p class="note-callout"><strong>Remember:</strong> Compound interest is not automatically better for every product. Compare the rate, compounding schedule, fees, and account purpose.</p>
            </section>
            <section class="note-section">
                <h3>5. Worked example</h3>
                <p>Aiman invests RM1,000 at 10% compounded annually. After year 1, the balance is RM1,100. During year 2, he earns 10% of RM1,100, which is RM110.</p>
                <div class="formula">Year 2 balance = RM1,100 + RM110 = RM1,210</div>
                <p>Total interest over two years is RM210, which is RM10 more than the RM200 earned with simple interest at the same rate.</p>
            </section>
        </article>
        <% } else if (activeCourse == 1) { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course2-title">
            <h2 id="course2-title">Course 2: Calculating Compound Interest</h2>
            <section class="note-section">
                <h3>1. Annual compounding formula</h3>
                <div class="formula">A = P &times; (1 + r)<sup>t</sup></div>
                <p><strong>A</strong> is the future amount, <strong>P</strong> is the starting principal, <strong>r</strong> is the annual rate as a decimal, and <strong>t</strong> is time in years. To find interest, subtract the principal: <strong>I = A &minus; P</strong>.</p>
            </section>
            <section class="note-section">
                <h3>2. Convert percentages to decimals</h3>
                <p>Divide each percentage by 100 before using it in a formula.</p>
                <div class="table-wrap"><table><thead><tr><th scope="col">Annual rate</th><th scope="col">Decimal for formula</th></tr></thead><tbody>
                    <tr><td>3%</td><td>0.03</td></tr>
                    <tr><td>4%</td><td>0.04</td></tr>
                    <tr><td>5%</td><td>0.05</td></tr>
                    <tr><td>6%</td><td>0.06</td></tr>
                    <tr><td>10%</td><td>0.10</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>3. Worked example: annual compounding</h3>
                <p>RM1,000 is invested at 5% compounded annually for two years.</p>
                <div class="formula">A = 1,000 &times; (1.05)<sup>2</sup> = RM1,102.50</div>
                <p>The interest earned is RM1,102.50 &minus; RM1,000.00 = RM102.50. For comparison, simple interest would earn RM100 over the same two years.</p>
            </section>
            <section class="note-section">
                <h3>4. More frequent compounding</h3>
                <p>If the nominal annual rate is <em>r</em>, interest is compounded <em>m</em> times per year, and the investment lasts <em>t</em> years, use this formula:</p>
                <div class="formula">A = P &times; (1 + r/m)<sup>m &times; t</sup></div>
                <div class="table-wrap"><table><thead><tr><th scope="col">Frequency</th><th scope="col">Periods per year (m)</th><th scope="col">Period rate at 12% annual</th><th scope="col">Periods over 2 years</th></tr></thead><tbody>
                    <tr><td>Annually</td><td>1</td><td>12%</td><td>2</td></tr>
                    <tr><td>Quarterly</td><td>4</td><td>3%</td><td>8</td></tr>
                    <tr><td>Monthly</td><td>12</td><td>1%</td><td>24</td></tr>
                </tbody></table></div>
            </section>
            <section class="note-section">
                <h3>5. Worked example: monthly compounding</h3>
                <p>RM1,200 earns a 6% nominal annual rate compounded monthly for one year. The monthly rate is 0.06 &divide; 12 = 0.005.</p>
                <div class="formula">A = 1,200 &times; (1 + 0.06/12)<sup>12</sup> &asymp; RM1,274.01</div>
                <p>Interest is approximately RM74.01. At the same nominal rate with annual compounding, the balance would be RM1,272.00.</p>
                <p class="note-callout"><strong>Rounding:</strong> Keep full precision during the calculation and round the final monetary answer to two decimal places.</p>
            </section>
        </article>
        <% } else { %>
        <article class="lesson-note" id="course-content" aria-labelledby="course3-title">
            <h2 id="course3-title">Course 3: Applying Compound Interest</h2>
            <section class="note-section">
                <h3>1. Savings and borrowing</h3>
                <p><strong>Savings example:</strong> RM3,000 at 5% compounded annually for 3 years grows to about RM3,472.88.</p>
                <p><strong>Borrowing example:</strong> RM1,000 at 10% compounded annually with no repayments becomes RM1,210 after 2 years. Unpaid interest may be added to the balance and generate more interest, depending on the loan agreement.</p>
            </section>
            <section class="note-section">
                <h3>2. Compare account offers fairly</h3>
                <p>For RM1,000 at a nominal annual rate of 6% over one year, monthly compounding produces a slightly higher balance than annual compounding.</p>
                <div class="table-wrap"><table><thead><tr><th scope="col">Account</th><th scope="col">Method</th><th scope="col">Final balance</th></tr></thead><tbody>
                    <tr><td>A</td><td>6% compounded annually</td><td>RM1,060.00</td></tr>
                    <tr><td>B</td><td>6% compounded monthly</td><td>RM1,061.68</td></tr>
                </tbody></table></div>
                <p>The effective annual rate (EAR) expresses the actual annual growth caused by compounding:</p>
                <div class="formula">EAR = (1 + r/m)<sup>m</sup> &minus; 1</div>
                <p>At 6% compounded monthly, EAR is about 6.17%; at 6% compounded annually, it is 6%. Compare fees and account terms too.</p>
            </section>
            <section class="note-section">
                <h3>3. Find the initial deposit</h3>
                <p>If you know the future goal and want to find the starting principal, rearrange the annual formula:</p>
                <div class="formula">P = A &divide; (1 + r)<sup>t</sup></div>
                <p>To reach RM1,210 in two years at 10% compounded annually:</p>
                <div class="formula">P = 1,210 &divide; (1.10)<sup>2</sup> = RM1,000</div>
            </section>
            <section class="note-section">
                <h3>4. Why time matters</h3>
                <p>Compounding becomes more noticeable over longer periods because interest keeps being earned on an increasing balance. Growth may look slow at first, while the difference from simple interest expands over time.</p>
            </section>
            <section class="note-section">
                <h3>5. Mistakes to avoid</h3>
                <ul>
                    <li>For monthly compounding, divide the nominal annual rate by 12 to get the monthly rate.</li>
                    <li>For 3 years of monthly compounding, use 36 periods, not 3.</li>
                    <li>To calculate interest earned, subtract the principal from the future balance.</li>
                    <li>Remember that fees, taxes, changing rates, payment timing, and withdrawals can change real outcomes.</li>
                </ul>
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
                    <% if (activeCourse < 2) { %><p>You answered all 10 questions correctly. Continue to Course <%= activeCourse + 2 %> below.</p><% } else { %><p>You completed all three compound interest courses. Great work!</p><% } %>
                </div>
            <% } %>
            <% if (badgeAwarded) { %>
                <div class="completion" role="status" style="margin-top:18px;">
                    <h3>Badge unlocked: Compounding Champion</h3>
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
                <a class="back-link" href="Lesson2.aspx?course=1#course-top">&larr; Back to Course 1</a>
            <% } else if (questionLoadError == null && activeCourse == 2) { %>
                <a class="back-link" href="Lesson2.aspx?course=2#course-top">&larr; Back to Course 2</a>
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
                <a class="continue-button" href="Lesson2.aspx?course=<%= activeCourse + 2 %>#course-top">Go to Course <%= activeCourse + 2 %> &rarr;</a>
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
