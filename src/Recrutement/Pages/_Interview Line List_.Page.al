page 50135 "Interview Line List"
{
    Caption = 'Ligne Entretien';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Interview Application Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Caption = 'Général';

                field("Interview No"; Rec."Interview No")
                {
                    ToolTip = 'Specifies the value of the N° entretien field.', Comment = '%';
                }
                field("Candidate No"; Rec."Candidate No")
                {
                    ToolTip = 'Specifies the value of the N° candidat field.', Comment = '%';
                }
                field("Candidate First Name"; Rec."Candidate First Name")
                {
                    ToolTip = 'Specifies the value of the Prenom candidat field.', Comment = '%';
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                    ToolTip = 'Specifies the value of the Nom candidat field.', Comment = '%';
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
    var myInt: Integer;
}
