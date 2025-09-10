page 50104 "Mission Report Archive Card"
{
    ApplicationArea = All;
    Caption = 'Mission Report Archive Card';
    PageType = Card;
    SourceTable = "Mission Report Archive";
    InsertAllowed = false;
    ModifyAllowed = false;

    // DeleteAllowed=false;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Général';

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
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
                field("Report Date"; Rec."Report Date")
                {
                    ToolTip = 'Specifies the value of the Date Rédaction field.', Comment = '%';
                }
                field("Mission Type"; Rec."Mission Type")
                {
                    ToolTip = 'Specifies the value of the Mission Type field.', Comment = '%';
                }
                field("Validation Status"; Rec."Validation Status")
                {
                    ToolTip = 'Specifies the value of the Statut de validation field.', Comment = '%';
                }
                field("Reject Reason"; Rec."Reject Reason")
                {
                    ToolTip = 'Specifies the value of the Motif de rejet field.', Comment = '%';
                }
            }
            group(Version)
            {
                Caption = 'Version';

                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the value of the Version No. field.', Comment = '%';
                }
                field("Archived By"; Rec."Archived By")
                {
                    trigger OnDrillDown()
                    var
                        UserMgt: Codeunit "User Management";
                    begin
                        UserMgt.DisplayUserInformation(Rec."Archived By");
                    end;
                }
                field("Date Archived"; Rec."Date Archived")
                {
                    ToolTip = 'Specifies the value of the Date Archived field.', Comment = '%';
                }
                field("Time Archived"; Rec."Time Archived")
                {
                    ToolTip = 'Specifies the value of the Time Archived field.', Comment = '%';
                }
            }
        }
    }
}
