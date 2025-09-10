report 50102 CandidatureReport
{
    ApplicationArea = All;
    Caption = 'CandidatureReport';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Word;
    WordLayout = 'Application Report.docx';

    dataset
    {
        dataitem(Application; Application)
        {
            RequestFilterFields = "Request No";

            column(RequestNo; "Request No")
            {
            }
            column(CandidateNo; "Candidate No")
            {
            }
            column(CandidateFirstName; "Candidate First Name")
            {
            }
            column(CandidateName; "Candidate Name")
            {
            }
            column(Formation; Formation)
            {
            }
            column(Experience; Experience)
            {
            }
            column(TechnicalSkills; "Technical Skills")
            {
            }
            column(CIN_Application; CIN)
            {
            }
            column(Email_Application; Email)
            {
            }
            column(Phone_Application; Phone)
            {
            }
            column(logo; CompanyInfo.Picture)
            {
            }
            trigger OnAfterGetRecord()
            begin
            //Message(Application."Candidate Name");
            end;
        }
        dataitem("Recruitment Request"; "Recruitment Request")
        {
            column(PositionTitle_RecruitmentRequest; "Position Title")
            {
            }
            column(RequestDate_RecruitmentRequest; "Request Date")
            {
            }
        }
    }
    requestpage
    {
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
