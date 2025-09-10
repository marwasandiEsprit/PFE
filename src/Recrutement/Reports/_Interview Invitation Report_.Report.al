report 50104 "Interview Invitation Report"
{
    ApplicationArea = All;
    Caption = 'Interview Invitation Report';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Word;
    WordLayout = 'Invitation Report.docx';

    dataset
    {
        dataitem(InterviewInvitation; " Interview Invitation")
        {
            column(InvitationNo; "Invitation No.")
            {
            }
            column(InterviewNo; "Interview No.")
            {
            }
            column(InterviewDate; "Interview Date")
            {
            }
            column(InterviewTime; "Interview Time")
            {
            }
            column(PositionTitle; "Position Title")
            {
            }
            column(CIN; CIN)
            {
            }
            column(CandidateName; "Candidate Name")
            {
            }
            column(CandidateFirstName; "Candidate First Name")
            {
            }
            column(Email; Email)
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
