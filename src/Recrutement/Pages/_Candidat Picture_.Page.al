page 50119 "Candidat Picture"
{
    PageType = CardPart;
    SourceTable = Candidate;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;

    layout
    {
        area(Content)
        {
            field(Image; Rec.Image)
            {
                ShowCaption = false;
                ApplicationArea = All;
                ToolTip = 'Photo du candidat.';
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ImportPicture)
            {
                ApplicationArea = All;
                Caption = 'Import';
                Image = Import;
                ToolTip = 'Import a picture file.';

                trigger OnAction()
                var
                    FileManagement: Codeunit "File Management";
                    FileName: Text;
                    ClientFileName: Text;
                begin
                    Rec.TestField("Candidate No");
                    if Rec."Candidate Name" = '' then Error(MustSpecifyNameErr);
                    if Rec.Image.HasValue() then if not Confirm(OverrideImageQst) then exit;
                    FileName := FileManagement.UploadFile(SelectPictureTxt, ClientFileName);
                    if FileName = '' then exit;
                    Clear(Rec.Image);
                    Rec.Image.ImportFile(FileName, ClientFileName);
                    if not Rec.Modify(true) then Rec.Insert(true);
                    if FileManagement.DeleteServerFile(FileName) then;
                end;
            }
            action(ExportFile)
            {
                ApplicationArea = All;
                Caption = 'Export';
                Image = Export;
                ToolTip = 'Export the picture to a file.';

                trigger OnAction()
                var
                    DummyPictureEntity: Record "Picture Entity";
                    FileManagement: Codeunit "File Management";
                    ToFile: Text;
                    ExportPath: Text;
                begin
                    Rec.TestField("Candidate No");
                    Rec.TestField("Candidate Name");
                    ToFile := DummyPictureEntity.GetDefaultMediaDescription(Rec);
                    ExportPath := TemporaryPath + Rec."Candidate Name" + Format(Rec.Image.MediaId);
                    Rec.Image.ExportFile(ExportPath);
                    FileManagement.ExportImage(ExportPath, ToFile);
                end;
            }
            action(DeletePicture)
            {
                ApplicationArea = All;
                Caption = 'Delete';
                Image = Delete;
                ToolTip = 'Delete the record.';

                trigger OnAction()
                begin
                    Rec.TestField("Candidate No");
                    if not Confirm(DeleteImageQst) then exit;
                    Clear(Rec.Image);
                    Rec.Modify(true);
                end;
            }
        }
    }
    var
        OverrideImageQst: Label 'L’image existante sera remplacée. Voulez-vous continuer ?';
        DeleteImageQst: Label 'Êtes-vous sûr de vouloir supprimer l’image';
        SelectPictureTxt: Label 'Sélectionnez une image à télécharger.';
        DeleteExportEnabled: Boolean;
        MustSpecifyNameErr: Label '"Vous devez spécifier un nom de candidat avant de pouvoir importer une image."';
        MimeTypeTok: Label 'image/jpeg', Locked = true;

    local procedure SetEditableOnPictureActions()
    begin
        DeleteExportEnabled := Rec.Image.HasValue;
    end;
}
