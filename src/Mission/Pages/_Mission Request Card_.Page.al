page 50109 "Mission Request Card"
{
    ApplicationArea = All;
    Caption = 'Fiche Demande de mission';
    PageType = Card;
    SourceTable = "Mission Request";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Général';

                field("Mission Request No"; Rec."Mission Request No")
                {
                    Editable = false;
                    Caption = 'N° Demande';
                    ToolTip = 'Specifies the value of the N° Demande field.', Comment = '%';
                }
                field("Requester No"; Rec."Requester No")
                {
                    ShowMandatory = true;
                    Caption = 'N° Demandeur';
                    ToolTip = 'Specifies the value of the N° Demandeur field.', Comment = '%';
                }
                field("Requester FullName"; Rec."Requester FullName")
                {
                    Editable = false;
                    ShowMandatory = true;
                    Caption = 'Nom et Prénom';
                }
                field("Mission Request Date"; Rec."Mission Request Date")
                {
                    ShowMandatory = true;
                    Caption = 'Date Demande';
                    ToolTip = 'Specifies the value of the Date Demande field.', Comment = '%';
                }
                field("Request Status"; Rec."Request Status")
                {
                    caption = 'Statut';
                    ToolTip = 'Specifies the value of the Request Status field.', Comment = '%';
                }
                field("Reject Reason"; Rec."Reject Reason")
                {
                    Caption = 'Motif de rejet';
                    ToolTip = 'Specifies the value of the Motif de rejet field.', Comment = '%';
                }
            }
            group("Mission Order Information")
            {
                Caption = 'Information ordre mission';

                field("Mission Purpose"; Rec."Mission Purpose")
                {
                    ShowMandatory = true;
                    caption = 'Objet Mission';
                    ToolTip = 'Specifies the value of the Objet Mission field.', Comment = '%';
                }
                field("Mission Type"; Rec."Mission Type")
                {
                    ToolTip = 'Specifies the value of the Mission Type field.', Comment = '%';
                }
                field("Mission Location"; Rec."Mission Location")
                {
                    ShowMandatory = true;
                    Caption = 'Lieu Mission';
                    ToolTip = 'Specifies the value of the Lieu Mission field.', Comment = '%';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ShowMandatory = true;
                    Caption = 'Date Début';
                    ToolTip = 'Specifies the value of the Date Début field.', Comment = '%';
                }
                field("End Date"; Rec."End Date")
                {
                    ShowMandatory = true;
                    Caption = 'Date Fin';
                    ToolTip = 'Specifies the value of the Date Fin field.', Comment = '%';
                }
            }
            part("employeeLine"; "Employee Line")
            {
                caption = 'Ligne empolyé';
                SubPageLink = "Mission Request No"=field("Mission Request No");
            }
            part("Equipment"; "EquipmentLine")
            {
                Caption = 'Ligne équipement';
                SubPageLink = "Mission Request No"=field("Mission Request No");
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
                    RunReport(REPORT::ReportMissionRequest, Rec."Mission Request No");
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
                    Rec.PerformMannalReleaseMissionRequest(Rec);
                end;
            }
            action(SendApprovalRequest)
            {
                caption = 'demander d’approbation';
                Image = SendApprovalRequest;
                ToolTip = 'Demander l’approbation du document.';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.SendApprovalMissionRequest(rec);
                    Rec.SendApprovalRequestEmail(Rec);
                end;
            }
            action(CancelApprovalRequest)
            {
                caption = 'Annuler la demande d’approbation';
                Image = CancelApprovalRequest;
                ToolTip = 'Cancel the approval request.';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    rec.CancelApprovalMissionRequest(rec);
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
                    Rec.PerformManualApprovedMissionRequest(Rec);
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
                    Rec.RejectMissionRequest(rec);
                    ;
                end;
            }
            action(CreateNewMissionOrder)
            {
                ApplicationArea = All;
                Caption = 'Créer ordre de mission ';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Card;

                trigger OnAction()
                begin
                    Rec.CreateAndShowNewMissionOrdre(rec);
                    ;
                end;
            }
        }
    }
    procedure RunReport(ReportNumber: Integer; demandeMissionNumber: Code[20])
    var
        DemandeMisiion: Record "Mission Request";
    begin
        DemandeMisiion.SetRange("Mission Request No", demandeMissionNumber);
        REPORT.RunModal(ReportNumber, true, true, DemandeMisiion);
    end;
}
