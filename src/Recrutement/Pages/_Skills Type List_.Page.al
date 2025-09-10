page 50122 "Skills Type List"
{
    Caption = 'Liste type de Compétences';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Skills Type";

    layout
    {
        area(Content)
        {
            repeater(general)
            {
                field("code"; Rec."code")
                {
                    ToolTip = 'Specifies the value of the code field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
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
