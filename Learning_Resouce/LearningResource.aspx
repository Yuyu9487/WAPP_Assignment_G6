
<%@ Page Language="C#" MasterPageFile="~/siteMaster.master" ResponseEncoding="utf-8" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        * {
            box-sizing: border-box;
        }

        .learning-resource-page {
            font-family: Arial, sans-serif;
            color: #243247;
            background: #f4f7fb;
            padding: 28px;
            min-height: calc(100vh - 65px);
        }

        .learning-resource-page main {
            max-width: 1100px;
            margin: 0 auto;
            padding: 42px;
            background: white;
            border-radius: 14px;
            box-shadow: 0 8px 28px #17365d12;
        }

        .page-heading {
            text-align: center;
            margin-bottom: 28px;
        }

        .page-heading h1 {
            color: #1e5b91;
            margin: 0 0 8px;
        }

        .page-heading p {
            margin: 0;
            color: #607086;
        }

        .learning-resource-page h2 {
            font-size: 1.1rem;
            color: #31435a;
            margin: 26px 0 12px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 18px;
        }

        .learning-resource-page a.card {
            min-height: 210px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 18px;
            background: #eef6ff;
            border: 1px solid #cfe2f5;
            border-radius: 8px;
            color: #174f80;
            text-decoration: none;
            transition: background .15s, transform .15s, box-shadow .15s;
        }

        .learning-resource-page a.card:hover {
            background: #dceeff;
            transform: translateY(-2px);
            box-shadow: 0 6px 14px #17365d18;
        }

        .card-type {
            color: #6a8199;
            font-size: .75rem;
            font-weight: bold;
            letter-spacing: .08em;
            text-transform: uppercase;
        }

        .card-title {
            display: block;
            margin: 10px 0 6px;
            font-size: 1.1rem;
        }

        .card-description {
            display: block;
            color: #52677f;
            font-size: .9rem;
            line-height: 1.45;
        }

        .card-link {
            display: block;
            margin-top: 14px;
            font-size: .85rem;
            font-weight: bold;
        }

        @media (max-width: 800px) {
            .learning-resource-page {
                padding: 20px;
            }

            .learning-resource-page main {
                padding: 30px;
            }

            .cards {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 520px) {
            .learning-resource-page {
                padding: 14px;
            }

            .learning-resource-page main {
                padding: 22px;
            }

            .cards {
                grid-template-columns: 1fr;
                gap: 12px;
            }

            .learning-resource-page a.card {
                min-height: 140px;
            }
        }
    </style>

    <div class="learning-resource-page">

        <main>

            <header class="page-heading">
                <h1>Learning Resources</h1>
                <p>
                    Choose a lesson to explore and build your understanding.
                </p>
            </header>

            <h2>Explore lessons</h2>

            <div class="cards">

                <!-- LESSON 1 -->
                <a class="card" href="Lesson1.aspx">
                    <span>
                        <span class="card-type">Lesson 1</span>

                        <strong class="card-title">
                            Introduction to Simple Interest
                        </strong>

                        <span class="card-description">
                            Learn how interest works and calculate how
                            principal, rate, and time affect savings.
                        </span>
                    </span>

                    <span class="card-link">
                        Open lesson &rarr;
                    </span>
                </a>

                <!-- LESSON 2 -->
                <a class="card" href="Lesson2.aspx">
                    <span>
                        <span class="card-type">Lesson 2</span>

                        <strong class="card-title">
                            Compound Interest
                        </strong>

                        <span class="card-description">
                            Explore how interest earns interest
                            and calculate future balances.
                        </span>
                    </span>

                    <span class="card-link">
                        Open lesson &rarr;
                    </span>
                </a>

                <!-- LESSON 3 -->
                <a class="card" href="Lesson3.aspx">
                    <span>
                        <span class="card-type">Lesson 3</span>

                        <strong class="card-title">
                            Growing Savings with Monthly Deposits
                        </strong>

                        <span class="card-description">
                            See how regular contributions and compound growth
                            build savings over time.
                        </span>
                    </span>

                    <span class="card-link">
                        Open lesson &rarr;
                    </span>
                </a>

                <!-- LESSON 4 -->
                <a class="card" href="Lesson4.aspx">
                    <span>
                        <span class="card-type">Lesson 4</span>

                        <strong class="card-title">
                            Future Value
                        </strong>

                        <span class="card-description">
                            Estimate how money may grow and plan toward
                            a future savings goal.
                        </span>
                    </span>

                    <span class="card-link">
                        Open lesson &rarr;
                    </span>
                </a>

            </div>

        </main>

    </div>

</asp:Content>
