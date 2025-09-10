page 50108 "Interview List"
{
    caption = 'Liste des entretiens';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Interview;
    CardPageId = "Interview Card";

    layout
    {
        area(Content)
        {
            repeater(general)
            {
                caption = 'Général';

                field("Interview No"; Rec."Interview No.")
                {
                    caption = 'N°';
                    ToolTip = 'Specifies the value of the N° entretien field.', Comment = '%';
                }
                field("Interview Date"; Rec."Interview Date")
                {
                    Caption = 'Date entretien';
                    ToolTip = 'Specifies the value of the Date entretien field.', Comment = '%';
                }
                field("Interview Type"; Rec."Interview Type")
                {
                    caption = 'Type entretien';
                    ToolTip = 'Specifies the value of the Type entretien field.', Comment = '%';
                }
                field("Interview Status"; Rec."Interview Status")
                {
                    Caption = 'Statut entretien';
                    ToolTip = 'Specifies the value of the Statut entretien field.', Comment = '%';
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
