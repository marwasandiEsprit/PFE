tableextension 50120 MyExtension extends "User Setup"
{
    fields
    {
        field(5000; "Approved job request"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5001; "Reject Job Request"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
    // Add changes to keys here
    }
    fieldgroups
    {
    // Add changes to field groups here
    }
    var myInt: Integer;
}
