page 50124 "Interview Application Line"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Interview Application Line";
    AutoSplitKey = true;
    InsertAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                ShowCaption = false;

                field("Line No"; Rec."Line No")
                {
                    ToolTip = 'Specifies the value of the N° ligne field.', Comment = '%';
                }
                field("Candidate No"; Rec."Candidate No")
                {
                    ToolTip = 'Specifies the value of the N° candidat field.', Comment = '%';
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
        area(processing)
        {
            action("Create Evaluation Card")
            {
                ApplicationArea = All;
                Caption = 'Nouvelle évaluation';
                Image = Card;

                trigger OnAction()
                begin
                    rec.VerifierDoublonEvaluation(rec);
                    rec.CreateAndShowNewEvaluations(Rec);
                end;
            }
        }
    }
    var myInt: Integer;
}
