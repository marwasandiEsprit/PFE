page 50134 "Interview Invitation List"
{
    Caption = 'Liste des convocations';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = " Interview Invitation";
    CardPageId = "Interview Invitation Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                ShowCaption = false;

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
                field("Position Title"; Rec."Position Title")
                {
                    ToolTip = 'Specifies the value of the Titre de poste field.', Comment = '%';
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                    ToolTip = 'Specifies the value of the Nom candidat field.', Comment = '%';
                }
                field("Candidate First Name"; Rec."Candidate First Name")
                {
                    ToolTip = 'Specifies the value of the Prenom candidat field.', Comment = '%';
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
                Caption = 'Report';
                Image = "Report";
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';
                RunObject = Report "Interview Invitation Report";
            }
        }
    }
}
