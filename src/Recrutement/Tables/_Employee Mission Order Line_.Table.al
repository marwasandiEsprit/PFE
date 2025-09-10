table 50118 "Employee Mission Order Line"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Line No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Mission Order No"; Code[20])
        {
            Caption = 'N° ordre mission';
            DataClassification = ToBeClassified;
        }
        field(3; "Employee No"; Code[20])
        {
            Caption = 'N° employé';
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Employee: Record Employee;
            begin
                if "Employee No" <> '' then begin
                    Employee.Get("Employee No");
                    "Requester FullName":=Employee.FullName();
                end;
            end;
        }
        field(4; "Requester FullName"; Text[100])
        {
            TableRelation = Employee;
            Caption = 'Nom et Prénom';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Mission Order No", "Line No")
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
}
