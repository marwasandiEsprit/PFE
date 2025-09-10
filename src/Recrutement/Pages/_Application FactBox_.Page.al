page 50127 "Application FactBox"
{
    Caption = 'Information candidat';
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Application;

    layout
    {
        area(Content)
        {
            field("Candidate No"; rec."Candidate No")
            {
                Caption = 'N° Candidat';

                trigger OnDrillDown()
                begin
                    ShowDetails();
                end;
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
    procedure ShowDetails()
    var
        Candidat: Record Candidate;
    begin
        Candidat.Get(Rec."Candidate No");
        PAGE.Run(PAGE::"Candidate Card", Candidat);
    end;
}
