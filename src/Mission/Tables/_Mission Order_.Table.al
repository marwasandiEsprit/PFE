table 50108 "Mission Order"
{
    Caption = 'Ordre de Mission';
    DataClassification = ToBeClassified;
    LookupPageId = "Mission Order List";
    DrillDownPageId = "Mission Order List";

    fields
    {
        field(1; "Mission Order No"; Code[20])
        {
            Caption = 'N°';
            DataClassification = ToBeClassified;
        }
        field(2; "Mission Request No"; Code[20])
        {
            Caption = 'N°Demande ordre de mission';
            DataClassification = ToBeClassified;
            TableRelation = "Mission Request";
        }
        field(3; "Requester No"; Code[20])
        {
            Caption = 'N° Demandeur';
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Employee: Record Employee;
            begin
                if "Requester No" <> '' then begin
                    Employee.Get("Requester No");
                    "Requester FullName":=Employee.FullName();
                end;
            end;
        }
        field(4; "Requester FullName"; Text[100])
        {
            TableRelation = Employee;
            Caption = 'Nom et Prénom';
            DataClassification = ToBeClassified;
        }
        field(5; "Mission Location"; Text[1200])
        {
            Caption = 'Lieu Mission';
            DataClassification = ToBeClassified;
        }
        field(6; "Start Date"; Date)
        {
            Caption = 'Date Début';
            DataClassification = ToBeClassified;
        }
        field(7; "End Date"; Date)
        {
            Caption = 'Date Fin';
            DataClassification = ToBeClassified;
        }
        field(8; "Mission Type";enum "Mission Type")
        {
            Caption = 'Type de Mission';
        }
    }
    keys
    {
        key(PK; "Mission Order No")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        NoSerie: Codeunit "No. Series";
        "RH Setup": Record "RH Setup";
    begin
        "RH Setup".Get();
        "Mission Order No":=NoSerie.GetNextNo("RH Setup"."Mission Order No", Today);
    end;
    trigger OnModify()
    begin
    end;
    trigger OnDelete()
    begin
    end;
    trigger OnRename()
    begin
    end;
    procedure CreateAndShowMissionReport(MissionOrder: Record "Mission Order")
    var
        MissionReport: Record "Mission Report";
        MissionReportPage: Page "Mission Report card";
        DoublonMissionOrerErr: Label 'le compte rendu existe déjà pour l''ordre de mission %1. Voulez-vous l’ouvrir ?';
    begin
        MissionReport.SetRange("Mission Order No", MissionOrder."Mission Order No");
        if MissionReport.FindFirst()then begin
            if Confirm(DoublonMissionOrerErr, false, MissionOrder."Mission Order No")then Page.Run(PAGE::"Mission Report card", MissionReport);
        end
        else
        begin
            MissionReport.Init();
            MissionReport."Mission Order No":=MissionOrder."Mission Order No";
            MissionReport."Requester No":=MissionOrder."Requester No";
            MissionReport."Requester FullName":=MissionOrder."Requester FullName";
            MissionReport."Mission Type":=MissionOrder."Mission Type";
            MissionReport.Insert(true);
            MissionReport.SetRange("Mission Order No", MissionOrder."Mission Order No");
            Page.Run(PAGE::"Mission Report card", MissionReport);
        end;
    end;
}
