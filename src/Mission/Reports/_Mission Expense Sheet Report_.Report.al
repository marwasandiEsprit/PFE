report 50109 "Mission Expense Sheet Report"
{
    ApplicationArea = All;
    Caption = 'Mission Expense Sheet Report';
    UsageCategory = ReportsAndAnalysis;
    WordLayout = 'MissionExpenseSheet.docx';
    DefaultLayout = Word;

    dataset
    {
        dataitem(MissionOrder; "Mission Order")
        {
            column(MissionRequestNo_MissionOrder; "Mission Request No")
            {
            }
            column(MissionOrderNo_MissionOrder; "Mission Order No")
            {
            }
            column(StartDate_MissionOrder; "Start Date")
            {
            }
            column(EndDate_MissionOrder; "End Date")
            {
            }
            column(RequesterFullName_MissionOrder; "Requester FullName")
            {
            }
            column(logo; CompanyInfo.Picture)
            {
            }
        }
        dataitem("Mission Expense Sheet"; "Mission Expense Sheet")
        {
            column(LineNo_MissionExpenseSheet; "Line No.")
            {
            }
            column(MissionOrderNo_MissionExpenseSheet; "Mission Order No.")
            {
            }
            column(Amount_MissionExpenseSheet; Amount)
            {
            }
            column(Description_MissionExpenseSheet; Description)
            {
            }
            column(ItemChargesNo_MissionExpenseSheet; "Item Charges No.")
            {
            }
            column(TotalAmount_MissionExpenseSheet; "Total Amount")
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
