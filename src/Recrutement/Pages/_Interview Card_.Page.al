page 50107 "Interview Card"
{
    Caption = 'Fiche entretien';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Interview;

    layout
    {
        area(Content)
        {
            group(general)
            {
                caption = 'Général';

                field("Interview No"; Rec."Interview No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    caption = 'N°';
                }
                field("Interview Date"; Rec."Interview Date")
                {
                    ApplicationArea = All;
                    Caption = 'Date entretien';
                    ShowMandatory = true;
                }
                field("Interview Type"; Rec."Interview Type")
                {
                    ApplicationArea = All;
                    caption = 'Type entretien';
                    ShowMandatory = true;
                }
                field(Feedback; Rec.Feedback)
                {
                    Caption = 'Feedback';
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Interview Status"; Rec."Interview Status")
                {
                    ApplicationArea = All;
                    Caption = 'Statut entretien';
                    ShowMandatory = true;
                }
            }
            group("Job Request")
            {
                Caption = 'Inforamtion de demande';

                field("Request No"; Rec."Request No")
                {
                    Caption = 'N° demande';
                    ToolTip = 'Specifies the value of the N° demande de recrutement field.', Comment = '%';
                    ShowMandatory = true;
                }
                field("Position No"; Rec."Position No")
                {
                    Caption = 'N° poste';
                    ToolTip = 'Specifies the value of the N° poste field.', Comment = '%';
                    ShowMandatory = true;
                }
                field("Position Title"; Rec."Position Title")
                {
                    Caption = 'Titre de poste';
                    ToolTip = 'Specifies the value of the Titre de poste field.', Comment = '%';
                }
            }
            part("Inerview Line"; "Interview Application Line")
            {
                Caption = 'Ligne Candidature';
                SubPageLink = "Interview No"=field("Interview No.");
            }
            part("Recruiter Line"; "Recruiter Line")
            {
                Caption = 'Ligne recruteur';
                SubPageLink = "Interview No."=field("Interview No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
            part("detail"; "Interview Line FactBox")
            {
                ApplicationArea = all;
                Provider = "Inerview Line";
                SubPageLink = "Candidate No"=field("Candidate No");
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Export Application List")
            {
                ApplicationArea = All;
                Caption = 'Extraire liste des candidatures';
                Image = Export;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ApplicationRec: Record Application;
                    ApplicationRec2: Record Application;
                    ApplicationList: Page "Application List";
                    InterviewApplicationLine: Record "Interview Application Line";
                begin
                    Clear(ApplicationRec);
                    ApplicationRec.SetRange("Request No", Rec."Request No");
                    Clear(ApplicationList);
                    ApplicationList.SetTableView(ApplicationRec);
                    ApplicationList.LookupMode:=true;
                    if ApplicationList.RunModal() = Action::LookupOK then begin
                        ApplicationList.SetSelectionFilter(ApplicationRec2);
                        if ApplicationRec2.FindSet()then repeat //1er methode 
                                //    if not Rec.IsApplicationLineExist(Application: Record Application) then
                                if rec.IsApplicationLineExist(ApplicationRec2)then rec.InsertInterviewLineFromApplicationList(Rec, ApplicationRec2);
                            until ApplicationRec2.Next() = 0;
                    end;
                end;
            }
            action("Create Interview Invitation")
            {
                ApplicationArea = All;
                Caption = 'Créer Convocation';
                Image = Card;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    rec.CreateAndShowNewInterviewInvitation(rec);
                end;
            }
        }
    }
}
