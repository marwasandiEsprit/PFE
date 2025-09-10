pageextension 50100 "ExtensionName" extends "User Setup" //OriginalId
{
    layout
    {
        addlast(Control1)
        {
            field("Approved job request"; Rec."Approved job request")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Reject Job Request field.', Comment = '%';
            }
            field("Reject Job Request"; Rec."Reject Job Request")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Reject Job Request field.', Comment = '%';
            }
        }
    }
}
