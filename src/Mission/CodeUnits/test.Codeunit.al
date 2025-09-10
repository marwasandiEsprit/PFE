codeunit 50101 test
{
    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Factbox", OnBeforeOnAfterGetCurrRecord, '', false, false)]
    local procedure MyProcedure(var DocumentAttachment: Record "Document Attachment"; var AttachmentCount: Integer; var IsHandled: Boolean)
    begin

        AttachmentCount := DocumentAttachment.Count();
        //AttachmentCount := 10;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Factbox", OnBeforeDrillDown, '', false, false)]
    local procedure Document(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        MissionReport: Record "Mission Report";
    begin
        RecRef.Open(Database::"Mission Report");
        if MissionReport.Get(DocumentAttachment."No.") then RecRef.GetTable(MissionReport);
    end;
}
