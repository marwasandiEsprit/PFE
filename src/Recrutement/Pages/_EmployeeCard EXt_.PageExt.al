pageextension 50147 "EmployeeCard EXt" extends "Employee Card"
{
    layout
    {
        modify(Payments)
        {
            Visible = false;
        }
        addafter("No.")
        {
            field("No Candidat"; Rec."Candidate No")
            {
                ApplicationArea = All;
                Caption = 'N° Candidat';
            }
            field(CIN; Rec.CIN)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the CIN field.', Comment = '%';
            }
        }
        addbefore(Status)
        {
            field("Employement Contact Date"; Rec."Employement Contact Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Date Contrat de travail field.', Comment = '%';
            }
        }
        addafter(Personal)
        {
            group(AdministrativeDocuments)
            {
                Caption = 'Documents Administratifs';

                field("CIN Attached"; Rec."CIN Attached")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CIN field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(1); // 2 pour Bulletin N°3
                    end;
                }
                field("Extrait Naissance Attached"; Rec."Extrait Naissance Attached")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Extrait de Naissance field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(2); // 2 pour Bulletin N°3
                    end;
                }
                field("Extrait Conjoint Attached"; Rec."Extrait Conjoint Attached")
                {
                    Caption = 'Extrait de Conjoint';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Extrait de Naissance Conjoint field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(3); // 2 pour Bulletin N°3
                    end;
                }
                field("Diplomes Attached"; Rec."Diplomes Attached")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Diplômes field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(4); // 2 pour Bulletin N°3
                    end;
                }
                field("Bulletin N3 Attached"; Rec."Bulletin N3 Attached")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bulletin N°3 field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(5); // 2 pour Bulletin N°3
                    end;
                }
                field("Attestation Travail Attached"; Rec."Attestation Travail Attached")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Attestation de Travail field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(6); // 2 pour Bulletin N°3
                    end;
                }
                field("RIB Attached"; Rec."RIB Attached")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RIB field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(7); // 2 pour Bulletin N°3
                    end;
                }
                field("Historique CNSS Attached"; Rec."Historique CNSS Attached")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Historique CNSS field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(8); // 2 pour Bulletin N°3
                    end;
                }
                field("Photos Attached"; Rec."Photos Attached")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Photos field.', Comment = '%';

                    trigger OnDrillDown()
                    begin
                        AttachDocument(9); // 2 pour Bulletin N°3
                    end;
                }
            }
        }
    }
    actions
    {
        addlast("E&mployee")
        {
            action("RequestRecruitmentReport")
            {
                Caption = 'Contrat de travail';
                Image = "Report";
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                ToolTip = '';
                ApplicationArea = all;

                trigger OnAction()
                begin
                    RunReport(REPORT::"REport Employmenet Contract", Rec."No.");
                end;
            }
            // action(ViewAttachedDocuments)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Voir tous les documents attachés';
            //     Image = Documents;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     trigger OnAction()
            //     var
            //         DocumentAttachment: Record "Document Attachment";
            //     begin
            //         DocumentAttachment.FilterGroup(1);
            //         DocumentAttachment.SetRange("Table ID", Database::Employee);
            //         DocumentAttachment.SetRange("No.", Rec."No.");
            //         DocumentAttachment.FilterGroup(0);
            //         Page.Run(Page::"Document Attachment details", DocumentAttachment);
            //     end;
            // }
            action(ViewAttachedDocuments)
            {
                ApplicationArea = All;
                Caption = 'Voir les documents administratifs';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Affiche uniquement les documents administratifs requis';

                trigger OnAction()
                var
                    DocumentAttachment: Record "Document Attachment";
                begin
                    DocumentAttachment.FilterGroup(2);
                    DocumentAttachment.SetRange("Table ID", Database::Employee);
                    DocumentAttachment.SetRange("No.", Rec."No.");
                    DocumentAttachment.SetFilter("File Name", '%1|%2|%3|%4|%5|%6|%7|%8|%9|%10', 'Carte Nationale d''Identité', 'Bulletin N°3', 'Extrait de Naissance', 'Extrait de Naissance Conjoint', 'Extrait de Naissance Enfants', 'RIB', 'Attestation de Travail', 'Historique CNSS', 'Diplômes', 'Photos');
                    DocumentAttachment.FilterGroup(0);
                    Page.Run(Page::"Document Attachment details", DocumentAttachment);
                end;
            }
        }
    }
    procedure RunReport(ReportNumber: Integer; ContratNumber: Code[20])
    var
        Employee: Record Employee;
    begin
        Employee.SetRange("No.", ContratNumber);
        REPORT.RunModal(ReportNumber, true, true, Employee);
    end;
    local procedure AttachDocument(DocumentType: Integer)
    var
        DocumentAttachment: Record "Document Attachment";
        InStream: InStream;
        FileName: Text;
        DocumentName: Text;
    begin
        // Définir le nom du document selon le type
        case DocumentType of 1: DocumentName:='Carte Nationale d''Identité';
        2: DocumentName:='Extrait de Naissance';
        3: DocumentName:='Extrait de Naissance Conjoint';
        4: DocumentName:='Diplômes';
        5: DocumentName:='Bulletin N°3';
        6: DocumentName:='Attestation de Travail';
        7: DocumentName:='RIB';
        8: DocumentName:='Historique CNSS';
        9: DocumentName:='Photos';
        end;
        // Ouvrir la boîte de dialogue pour sélectionner un fichier
        if UploadIntoStream('Sélectionner le fichier pour ' + DocumentName, '', '', FileName, InStream)then begin
            // Créer un nouvel enregistrement de document attaché
            DocumentAttachment.Init();
            DocumentAttachment."Table ID":=Database::Employee;
            DocumentAttachment."No.":=Rec."No.";
            DocumentAttachment."Line No.":=GetNextLineNo();
            DocumentAttachment."File Name":=FileName;
            DocumentAttachment."File Name":=DocumentName;
            DocumentAttachment."File Extension":=GetFileExtension(FileName);
            DocumentAttachment."Document Reference ID".ImportStream(InStream, FileName);
            DocumentAttachment.Insert(true);
            // Fermer et rouvrir la page pour éviter les conflits
            CurrPage.Close();
            Page.Run(Page::"Employee Card", Rec);
        end;
    end;
    local procedure GetNextLineNo(): Integer var
        DocumentAttachment: Record "Document Attachment";
    begin
        DocumentAttachment.SetRange("Table ID", Database::Employee);
        DocumentAttachment.SetRange("No.", Rec."No.");
        if DocumentAttachment.FindLast()then exit(DocumentAttachment."Line No." + 10000)
        else
            exit(10000);
    end;
    local procedure GetFileExtension(FileName: Text): Text var
        DotPosition: Integer;
    begin
        DotPosition:=StrPos(FileName, '.');
        if DotPosition > 0 then exit(CopyStr(FileName, DotPosition + 1));
        exit('');
    end;
    local procedure UpdateDocumentStatus(DocumentType: Integer)
    begin
        case DocumentType of 1: Rec."CIN Attached":=true;
        2: Rec."Extrait Naissance Attached":=true;
        3: Rec."Extrait Conjoint Attached":=true;
        4: Rec."Diplomes Attached":=true;
        5: Rec."Bulletin N3 Attached":=true;
        6: Rec."Attestation Travail Attached":=true;
        7: Rec."RIB Attached":=true;
        8: Rec."Historique CNSS Attached":=true;
        9: Rec."Photos Attached":=true;
        end;
        Rec.Modify();
        CurrPage.Update();
    end;
    local procedure TextContains(TextToSearch: Text; TextToFind: Text): Boolean var
        LowerTextToSearch: Text;
        LowerTextToFind: Text;
    begin
        LowerTextToSearch:=LowerCase(TextToSearch);
        LowerTextToFind:=LowerCase(TextToFind);
        exit(StrPos(LowerTextToSearch, LowerTextToFind) > 0);
    end;
}
