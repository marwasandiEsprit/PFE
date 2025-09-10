table 50113 "Recruiter Line"
{
    Caption = 'Ligne  recruteur';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Interview No."; Code[20])
        {
            caption = 'N° entretien';
            DataClassification = ToBeClassified;
            TableRelation = Interview;
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'N° ligne';
            DataClassification = ToBeClassified;
        }
        field(3; "Recruiter No"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Nom';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(5; Status;Enum "Status")
        {
            Caption = 'Statut';
        }
        field(6; "Reject Reason"; Code[20])
        {
            Caption = 'Motif de rejet';
            TableRelation = "Reason Code";
        }
    }
    keys
    {
        key(Key1; "Interview No.", "Line No")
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
    procedure SendApprovalInterview(Recruiter: Record "Recruiter Line")
    var
        RhSetup: Record "RH Setup";
    begin
        Clear(Recruiter);
        Recruiter.SetRange("Interview No.", "Interview No.");
        if Recruiter.FindSet()then repeat Recruiter.TestField(Status, Recruiter.Status::Open);
                Recruiter.Status:=Recruiter.Status::"Pending Approval";
                Recruiter.Modify(false);
            until Recruiter.Next() = 0;
    end;
    procedure SendApprovalInterviewEmail(EntretienRec: Record Interview)
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        SubjectLbl: Label 'Demande d''approbation de la demande de recrutement %1';
        BodyTxt: Text[1024];
    begin
        BodyTxt:=System.GetUrl(ClientType::Web, CompanyName, ObjectType::Page, 50107, EntretienRec, true);
        EmailMessage.Create(GetApprovalEmailAddressesList(EntretienRec), StrSubstNo(SubjectLbl, EntretienRec."Interview No."), BodyTxt, false);
        // Pour envoi direct :
        // Email.Send(EmailMessage);
        // Pour affichage dans l'éditeur Outlook :
        Email.OpenInEditor(EmailMessage);
    end;
    local procedure GetApprovalEmailAddressesList(EntretienRec: Record Interview): List of[Text]var
        User: Record User;
        AddressList: List of[Text];
        RecruiterLine: Record "Recruiter Line";
        Interview: Record Interview;
    begin
        // Relire l'en-tête pour s'assurer que le champ "Interview No." est correct
        if not Interview.Get(EntretienRec."Interview No.")then Error('Entretien %1 introuvable.', EntretienRec."Interview No.");
        RecruiterLine.Reset();
        RecruiterLine.SetRange("Interview No.", Interview."Interview No.");
        if RecruiterLine.FindSet()then repeat // Recherche par User Name
                User.Reset();
                User.SetRange("User Name", RecruiterLine."Recruiter No");
                if not User.FindFirst()then begin
                    // Recherche par Full Name si pas trouvé
                    User.Reset();
                    User.SetRange("Full Name", RecruiterLine."Recruiter No");
                    User.FindFirst();
                end;
                if User."Contact Email" <> '' then AddressList.Add(User."Contact Email");
            until RecruiterLine.Next() = 0
        else
            Message('Aucune recruteur trouvée pour Interview No. %1', Interview."Interview No.");
        exit(AddressList);
    end;
    procedure CancelApprovalInterview(Recruiter: Record "Recruiter Line")
    var
        RhSetup: Record "RH Setup";
    begin
        Clear(Recruiter);
        Recruiter.SetRange("Interview No.", "Interview No.");
        if Recruiter.FindSet()then repeat Recruiter.TestField(Status, Recruiter.Status::"Pending Approval");
                Recruiter.Status:=Recruiter.Status::Open;
                // RhSetup.Get();
                // DemandeRecutement.Validate(Approver1, RhSetup.Approver1);
                // DemandeRecutement.Validate(Approver2, RhSetup.Approver2);
                Recruiter.Modify(false);
            until Recruiter.Next() = 0;
    end;
    procedure RejectJobRequest(Recruiter: Record "Recruiter Line")
    begin
        Recruiter.TestField(Status, Recruiter.Status::"Pending Approval");
        Recruiter.TestField("Reject Reason");
        Recruiter.Status:=Recruiter.Status::Rejected;
        Recruiter.Modify(false);
    end;
    procedure PerformManualApproved(Recruiter: Record "Recruiter Line")
    var
        User: Record User;
    begin
        Recruiter.TestField(Status, Recruiter.Status::"Pending Approval");
        User.Reset();
        User.SetRange("User Security ID", UserSecurityId()); // utilisateur connecté
        if not User.FindFirst()then Error('Utilisateur connecté introuvable.');
        if(User."User Name" <> Recruiter."Recruiter No") and (User."Full Name" <> Recruiter."Recruiter No")then Error('Vous n''êtes pas autorisé à approuver cet entretien. (Recruteur attendu : %1)', Recruiter."Recruiter No");
        Recruiter.Status:=Recruiter.Status::Approved;
        Recruiter.Modify(false);
    end;
}
