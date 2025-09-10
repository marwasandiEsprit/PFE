table 50105 Interview
{
    caption = 'Entretien';
    DataClassification = ToBeClassified;
    DrillDownPageId = "Interview List";
    LookupPageId = "Interview List";

    fields
    {
        field(1; "Interview No."; Code[20])
        {
            caption = 'N°';
            DataClassification = ToBeClassified;
        }
        field(3; "Interview Date"; Date)
        {
            Caption = 'Date entretien';
            DataClassification = ToBeClassified;
        }
        field(4; "Interview Type";enum "Interview Type")
        {
            caption = 'Type entretien';
            DataClassification = ToBeClassified;
        }
        field(5; Feedback; Text[50])
        {
            Caption = 'Feedback';
            DataClassification = ToBeClassified;
        }
        field(6; "Interview Status";enum "Interview Status")
        {
            Caption = 'Statut entretien';
            DataClassification = ToBeClassified;
        }
        field(7; "Interview Time"; Time)
        {
            Caption = 'Heure entretien';
            DataClassification = ToBeClassified;
        }
        field(8; StatutNotification; Option)
        {
            OptionMembers = "Non envoyée", Envoyée, Erreur;
            DataClassification = ToBeClassified;
        }
        field(9; "Request No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N° demande de recrutement';
            TableRelation = "Recruitment Request";

            trigger OnValidate()
            var
                Request: Record "Recruitment Request";
            begin
                if "Request No" <> '' then begin
                    Request.Get("Request No");
                    "Position No":=Request."Position No";
                    "Position Title":=Request."Position Title";
                end;
            end;
        }
        field(10; "Position No"; code[20])
        {
            Caption = 'N° poste';
            DataClassification = ToBeClassified;
            TableRelation = Position;
        }
        field(11; "Position Title"; Text[50])
        {
            Caption = 'Titre de poste';
            TableRelation = Position;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(key1; "Interview No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Interview No.", "Request No", "Position Title")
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
        "Interview No.":=NoSerie.GetNextNo("RH Setup"."No Entretient Rect", Today);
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
    procedure InsertInterviewLineFromApplicationList(Interview: Record Interview; ApplicationRec: Record Application)
    var
        InterViewAppLine: Record "Interview Application Line";
    begin
        InterViewAppLine.Init();
        InterViewAppLine.Validate("Interview No", Interview."Interview No.");
        InterViewAppLine.Validate("Line No", GetNextLineNo(Interview));
        InterViewAppLine.Validate("Candidate No", ApplicationRec."Candidate No");
        InterViewAppLine.Insert();
    end;
    procedure GetNextLineNo(Interview: Record Interview): Integer var
        InterViewAppLine: Record "Interview Application Line";
    begin
        Clear(InterViewAppLine);
        InterViewAppLine.SetRange("Interview No", Interview."Interview No.");
        if InterViewAppLine.FindLast()then exit(InterViewAppLine."Line No" + 10000)
        else
            exit(10000);
    end;
    procedure IsApplicationLineExist(Application: Record Application): Boolean var
        InterviewApplicationLine: Record "Interview Application Line";
    begin
        clear(InterviewApplicationLine);
        InterviewApplicationLine.SetRange("Interview No", Rec."Interview No.");
        InterviewApplicationLine.SetRange("Candidate No", Application."Candidate No");
        // 1er methode
        // exit (not InterviewApplicationLine.IsEmpty());
        exit(InterviewApplicationLine.IsEmpty());
    end;
    procedure CreateAndShowNewInterviewInvitation(InterviewJob: Record Interview)
    var
        Invitation: Record " Interview Invitation";
        InvitationPage: Page "Interview Invitation Card";
    begin
        Invitation.Init();
        Invitation."Interview No.":=InterviewJob."Interview No.";
        Invitation."Interview Date":=InterviewJob."Interview Date";
        Invitation."Interview Time":=InterviewJob."Interview Time";
        Invitation."Position No":=InterviewJob."Position No";
        Invitation."Position Title":=InterviewJob."Position Title";
        Invitation."Request No":=InterviewJob."Request No";
        Invitation.Insert(true);
        Invitation.SetRange("Interview No.", InterviewJob."Interview No.");
        Page.run(PAGE::"Interview Invitation Card", Invitation);
    end;
}
