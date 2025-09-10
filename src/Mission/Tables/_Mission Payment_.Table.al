table 50114 "Mission Payment"
{
    Caption = 'Paiement Mission';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Payment No."; Code[20])
        {
            Caption = 'N° Paiement';
        }
        field(2; "Mission Order No."; Code[20])
        {
            Caption = 'N° Ordre Mission';
            TableRelation = "Mission Order";
        }
        field(3; "Employee No"; Code[20])
        {
            Caption = 'N° Demandeur';
            TableRelation = Employee;
        }
        field(4; "Amount Paid"; Decimal)
        {
            Caption = 'Montant Versé';
        }
        field(5; "Payment Date"; Date)
        {
            Caption = 'Date Paiement';
        }
        field(6; "Payment Method"; Option)
        {
            Caption = 'Moyen Paiement';
            OptionMembers = Check, Transfer, Cash;
            OptionCaption = 'Chéque,Virement,Espèces';
        }
        field(7; "Payment Status"; Option)
        {
            Caption = 'Statut Paiement';
            OptionMembers = Préparé, Payé, "En attente";
        }
    }
    keys
    {
        key(PK; "Payment No.")
        {
            Clustered = true;
        }
    }
}
