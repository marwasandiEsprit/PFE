table 50101 "Mission Report Archive"
{
    Caption = 'Mission Report Archive';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Mission Report No"; Code[20])
        {
            Caption = 'Mission Report No';
        }
        field(3; "Request No"; Code[20])
        {
            Caption = 'N° Demande';
        }
        field(4; "Mission Type";enum "Mission Type")
        {
            Editable = false;
        }
        field(5; "Requester No"; Code[20])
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
        field(6; "Requester FullName"; Text[100])
        {
            Caption = 'Nom et prénom';
            TableRelation = Employee;
        }
        field(7; "Report Date"; Date)
        {
            Caption = 'Date Rédaction';
        }
        field(8; Content; Text[1200])
        {
            Caption = 'Contenu';
        }
        field(9; "Mission Order No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Mission Order";
            Caption = 'N° Order de mission';
        }
        field(10; "Validation Status";Enum "Validation Status")
        {
            Caption = 'Statut de validation';
        }
        field(11; "Reject Reason"; Code[20])
        {
            Caption = 'Motif de rejet';
            TableRelation = "Reason Code";
            DataClassification = ToBeClassified;
        }
        field(12; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
        }
        field(13; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
        }
        field(14; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
        }
        field(15; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
    }
    keys
    {
        key(PK; "No.", "Version No.")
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
        "No.":=NoSerie.GetNextNo("RH Setup"."Mission Report Archive No", Today);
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
    procedure DisplayUserInformationBySID(SID: Guid)
    var
        User: Record User;
    begin
        User.FilterGroup(2);
        User.SetRange("User Security ID", SID);
        User.FilterGroup(0);
        if not User.FindLast()then exit;
        OpenUserPageForSelectedUser(User);
    end;
    local procedure OpenUserPageForSelectedUser(var User: Record User)
    var
        UserLookup: Page "User Lookup";
    begin
        UserLookup.Editable:=false;
        UserLookup.SetTableView(User);
        UserLookup.RunModal();
    end;
}
