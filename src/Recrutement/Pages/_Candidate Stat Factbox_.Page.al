page 50126 "Candidate Stat Factbox"
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Candidate;

    layout
    {
        area(Content)
        {
            field("Candidate No"; Rec."Candidate No")
            {
                Caption = 'N° candidat';
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the N° field.', Comment = '%';

                trigger OnDrillDown()
                begin
                    ShowDetails();
                end;
            }
            group(group)
            {
                ShowCaption = false;

                cuegroup(Action)
                {
                    field("No. of Request"; Rec."No. of Request")
                    {
                        Caption = 'Nombre de demande de recrutement';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the No. of Request field.', Comment = '%';
                        DrillDownPageId = "Application List";
                    }
                    field("No. Evaluation"; Rec."No. Evaluation")
                    {
                        Caption = 'Nombre d''evaluation';
                        DrillDownPageId = "Evaluation Table List";
                        ToolTip = 'Specifies the value of the No. Evaluation field.', Comment = '%';
                    }
                    field("No. Rejected"; Rec."No. Rejected")
                    {
                        Caption = 'Nombre de tests rejets';
                        DrillDownPageId = "Evaluation Table List";
                        ToolTip = 'Specifies the value of the No. Rejected field.', Comment = '%';
                    }
                    field("No. of Waiting"; Rec."No. of Waiting")
                    {
                        Caption = 'Nombre de tests en attente ';
                        DrillDownPageId = "Evaluation Table List";
                        ToolTip = 'Specifies the value of the No. of Waiting field.', Comment = '%';
                    }
                    field("No Interview invitation"; Rec."No Interview invitation")
                    {
                        ToolTip = 'Specifies the value of the No Interview invitation field.', Comment = '%';
                        Caption = 'Nombre de convocation';
                        DrillDownPageId = "Interview Invitation List";
                    }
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
    local procedure ShowDetails()
    begin
        PAGE.Run(PAGE::"Candidate Card", Rec);
    end;
}
