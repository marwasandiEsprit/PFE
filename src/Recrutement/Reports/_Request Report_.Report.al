report 50101 "Request Report"
{
    ApplicationArea = All;
    Caption = 'Rapport de recrutement ';
    UsageCategory = ReportsAndAnalysis;
    WordLayout = 'Request Report.docx';
    DefaultLayout = Word;

    dataset
    {
        dataitem("Recruitment Request"; "Recruitment Request")
        {
            column(RequestNo_DemandeRec; "Request No")
            {
            }
            column(PositionNo_DemandeRec; "Position No")
            {
            }
            column(PositionTitle_DemandeRec; "Position Title")
            {
            }
            column(PositionDescription_DemandeRec; "Position Description")
            {
            }
            column(NumberofPosition_DemandeRec; "Number of Position")
            {
            }
            column(RequestDate_DemandeRec; "Request Date")
            {
            }
            column(Type_DemandeRec; "Request Type")
            {
            }
            column(logo; CompanyInfo.Picture)
            {
            }
            column(Signature_DG; "Signature DG")
            {
            }
            trigger OnAfterGetRecord()
            begin
                // Masquer l'image si statut ≠ Approved
                if "Recruitment Request".Status <> "Recruitment Request".Status::Approved then Clear("Recruitment Request"."Signature DG");
            end;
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
    var CompanyInfo: Record "Company Information"; //declaration logo 
}
