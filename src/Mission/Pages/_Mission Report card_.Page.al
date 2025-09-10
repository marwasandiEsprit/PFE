page 50142 "Mission Report card"
{
    Caption = 'Compte rendu mission';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Mission Report";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Général';

                field("Report No."; Rec."Report No.")
                {
                    ToolTip = 'Specifies the value of the N° Compte Rendu field.', Comment = '%';
                }
                field("Mission Order No"; Rec."Mission Order No")
                {
                    ToolTip = 'Specifies the value of the N° Order de mission field.', Comment = '%';
                }
                field("Mission Type"; Rec."Mission Type")
                {
                    ToolTip = 'Specifies the value of the Mission Type field.', Comment = '%';
                }
                field("Requester No"; Rec."Requester No")
                {
                    ToolTip = 'Specifies the value of the N° Demandeur field.', Comment = '%';
                }
                field("Requester FullName"; Rec."Requester FullName")
                {
                    ToolTip = 'Specifies the value of the Nom et prénom field.', Comment = '%';
                }
                field("Report Date"; Rec."Report Date")
                {
                    ToolTip = 'Specifies the value of the Date Rédaction field.', Comment = '%';
                }
                field(Contents; Rec.Content)
                {
                    ToolTip = 'Specifies the value of the Contenu field.', Comment = '%';
                }
                field("Validation Status"; Rec."Validation Status")
                {
                    ToolTip = 'Specifies the value of the Statut de validation field.', Comment = '%';
                }
            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID"=const(Database::"Mission Report"), "No."=field("Report No.");
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(test)
            {
                Caption = 'test';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    Message('Methode 1 : %1', Customer.Count);
                //Message(StrSubstNo('Methode 2 : %1 %2', Database::Customer, Database::"Sales Header"));
                end;
            }
            action(SendApprovalRequest)
            {
                caption = 'Demander validation';
                Image = SendApprovalRequest;
                ToolTip = 'Demander validation du document.';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.SendApprovalMissionReport(rec);
                    Rec.SendApprovalMissionReportEmail(Rec);
                end;
            }
            action(CancelApprovalRequest)
            {
                caption = 'Annuler la demande de validation';
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    rec.CancelApprovalMissionReport(rec);
                end;
            }
            action(Approved)
            {
                ApplicationArea = All;
                Caption = 'Approuver';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;

                trigger OnAction()
                begin
                    Rec.PerformManualApprovedMissionReport(Rec);
                end;
            }
            action(Rejected)
            {
                ApplicationArea = All;
                Caption = 'Rejeter ';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Reject;

                trigger OnAction()
                begin
                    Rec.RejectMissionReport(rec);
                end;
            }
            action(ArchiveReport)
            {
                Caption = 'Archiver';
                Image = Archive;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    MissionReport: Record "Mission Report";
                begin
                    if Confirm('Voulez-vous archiver et supprimer ce compte rendu de mission ?\Cette action est irréversible.')then begin
                        MissionReport:=Rec;
                        if MissionReport.ArchiveMissionReport(rec)then CurrPage.Close();
                    //CurrPage.Update(false); // Ferme la page après suppression
                    end;
                end;
            }
        }
    }
}
