page 50120 "Cue RH"
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    RefreshOnActivate = true;
    SourceTable = "RH Cue";
    Caption = 'Activities';

    layout
    {
        area(Content)
        {
            cuegroup("Document Approvals")
            {
                Caption = 'Approbations document';

                field("Pending Approval"; Rec."Pending Approval")
                {
                    ApplicationArea = all;
                    Caption = 'Pending Approval Recrutement';
                }
                field("Pending Approval Mission"; Rec."Pending Approval Mission")
                {
                    ApplicationArea = all;
                    Caption = 'Pending Approval Order de mission';
                }
            }
            // CuegroupLayout = Wide;
            cuegroup(Static)
            {
                Caption = 'Statstique';

                field("Nombre candidat accepte"; Rec." Number of Accepted Candidates")
                {
                    Caption = 'Candidats Acceptés';
                    ApplicationArea = All;
                }
                field(" Number of EN attent Candidates"; Rec." Number of EnAttent Candidates")
                {
                    Caption = 'Candidats En attente';
                    ApplicationArea = All;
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
    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get()then begin
            Rec.Init();
            Rec.Insert();
        end;
        Rec.SetFilter("Approver 1 Filter", UserId);
    end;
}
