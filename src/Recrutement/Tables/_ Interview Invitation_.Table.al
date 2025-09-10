table 50132 " Interview Invitation"
{
    DataClassification = ToBeClassified;
    Caption = 'Convocation à un entretien';
    DrillDownPageId = "Interview Invitation List";
    LookupPageId = "Interview Invitation List";

    fields
    {
        field(1; "Invitation No."; Code[20])
        {
            caption = 'N° convocation';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; "Interview No."; Code[20])
        {
            caption = 'N° entretien';
            DataClassification = ToBeClassified;
            TableRelation = Interview;

            trigger OnValidate()
            var
                Interview: Record Interview;
            begin
                if "Interview No." <> '' then begin
                    Interview.Get("Interview No.");
                    "Interview Date":=Interview."Interview Date";
                    "Interview Time":="Interview Time";
                    "Request No":=Interview."Request No";
                    "Position No":=Interview."Position No";
                    "Position Title":=Interview."Position Title";
                end;
            end;
        }
        field(3; "Interview Date"; Date)
        {
            Caption = 'Date entretien';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4; "Interview Time"; Time)
        {
            Caption = 'Heure entretien';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Request No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° demande de recrutement';
            TableRelation = "Recruitment Request";
            Editable = false;
        }
        field(6; "Position No"; code[20])
        {
            Caption = 'N° poste';
            DataClassification = ToBeClassified;
            TableRelation = Position;
            Editable = false;
        }
        field(7; "Position Title"; Text[50])
        {
            Caption = 'Titre de poste';
            TableRelation = Position;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Candidate No"; Code[20])
        {
            Caption = 'N° candidat';
            TableRelation = "Candidate";

            trigger OnLookup()
            var
                InterviewList: Page "Interview Line List";
                CandidateRec: Record Candidate;
                InterviewLine: Record "Interview Application Line";
                InterviewLine2: Record "Interview Application Line";
            begin
                Clear(InterviewLine);
                InterviewLine.SetRange("Interview No", Rec."Interview No.");
                InterviewList.SetTableView(InterviewLine);
                InterviewList.LookupMode:=true;
                if InterviewList.RunModal() = Action::LookupOK then begin
                    InterviewList.SetSelectionFilter(InterviewLine2);
                    if InterviewLine2.Findfirst()then // / Vérifie si ce candidat est déjà convoqué à cet entretien
                        VerifierDoublonCandidat(InterviewLine2."Candidate No", Rec."Interview No.");
                    Rec."Candidate No":=InterviewLine2."Candidate No";
                    rec."Candidate Name":=InterviewLine2."Candidate Name";
                    rec."Candidate First Name":=InterviewLine2."Candidate First Name";
                    // rec.CIN := InterviewLine2.CIN;
                    // rec.Email := InterviewLine2.Email;
                    if CandidateRec.Get(InterviewLine2."Candidate No")then begin
                        Rec.CIN:=CandidateRec.CIN;
                        Rec.Email:=CandidateRec.Email;
                    end;
                    rec.Insert(true);
                end;
            end;
        }
        field(10; "Candidate Name"; Text[50])
        {
            Caption = 'Nom candidat';
            DataClassification = ToBeClassified;
            TableRelation = Candidate;
            Editable = false;
        }
        field(11; "Candidate First Name"; Text[50])
        {
            Caption = 'Prenom candidat';
            DataClassification = ToBeClassified;
            TableRelation = Candidate;
            Editable = false;
        }
        field(12; Email; Text[50])
        {
            ExtendedDatatype = EMail;
            caption = 'Adresse e-mail';
            TableRelation = Candidate;
            Editable = false;
        }
        field(13; CIN; Code[20])
        {
            caption = 'CIN';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Invitation No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    // Add changes to field groups here
    }
    var myInt: Integer;
    trigger OnInsert()
    var
        NoSerie: Codeunit "No. Series";
        "RH Setup": Record "RH Setup";
    begin
        "RH Setup".Get();
        "Invitation No.":=NoSerie.GetNextNo("RH Setup"."Interview Invitation No", Today);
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
    procedure VerifierDoublonCandidat(CandidateNo: Code[20]; InterviewNo: Code[20])
    var
        DoublonCandidatErr: Label 'Ce candidat %1 est déjà convoqué pour l''entretien N° %2.';
        InvitationRec: Record " Interview Invitation";
    begin
        InvitationRec.SetRange("Candidate No", CandidateNo);
        InvitationRec.SetRange("Interview No.", InterviewNo);
        if not InvitationRec.IsEmpty then Error(DoublonCandidatErr, CandidateNo, InterviewNo);
    end;
    procedure showCandidateFromInterview(Invitation: record " Interview Invitation")
    var
        Interview: Record Interview;
        LineInterview: Record "Interview Application Line";
    begin
        LineInterview.SetRange("Candidate No", LineInterview."Candidate No");
    end;
    procedure SendInterviewEmail(Invitation: record " Interview Invitation")
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        SubjectLabel: Label 'Invitation de présence à un entretien %1';
        BodyTxt: Text[1024];
    begin
        BodyTxt:=StrSubstNo('Bonjour %1 %2 , ' + 'Nous avons le plaisir de vous informer que votre entretien pour le poste de %3 est programmé le %4 à %5 ' + 'Merci de bien vouloir vous présenter 10 minutes avant l''heure prévue et d''apporter tout document utile à votre candidature.' + 'Cordialement,L''équipe RH', Invitation."Candidate First Name", Invitation."Candidate Name", Invitation."Position Title", Format(Invitation."Interview Date", 0, '<Day,2>/<Month,2>/<Year4>'), Format(Invitation."Interview Time", 0, '<Hours24,2>:<Minutes,2>'));
        EmailMessage.Create(GetCandidateEmailAddress(), StrSubstNo(SubjectLabel, Invitation."Position Title"), BodyTxt, false);
        Email.OpenInEditor(EmailMessage);
    end;
    procedure GetCandidateEmailAddress(): Text var
        EmptyMailErr: Label '%1 du candidat %2 ne doit pas être vide.';
    begin
        if Rec.Email = '' then Error(EmptyMailErr, Rec.FieldCaption(Email), Rec."Candidate No");
        exit(Rec.Email);
    end;
}
