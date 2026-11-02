<%@ Page Language="C#" MasterPageFile="~/siteMaster.master"%>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <%--
    <title>Learning Resources</title>
    --%>

    <style>
        * { box-sizing: border-box; }
        body { font-family: Arial, sans-serif; margin: 0; min-height: 100vh; background: #f4f7fb; color: #243247; }
        main { max-width: 1280px; margin: 36px auto; padding: 36px; background: white; border-radius: 12px; box-shadow: 0 4px 18px #17365d18; }
        .page-heading { text-align: center; margin-bottom: 28px; }
        h1 { color: #1e5b91; margin: 0 0 8px; } .page-heading p { margin: 0; color: #607086; }
        h2 { font-size: 1.1rem; color: #31435a; margin: 26px 0 12px; }
        .cards { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 18px; }
        a.card { min-height: 150px; display: flex; flex-direction: column; justify-content: space-between; padding: 18px; background: #eef6ff; border: 1px solid #cfe2f5; border-radius: 8px; color: #174f80; text-decoration: none; transition: background .15s, transform .15s, box-shadow .15s; }
        .cards a.card { min-height: 210px; }
        a.card:hover { background: #dceeff; transform: translateY(-2px); box-shadow: 0 6px 14px #17365d18; }
        .card-type { color: #6a8199; font-size: .75rem; font-weight: bold; letter-spacing: .08em; text-transform: uppercase; }
        .card-title { display: block; margin: 10px 0 6px; font-size: 1.1rem; }
        .card-description { color: #52677f; font-size: .9rem; line-height: 1.45; }
        .card-link { margin-top: 14px; font-size: .85rem; font-weight: bold; }
        a.progress-card { min-height: 104px; margin-top: 18px; flex-direction: row; align-items: center; }
        .progress-card .card-link { margin: 0 0 0 20px; white-space: nowrap; }
        .actions { margin-top: 24px; text-align: right; }
        .button { display: inline-block; padding: 12px 16px; background: #1e5b91; border: 1px solid #1e5b91; border-radius: 8px; color: white; text-decoration: none; }
        .button:hover { background: #174f80; }
        @media (max-width: 800px) { main { margin: 20px; } .cards { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
        @media (max-width: 520px) { main { margin: 12px; padding: 20px; } .cards { grid-template-columns: 1fr; gap: 12px; } a.card, a.card:nth-child(n) { min-height: 140px; } a.progress-card { min-height: 140px; flex-direction: column; align-items: flex-start; } .progress-card .card-link { margin: 14px 0 0; } .actions { text-align: left; } }
    </style>

    <div class="learning-resource-page">
        <main>
            <header class="page-heading">
                <h1>Learning Resources</h1>
                <p>Choose a lesson to explore and build your understanding.</p>
            </header>
            <h2>Explore lessons</h2>
            <div class="cards">
                <a class="card" href="Lesson1.aspx"><span><span class="card-type">Lesson 1</span><strong class="card-title">Introduction to Simple Interest</strong><span class="card-description">Learn how interest works and calculate how principal, rate, and time affect savings.</span></span><span class="card-link">Open lesson &rarr;</span></a>
                <a class="card" href="Lesson2.aspx"><span><span class="card-type">Lesson 2</span><strong class="card-title">Compound Interest</strong><span class="card-description">Explore how interest earns interest and calculate future balances.</span></span><span class="card-link">Open lesson &rarr;</span></a>
                <a class="card" href="Lesson3.aspx"><span><span class="card-type">Lesson 3</span><strong class="card-title">Growing Savings with Monthly Deposits</strong><span class="card-description">See how regular contributions and compound growth build savings over time.</span></span><span class="card-link">Open lesson &rarr;</span></a>
                <a class="card" href="Lesson4.aspx"><span><span class="card-type">Lesson 4</span><strong class="card-title">Future Value</strong><span class="card-description">Estimate how money may grow and plan toward a future savings goal.</span></span><span class="card-link">Open lesson &rarr;</span></a>
            </div>
            <a class="card progress-card" href="Progress.aspx"><span><span class="card-type">Your learning</span><strong class="card-title">Progress</strong><span class="card-description">See how far you have come.</span></span><span class="card-link">View progress &rarr;</span></a>
        </main>
    </div>
</asp:Content>