page 50141 "Equipmemnt Order Line"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Equipmemnt Order Line";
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
                Caption = 'Général';

                field("Line No"; Rec."Line No")
                {
                    ToolTip = 'Specifies the value of the N° field.', Comment = '%';
                }
                field(Title; Rec.Title)
                {
                    ToolTip = 'Specifies the value of the Titre field.', Comment = '%';
                }
                field(Numbre; Rec.Numbre)
                {
                    ToolTip = 'Specifies the value of the Nombre field.', Comment = '%';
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
