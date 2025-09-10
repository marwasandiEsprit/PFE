page 50140 "Employee Order Line"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Employee Mission Order Line";
    AutoSplitKey = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                ShowCaption = false;

                field("Line No"; Rec."Line No")
                {
                    ToolTip = 'Specifies the value of the Line No field.', Comment = '%';
                }
                field("Employee No"; Rec."Employee No")
                {
                    ToolTip = 'Specifies the value of the N° employé field.', Comment = '%';
                }
                field("Requester FullName"; Rec."Requester FullName")
                {
                    ToolTip = 'Specifies the value of the Nom et Prénom field.', Comment = '%';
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
    var myInt: Integer;
}
