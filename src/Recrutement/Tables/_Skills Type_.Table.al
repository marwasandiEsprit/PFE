table 50122 "Skills Type"
{
    Caption = 'Type de Compétences';
    DataClassification = ToBeClassified;
    LookupPageId = "Skills Type List";
    DrillDownPageId = "Skills Type List";

    fields
    {
        field(1; Code; code[20])
        {
            caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; Description; text[100])
        {
            caption = 'Description';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(pk; code)
        {
            Clustered = true;
        }
    }
}
