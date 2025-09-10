enum 50104 Status
{
    Extensible = false;

    value(0; Open)
    {
    Caption = 'Ouvert';
    }
    value(1; Released)
    {
    Caption = 'Lancé';
    }
    value(2; "Pending Approval")
    {
    Caption = 'Appbrobation en attente';
    }
    value(3; Approved)
    {
    Caption = 'Approuvé';
    }
    value(4; Rejected)
    {
    Caption = 'Rejeté';
    }
    value(5; Closed)
    {
    Caption = 'Clôturé';
    }
}
