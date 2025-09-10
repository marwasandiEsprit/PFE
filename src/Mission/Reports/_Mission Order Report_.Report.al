report 50108 "Mission Order Report"
{
    ApplicationArea = All;
    Caption = 'Mission Order Report';
    UsageCategory = ReportsAndAnalysis;
    WordLayout = 'Mission Order Report.docx';
    DefaultLayout = Word;

    dataset
    {
        dataitem(MissionOrder; "Mission Order")
        {
            column(MissionOrderNo; "Mission Order No")
            {
            }
            column(MissionRequestNo; "Mission Request No")
            {
            }
            column(MissionType; "Mission Type")
            {
            }
            column(RequesterFullName; "Requester FullName")
            {
            }
            column(RequesterNo; "Requester No")
            {
            }
            column(StartDate; "Start Date")
            {
            }
            column(MissionLocation; "Mission Location")
            {
            }
            column(EndDate; "End Date")
            {
            }
            column(logo; CompanyInfo.Picture)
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
    var CompanyInfo: Record "Company Information";
}
