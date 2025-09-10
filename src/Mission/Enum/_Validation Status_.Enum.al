enum 50113 "Validation Status"
{
    Extensible = true;

    value(0; Open)
    {
    Caption = 'Ouvert';
    }
    value(1; "PendingValidation")
    {
    Caption = 'En attente de validation';
    }
    value(2; "Validated")
    {
    Caption = 'Validé';
    }
    value(3; "Rejected")
    {
    Caption = 'Rejeté';
    }
}
