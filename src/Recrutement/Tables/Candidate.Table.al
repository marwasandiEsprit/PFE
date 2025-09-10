table 50102 Candidate
{
    Caption = 'Candiadt';
    DataClassification = ToBeClassified;
    DrillDownPageId = "Candidate List";
    LookupPageId = "Candidate List";

    fields
    {
        field(1; "Candidate No"; Code[20])
        {
            Caption = 'N°';
            DataClassification = ToBeClassified;
        }
        field(2; "Candidate Name"; Text[50])
        {
            Caption = 'Nom candidat';
            DataClassification = ToBeClassified;
        }
        field(3; "Candidate First Name"; Text[50])
        {
            Caption = 'Prenom candidat';
            DataClassification = ToBeClassified;
        }
        field(4; Email; Text[50])
        {
            ExtendedDatatype = EMail;
            caption = 'Adresse e-mail';

            trigger OnValidate()
            var
                invalideEmailError: Label 'l''adresse email saisie n''est pas valide ';
            begin
                if(StrPos("Email", '@') = 0) or (StrPos("Email", '.') = 0)then Error(invalideEmailError);
            end;
        }
        field(5; Phone; text[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° téléphone';
            ExtendedDatatype = PhoneNo;

            trigger OnValidate()
            var
                InvalidPhoneErr: Label 'Le numéro de téléphone n''est pas valide. Il doit contenir uniquement des chiffres et avoir une longueur de 8 à 15 caractères.';
                i: Integer;
            begin
                // Vérifier la longueur du numéro de téléphone
                if(StrLen("phone") < 8) or (StrLen("phone") > 15)then Error(InvalidPhoneErr);
                // Vérifier que tous les caractères sont des chiffres
                for i:=1 to StrLen("phone")do begin
                    if not("phone"[i]in['0' .. '9'])then Error(InvalidPhoneErr);
                end;
            end;
        }
        field(6; Address; Text[20])
        {
            Caption = 'Adresse';
            DataClassification = ToBeClassified;
        }
        field(7; Experience; Text[50])
        {
            Caption = 'Expérience';
            DataClassification = ToBeClassified;
        }
        field(8; Formation; Text[50])
        {
            Caption = 'Formation';
            DataClassification = ToBeClassified;
        }
        field(9; "Technical Skills"; Text[50])
        {
            caption = 'Compétences techniques';
            DataClassification = ToBeClassified;
        }
        field(15; Sexe;enum "Sexe")
        {
            caption = 'Sexe';
            DataClassification = ToBeClassified;
        }
        field(16; CIN; Code[20])
        {
            caption = 'CIN';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                CandidatExist: Record Candidate;
                DuplicateErrorTxt: Label 'Un candidat avec le même CIN %1 existe déjà.';
            begin
                if CIN <> '' then begin
                    CandidatExist.SetRange(CIN, CIN);
                    if CandidatExist.FindFirst()then if CandidatExist."Candidate No" <> "Candidate No" then Error(DuplicateErrorTxt, CIN);
                end;
            end;
        }
        field(23; "Birth Date"; Date)
        {
            Caption = 'Date de naissance';
        }
        field(17; Image; Media)
        {
            ExtendedDatatype = Person;
        }
        field(18; "No. of Request"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Application where("Candidate No"=field("Candidate No")));
        }
        field(19; "No. of Waiting"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Evaluation Table" where("Candidate Status"=const("En attente"), "Candidate No"=field("Candidate No")));
        }
        field(20; "No. Rejected"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Evaluation Table" where("Candidate Status"=const(Rejete), "Candidate No"=field("Candidate No")));
        }
        field(21; "No. Evaluation"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Evaluation Table" where("Candidate No"=field("Candidate No")));
        }
        field(22; "No Interview invitation"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(" Interview Invitation" where("Candidate No"=field("Candidate No")));
        }
    }
    keys
    {
        key(Key1; "Candidate No")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Candidate No", "Candidate Name", "Candidate First Name")
        {
        }
    }
    trigger OnInsert()
    var
        NoSerie: Codeunit "No. Series";
        "RH Setup": Record "RH Setup";
        CandidatExist: Record Candidate;
    begin
        "RH Setup".Get();
        "Candidate No":=NoSerie.GetNextNo("RH Setup"."No Candidat", Today);
    end;
    trigger OnModify()
    begin
    end;
    trigger OnDelete()
    begin
    end;
    trigger OnRename()
    begin
    end;
    procedure CreateAndShowNewEvaluation(Candidate: Record Candidate)
    var
        Evaluation: Record "Evaluation Table";
        EvaluationPage: Page "Evaluation Table Card";
    begin
        Evaluation.Init();
        Evaluation."Candidate No":=Candidate."Candidate No";
        Evaluation.CIN:=Candidate.CIN;
        Evaluation."Candidate Name":=Candidate."Candidate Name";
        Evaluation."Candidate First Name":=Candidate."Candidate First Name";
        Evaluation.Email:=Candidate.Email;
        Evaluation.Insert(true);
        Evaluation.SetRange("Candidate No", Candidate."Candidate No");
        page.Run(PAGE::"Evaluation Table Card", Evaluation);
    end;
    procedure CreateAndShowNewInvitationInterview(Candidate: Record Candidate)
    var
        InterviewInvitationRec: Record " Interview Invitation";
    begin
        InterviewInvitationRec.Init();
        InterviewInvitationRec."Candidate No":=Candidate."Candidate No";
        InterviewInvitationRec.CIN:=Candidate.CIN;
        InterviewInvitationRec."Candidate Name":=Candidate."Candidate Name";
        InterviewInvitationRec."Candidate First Name":=Candidate."Candidate First Name";
        InterviewInvitationRec.Email:=Candidate.Email;
        InterviewInvitationRec.Insert(true);
        InterviewInvitationRec.SetRange("Candidate No", Candidate."Candidate No");
        page.Run(PAGE::"Interview Invitation Card", InterviewInvitationRec);
    end;
    procedure CreateAndShowNewEmployee(Candidate: Record Candidate)
    var
        EmployeeRec: Record Employee;
    begin
        EmployeeRec.Init();
        EmployeeRec."Candidate No":=Candidate."Candidate No";
        EmployeeRec.CIN:=Candidate.CIN;
        EmployeeRec."Last Name":=Candidate."Candidate Name";
        EmployeeRec."First Name":=Candidate."Candidate First Name";
        EmployeeRec."E-Mail":=Candidate.Email;
        EmployeeRec.Gender:=Candidate.Sexe;
        EmployeeRec."Phone No.":=Candidate.Phone;
        EmployeeRec.Address:=Candidate.Address;
        EmployeeRec."Birth Date":=Candidate."Birth Date";
        EmployeeRec.Image:=Candidate.Image;
        EmployeeRec.Insert(true);
        EmployeeRec.SetRange("Candidate No", Candidate."Candidate No");
        page.Run(PAGE::"Employee Card", EmployeeRec);
    end;
}
