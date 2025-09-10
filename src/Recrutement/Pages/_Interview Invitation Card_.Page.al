page 50133 "Interview Invitation Card"
{
    Caption = 'Fiche de convocation à un entretien';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = " Interview Invitation";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Général';

                field("Invitation No."; Rec."Invitation No.")
                {
                    ToolTip = 'Specifies the value of the Invitation No. field.', Comment = '%';
                }
                field("Interview No."; Rec."Interview No.")
                {
                    ToolTip = 'Specifies the value of the N° field.', Comment = '%';
                }
                field("Interview Date"; Rec."Interview Date")
                {
                    ToolTip = 'Specifies the value of the Date entretien field.', Comment = '%';
                }
                field("Interview Time"; Rec."Interview Time")
                {
                    ToolTip = 'Specifies the value of the Heure entretien field.', Comment = '%';
                }
                field("Request No"; Rec."Request No")
                {
                    ToolTip = 'Specifies the value of the N° demande de recrutement field.', Comment = '%';
                }
                field("Position No"; Rec."Position No")
                {
                    ToolTip = 'Specifies the value of the N° poste field.', Comment = '%';
                }
                field("Position Title"; Rec."Position Title")
                {
                    ToolTip = 'Specifies the value of the Titre de poste field.', Comment = '%';
                }
            }
            group("Candidate Information")
            {
                Caption = 'Inforamtion de candidat';

                field("Candidate No"; Rec."Candidate No")
                {
                    ToolTip = 'Specifies the value of the N° field.', Comment = '%';
                }
                field(CIN; Rec.CIN)
                {
                    ToolTip = 'Specifies the value of the CIN field.', Comment = '%';
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                    ToolTip = 'Specifies the value of the Nom candidat field.', Comment = '%';
                }
                field("Candidate First Name"; Rec."Candidate First Name")
                {
                    ToolTip = 'Specifies the value of the Prenom candidat field.', Comment = '%';
                }
                field(Email; Rec.Email)
                {
                    ToolTip = 'Specifies the value of the Adresse e-mail field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(InterviewInvitationRepot)
            {
                Caption = 'Imprimer';
                Image = Print;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';

                trigger OnAction()
                begin
                    RunReport(REPORT::"Interview Invitation Report", rec."Invitation No.");
                end;
            }
            action(EmailConvocation)
            {
                Caption = 'Envoyer par e-mail';
                Image = Email;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';

                trigger OnAction()
                begin
                    rec.SendInterviewEmail(Rec);
                end;
            }
        }
    }
    var myInt: Integer;
    procedure RunReport(ReportNumber: Integer; InvitationNumber: Code[20])
    var
        invitation: Record " Interview Invitation";
    begin
        invitation.SetRange("Invitation No.", InvitationNumber);
        REPORT.RunModal(ReportNumber, true, true, invitation);
    end;
}
