table 50112 Application
{
    Caption = 'Candidature';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Application No"; code[20])
        {
            Caption = 'N°';
            DataClassification = ToBeClassified;
        }
        field(2; "Request No"; Code[20])
        {
            caption = 'N° Demande';
            DataClassification = ToBeClassified;
            TableRelation = "Recruitment Request";
        }
        field(3; "Candidate No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° candidat';
            TableRelation = Candidate;

            trigger OnValidate()
            var
                Candidate: Record Candidate;
            begin
                VerifierDoublonCandidat();
                if "Candidate No" <> '' then begin
                    Candidate.Get("Candidate No");
                    "Candidate Name":=Candidate."Candidate Name";
                    "Candidate First Name":=Candidate."Candidate First Name";
                    Experience:=Candidate.Experience;
                    Formation:=Candidate.Formation;
                    "Technical Skills":=Candidate."Technical Skills";
                    CIN:=Candidate.CIN;
                    Email:=Candidate.Email;
                    Phone:=Candidate.Phone;
                end;
            end;
        }
        field(4; "Candidate Name"; Text[50])
        {
            Caption = 'Nom candidat';
            TableRelation = Candidate;
        }
        field(5; "Candidate First Name"; Text[50])
        {
            Caption = 'Prenom candidat';
            TableRelation = Candidate;
        }
        field(6; Email; Text[50])
        {
            ExtendedDatatype = EMail;
            caption = 'Adresse e-mail';
            TableRelation = Candidate;
        }
        field(7; Phone; text[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° téléphone';
            TableRelation = Candidate;
        }
        field(8; Address; Text[20])
        {
            Caption = 'Adresse';
            DataClassification = ToBeClassified;
            TableRelation = Candidate;
        }
        field(9; Experience; Text[50])
        {
            Caption = 'Expérience';
            TableRelation = Candidate;
        }
        field(10; Formation; Text[50])
        {
            Caption = 'Formation';
            TableRelation = Candidate;
        }
        field(11; "Technical Skills"; Text[50])
        {
            caption = 'Compétences techniques';
            TableRelation = Candidate;
        }
        field(12; CIN; Code[20])
        {
            Caption = 'CIN';
            TableRelation = Candidate;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Application No")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Application No", "Request No", "Candidate No", "Candidate Name")
        {
        }
    }
    var myInt: Integer;
    trigger OnInsert()
    var
        NoSerie: Codeunit "No. Series";
        "RH Setup": Record "RH Setup";
    begin
        "RH Setup".Get();
        "Application No":=NoSerie.GetNextNo("RH Setup"."No Candidature", Today);
    end;
    trigger OnDelete()
    begin
    end;
    trigger OnRename()
    begin
    end;
    procedure VerifierDoublonCandidat()
    var
        DoublonCandidatErr: Label 'Ce candidat existe déjà pour cette demande.';
        ApplicationRec: Record Application;
    begin
        Clear(ApplicationRec);
        ApplicationRec.SetRange("Request No", "Request No");
        ApplicationRec.SetRange("Candidate No", "Candidate No");
        if not ApplicationRec.IsEmpty then Error(DoublonCandidatErr, ApplicationRec."Candidate No", ApplicationRec."Candidate Name");
    end;
}
