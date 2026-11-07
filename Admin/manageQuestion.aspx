<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/siteMaster.master" CodeFile="manageQuestion.aspx.cs" Inherits="manageQuestion" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div>
        <div class="header">
            <h1>Admin</h1>
            <h3>Manage Questions</h3>
        </div>
        <div>
            <br />
            <h2>Question Table</h2>
            <p>&nbsp;Course:
                <asp:RadioButtonList ID="courseIdFilterRBL" runat="server" DataSourceID="SqlDataSource1" DataTextField="Title" DataValueField="CourseId" OnSelectedIndexChanged="courseIdFilterRBL_SelectedIndexChanged">
                </asp:RadioButtonList>
            </p>
            <p>
                <asp:Button ID="SearchButton" runat="server" OnClick="SearchButton_Click" Text="Search" class="custom-button" />
                <asp:Button ID="ResetFilterButton" runat="server" OnClick="ResetFilterButton_Click" Text="Reset" class="custom-button" />
            </p>
            <asp:GridView ID="QuestionTable" runat="server" AutoGenerateColumns="False" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" DataKeyNames="QuestionsID" DataSourceID="SqlDataSource2" Width="100%" AllowPaging="True" AllowSorting="True" OnSelectedIndexChanged="QuestionTable_SelectedIndexChanged">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="QuestionsID" HeaderText="QuestionsID" InsertVisible="False" ReadOnly="True" SortExpression="QuestionsID" />
                    <asp:BoundField DataField="QuestionText" HeaderText="QuestionText" SortExpression="QuestionText" />
                    <asp:BoundField DataField="OptionA" HeaderText="OptionA" SortExpression="OptionA" />
                    <asp:BoundField DataField="OptionB" HeaderText="OptionB" SortExpression="OptionB" />
                    <asp:BoundField DataField="OptionC" HeaderText="OptionC" SortExpression="OptionC" />
                    <asp:BoundField DataField="OptionD" HeaderText="OptionD" SortExpression="OptionD" />
                    <asp:BoundField DataField="Answer" HeaderText="Answer" SortExpression="Answer" />
                </Columns>
                <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
                <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
                <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
                <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
                <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#FFF1D4" />
                <SortedAscendingHeaderStyle BackColor="#B95C30" />
                <SortedDescendingCellStyle BackColor="#F1E5CE" />
                <SortedDescendingHeaderStyle BackColor="#93451F" />
            </asp:GridView>
            <br />
            <asp:Button ID="AddCardButton" runat="server" Text="Add" OnClick="AddCardButton_Click" class="custom-button" />
            <asp:Button ID="EditCardButton" runat="server" Text="Edit" OnClick="EditCardButton_Click" class="custom-button" />
            <asp:Button ID="DeleteQuestion" runat="server" Text="Delete" OnClick="DeleteQuestion_Click" class="custom-button" OnClientClick="return confirm('Do you want to delete this question?')" />
            <br />
            <br />
            
            <asp:Panel ID="AddQuestionCard" runat="server" CssClass ="card" BackColor="#CCFFFF" BorderColor="#66FFFF" BorderStyle="Solid" BorderWidth="4px" Visible="False">
                <asp:Label ID="AddUserCardTitle" runat="server" Text="Add Question" CssClass="center" Font-Bold="True" Font-Size="20pt"></asp:Label>
                <table border="0" style="width: 96%">
                    <tr>
                        <td class="right">Question</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddQuestionTextText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddQuestionText" runat="server" ControlToValidate="AddQuestionTextText" ErrorMessage="*Missing Question" ForeColor="Red" ValidationGroup="AddQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Option A</td>
                        <td>:</td>
                        <td style="width: 90%" class="left">
                            <asp:TextBox ID="AddQuestionAText" runat="server" BorderStyle="Solid" Width="70%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddQuestionA" runat="server" ControlToValidate="AddQuestionAText" ErrorMessage="*Missing Option A" ForeColor="Red" ValidationGroup="AddQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Option B</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddQuestionBText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddQuestionB" runat="server" ControlToValidate="AddQuestionBText" ErrorMessage="*Missing Option B" ForeColor="Red" ValidationGroup="AddQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Option C</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddQuestionCText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddQuestionC" runat="server" ControlToValidate="AddQuestionCText" ErrorMessage="*Missing Option C" ForeColor="Red" ValidationGroup="AddQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Option D</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="AddQuestionDText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_AddQuestionD" runat="server" ControlToValidate="AddQuestionDText" ErrorMessage="*Missing Option D" ForeColor="Red" ValidationGroup="AddQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Answer</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:RadioButtonList ID="AddQuestionAnswerRBL" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem>A</asp:ListItem>
                                <asp:ListItem>B</asp:ListItem>
                                <asp:ListItem>C</asp:ListItem>
                                <asp:ListItem>D</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:RequiredFieldValidator ID="valid_AddQuestionAnswer" runat="server" ControlToValidate="AddQuestionAnswerRBL" ErrorMessage="*Missing Answer" ForeColor="Red" ValidationGroup="AddQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">
                            <asp:Button ID="AddResetButton" runat="server" Text="Reset" OnClick="AddResetButton_Click" class="custom-button" />
                        </td>
                        <td></td>
                        <td class="left">
                            <asp:Button ID="AddSubmitButton" runat="server" Text="Submit" OnClick="AddSubmitButton_Click" ValidationGroup="AddQuestion" class="custom-button" OnClientClick="return confirm('Do you want to add new question?')" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>

            <asp:Panel ID="EditQuestionCard" runat="server" CssClass ="card" BackColor="#CCFFFF" BorderColor="#66FFFF" BorderStyle="Solid" BorderWidth="4px" Visible="False">
                <asp:Label ID="EditUserCardTitle" runat="server" Text="Edit Question" CssClass="center" Font-Bold="True" Font-Size="20pt"></asp:Label>
                <table border="0" style="width: 96%">
                    <tr>
                        <td class="auto-style1">Question ID</td>
                        <td class="auto-style2">:</td>
                        <td class="auto-style3">
                            <asp:TextBox ID="EditQuestionIdText" runat="server" Width="70%" BorderStyle="Solid" ReadOnly="True"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Question</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditQuestionTextText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_EditQuestionText" runat="server" ControlToValidate="EditQuestionTextText" ErrorMessage="*Missing Question" ForeColor="Red" ValidationGroup="EditQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Option A</td>
                        <td>:</td>
                        <td style="width: 90%" class="left">
                            <asp:TextBox ID="EditQuestionAText" runat="server" BorderStyle="Solid" Width="70%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_EditQuestionA" runat="server" ControlToValidate="EditQuestionAText" ErrorMessage="*Missing Option A" ForeColor="Red" ValidationGroup="EditQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Option B</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditQuestionBText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_EditQuestionB" runat="server" ControlToValidate="EditQuestionBText" ErrorMessage="*Missing Option B" ForeColor="Red" ValidationGroup="EditQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Option C</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditQuestionCText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_EditQuestionC" runat="server" ControlToValidate="EditQuestionCText" ErrorMessage="*Missing Option C" ForeColor="Red" ValidationGroup="EditQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Option D</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:TextBox ID="EditQuestionDText" runat="server" Width="70%" BorderStyle="Solid"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="valid_EditQuestionD" runat="server" ControlToValidate="EditQuestionDText" ErrorMessage="*Missing Option D" ForeColor="Red" ValidationGroup="EditQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">Answer</td>
                        <td>:</td>
                        <td style="width: 90%">
                            <asp:RadioButtonList ID="EditQuestionAnswerRBL" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem>A</asp:ListItem>
                                <asp:ListItem>B</asp:ListItem>
                                <asp:ListItem>C</asp:ListItem>
                                <asp:ListItem>D</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:RequiredFieldValidator ID="valid_EditQuestionAnswer" runat="server" ControlToValidate="EditQuestionAnswerRBL" ErrorMessage="*Missing Answer" ForeColor="Red" ValidationGroup="EditQuestion"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="right">
                            <asp:Button ID="EditResetButton" runat="server" Text="Reset" OnClick="EditResetButton_Click" class="custom-button" />
                        </td>
                        <td></td>
                        <td class="left">
                            <asp:Button ID="EditSubmitButton" runat="server" Text="Submit" OnClick="EditSubmitButton_Click" ValidationGroup="EditQuestion" class="custom-button" OnClientClick="return confirm('Do you want to edit this question?')" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </div>
    </div>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT c.CourseId, l.Name + ' : ' + c.Title AS Title FROM Course AS c LEFT OUTER JOIN Lesson AS l ON c.LessonId = l.LessonId">
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [QuestionsID], [QuestionText], [OptionA], [OptionB], [OptionC], [OptionD], [Answer] FROM [Question] WHERE ([CourseId] = @CourseId)">
        <SelectParameters>
            <asp:ControlParameter ControlID="courseIdFilterRBL" Name="CourseId" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style1 {
            text-align: right;
            height: 26px;
        }
        .auto-style2 {
            height: 26px;
        }
        .auto-style3 {
            width: 90%;
            height: 26px;
        }
    </style>
</asp:Content>
