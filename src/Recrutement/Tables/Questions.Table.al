table 50126 Questions
{
    caption = 'Question';
    DataClassification = ToBeClassified;

    fields
    {
        field(4; "QuestionNo"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(1; "Question No"; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "Question"; Text[1200])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Evaluation No"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Evaluation Table";
        }
    }
    keys
    {
        key(Key1; "QuestionNo")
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
