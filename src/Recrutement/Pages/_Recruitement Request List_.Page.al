page 50118 "Recruitement Request List"
{
    Caption = 'Liste demande de recrutement';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Recruitment Request";
    CardPageId = "Recruitment Request Card";

    layout
    {
        area(Content)
        {
            repeater(general)
            {
                caption = 'Général';

                field("Request No"; Rec."Request No")
                {
                    Caption = 'N°';
                    ToolTip = 'Specifies the value of the IDDemandeRec field.', Comment = '%';
                }
                field("Position No"; Rec."Position No")
                {
                    Caption = 'N° poste';
                    ToolTip = 'Specifies the value of the IdPoste field.', Comment = '%';
                }
                field("Position Title"; Rec."Position Title")
                {
                    Caption = 'Titre de poste';
                    ToolTip = 'Specifies the value of the TitrePoste field.', Comment = '%';
                }
                field("Position Description"; Rec."Position Description")
                {
                    caption = 'Description de poste';
                    ToolTip = 'Specifies the value of the DescroptionPoste field.', Comment = '%';
                }
                field("Request Date"; Rec."Request Date")
                {
                    caption = 'Date de demande';
                    ToolTip = 'Specifies the value of the DateDemandeRec field.', Comment = '%';
                }
                field("Number of Position"; Rec."Number of Position")
                {
                    Caption = 'Nombre de poste';
                    ToolTip = 'Specifies the value of the NbPostes field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Statut demande recutement';
                    ToolTip = 'Specifies the value of the Etat demande recrutement field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group("Demande de recrutement")
            {
                Caption = 'Demande de recrutement';
                Image = Sales;

                action("Demande recrutement")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Demande de recrutement';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Image = "Report";
                    RunObject = Report "Request Report";
                    ToolTip = '';
                }
                action("Redeployment candidate Table")
                {
                    ApplicationArea = All;
                    caption = 'Candidater';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Image = List;

                    trigger OnAction()
                    begin
                        rec.ShowListApplication(rec);
                    end;
                }
            }
        }
    }
}
