page 50114 "Evaluation Table List"
{
    Caption = 'Liste Tableau evaluation';
    PageType = List;
    ApplicationArea = All;
    SourceTable = "Evaluation Table";
    UsageCategory = Lists;
    CardPageId = "Evaluation Table Card";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                caption = 'Général';

                field("Evaluation No"; Rec."Evaluation No")
                {
                    Caption = 'N°';
                    ToolTip = 'Specifies the value of the N° field.', Comment = '%';
                }
                field("Interview No"; Rec."Interview No")
                {
                    ToolTip = 'Specifies the value of the Interview No field.', Comment = '%';
                }
                field("Interview Date"; Rec."Interview Date")
                {
                    ToolTip = 'Specifies the value of the Interview Date field.', Comment = '%';
                }
                field("Position Title"; Rec."Position Title")
                {
                    caption = 'Titre de poste';
                    ToolTip = 'Specifies the value of the Titre de poste field.', Comment = '%';
                }
                field("Candidate No"; Rec."Candidate No")
                {
                    Caption = 'N° candidat';
                    ToolTip = 'Specifies the value of the N° candidat field.', Comment = '%';
                }
                field("Candidate Name"; Rec."Candidate Name")
                {
                    Caption = 'Nom candidat';
                    ToolTip = 'Specifies the value of the Nom candidat field.', Comment = '%';
                }
                field("Evaluation Date"; Rec."Evaluation Date")
                {
                    Caption = 'Date evaluation';
                    ToolTip = 'Specifies the value of the Date evaluation field.', Comment = '%';
                }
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Statut avec emoji field.', Comment = '%';
                    StyleExpr = Rec.StatutStyle;
                    Caption = 'Statut candidat';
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
            action(ActionName)
            {
                trigger OnAction()
                begin
                end;
            }
            group("&View")
            {
                Caption = '&View';

                action(Candidate)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Customer';
                    Enabled = CandidatSelected;
                    Image = Customer;
                    RunObject = Page "Candidate Card";
                    RunPageLink = "Candidate No"=field("Candidate No");
                    ShortCutKey = 'Shift+F7';
                    ToolTip = 'View or edit detailed information about the customer.';
                }
            }
        }
    }
    var CandidatSelected: Boolean;
}
