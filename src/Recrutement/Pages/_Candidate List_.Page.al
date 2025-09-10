page 50102 "Candidate List"
{
    Caption = 'Liste des candidats';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Candidate;
    CardPageId = "Candidate Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                caption = 'Général';

                field("Candidate No"; Rec."Candidate No")
                {
                    Caption = 'N°';
                    ToolTip = 'Specifies the value of the N° field.', Comment = '%';
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                    Caption = 'Nom candidat';
                    ToolTip = 'Specifies the value of the Nom candidat field.', Comment = '%';
                }
                field(Email; Rec.Email)
                {
                    caption = 'Adresse e-mail';
                    ToolTip = 'Specifies the value of the Adresse e-mail field.', Comment = '%';
                }
                field(Phone; Rec.Phone)
                {
                    Caption = 'N° téléphone';
                    ToolTip = 'Specifies the value of the N° téléphone field.', Comment = '%';
                }
            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID"=const(50102), "No."=field("Candidate No");
            }
            part("Candidate Datails"; "Candidate Details FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Candidate No"=field("Candidate No");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
            part("Candidate Factbox"; "Candidate Stat Factbox")
            {
                Caption = 'Statistique de candidat ';
                ApplicationArea = All;
                SubPageLink = "Candidate No"=field("Candidate No");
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
                Caption = 'Liste evaluation';
                Image = Quote;
                RunObject = Page "Evaluation Table List";
                RunPageLink = "Candidate No"=field("Candidate No");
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
        }
    }
    var myInt: Integer;
}
