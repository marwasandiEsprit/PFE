report 50107 ReportMissionRequest
{
    ApplicationArea = All;
    Caption = 'Report Mission Request';
    UsageCategory = ReportsAndAnalysis;
    WordLayout = 'Mission Request.docx';
    DefaultLayout = word;

    dataset
    {
        dataitem(MissionRequest; "Mission Request")
        {
            column(MissionRequestNo; "Mission Request No")
            {
            }
            column(MissionRequestDate; "Mission Request Date")
            {
            }
            column(MissionPurpose; "Mission Purpose")
            {
            }
            column(MissionLocation; "Mission Location")
            {
            }
            column(MissionType; "Mission Type")
            {
            }
            column(RequesterFullName; "Requester FullName")
            {
            }
            column(EndDate; "End Date")
            {
            }
            column(StartDate; "Start Date")
            {
            }
            column(RequesterNo; "Requester No")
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
