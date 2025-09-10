page 50113 "Evaluation Table Card"
{
    Caption = 'Fiche evaluation';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Evaluation Table";

    layout
    {
        area(Content)
        {
            group(General)
            {
                caption = 'Général';

                field("Evaluation No"; Rec."Evaluation No")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Caption = 'N°';
                }
                field("Evaluation Date"; Rec."Evaluation Date")
                {
                    ApplicationArea = All;
                    caption = 'Date evaluation';
                    ShowMandatory = true;
                }
                field("Interview No"; Rec."Interview No")
                {
                    ToolTip = 'Specifies the value of the Interview No field.', Comment = '%';
                }
                field("Interview Date"; Rec."Interview Date")
                {
                    ToolTip = 'Specifies the value of the Interview Date field.', Comment = '%';
                }
                field("Position No"; Rec."Position No")
                {
                    ApplicationArea = All;
                    Caption = 'N° poste';
                    ShowMandatory = true;
                }
                field("Position Title"; Rec."Position Title")
                {
                    ToolTip = 'Specifies the value of the TitrePoste field.', Comment = '%';
                    ApplicationArea = All;
                    caption = 'Titre de poste';
                }
            }
            group("Candidate Information")
            {
                Caption = 'Informations candidat';

                field("Candidate No"; Rec."Candidate No")
                {
                    ApplicationArea = All;
                    caption = 'N° candidat';
                    ShowMandatory = true;
                }
                field(CIN; Rec.CIN)
                {
                    caption = 'CIN';
                    ApplicationArea = All;
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                    ToolTip = 'Specifies the value of the NomCandidat field.', Comment = '%';
                    caption = 'Nom candidat';
                }
                field("Candidate First Name"; Rec."Candidate First Name")
                {
                    Caption = 'Prenom candidat';
                    ApplicationArea = All;
                }
                field(Email; Rec.Email)
                {
                    caption = 'Adresse e-mail';
                    ApplicationArea = All;
                }
            }
            group("Skills Evaluation")
            {
                Caption = 'Compétences';

                field("Soft Skils"; Rec."Soft Skils")
                {
                    ToolTip = 'Compétences soft skills sur 100.';
                    ApplicationArea = All;
                    BlankNumbers = BlankZero;
                    Caption = 'Compétences non techniques';
                    ShowMandatory = true;
                }
                field("Technical Skills"; Rec."Technical Skills")
                {
                    ToolTip = 'Compétences techniques sur 100.';
                    ApplicationArea = All;
                    BlankNumbers = BlankZero;
                    caption = 'Compétences techniques';
                    ShowMandatory = true;
                }
            }
            group("Evaluation Result")
            {
                Caption = 'Resultat de l''évaluation';

                field("Test Result"; Rec."Test Result")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = Rec.StatutStyle;
                    BlankNumbers = BlankZero;
                    Caption = 'Resultat';
                }
                field(StatutStyleTxt; Rec.StatutStyleTxt)
                {
                    Caption = 'Statut candidat';
                    ApplicationArea = All;
                    StyleExpr = Rec.StatutStyle;
                }
                field(Note; Rec.Note)
                {
                    ShowMandatory = true;
                    Caption = 'Remarque';
                    ToolTip = 'Specifies the value of the Remarque field.', Comment = '%';
                }
            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID"=const(50113), "No."=field("Evaluation No");
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Evaluation Card Report")
            {
                Caption = 'Imprimer';
                Image = Quote;
                ToolTip = '';
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    RunReport(REPORT::EvaluationCardCandidateReport, Rec."Evaluation No");
                end;
            }
            action(PrintQuestions)
            {
                ApplicationArea = All;
                Caption = 'Imprimer les Questions';
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                end;
            }
        }
    }
    procedure RunReport(ReportNumber: Integer; EvaluationNumber: Code[20])
    var
        Evaluation: Record "Evaluation Table";
    begin
        Evaluation.SetRange("Evaluation No", EvaluationNumber);
        REPORT.RunModal(ReportNumber, true, true, Evaluation);
    end;
}
