table 50104 Position
{
    caption = 'Poste';
    DataClassification = ToBeClassified;
    DrillDownPageId = "Position List";
    LookupPageId = "Position List";

    fields
    {
        field(1; "Position No"; Code[20])
        {
            Caption = 'N°';
            DataClassification = ToBeClassified;
        }
        field(2; "Position Title"; Text[50])
        {
            Caption = 'Titre de poste';
            DataClassification = ToBeClassified;
        }
        field(3; "Position Description"; Text[2048])
        {
            caption = 'Description de poste';
            DataClassification = ToBeClassified;
        }
        field(4; "Position Status";Enum "Position Status")
        {
            caption = 'Statut';
            DataClassification = ToBeClassified;
        }
        field(5; "Position Opening Date"; Date)
        {
            Caption = 'Date';
            DataClassification = ToBeClassified;
        }
        field(6; Formation; Text[1000])
        {
            Caption = 'Formation';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Position No")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Position No", "Position Title", "Position Description")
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
        "Position No":=NoSerie.GetNextNo("RH Setup"."No Poste", Today);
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
