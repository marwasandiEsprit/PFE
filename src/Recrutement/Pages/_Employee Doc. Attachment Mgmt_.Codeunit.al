codeunit 50100 "Employee Doc. Attachment Mgmt"
{
    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", OnAfterInsertEvent, '', false, false)]
    local procedure OnAfterInsertDocumentAttachment(var Rec: Record "Document Attachment")
    begin
        if Rec."Table ID" = Database::Employee then UpdateEmployeeDocumentStatus(Rec);
    end;
    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", OnAfterModifyEvent, '', false, false)]
    local procedure OnAfterModifyDocumentAttachment(var Rec: Record "Document Attachment")
    begin
        if Rec."Table ID" = Database::Employee then UpdateEmployeeDocumentStatus(Rec);
    end;
    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterDeleteDocumentAttachment(var Rec: Record "Document Attachment")
    begin
        if Rec."Table ID" = Database::Employee then UpdateEmployeeDocumentStatusAfterDelete(Rec);
    end;
    local procedure UpdateEmployeeDocumentStatus(var DocumentAttachment: Record "Document Attachment")
    var
        Employee: Record Employee;
    begin
        if not Employee.Get(DocumentAttachment."No.")then exit;
        // Mettre à jour le statut basé sur le nom du document
        case true of DocumentAttachment."File Name".Contains('CIN') or DocumentAttachment."File Name".Contains('Carte') or DocumentAttachment."File Name".Contains('Identité'): Employee."CIN Attached":=true;
        DocumentAttachment."File Name".Contains('Bulletin') or DocumentAttachment."File Name".Contains('N°3') or DocumentAttachment."File Name".Contains('N3'): Employee."Bulletin N3 Attached":=true;
        DocumentAttachment."File Name".Contains('Naissance') and not(DocumentAttachment."File Name".Contains('Conjoint') or DocumentAttachment."File Name".Contains('Enfant')): Employee."Extrait Naissance Attached":=true;
        DocumentAttachment."File Name".Contains('Conjoint'): Employee."Extrait Conjoint Attached":=true;
        DocumentAttachment."File Name".Contains('RIB'): Employee."RIB Attached":=true;
        DocumentAttachment."File Name".Contains('Attestation') or DocumentAttachment."File Name".Contains('Travail'): Employee."Attestation Travail Attached":=true;
        DocumentAttachment."File Name".Contains('CNSS'): Employee."Historique CNSS Attached":=true;
        DocumentAttachment."File Name".Contains('Diplôme') or DocumentAttachment."File Name".Contains('Diplome'): Employee."Diplomes Attached":=true;
        DocumentAttachment."File Name".Contains('Photo'): Employee."Photos Attached":=true;
        end;
        Employee.Modify();
    end;
    local procedure UpdateEmployeeDocumentStatusAfterDelete(var DocumentAttachment: Record "Document Attachment")
    var
        Employee: Record Employee;
        OtherDocumentAttachment: Record "Document Attachment";
    begin
        if not Employee.Get(DocumentAttachment."No.")then exit;
        // Vérifier s'il existe d'autres documents du même type
        OtherDocumentAttachment.SetRange("Table ID", Database::Employee);
        OtherDocumentAttachment.SetRange("No.", DocumentAttachment."No.");
        // Réinitialiser tous les statuts d'abord
        Employee."CIN Attached":=false;
        Employee."Bulletin N3 Attached":=false;
        Employee."Diplomes Attached":=false;
        Employee."Extrait Naissance Attached":=false;
        Employee."Extrait Conjoint Attached":=false;
        Employee."Historique CNSS Attached":=false;
        Employee."Attestation Travail Attached":=false;
        Employee."Photos Attached":=false;
        // // Recalculer tous les statuts basés sur les documents restants
        if OtherDocumentAttachment.FindSet()then repeat case true of OtherDocumentAttachment."File Name".Contains('CIN') or OtherDocumentAttachment."File Name".Contains('Carte') or OtherDocumentAttachment."File Name".Contains('Identité'): Employee."CIN Attached":=true;
                OtherDocumentAttachment."File Name".Contains('Bulletin') or OtherDocumentAttachment."File Name".Contains('N°3') or OtherDocumentAttachment."File Name".Contains('N3'): Employee."Bulletin N3 Attached":=true;
                OtherDocumentAttachment."File Name".Contains('Extrait') or OtherDocumentAttachment."File Name".Contains('Conjoint'): Employee."Extrait Conjoint Attached":=true;
                OtherDocumentAttachment."File Name".Contains('Naissance'): Employee."Extrait Naissance Attached":=true;
                OtherDocumentAttachment."File Name".Contains('Diplôme'): Employee."Diplomes Attached":=true;
                OtherDocumentAttachment."File Name".Contains('CNSS'): Employee."Historique CNSS Attached":=true;
                OtherDocumentAttachment."File Name".Contains('Attestation'): Employee."Attestation Travail Attached":=true;
                OtherDocumentAttachment."File Name".Contains('Photo'): Employee."Photos Attached":=true;
                end;
            until OtherDocumentAttachment.Next() = 0;
        Employee.Modify();
    end;
}
