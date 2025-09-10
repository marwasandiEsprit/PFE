table 50120 "Request Line"
{
    Caption = 'Ligne Demande';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Request No"; code[20])
        {
            Caption = 'N° demande';
            DataClassification = ToBeClassified;
            TableRelation = "Recruitment Request";
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'N° ligne';
            DataClassification = ToBeClassified;
        }
        field(3; Skills; Text[100])
        {
            caption = 'Compétence';
            DataClassification = ToBeClassified;
            TableRelation = "Skills Type";

            trigger OnValidate()
            var
                "Skills Type": Record "Skills Type";
            begin
                if Skills <> '' then begin
                    "Skills Type".Get(Skills);
                    Description:="Skills Type".Description;
                end;
            end;
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description de compétence';
            DataClassification = ToBeClassified;
            TableRelation = "Skills Type";
        }
        field(5; "Professional Experience"; DateFormula)
        {
            caption = 'Expérience professionnelle';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Request No", "Line No")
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
