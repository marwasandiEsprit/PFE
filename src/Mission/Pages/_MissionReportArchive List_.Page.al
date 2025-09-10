page 50115 "MissionReportArchive List"
{
    ApplicationArea = All;
    Caption = 'MissionReportArchive List';
    PageType = List;
    SourceTable = "Mission Report Archive";
    UsageCategory = Administration;
    CardPageId = "Mission Report Archive Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Mission Report No"; Rec."Mission Report No")
                {
                    ToolTip = 'Specifies the value of the Mission Report No field.', Comment = '%';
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
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the value of the Version No. field.', Comment = '%';
                }
            }
        }
    }
}
