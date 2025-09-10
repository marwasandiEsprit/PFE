page 50110 "Position card"
{
    Caption = 'Fiche de poste';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Position;

    layout
    {
        area(Content)
        {
            group(General)
            {
                caption = 'Général';

                field("Position No"; Rec."Position No")
                {
                    Caption = 'N°';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Position Title"; Rec."Position Title")
                {
                    ApplicationArea = All;
                    Caption = 'Titre de poste';
                }
                field("Position Description"; Rec."Position Description")
                {
                    caption = 'Description de poste';
                    ApplicationArea = All;
                }
                field("Position Status"; Rec."Position Status")
                {
                    ApplicationArea = All;
                    caption = 'Statut';
                }
                field(Formation; Rec.Formation)
                {
                    Caption = 'Formation';
                    ApplicationArea = All;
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
}
