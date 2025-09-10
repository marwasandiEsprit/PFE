tableextension 50119 Employeeext extends Employee
{
    fields
    {
        field(500; "Candidate No"; Code[20])
        {
            Caption = 'N° Candidat';
            DataClassification = CustomerContent;
            TableRelation = Candidate;

            trigger OnValidate()
            var
                Candidate: Record Candidate;
            begin
                if "Candidate No" <> '' then begin
                    Candidate.Get("Candidate No");
                    "Last Name":=Candidate."Candidate Name";
                    "First Name":=Candidate."Candidate First Name";
                    CIN:=Candidate.CIN;
                    "E-Mail":=Candidate.Email;
                    "Phone No.":=Candidate.Phone;
                    "Birth Date":=Candidate."Birth Date";
                    Address:=Candidate.Address;
                    Gender:=Candidate.Sexe;
                end;
            end;
        }
        field(501; CIN; Code[20])
        {
            Caption = 'CIN';
            DataClassification = CustomerContent;
            TableRelation = Candidate;
        }
        field(502; "Employement Contact Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Date Contrat de travail';
        }
        // Ajouter ces champs à la table 5200 "Employee"
        field(50100; "CIN Attached"; Boolean)
        {
            Caption = 'CIN';
            Editable = false;
        }
        field(50101; "Bulletin N3 Attached"; Boolean)
        {
            Caption = 'Bulletin N°3';
            Editable = false;
        }
        field(50102; "Extrait Naissance Attached"; Boolean)
        {
            Caption = 'Extrait de Naissance';
            Editable = false;
        }
        field(50103; "Extrait Conjoint Attached"; Boolean)
        {
            Caption = 'Extrait de Naissance Conjoint';
            Editable = false;
        }
        field(50104; "Extrait Enfants Attached"; Boolean)
        {
            Caption = 'Extrait de Naissance Enfants';
            Editable = false;
        }
        field(50105; "RIB Attached"; Boolean)
        {
            Caption = 'RIB';
            Editable = false;
        }
        field(50106; "Attestation Travail Attached"; Boolean)
        {
            Caption = 'Attestation de Travail';
            Editable = false;
        }
        field(50107; "Historique CNSS Attached"; Boolean)
        {
            Caption = 'Historique CNSS';
            Editable = false;
        }
        field(50108; "Diplomes Attached"; Boolean)
        {
            Caption = 'Diplômes';
            Editable = false;
        }
        field(50109; "Photos Attached"; Boolean)
        {
            Caption = 'Photos';
            Editable = false;
        }
    }
}
