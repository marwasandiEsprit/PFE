report 50103 EvaluationCardCandidateReport
{
    ApplicationArea = All;
    Caption = 'EvaluationCardCandidateReport';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Word;
    WordLayout = 'Evaluation Card Report.docx';

    dataset
    {
        dataitem(EvaluationTable; "Evaluation Table")
        {
            column(EvaluationNo; "Evaluation No")
            {
            }
            column(EvaluationDate; "Evaluation Date")
            {
            }
            column(PositionNo; "Position No")
            {
            }
            column(PositionTitle; "Position Title")
            {
            }
            column(CandidateNo; "Candidate No")
            {
            }
            column(CIN; CIN)
            {
            }
            column(CandidateFirstName; "Candidate First Name")
            {
            }
            column(CandidateName; "Candidate Name")
            {
            }
            column(Email; Email)
            {
            }
            column(CandidateStatus; "Candidate Status")
            {
            }
            column(TestResult; "Test Result")
            {
            }
            column(Note; Note)
            {
            }
            column(TechnicalSkills; "Technical Skills")
            {
            }
            column(SoftSkils; "Soft Skils")
            {
            }
            column(logo; CompanyInfo.Picture)
            {
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
        trigger OnInit()
        begin
            if CompanyInfo.Get()then begin
                CompanyInfo.CalcFields(Picture);
            end;
        end;
    }
    var myint: Integer;
    CompanyInfo: Record "Company Information"; //declaration logo 
}
