table 50140 "Equipement Line Request"
{
    DataClassification = ToBeClassified;
    Caption = 'Ligne des équipement';

    fields
    {
        field(1; "Line No"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'N°';
        }
        field(2; "Mission Request No"; Code[20])
        {
            Caption = 'N° ordre mission';
            DataClassification = ToBeClassified;
            TableRelation = "Mission Request";
        }
        field(3; Code; code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Transport Method";

            trigger OnValidate()
            var
                Transport: Record "Transport Method";
            begin
                if Code <> '' then begin
                    Transport.Get(Code);
                    "Description":=Transport.Description;
                end;
            end;
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
            TableRelation = "Transport Method".Description;
        }
    }
    keys
    {
        key(PK; "Mission Request No", "Line No")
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
