page 50137 "Mission Order Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Mission Order";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Général';

                field("Mission Order No"; Rec."Mission Order No")
                {
                    Editable = false;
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
                    Editable = false;
                    ToolTip = 'Specifies the value of the Nom et Prénom field.', Comment = '%';
                }
                field("Mission Location"; Rec."Mission Location")
                {
                    ToolTip = 'Specifies the value of the Lieu Mission field.', Comment = '%';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the value of the Date Début field.', Comment = '%';
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the value of the Date Fin field.', Comment = '%';
                }
                field("Mission Type"; Rec."Mission Type")
                {
                    ToolTip = 'Specifies the value of the Type de Mission field.', Comment = '%';
                }
            }
            part("employeeLine"; "Employee Order Line")
            {
                caption = 'Ligne empolyé';
                SubPageLink = "Mission Order No"=field("Mission Order No");
            }
            part("Equipment"; "Equipmemnt Order Line")
            {
                Caption = 'Ligne des équipements';
                SubPageLink = "Mission Order No"=field("Mission Order No");
            }
            part("Mission ExpensesSheet"; "Mission ExpenseSheet")
            {
                Caption = 'ligne de Frais';
                SubPageLink = "Mission Order No."=field("Mission Order No");
            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID"=const(Database::"Mission Order"), "No."=field("Mission Order No");
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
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
            action("ExpenseSheetReport")
            {
                Caption = 'Frais de mission';
                Image = "Report";
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';

                trigger OnAction()
                begin
                    RunReportFrais(REPORT::"Mission Expense Sheet Report", Rec."Mission Order No");
                end;
            }
            action("Create Mission Report Card")
            {
                Caption = 'Compte Rendu';
                Image = Card;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';

                trigger OnAction()
                begin
                    rec.CreateAndShowMissionReport(rec);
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
    procedure RunReportFrais(ReportNumber: Integer; FraisMissionNumber: Code[20])
    var
        FraisMission: Record "Mission Expense Sheet";
    begin
        FraisMission.SetRange("Mission Order No.", FraisMissionNumber);
        REPORT.RunModal(ReportNumber, true, true, FraisMission);
    end;
}
