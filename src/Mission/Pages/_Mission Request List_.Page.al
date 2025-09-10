page 50112 "Mission Request List"
{
    ApplicationArea = All;
    Caption = 'Liste Demande Ordre mission';
    PageType = List;
    SourceTable = "Mission Request";
    UsageCategory = Administration;
    CardPageId = "Mission Request Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                ShowCaption = false;

                field("Mission Request No"; Rec."Mission Request No")
                {
                    ToolTip = 'Specifies the value of the N° Demande field.', Comment = '%';
                }
                field("Requester No"; Rec."Requester No")
                {
                    ToolTip = 'Specifies the value of the N° Demandeur field.', Comment = '%';
                }
                field("Requester FullName"; Rec."Requester FullName")
                {
                    ToolTip = 'Specifies the value of the Requester FullName field.', Comment = '%';
                }
                field("Mission Request Date"; Rec."Mission Request Date")
                {
                    ToolTip = 'Specifies the value of the Date Demande field.', Comment = '%';
                }
                field("Mission Purpose"; Rec."Mission Purpose")
                {
                    ToolTip = 'Specifies the value of the Objet Mission field.', Comment = '%';
                }
                field("Request Status"; Rec."Request Status")
                {
                    ToolTip = 'Specifies the value of the Request Status field.', Comment = '%';
                }
            }
        }
    }
}
