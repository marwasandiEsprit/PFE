page 50117 "Recruitment Request Card"
{
    caption = 'Fiche demande de recrutement';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Recruitment Request";

    layout
    {
        area(Content)
        {
            group(General)
            {
                caption = 'Général';

                field("Request No"; Rec."Request No")
                {
                    Caption = 'N°';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the IDDemandeRec field.', Comment = '%';
                    Editable = false;
                    ShowMandatory = true;
                }
                field("Position No"; Rec."Position No")
                {
                    caption = 'N° poste';
                    ToolTip = 'Specifies the value of the IdPoste field.', Comment = '%';
                    ShowMandatory = true;
                }
                field("Position Title"; Rec."Position Title")
                {
                    caption = 'Titre de poste';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TitrePoste field.', Comment = '%';
                    ShowMandatory = true;
                    Editable = false;
                }
                field("Position Description"; Rec."Position Description")
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DescroptionPoste field.', Comment = '%';
                    Editable = false;
                }
                field("Request Date"; Rec."Request Date")
                {
                    Caption = 'Date de demande ';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DateDemandeRec field.', Comment = '%';
                    ShowMandatory = true;
                }
                field("Request Type"; Rec."Request Type")
                {
                    Caption = 'Type de recrutement';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TypeRec field.', Comment = '%';
                    ShowMandatory = true;
                }
                field(NbPostes; Rec."Number of Position")
                {
                    caption = 'Nombre de poste';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NbPostes field.', Comment = '%';
                    ShowMandatory = true;
                }
                field(SDR; Rec.SDR)
                {
                    caption = 'budgetise ';
                    ToolTip = 'Specifies the value of the Statut demande recutement field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Etat demande recrutement field.', Comment = '%';
                }
                field("Reject Reason"; Rec."Reject Reason")
                {
                    ToolTip = 'Specifies the value of the Motif field.', Comment = '%';
                }
            // field(TestDF; Rec.TestDF)
            // {
            // }
            }
            part("Request Line"; "Request Line")
            {
                ApplicationArea = All;
                SubPageLink = "Request No"=field("Request No");
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("RequestRecruitmentReport")
            {
                Caption = 'Imprimer';
                Image = "Report";
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';

                trigger OnAction()
                begin
                    RunReport(REPORT::"Request Report", Rec."Request No");
                end;
            }
            action(Release)
            {
                Caption = 'Lancer';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.PerformManualRelease(Rec);
                end;
            }
            action(Reopen)
            {
                Caption = 'Rouvrir';
                Image = ReOpen;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.PerformManualReopen(Rec);
                end;
            }
            action(SendApprovalRequest)
            {
                caption = 'Demander l''approbation';
                Image = SendApprovalRequest;
                ToolTip = 'Demander l''approbation du document.';

                trigger OnAction()
                begin
                    Rec.SendApprovalRequest(Rec);
                    Rec.SendApprovalRequestEmail(Rec);
                end;
            }
            action(CancelApprovalRequest)
            {
                caption = 'Annuler la demande d’approbation';
                Image = CancelApprovalRequest;
                ToolTip = 'Cancel the approval request.';

                trigger OnAction()
                begin
                    rec.CancelApprovalRequest(Rec);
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
                    Rec.RejectJobRequest(Rec);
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
                    Rec.PerformManualApproved(Rec);
                end;
            }
            action("Redeployment candidate Table")
            {
                ApplicationArea = All;
                caption = 'Candidater';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = List;

                // RunObject = page "Application List";
                // RunPageLink = "Request No" = field("Request No");
                trigger OnAction()
                begin
                    rec.ShowListApplication(rec);
                end;
            }
            action("Create Interview")
            {
                ApplicationArea = All;
                Caption = 'Créer Entretien';
                Image = Card;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.CreateAndShowNewInterview(rec);
                end;
            }
        }
    }
    // action(Test)
    // {
    //     caption = 'Test';
    //     Promoted = true;
    //     PromotedCategory = Process;
    //     PromotedIsBig = true;
    //     ApplicationArea = All;
    //     trigger OnAction()
    //     begin
    //         Message('%1', CalcDate(Rec.TestDF, Today));
    //     end;
    // }
    // trigger OnNewRecord(BelowxRec: Boolean)
    // begin
    //     Rec.Status := Status::Open;
    // end;
    procedure RunReport(ReportNumber: Integer; demandeNumber: Code[20])
    var
        Demande: Record "Recruitment Request";
    begin
        Demande.SetRange("Request No", demandeNumber);
        REPORT.RunModal(ReportNumber, true, true, Demande);
    end;
}
