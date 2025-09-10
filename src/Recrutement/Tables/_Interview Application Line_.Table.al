table 50121 "Interview Application Line"
{
    Caption = 'Ligne candidature';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° entretien';
            TableRelation = Interview;
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'N° ligne';
            DataClassification = ToBeClassified;
        }
        field(3; "Application No"; Integer)
        {
            Caption = 'N° Candidature';
            DataClassification = ToBeClassified;
        }
        field(4; "Request No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° demande de recrutement';
            TableRelation = "Recruitment Request";
        }
        field(5; "Candidate No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° candidat';
            TableRelation = Candidate."Candidate No";

            trigger OnValidate()
            var
                Candidate: Record Candidate;
            begin
                if "Candidate No" <> '' then begin
                    Candidate.Get("Candidate No");
                    "Candidate Name":=Candidate."Candidate Name";
                    "Candidate First Name":=Candidate."Candidate First Name";
                end;
            end;
        }
        field(6; "Candidate Name"; Text[50])
        {
            Caption = 'Nom candidat';
            TableRelation = Candidate;
        }
        field(7; "Candidate First Name"; Text[50])
        {
            Caption = 'Prenom candidat';
            TableRelation = Candidate;
        }
        field(8; CIN; Code[20])
        {
            Caption = 'CIN';
            TableRelation = Candidate;
            DataClassification = ToBeClassified;
        }
        field(10; Email; Text[50])
        {
            ExtendedDatatype = EMail;
            caption = 'Adresse e-mail';
            TableRelation = Candidate;
        }
        field(11; Phone; text[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° téléphone';
            TableRelation = Candidate;
        }
        field(12; Address; Text[20])
        {
            Caption = 'Adresse';
            DataClassification = ToBeClassified;
            TableRelation = Candidate;
        }
        field(13; Experience; Text[50])
        {
            Caption = 'Expérience';
            TableRelation = Candidate;
        }
        field(14; Formation; Text[50])
        {
            Caption = 'Formation';
            TableRelation = Candidate;
        }
        field(15; "Technical Skills"; Text[50])
        {
            caption = 'Compétences techniques';
            TableRelation = Candidate;
        }
    }
    keys
    {
        key(Key1; "Interview No", "Line No")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    // Add changes to field groups here
    }
    // procedure VerifierDoublonCandidat()
    // var
    //     DoublonCandidatErr: Label 'Ce candidat %1 existe déjà pour cette entretien.';
    //     InterviewLineRec: Record "Interview Application Line";
    // begin
    //     Clear(InterviewLineRec);
    //     InterviewLineRec.SetRange("Interview No", "Interview No");
    //     InterviewLineRec.SetRange("Candidate No", "Candidate No");
    //     if not InterviewLineRec.IsEmpty then
    //         Error(DoublonCandidatErr, InterviewLineRec."Candidate No", InterviewLineRec."Candidate Name");
    // end;
    procedure CreateAndShowNewEvaluations(InterviewApplication: Record "Interview Application Line")
    var
        Evaluation: Record "Evaluation Table";
        EvaluationPage: Page "Evaluation Table Card";
        Interview: Record "Interview";
    begin
        Evaluation.Init();
        Evaluation."Candidate No":=InterviewApplication."Candidate No";
        Evaluation.CIN:=InterviewApplication.CIN;
        Evaluation."Candidate Name":=InterviewApplication."Candidate Name";
        Evaluation."Candidate First Name":=InterviewApplication."Candidate First Name";
        Evaluation.Email:=InterviewApplication.Email;
        if Interview.Get(InterviewApplication."Interview No")then begin
            Evaluation."Interview No":=Interview."Interview No.";
            Evaluation."Interview Date":=Interview."Interview Date";
            Evaluation."Position Title":=Interview."Position Title";
            Evaluation."Position No":=Interview."Position No";
        end;
        Evaluation.Insert(true);
        Evaluation.SetRange("Candidate No", InterviewApplication."Candidate No");
        page.Run(PAGE::"Evaluation Table Card", Evaluation);
    end;
    var myInt: Integer;
    trigger OnInsert()
    begin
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
    // procedure ExportCandidatList()
    // var
    //     ApplicationRec: Record Application;
    //     InterviewRec: Record Interview;
    //     ApplicationList: Page "Application List";
    // begin
    //     if InterviewRec.Get("Interview No") then begin
    //         if InterviewRec."Request No" = '' then
    //             Error('Request No is missing in Interview header.');
    //         ApplicationRec.SetRange("Request No", InterviewRec."Request No");
    //         // Page.Run(PAGE::"Application List", ApplicationRec);
    //         ApplicationList.SetTableView(ApplicationRec);
    //         ApplicationList.Run();
    //     end else
    //         Error('Interview not found for Interview No %1', "Interview No");
    // end;
    procedure VerifierDoublonEvaluation(InterviewApplication: Record "Interview Application Line")
    var
        Evaluation: Record "Evaluation Table";
        EvaluationPage: Page "Evaluation Table Card";
        ErrorDoublanCandiadt: label 'Une évaluation existe déjà pour le candidat %1 dans l''entretien N° %2.';
    begin
        Evaluation.SetRange("Candidate No", InterviewApplication."Candidate No");
        Evaluation.SetRange("Interview No", InterviewApplication."Interview No");
        if not Evaluation.IsEmpty then begin
            Error(ErrorDoublanCandiadt, InterviewApplication."Candidate No", InterviewApplication."Interview No");
            Page.Run(Page::"Evaluation Table Card", Evaluation);
            exit;
        end;
    end;
}
