report 50105 "Question Evaluation"
{
    ApplicationArea = All;
    Caption = 'Question Evaluation';
    UsageCategory = ReportsAndAnalysis;
    WordLayout = 'Layouts/QuestionsEvaluationLayout.docx'; // fichier Word à importer
    DefaultLayout = Word;

    dataset
    {
        dataitem(QuestionData; Questions)
        {
            column(QuestionNo; "Question No")
            {
            }
            column(QuestionText; "Question")
            {
            }
        }
    }
}
