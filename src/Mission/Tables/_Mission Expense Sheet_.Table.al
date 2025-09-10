table 50110 "Mission Expense Sheet"
{
    Caption = 'Note de Frais Mission';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'N° ligne';
        }
        field(2; "Mission Order No."; Code[20])
        {
            Caption = 'N° Ordre Mission.';
            TableRelation = "Mission Order";
        }
        field(3; "Item Charges No."; Code[20])
        {
            Caption = 'N° frais';
            TableRelation = "Item Charge";

            trigger OnValidate()
            var
                Item: Record "Item Charge";
            begin
                if "Item Charges No." <> '' then begin
                    Item.Get("Item Charges No.");
                    Description:=Item.Description;
                end;
            end;
        }
        field(4; "Description"; Text[500])
        {
            Caption = 'Description';
            TableRelation = "Item Charge";
        }
        field(5; "Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Montant';
        }
        field(6; "Total Amount"; Decimal)
        {
            Caption = 'Total';
            DecimalPlaces = 0: 4;
            FieldClass = FlowField;
            CalcFormula = Sum("Mission Expense Sheet".Amount WHERE("Mission Order No."=FIELD("Mission Order No.")));
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Mission Order No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
