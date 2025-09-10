page 50121 "Request Line"
{
    Caption = 'Ligne demande';
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Request Line";
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Skills; Rec.Skills)
                {
                    caption = 'Compétence';
                    ToolTip = 'Specifies the value of the Compétence field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description de compétence';
                    ToolTip = 'Specifies the value of the Description de compétence field.', Comment = '%';
                }
                field("Professional Experience"; Rec."Professional Experience")
                {
                    caption = 'Expérience professionnelle';
                    ToolTip = 'Specifies the value of the Expérience professionnelle field.', Comment = '%';
                }
            }
        }
    }
}
