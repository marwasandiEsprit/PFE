report 50106 "Report Employmenet Contract"
{
    ApplicationArea = All;
    Caption = 'Contrat de travail';
    UsageCategory = ReportsAndAnalysis;
    WordLayout = 'EmploymentContract.docx';
    DefaultLayout = Word;

    dataset
    {
        dataitem(Employee; Employee)
        {
            column(CIN; CIN)
            {
            }
            column(FirstName; "First Name")
            {
            }
            column(LastName; "Last Name")
            {
            }
            column(City; City)
            {
            }
            column(Address; Address)
            {
            }
            column(BirthDate; "Birth Date")
            {
            }
            column(JobTitle; "Job Title")
            {
            }
            column(EmploymentDate; "Employment Date")
            {
            }
            column(TerminationDate; "Termination Date")
            {
            }
            column(Marital_Status; "Marital Status")
            {
            }
            column(Employement_Contact_Date; "Employement Contact Date")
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
