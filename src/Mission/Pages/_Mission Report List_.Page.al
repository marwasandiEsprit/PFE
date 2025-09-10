page 50143 "Mission Report List"
{
    Caption = 'Liste compte rendu mission';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Mission Report";
    CardPageId = "Mission Report Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Report No."; Rec."Report No.")
                {
                    ToolTip = 'Specifies the value of the N° Compte Rendu field.', Comment = '%';
                }
                field("Mission Order No"; Rec."Mission Order No")
                {
                    ToolTip = 'Specifies the value of the N° Order de mission field.', Comment = '%';
                }
                field("Requester No"; Rec."Requester No")
                {
                    ToolTip = 'Specifies the value of the N° Demandeur field.', Comment = '%';
                }
                field("Requester FullName"; Rec."Requester FullName")
                {
                    ToolTip = 'Specifies the value of the Nom et prénom field.', Comment = '%';
                }
                field("Report Date"; Rec."Report Date")
                {
                    ToolTip = 'Specifies the value of the Date Rédaction field.', Comment = '%';
                }
                field("Validation Status"; Rec."Validation Status")
                {
                    ToolTip = 'Specifies the value of the Statut de validation field.', Comment = '%';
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
