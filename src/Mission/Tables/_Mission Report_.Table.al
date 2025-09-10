table 50111 "Mission Report"
{
    Caption = 'Compte Rendu Mission';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Report No."; Code[20])
        {
            Caption = 'N°';
        }
        field(2; "Request No"; Code[20])
        {
            Caption = 'N° Demande';
        }
        field(3; "Mission Type";enum "Mission Type")
        {
            Editable = false;
        }
        field(4; "Requester No"; Code[20])
        {
            Caption = 'N° employé';
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Employee: Record Employee;
            begin
                if "Requester No" <> '' then begin
                    Employee.Get("Requester No");
                    "Requester FullName":=Employee.FullName();
                end;
            end;
        }
        field(5; "Requester FullName"; Text[100])
        {
            Caption = 'Nom et prénom';
            TableRelation = Employee;
        }
        field(6; "Report Date"; Date)
        {
            Caption = 'Date Rédaction';
        }
        field(7; Content; Text[1200])
        {
            Caption = 'Contenu';
        }
        field(8; "Mission Order No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Mission Order";
            Caption = 'N° Order de mission';
        }
        field(9; "Validation Status";Enum "Validation Status")
        {
            Caption = 'Statut de validation';
            Editable = false;
        }
        field(10; "Reject Reason"; Code[20])
        {
            Caption = 'Motif de rejet';
            TableRelation = "Reason Code";
            DataClassification = ToBeClassified;
        }
        field(11; Approver1; Code[50])
        {
            Caption = 'Approver 1';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Report No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        NoSerie: Codeunit "No. Series";
        "RH Setup": Record "RH Setup";
    begin
        "RH Setup".Get();
        "Report No.":=NoSerie.GetNextNo("RH Setup"."Mission Report No", Today);
        if "Report Date" = 0D then "Report Date":=Today;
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
    // procedure CheckMandatoryFieldsMissionReport
    procedure SendApprovalMissionReport(MissionReport: Record "Mission Report")
    var
        RhSetup: Record "RH Setup";
    begin
        MissionReport.TestField("Validation Status", MissionReport."Validation Status"::Open);
        MissionReport."Validation Status":=MissionReport."Validation Status"::PendingValidation;
        RhSetup.get();
        MissionReport.Validate(Approver1, RhSetup.Approver1);
        MissionReport.Modify(false);
    end;
    procedure SendApprovalMissionReportEmail(MissionReport: Record "Mission Report")
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        SubjectLbl: Label 'Demande d''approbation de compte rendu de mission %1';
        BodyTxt: Text[1024];
    begin
        //String :=   System.GetUrl(ClientType: ClientType [, Company: Text] [, ObjectType: ObjectType] [, ObjectId: Integer] [, Record: Record] [, UseFilters: Boolean])
        BodyTxt:=System.GetUrl(ClientType::Web, CompanyName, ObjectType::Page, 50142, MissionReport, false);
        //Methode 1 : une seule adresse
        EmailMessage.Create(GetApprovalEmailAddresses, StrSubstNo(SubjectLbl, MissionReport."Report No."), BodyTxt);
        //Methode 2 : Plusieurs adresses
        // EmailMessage.Create(GetApprovalEmailAddressesList, StrSubstNo(SubjectLbl, MissionRequest."Request No"), BodyTxt, false);
        //Email.Send(EmailMessage);  //Pour envoyer l'email sans afficher l'editeur
        Email.OpenInEditor(EmailMessage);
    end;
    local procedure GetApprovalEmailAddresses(): Text var
        RhSetup: Record "RH Setup";
        User: Record User;
        ApproverEmptyErr: Label '%1 ou %2 doit être différent de vide';
        EmptyMailErr: Label '%1 de l''utilisateur %2 doit être différent de vide';
    begin
        RhSetup.Get();
        if(RhSetup.Approver1 = '') and (RhSetup.Approver2 = '')then Error(ApproverEmptyErr, RhSetup.FieldCaption(Approver1), RhSetup.FieldName(Approver2));
        if RhSetup.Approver1 <> '' then begin
            Clear(User);
            User.SetRange("User Name", RhSetup.Approver1);
            User.FindFirst();
            if User."Contact Email" = '' then Error(EmptyMailErr, User.FieldCaption("Contact Email"), User."User Name");
        //User.TestField("Contact Email");
        end;
        exit(User."Contact Email");
    end;
    procedure CancelApprovalMissionReport(MissionReport: Record "Mission Report")
    begin
        MissionReport.TestField("Validation Status", MissionReport."Validation Status"::PendingValidation);
        MissionReport."Validation Status":=MissionReport."Validation Status"::Open;
        MissionReport.Modify(false);
    end;
    procedure RejectMissionReport(MissionReport: Record "Mission Report")
    var
        RhSetup: Record "RH Setup";
    begin
        MissionReport.TestField("Validation Status", MissionReport."Validation Status"::PendingValidation);
        MissionReport.TestField("Reject Reason");
        RhSetup.Get();
        MissionReport.Validate(Approver1, RhSetup.Approver1);
        MissionReport."Validation Status":=MissionReport."Validation Status"::Rejected;
        MissionReport.Modify(false);
    end;
    procedure PerformManualApprovedMissionReport(MissionReport: Record "Mission Report")
    var
        RhSetup: Record "RH Setup";
    begin
        MissionReport.TestField("Validation Status", MissionReport."Validation Status"::PendingValidation);
        RhSetup.Get();
        MissionReport.Validate(Approver1, RhSetup.Approver1);
        MissionReport."Validation Status":=MissionReport."Validation Status"::Validated;
        MissionReport.Modify(false);
    end;
    // procedure ArchiveMissionReport(MissionReport: Record "Mission Report"): Boolean
    // var
    //     MissionReportArchive: Record "Mission Report Archive";
    //     UserMgt: Codeunit "User Management";
    //     ArchiveSuccessMsg: Label 'Compte rendu archivé avec succès.';
    //     ValidationStatusErr: Label 'Le statut de validation doit être ''Validé'' pour archiver. Statut actuel : %1', Comment = '%1 = Statut actuel';
    // begin
    //     // Vérification du statut de validation
    //     if MissionReport."Validation Status" <> MissionReport."Validation Status"::Validated then
    //         Error(ValidationStatusErr, MissionReport."Validation Status");
    //     // Vérifier si déjà archivé
    //     MissionReportArchive.SetRange("Mission Report No", MissionReport."Report No.");
    //     if not MissionReportArchive.IsEmpty() then
    //         Error('Ce compte rendu a déjà été archivé.');
    //     // Assignation MANUELLE des champs au lieu de TransferFields
    //     MissionReportArchive.Init();
    //     MissionReportArchive."Mission Report No" := MissionReport."Report No.";
    //     MissionReportArchive."Request No" := MissionReport."Request No";
    //     MissionReportArchive."Mission Type" := MissionReport."Mission Type";
    //     MissionReportArchive."Requester No" := MissionReport."Requester No";
    //     MissionReportArchive."Requester FullName" := MissionReport."Requester FullName";
    //     MissionReportArchive."Report Date" := MissionReport."Report Date";
    //     MissionReportArchive.Content := MissionReport.Content;
    //     MissionReportArchive."Mission Order No" := MissionReport."Mission Order No";
    //     MissionReportArchive."Validation Status" := MissionReport."Validation Status";
    //     MissionReportArchive."Reject Reason" := MissionReport."Reject Reason";
    //     MissionReportArchive."Date Archived" := Today;
    //     MissionReportArchive."Time Archived" := Time;
    //     MissionReportArchive."Archived By" := CopyStr(UserId(), 1, MaxStrLen(MissionReportArchive."Archived By"));
    //     MissionReportArchive."Version No." := GetNextVersionNo(MissionReport."Report No.");
    //     exit(MissionReportArchive.Insert(true));
    //     if MissionReportArchive.Insert(true) then begin
    //         MissionReport.Delete(true); // Supprime le Mission Report original
    //         Message(ArchiveSuccessMsg);
    //         exit(true);
    //     end else begin
    //         Error('Échec de l''archivage du compte rendu.');
    //         exit(false);
    //     end;
    // end;
    procedure ArchiveMissionReport(MissionReport: Record "Mission Report"): Boolean var
        MissionReportArchive: Record "Mission Report Archive";
        MissionReportToDelete: Record "Mission Report";
        UserMgt: Codeunit "User Management";
        ValidationStatusErr: Label 'Le statut de validation doit être ''Validé'' pour archiver. Statut actuel : %1', Comment = '%1 = Statut actuel';
        ArchiveSuccessMsg: Label 'Compte rendu archivé et supprimé avec succès.';
        ArchiveErrorMsg: Label 'Échec de l''archivage: %1', Comment = '%1 = Message d''erreur';
        DeleteErrorMsg: Label 'Archivage réussi mais échec de la suppression: %1', Comment = '%1 = Message d''erreur';
    begin
        // Vérification du statut de validation
        if MissionReport."Validation Status" <> MissionReport."Validation Status"::Validated then Error(ValidationStatusErr, MissionReport."Validation Status");
        // Vérifier si déjà archivé
        MissionReportArchive.SetRange("Mission Report No", MissionReport."Report No.");
        if not MissionReportArchive.IsEmpty()then Error('Ce compte rendu a déjà été archivé.');
        // Trouver l'enregistrement à supprimer
        if not MissionReportToDelete.Get(MissionReport."Report No.")then Error('Compte rendu non trouvé.');
        // Assignation manuelle des champs
        MissionReportArchive.Init();
        MissionReportArchive."Request No":=MissionReportToDelete."Request No";
        MissionReportArchive."Mission Type":=MissionReportToDelete."Mission Type";
        MissionReportArchive."Requester No":=MissionReportToDelete."Requester No";
        MissionReportArchive."Requester FullName":=MissionReportToDelete."Requester FullName";
        MissionReportArchive."Report Date":=MissionReportToDelete."Report Date";
        MissionReportArchive.Content:=MissionReportToDelete.Content;
        MissionReportArchive."Mission Order No":=MissionReportToDelete."Mission Order No";
        MissionReportArchive."Validation Status":=MissionReportToDelete."Validation Status";
        MissionReportArchive."Reject Reason":=MissionReportToDelete."Reject Reason";
        MissionReportArchive."Mission Report No":=MissionReportToDelete."Report No.";
        MissionReportArchive."Date Archived":=Today;
        MissionReportArchive."Time Archived":=Time;
        MissionReportArchive."Archived By":=CopyStr(UserId(), 1, MaxStrLen(MissionReportArchive."Archived By"));
        MissionReportArchive."Version No.":=GetNextVersionNo(MissionReportToDelete."Report No.");
        // Insérer l'archive
        if not MissionReportArchive.Insert(true)then Error(ArchiveErrorMsg, GetLastErrorText());
        // Supprimer l'original
        if not MissionReportToDelete.Delete(true)then Error(DeleteErrorMsg, GetLastErrorText());
        Message(ArchiveSuccessMsg);
        exit(true);
    end;
    local procedure GetNextVersionNo(ReportNo: Code[20]): Integer var
        MissionReportArchive: Record "Mission Report Archive";
    begin
        MissionReportArchive.SetRange("Mission Report No", ReportNo);
        if MissionReportArchive.FindLast()then exit(MissionReportArchive."Version No." + 1)
        else
            exit(1);
    end;
}
