page 50138 "Mission Order List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Mission Order";
    CardPageId = "Mission Order Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Mission Order No"; Rec."Mission Order No")
                {
                    ToolTip = 'Specifies the value of the N° Ordre Mission field.', Comment = '%';
                }
                field("Mission Request No"; Rec."Mission Request No")
                {
                    ToolTip = 'Specifies the value of the Mission Request No field.', Comment = '%';
                }
                field("Requester No"; Rec."Requester No")
                {
                    ToolTip = 'Specifies the value of the N° Demandeur field.', Comment = '%';
                }
                field("Requester FullName"; Rec."Requester FullName")
                {
                    ToolTip = 'Specifies the value of the Nom et Prénom field.', Comment = '%';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the value of the Date Début field.', Comment = '%';
                }
                field("Mission Type"; Rec."Mission Type")
                {
                    ToolTip = 'Specifies the value of the Type de Mission field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("RequestRecruitmentReport")
            {
                Caption = 'Imprimer';
                Image = "Report";
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';

                trigger OnAction()
                begin
                    RunReport(REPORT::"Mission Order Report", Rec."Mission Order No");
                end;
            }
        }
    }
    procedure RunReport(ReportNumber: Integer; MissionOrderReport: Code[20])
    var
        MissionOrder: Record "Mission Order";
    begin
        MissionOrder.SetRange("Mission Order No", MissionOrderReport);
        REPORT.RunModal(ReportNumber, true, true, MissionOrder);
    end;
}
