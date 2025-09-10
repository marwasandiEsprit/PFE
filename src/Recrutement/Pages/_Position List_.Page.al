page 50111 "Position List"
{
    caption = 'Liste des postes';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Position;
    CardPageId = "Position Card";

    layout
    {
        area(Content)
        {
            repeater(general)
            {
                caption = 'Général';

                field("Position No"; Rec."Position No")
                {
                    Caption = 'N°';
                    ToolTip = 'Specifies the value of the N° field.', Comment = '%';
                }
                field("Position Title"; Rec."Position Title")
                {
                    Caption = 'Titre de poste';
                    ToolTip = 'Specifies the value of the Titre de poste field.', Comment = '%';
                }
                field("Position Opening Date"; Rec."Position Opening Date")
                {
                    Caption = 'Date';
                    ToolTip = 'Specifies the value of the Date field.', Comment = '%';
                }
                field("Position Status"; Rec."Position Status")
                {
                    caption = 'Statut';
                    ToolTip = 'Specifies the value of the Statut field.', Comment = '%';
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
