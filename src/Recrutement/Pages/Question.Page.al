page 50125 Question
{
    Caption = 'Question';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Questions;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Groupe)
            {
                ShowCaption = false;

                field("Question No"; Rec."Question No")
                {
                    ApplicationArea = All;
                }
                field(Question; Rec.Question)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                trigger OnAction()
                begin
                end;
            }
        }
    }
    var myInt: Integer;
}
