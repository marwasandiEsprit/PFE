page 50101 "Candidate Card"
{
    Caption = 'Fiche candidat';
    PageType = Card;
    ApplicationArea = All;
    RefreshOnActivate = true;
    UsageCategory = Administration;
    SourceTable = Candidate;

    layout
    {
        area(Content)
        {
            group(General)
            {
                caption = 'Général';

                field("Candidate No"; Rec."Candidate No")
                {
                    Caption = 'N°';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(CIN; Rec.CIN)
                {
                    caption = 'CIN';
                    ApplicationArea = All;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                    Caption = 'Nom candidat';
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Candidate First Name"; Rec."Candidate First Name")
                {
                    Caption = 'Prenom candidat';
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Birth Date"; Rec."Birth Date")
                {
                    Caption = 'Date de naissance';
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(Sexe; Rec.Sexe)
                {
                    caption = 'Sexe';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sexe field.', Comment = '%';
                }
            }
            group("Adresse et contact")
            {
                field(Email; Rec.Email)
                {
                    caption = 'Adresse e-mail';
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(Phone; Rec.Phone)
                {
                    Caption = 'N° téléphone';
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(Address; Rec.Address)
                {
                    Caption = 'Adresse';
                    ApplicationArea = All;
                }
            }
            group(Informations)
            {
                field(Experience; Rec.Experience)
                {
                    Caption = 'Expérience';
                    ShowMandatory = true;
                    ApplicationArea = All;
                    NotBlank = true;
                }
                field(Formation; Rec.Formation)
                {
                    Caption = 'Formation';
                    ApplicationArea = All;
                    NotBlank = true;
                    ShowMandatory = true;
                }
                field("Technical Skills"; Rec."Technical Skills")
                {
                    caption = 'Compétences techniques';
                    ApplicationArea = All;
                    NotBlank = true;
                    ShowMandatory = true;
                }
            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(Database::Candidate), "No." = field("Candidate No");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
            part(picture; "Candidat Picture")
            {
                Caption = 'Photo';
                ApplicationArea = Basic, Suite;
                SubPageLink = "Candidate No" = field("Candidate No");
                Visible = not IsOfficeAddin;
            }
            part("Candidate satat Factbox"; "Candidate Stat Factbox")
            {
                Caption = 'Statistique de candidat ';
                ApplicationArea = All;
                SubPageLink = "Candidate No" = field("Candidate No");
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Evaluation)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Evaluation';
                Image = Quote;
                RunObject = Page "Evaluation Table List";
                RunPageLink = "Candidate No" = field("Candidate No");
                ToolTip = '';
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
            }
            action("Create Evaluation Card")
            {
                ApplicationArea = All;
                Caption = 'Nouveau evaluation';
                Image = Card;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    rec.CreateAndShowNewEvaluation(rec);
                end;
            }
            action("InvitationList")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Liste Convocation';
                Image = List;
                RunObject = Page "Interview Invitation List";
                RunPageLink = "Candidate No" = field("Candidate No");
                ToolTip = '';
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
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
                    rec.CreateAndShowNewInvitationInterview(rec);
                end;
            }
            action("Create Employee")
            {
                ApplicationArea = all;
                Image = Employee;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    rec.CreateAndShowNewEmployee(rec);
                end;
            }
        }
    }
    var
        IsOfficeAddin: Boolean;
}
