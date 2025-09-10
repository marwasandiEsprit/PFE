page 50123 "Application List"
{
    Caption = 'Liste Candidature';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Application;
    DelayedInsert = true;
    PopulateAllFields = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                ShowCaption = false;

                field("Request No"; Rec."Request No")
                {
                    caption = 'N° Demande';
                    ToolTip = 'Specifies the value of the N° Demande field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Candidate No"; Rec."Candidate No")
                {
                    Caption = 'N° candidat';
                    ToolTip = 'Specifies the value of the N° candidat field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(CIN; Rec.CIN)
                {
                    Caption = 'CIN';
                    ToolTip = 'Specifies the value of the CIN field.', Comment = '%';
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                    Caption = 'Nom candidat';
                    ToolTip = 'Specifies the value of the Nom candidat field.', Comment = '%';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Candidate First Name"; Rec."Candidate First Name")
                {
                    Caption = 'Prenom candidat';
                    ToolTip = 'Specifies the value of the Prenom candidat field.', Comment = '%';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part("Application FactBox"; "Application FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Request No"=field("Request No"), "Candidate No"=field("Candidate No");
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Candidate Reclassification Table")
            {
                Caption = 'Imprimer';
                Image = Print;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';

                trigger OnAction()
                begin
                    RunReport(Report::CandidatureReport, Rec."Request No");
                end;
            }
            action(Email)
            {
                Caption = 'Envoyer par e-mail';
                Image = Email;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';

                trigger OnAction()
                begin
                end;
            }
        }
    }
    var // RequestNoCurrent: Code[20];
    // trigger OnNewRecord(BelowxRec: Boolean)
    // begin
    //     if RequestNoCurrent <> '' then
    //         Rec."Request No" := RequestNoCurrent;
    // end;
    // procedure PassRequestNo(RequestNo: Code[20])
    // begin
    //     RequestNoCurrent := RequestNo;
    // end;
    procedure RunReport(ReportNumber: Integer; CandidatesNumber: Code[20])
    var
        Application: Record Application;
    begin
        Application.SetRange("Request No", CandidatesNumber);
        REPORT.RunModal(ReportNumber, true, true, Application);
    end;
}
