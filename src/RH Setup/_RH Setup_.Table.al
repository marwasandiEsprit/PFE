table 50131 "RH Setup"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "No Candidat"; code[20])
        {
            TableRelation = "No. Series";
        }
        field(3; "No Candidature"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(4; "No Contrat"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(5; "No Demande Rect"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(6; "No Employe"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(7; "No Entretient Rect"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(8; "No Evaluation Rect"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(9; "No Planning"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(10; "No Poste"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(11; "No_TableauEvalRec"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(12; "Interview Invitation No"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(13; "Mission Request No"; code[20])
        {
            TableRelation = "No. Series";
        }
        field(14; "Mission Order No"; code[20])
        {
            TableRelation = "No. Series";
        }
        field(15; Approver1; Code[50])
        {
            Caption = 'Approver 1';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(16; Approver2; Code[50])
        {
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(17; "Mission Report No"; code[20])
        {
            TableRelation = "No. Series";
        }
        field(18; "Mission Report Archive No"; code[20])
        {
            TableRelation = "No. Series";
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        // Add changes to field groups here
    }
    var
        myInt: Integer;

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
