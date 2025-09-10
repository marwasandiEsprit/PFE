page 50103 "Mission ExpenseSheet"
{
    ApplicationArea = All;
    Caption = 'Note de Frais';
    PageType = ListPart;
    SourceTable = "Mission Expense Sheet";
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control)
            {
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the N° Note Frais field.', Comment = '%';
                }
                field("Item Charges No."; Rec."Item Charges No.")
                {
                    ToolTip = 'Specifies the value of the N° field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the value of the Montant field.', Comment = '%';
                }
            }
            group(Control53)
            {
                ShowCaption = false;

                field("Total Amount"; Rec."Total Amount")
                {
                    ToolTip = 'Specifies the value of the Montant Total field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
        }
    }
}
