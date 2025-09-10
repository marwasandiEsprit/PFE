table 50107 "Evaluation Table"
{
    Caption = 'Tableau evaluation';
    DataClassification = ToBeClassified;
    DrillDownPageId = "Evaluation Table List";
    LookupPageId = "Evaluation Table List";

    fields
    {
        field(1; "Evaluation No"; Code[20])
        {
            Caption = 'N°';
            DataClassification = ToBeClassified;
        }
        field(4; "Candidate No"; Code[20])
        {
            Caption = 'N° candidat';
            TableRelation = Candidate;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Candidate: Record Candidate;
            begin
                if "Candidate No" <> '' then begin
                    Candidate.Get("Candidate No");
                    CIN:=Candidate.CIN;
                    "Candidate Name":=Candidate."Candidate Name";
                    "Candidate First Name":=Candidate."Candidate First Name";
                    Email:=Candidate.Email;
                end;
            end;
        }
        field(2; "Candidate Name"; Text[50])
        {
            Caption = 'Nom candidat';
            TableRelation = Candidate;
            FieldClass = FlowField;
            CalcFormula = lookup(Candidate."Candidate Name" where("Candidate No"=field("Candidate No")));
        }
        field(3; "Candidate First Name"; Text[50])
        {
            Caption = 'Prenom candidat';
            TableRelation = Candidate;
            CalcFormula = lookup(Candidate."Candidate First Name" where("Candidate No"=field("Candidate No")));
            FieldClass = FlowField;
        }
        field(5; "Position No"; Code[20])
        {
            Caption = 'N° poste';
            TableRelation = Position;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Position: Record Position;
            begin
                if "Position No" <> '' then begin
                    Position.Get("Position No");
                    "Position Title":=Position."Position Title";
                end;
            end;
        }
        field(6; "Position Title"; Text[50])
        {
            caption = 'Titre de poste';
            FieldClass = FlowField;
            CalcFormula = lookup(Position."Position Title" where("Position No"=field("Position No")));
            TableRelation = Position;
        }
        field(7; "Evaluation Date"; Date)
        {
            Caption = 'Date evaluation';
            DataClassification = ToBeClassified;
        }
        field(8; "Technical Skills"; Decimal)
        {
            caption = 'Compétences techniques';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Rec.CalculerResultatTest();
            end;
        }
        field(9; "Soft Skils"; Decimal)
        {
            Caption = 'Compétences non techniques';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Rec.CalculerResultatTest();
            end;
        }
        field(10; "Test Result"; Decimal)
        {
            Caption = 'Resultat';
            DataClassification = ToBeClassified;
        }
        field(11; Note; Text[500])
        {
            Caption = 'Remarque';
            DataClassification = ToBeClassified;
        }
        field(12; "Candidate Status";Enum "Candidate Status")
        {
            Caption = 'Statut candidat';
            DataClassification = ToBeClassified;
        }
        field(13; StatutStyleTxt; Text[100])
        {
            Caption = 'Statut avec emoji';
            Editable = false;
        }
        field(14; StatutStyle; Text[20])
        {
            Caption = 'Style du statut';
            Editable = false;
        }
        field(15; " Number of Accepted Candidates"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Evaluation Table" where("Candidate Status"=filter("Accepte")));
        }
        field(16; CIN; Code[20])
        {
            Caption = 'CIN';
            TableRelation = Candidate;
            CalcFormula = lookup(Candidate.CIN where("Candidate No"=field("Candidate No")));
            FieldClass = FlowField;
        }
        field(17; Email; Text[50])
        {
            caption = 'Adresse e-mail';
            CalcFormula = lookup(Candidate.Email where("Candidate No"=field("Candidate No")));
            FieldClass = FlowField;
            TableRelation = Candidate;
        }
        field(18; "Interview No"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Interview."Interview No.";
            Caption = 'N° entretien';
            Editable = false;
        }
        field(19; "Interview Date"; Date)
        {
            DataClassification = ToBeClassified;
            TableRelation = Interview;
            Caption = 'Date entretien';
            Enabled = false;
        }
    }
    keys
    {
        key(PK; "Evaluation No")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
    trigger OnInsert()
    var
        NoSerie: Codeunit "No. Series";
        "RH Setup": Record "RH Setup";
    begin
        "RH Setup".Get();
        "Evaluation No":=NoSerie.GetNextNo("RH Setup"."No_TableauEvalRec", Today);
    end;
    trigger OnModify()
    begin
        CalculerResultatTest();
    end;
    procedure CalculerResultatTest()
    var
        moyenne: Decimal;
    begin
        // Ne pas calculer si les deux champs sont à zéro (valeur par défaut = non saisi)
        if("Technical Skills" = 0) and ("Soft Skils" = 0)then begin
            "Test Result":=0;
            StatutStyleTxt:='';
            StatutStyle:='';
            exit;
        end;
        moyenne:=("Technical Skills" + "Soft Skils") / 2;
        "Test Result":=moyenne;
        if(Moyenne >= 80) and (Moyenne <= 100)then begin
            "Candidate Status":="Candidate Status"::Accepte;
            StatutStyleTxt:='✔️ Accepté';
            StatutStyle:='Favorable';
        end
        else if moyenne >= 50 then begin
                "Candidate Status":="Candidate Status"::"En attente";
                StatutStyleTxt:='⏳ En attente';
                StatutStyle:='Ambiguous';
            end
            else
            begin
                "Candidate Status":="Candidate Status"::Rejete;
                StatutStyleTxt:='❌ Rejeté';
                StatutStyle:='Unfavorable';
            end;
    end;
}
