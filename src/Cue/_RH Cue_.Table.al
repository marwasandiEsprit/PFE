table 50130 "RH Cue"
{
    Caption = 'Activities';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Pending Approval"; Integer)
        {
            CalcFormula = count("Recruitment Request" where(Status=const("Pending Approval"), Approver1=field("Approver 1 Filter")));
            Caption = 'Pending Approval';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; " Number of Accepted Candidates"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Evaluation Table" where("Candidate Status"=filter("Accepte")));
        }
        field(4; "Pending Approval Mission"; Integer)
        {
            CalcFormula = count("Mission Request" where("Request Status"=const("Pending Approval"), Approver1=field("Approver 1 Filter")));
            Caption = 'Pending Approval Missio';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; JobRequestApproval; Integer)
        {
            CalcFormula = count("Recruitment Request" where(Status=const(Approved)));
            FieldClass = FlowField;
        }
        field(6; " Number of EnAttent Candidates"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Evaluation Table" where("Candidate Status"=filter("En attente")));
        }
        field(100; "Approver 1 Filter"; Code[50])
        {
            Caption = 'Approver 1 Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
    local procedure GetAmountFormat(): Text var
        ActivitiesCue: Record "Activities Cue";
    begin
        exit(ActivitiesCue.GetAmountFormat());
    end;
}
