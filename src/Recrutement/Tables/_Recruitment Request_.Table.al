table 50103 "Recruitment Request"
{
    Caption = 'Demande de recrutement';
    DataClassification = ToBeClassified;
    DrillDownPageId = "Recruitement Request List";
    LookupPageId = "Recruitement Request List";

    fields
    {
        field(1; "Request No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'N°';
        }
        field(2; "Position Title"; Text[50])
        {
            Caption = 'Titre de poste';
            TableRelation = Position;
        }
        field(3; "Position Description"; Text[2048])
        {
            caption = 'Description de poste';
            TableRelation = Position;
        }
        field(4; "Number of Position"; Integer)
        {
            Caption = 'Nombre de poste';
            DataClassification = ToBeClassified;
        }
        field(5; "Request Date"; Date)
        {
            caption = 'Date de demande';
            DataClassification = ToBeClassified;
        }
        field(6; SDR;Enum StatutDemandeRec)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Request Type";Enum "Request Type")
        {
            caption = 'Type de recrutement';
            DataClassification = ToBeClassified;
        }
        field(8; Status;Enum "Status")
        {
            Caption = 'Statut demande recutement';
            Editable = false;
        }
        field(9; "Position No"; code[20])
        {
            Caption = 'N° poste';
            DataClassification = ToBeClassified;
            TableRelation = Position;

            trigger OnValidate()
            var
                Position: Record Position;
            begin
                if "Position No" <> '' then begin
                    Position.Get("Position No");
                    "Position Title":=Position."Position Title";
                    "Position Description":=Position."Position Description";
                end;
            end;
        }
        field(12; "Reject Reason"; Code[20])
        {
            Caption = 'Motif de rejet';
            TableRelation = "Reason Code";
        }
        //field(13; TestDF; DateFormula)
        //{ }
        // field(13; Comment; Text[50])
        // { }
        field(13; Approver1; Code[50])
        {
            Caption = 'Approver 1';
            Editable = false;
        }
        field(14; Approver2; Code[50])
        {
            Caption = 'Approver 2';
            Editable = false;
        }
        field(15; "Signature DG"; MediaSet)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Request No")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Request No", "Position No", "Position Title")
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
        "Request No":=NoSerie.GetNextNo("RH Setup"."No Demande Rect", Today);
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
    procedure PerformManualRelease(DemandeRecutement: Record "Recruitment Request")
    var
    begin
        CheckMandatoryFields(Rec);
        DemandeRecutement.TestField(Status, DemandeRecutement.Status::Open);
        DemandeRecutement.Status:=DemandeRecutement.Status::Released;
        DemandeRecutement.Modify(false);
    end;
    local procedure CheckMandatoryFields(RequestRec: Record "Recruitment Request")
    var
        RequestLine: Record "Request Line";
        JobRequestLineEmptyErr: Label 'La demande %1 doit contenir au moins une compétence.';
    begin
        RequestRec.TestField("Request Date");
        RequestRec.TestField("Request Type");
        RequestRec.TestField("Number of Position");
        Clear(RequestLine);
        RequestLine.SetRange("Request No", RequestRec."Request No");
        if RequestLine.IsEmpty()then //RequestRec.Comment := StrSubstNo(JobRequestLineEmptyErr, RequestRec."Request No");
            //RequestRec.Modify();
            Error(JobRequestLineEmptyErr, RequestRec."Request No");
    end;
    procedure PerformManualReopen(DemandeRecutement: Record "Recruitment Request")
    var
        StatusErr: Label 'Status must be %1, or %2, or %3';
    begin
        if not(DemandeRecutement.Status in[DemandeRecutement.Status::Released, DemandeRecutement.Status::Rejected, DemandeRecutement.Status::Closed])then error(StatusErr, DemandeRecutement.Status::Released, DemandeRecutement.Status::Rejected, DemandeRecutement.Status::Closed);
        DemandeRecutement.Status:=DemandeRecutement.Status::Open;
        DemandeRecutement."Reject Reason":='';
        //Clear(DemandeRecutement.Motif);
        DemandeRecutement.Modify(false);
    end;
    procedure ShowListApplication(DemandeRecutement: Record "Recruitment Request")
    var
        app: Record Application;
        ApplicationList: Page "Application List";
        ShowListApplixationErr: Label '❌ Impossible d''afficher la liste des candidatures : la demande de recrutement doit d''abord être approuvée.';
    begin
        if not(DemandeRecutement.Status in[DemandeRecutement.Status::Approved])then Error(ShowListApplixationErr);
        app.SetRange("Request No", DemandeRecutement."Request No");
        ApplicationList.SetTableView(App);
        ApplicationList.Run();
    end;
    procedure SendApprovalRequest(DemandeRecutement: Record "Recruitment Request")
    var
        RhSetup: Record "RH Setup";
    begin
        DemandeRecutement.TestField(Status, DemandeRecutement.Status::Released);
        DemandeRecutement.Status:=DemandeRecutement.Status::"Pending Approval";
        RhSetup.Get();
        DemandeRecutement.Validate(Approver1, RhSetup.Approver1);
        DemandeRecutement.Validate(Approver2, RhSetup.Approver2);
        DemandeRecutement.Modify(false);
    end;
    procedure SendApprovalRequestEmail(DemandeRecutement: Record "Recruitment Request")
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        SubjectLbl: Label 'Demande d''approbation de la demande de recrutement %1';
        BodyTxt: Text[1024];
    begin
        //String :=   System.GetUrl(ClientType: ClientType [, Company: Text] [, ObjectType: ObjectType] [, ObjectId: Integer] [, Record: Record] [, UseFilters: Boolean])
        BodyTxt:=System.GetUrl(ClientType::Web, CompanyName, ObjectType::Page, 50117, DemandeRecutement, false);
        //Methode 1 : une seule adresse
        EmailMessage.Create(GetApprovalEmailAddresses, StrSubstNo(SubjectLbl, DemandeRecutement."Request No"), BodyTxt);
        //Methode 2 : Plusieurs adresses
        // EmailMessage.Create(GetApprovalEmailAddressesList, StrSubstNo(SubjectLbl, DemandeRecutement."Request No"), BodyTxt, false);
        //Email.Send(EmailMessage);  //Pour envoyer l'email sans afficher l'editeur
        Email.OpenInEditor(EmailMessage);
    end;
    local procedure GetApprovalEmailAddressesList(): List of[Text]var
        RhSetup: Record "RH Setup";
        User: Record User;
        AddressList: List of[Text];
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
            AddressList.Add(User."Contact Email");
        end;
        if RhSetup.Approver2 <> '' then begin
            Clear(User);
            User.SetRange("User Name", RhSetup.Approver2);
            User.FindFirst();
            AddressList.Add(User."Contact Email");
        end;
        exit(AddressList);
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
        // if RhSetup.Approver2 <> '' then begin
        //     Clear(User);
        //     User.SetRange("User Name", RhSetup.Approver2);
        //     User.FindFirst();
        //     User.TestField("Contact Email");
        // end;
        exit(User."Contact Email");
    end;
    procedure CancelApprovalRequest(DemandeRecutement: Record "Recruitment Request")
    begin
        DemandeRecutement.TestField(Status, DemandeRecutement.Status::"Pending Approval");
        DemandeRecutement.Status:=DemandeRecutement.Status::Released;
        DemandeRecutement.Approver1:='';
        DemandeRecutement.Approver2:='';
        DemandeRecutement.Modify(false);
    end;
    procedure RejectJobRequest(DemandeRecutement: Record "Recruitment Request")
    begin
        DemandeRecutement.TestField(Status, DemandeRecutement.Status::"Pending Approval");
        DemandeRecutement.TestField("Reject Reason");
        DemandeRecutement.Status:=DemandeRecutement.Status::Rejected;
        DemandeRecutement.Modify(false);
    end;
    procedure PerformManualApproved(DemandeRecutement: Record "Recruitment Request")
    begin
        DemandeRecutement.TestField(Status, DemandeRecutement.Status::"Pending Approval");
        DemandeRecutement.Status:=DemandeRecutement.Status::Approved;
        DemandeRecutement.Modify(false);
    end;
    procedure CreateAndShowNewInterview(DemandeRecutement: Record "Recruitment Request")
    var
        Interview: Record Interview;
        InterviewPage: Page "Interview Card";
    begin
        DemandeRecutement.TestField(Status, DemandeRecutement.Status::Approved);
        Interview.Init();
        Interview."Request No":=DemandeRecutement."Request No";
        Interview."Position No":=DemandeRecutement."Position No";
        Interview."Position Title":=DemandeRecutement."Position Title";
        Interview.Insert(true);
        Interview.SetRange("Request No", DemandeRecutement."Request No");
        page.Run(PAGE::"Interview Card", Interview);
    end;
}
