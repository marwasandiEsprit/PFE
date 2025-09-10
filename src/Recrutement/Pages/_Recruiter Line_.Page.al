page 50131 "Recruiter Line"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Recruiter Line";
    AutoSplitKey = true;
    Caption = 'Ligne recruteur';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Caption = 'Ligne recruteur';

                field("Recruiter No"; Rec."Recruiter No")
                {
                    Caption = 'N° recruteur';
                    ToolTip = 'Specifies the value of the Nom field.', Comment = '%';
                }
                // field("Full Name"; Rec."Full Name")
                // {
                //     Caption = 'Nom et Prénom';
                //     ToolTip = 'Specifies the value of the Full Name field.', Comment = '%';
                // }
                field(Status; Rec.Status)
                {
                    Caption = 'Statut';
                    ToolTip = 'Specifies the value of the Statut field.', Comment = '%';
                }
                field("Reject Reason"; Rec."Reject Reason")
                {
                    ShowMandatory = true;
                    ToolTip = 'Specifies the value of the Motif de rejet field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(SendApprovalRequest)
            {
                caption = 'Demander l''approbation';
                Image = SendApprovalRequest;
                ToolTip = 'Demander l''approbation du document.';

                trigger OnAction()
                var
                    EntretienRec: Record Interview;
                begin
                    // Mettre à jour le statut de la ligne
                    Rec.SendApprovalInterview(Rec);
                    // Charger l'entretien lié à cette ligne
                    if not EntretienRec.Get(Rec."Interview No.")then Error('Entretien %1 introuvable.', Rec."Interview No.");
                    // Envoyer l'e-mail
                    Rec.SendApprovalInterviewEmail(EntretienRec);
                end;
            }
            action(CancelApprovalRequest)
            {
                caption = 'Annuler la demande d’approbation';
                Image = CancelApprovalRequest;
                ToolTip = 'Cancel the approval request.';

                trigger OnAction()
                begin
                    rec.CancelApprovalInterview(Rec);
                end;
            }
            action(Approved)
            {
                ApplicationArea = All;
                Caption = 'Approuver';
                Image = Approve;

                trigger OnAction()
                begin
                    Rec.PerformManualApproved(Rec);
                end;
            }
            action(Rejected)
            {
                ApplicationArea = All;
                Caption = 'Rejeter ';
                Image = Reject;

                trigger OnAction()
                begin
                    Rec.RejectJobRequest(Rec);
                end;
            }
        }
    }
}
