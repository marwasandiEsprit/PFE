table 50119 "Equipmemnt Order Line"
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
        field(2; "Mission Order No"; Code[20])
        {
            Caption = 'N° ordre mission';
            DataClassification = ToBeClassified;
        }
        field(3; Title; Text[1000])
        {
            Caption = 'Titre';
            DataClassification = ToBeClassified;
        }
        field(4; Numbre; Integer)
        {
            Caption = 'Nombre';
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
