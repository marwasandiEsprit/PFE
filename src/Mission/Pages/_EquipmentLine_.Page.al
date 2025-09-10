page 50136 "EquipmentLine"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Equipement Line Request";
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Line No"; Rec."Line No")
                {
                    ToolTip = 'Specifies the value of the N° field.', Comment = '%';
                }
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies a code for the transport method.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies a description of the transport method.';
                }
            }
        }
    }
}
