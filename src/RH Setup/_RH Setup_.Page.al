page 50130 "RH Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "RH Setup";

    layout
    {
        area(Content)
        {
            group(Approval)
            {
                Caption = 'Approbation';

                field(Approver1; Rec.Approver1)
                {
                    ApplicationArea = all;
                }
                field(Approver2; Rec.Approver2)
                {
                    ApplicationArea = all;
                }
            }
            group(Souche)
            {
                field("No Candidat"; Rec."No Candidat")
                {
                    ApplicationArea = All;
                }
                field("No Candidature"; Rec."No Candidature")
                {
                    ApplicationArea = All;
                }
                field("No Cantrat"; Rec."No Contrat")
                {
                    ApplicationArea = All;
                }
                field("No Demande Rect"; Rec."No Demande Rect")
                {
                    ApplicationArea = All;
                }
                field("No Employe"; Rec."No Employe")
                {
                    ApplicationArea = All;
                }
                field("No Entretient Rect"; Rec."No Entretient Rect")
                {
                    ApplicationArea = All;
                }
                field("No Poste"; Rec."No Poste")
                {
                    ApplicationArea = All;
                }
                field("No Tableau Eval Rec"; Rec."No_TableauEvalRec")
                {
                    ApplicationArea = All;
                }
                field("Interview Invitation"; Rec."Interview Invitation No")
                {
                    ApplicationArea = All;
                }
                field("Mission Request No"; Rec."Mission Request No")
                {
                    ToolTip = 'Specifies the value of the Mission Request No field.', Comment = '%';
                }
                field("Mission Order No"; Rec."Mission Order No")
                {
                    ToolTip = 'Specifies the value of the Mission Order No field.', Comment = '%';
                }
                field("Mission Report No"; Rec."Mission Report No")
                {
                    ToolTip = 'Specifies the value of the Mission Report No field.', Comment = '%';
                }
                field("Mission Report Archive No"; Rec."Mission Report Archive No")
                {
                    ToolTip = 'Specifies the value of the Mission Report Archive No field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                trigger OnAction()
                begin
                end;
            }
        }
    }
    var
        myInt: Integer;
}
