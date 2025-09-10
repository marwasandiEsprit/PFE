table 50106 "Mission Request"
{
    Caption = 'Demande Ordre Mission';
    DataClassification = ToBeClassified;
    DrillDownPageId = "Mission Request List";
    LookupPageId = "Mission Request List";

    fields
    {
        field(1; "Mission Request No"; Code[20])
        {
            Caption = 'N° Demande';
            DataClassification = ToBeClassified;
        }
        field(2; "Requester No"; Code[20])
        {
            Caption = 'N° Demandeur';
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
        field(3; "Requester FullName"; Text[100])
        {
            TableRelation = Employee;
            Caption = 'Nom et Prénom';
            DataClassification = ToBeClassified;
        }
        field(4; "Mission Request Date"; Date)
        {
            Caption = 'Date Demande';
            DataClassification = ToBeClassified;
        }
        field(5; "Mission Purpose"; Text[1200])
        {
            Caption = 'Objet Mission';
            DataClassification = ToBeClassified;
        }
        field(6; "Mission Location"; Text[1200])
        {
            Caption = 'Lieu Mission';
            DataClassification = ToBeClassified;
        }
        field(7; "Start Date"; Date)
        {
            Caption = 'Date Début';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                DaysBetween: Integer;
            begin
                if("Start Date" <> 0D)then begin
                    DaysBetween:="Start Date" - "Mission Request Date";
                    if DaysBetween < 14 then Error('The request date must be at least 14 days before the mission start date. You only have %1 day(s) left.', DaysBetween);
                end;
            end;
        }
        field(8; "End Date"; Date)
        {
            Caption = 'Date Fin';
            DataClassification = ToBeClassified;
        }
        field(9; "Mission Type";enum "Mission Type")
        {
            Caption = 'Type de Mission';
        }
        field(10; "Request Status";Enum "Status")
        {
            Caption = 'Request Status';
        }
        field(11; "Reject Reason"; Code[20])
        {
            Caption = 'Motif de rejet';
            TableRelation = "Reason Code";
            DataClassification = ToBeClassified;
        }
        field(12; Approver1; Code[50])
        {
            Caption = 'Approver 1';
            Editable = false;
        }
        field(13; Approver2; Code[50])
        {
            Caption = 'Approver 2';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Mission Request No")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Mission Request No", "Start Date", "End Date", "Request Status")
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
        "Mission Request No":=NoSerie.GetNextNo("RH Setup"."Mission Request No", Today);
    end;
    trigger OnModify()
    var
        RecBefore: Record "Mission Request";
        ModifyErr: Label 'Impossible de modifier cette demande après approbation.';
    begin
        RecBefore.Get(Rec."Mission Request No");
        if(RecBefore."Request Status" = RecBefore."Request Status"::Approved)then Error(ModifyErr);
    end;
    trigger OnDelete()
    begin
    end;
    trigger OnRename()
    begin
    end;
    procedure PerformMannalReleaseMissionRequest(MissionRequest: Record "Mission Request")
    begin
        CheckMandatoryFieldsMission(Rec);
        MissionRequest.TestField("Request Status", MissionRequest."Request Status"::Open);
        MissionRequest."Request Status":=MissionRequest."Request Status"::Released;
        MissionRequest.Modify(false);
    end;
    procedure CheckMandatoryFieldsMission(MissionRequest: Record "Mission Request")
    begin
        MissionRequest.TestField("Mission Request Date");
        MissionRequest.TestField("Start Date");
        MissionRequest.TestField("Mission Purpose");
        MissionRequest.TestField("Mission Location");
        MissionRequest.TestField("Mission Type");
        MissionRequest.TestField("End Date");
    end;
    procedure SendApprovalMissionRequest(MissionRequest: Record "Mission Request")
    var
        RhSetup: Record "RH Setup";
    begin
        MissionRequest.TestField("Request Status", MissionRequest."Request Status"::Released);
        MissionRequest."Request Status":=MissionRequest."Request Status"::"Pending Approval";
        RhSetup.Get();
        MissionRequest.Validate(Approver1, RhSetup.Approver1);
        MissionRequest.Validate(Approver2, RhSetup.Approver2);
        MissionRequest.Modify(false);
    end;
    procedure SendApprovalRequestEmail(MissionRequest: Record "Mission Request")
    var
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        SubjectLbl: Label 'Demande d''approbation de la demande de recrutement %1';
        BodyTxt: Text[1024];
    begin
        //String :=   System.GetUrl(ClientType: ClientType [, Company: Text] [, ObjectType: ObjectType] [, ObjectId: Integer] [, Record: Record] [, UseFilters: Boolean])
        BodyTxt:=System.GetUrl(ClientType::Web, CompanyName, ObjectType::Page, 50109, MissionRequest, false);
        //Methode 1 : une seule adresse
        EmailMessage.Create(GetApprovalEmailAddresses, StrSubstNo(SubjectLbl, MissionRequest."Mission Request No"), BodyTxt);
        //Methode 2 : Plusieurs adresses
        // EmailMessage.Create(GetApprovalEmailAddressesList, StrSubstNo(SubjectLbl, MissionRequest."Request No"), BodyTxt, false);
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
    procedure CancelApprovalMissionRequest(MissionRequest: Record "Mission Request")
    begin
        MissionRequest.TestField("Request Status", MissionRequest."Request Status"::"Pending Approval");
        MissionRequest."Request Status":=MissionRequest."Request Status"::Released;
        MissionRequest.Modify(false);
    end;
    procedure RejectMissionRequest(MissionRequest: Record "Mission Request")
    var
        RhSetup: Record "RH Setup";
    begin
        MissionRequest.TestField("Request Status", MissionRequest."Request Status"::"Pending Approval");
        MissionRequest.TestField("Reject Reason");
        RhSetup.Get();
        MissionRequest.Validate(Approver1, RhSetup.Approver1);
        MissionRequest."Request Status":=MissionRequest."Request Status"::Released;
        MissionRequest.Modify(false);
    end;
    procedure PerformManualApprovedMissionRequest(MissionRequest: Record "Mission Request")
    var
        RhSetup: Record "RH Setup";
    begin
        MissionRequest.TestField("Request Status", MissionRequest."Request Status"::"Pending Approval");
        RhSetup.Get();
        MissionRequest.Validate(Approver1, RhSetup.Approver1);
        MissionRequest."Request Status":=MissionRequest."Request Status"::Approved;
        MissionRequest.Modify(false);
    end;
    procedure CreateAndShowNewMissionOrdre(MissionRequest: Record "Mission Request")
    var
        MissionOrder: Record "Mission Order";
        MissionOrderPage: Page "Mission Order Card";
        EmployeeLine: Record "Employee Mission Order Line";
        MissionRequestEmployee: Record "Employee Line";
        // DoublonMissionOrerErr: Label 'Un ordre de mission a déjà été généré pour la demande %1.';
        DoublonMissionOrerErr: Label 'Un ordre de mission existe déjà pour la demande %1. Voulez-vous l’ouvrir ?';
        LineNo: Integer;
    begin
        MissionRequest.TestField("Request Status", MissionRequest."Request Status"::Approved);
        MissionOrder.Reset();
        MissionOrder.SetRange("Mission Request No", MissionRequest."Mission Request No");
        // if not MissionOrder.IsEmpty then
        //     Error(DoublonMissionOrerErr, MissionRequest."Mission Request No");
        if MissionOrder.FindFirst()then begin
            // Demander confirmation à l'utilisateur pour ouvrir l'ordre existant
            if Confirm(DoublonMissionOrerErr, false, MissionRequest."Mission Request No")then Page.Run(PAGE::"Mission Order Card", MissionOrder);
        end
        else
        begin
            MissionOrder.Init();
            MissionOrder."Mission Request No":=MissionRequest."Mission Request No";
            MissionOrder."Requester No":=MissionRequest."Requester No";
            MissionOrder."Requester FullName":=MissionRequest."Requester FullName";
            MissionOrder."Mission Type":=MissionRequest."Mission Type";
            MissionOrder."Start Date":=MissionRequest."Start Date";
            MissionOrder."End Date":=MissionRequest."End Date";
            MissionOrder."Mission Location":=MissionRequest."Mission Location";
            MissionOrder.Insert(true);
            MissionOrder.SetRange("Mission Request No", MissionRequest."Mission Request No");
            Page.Run(PAGE::"Mission Order Card", MissionOrder);
        end;
    end;
}
