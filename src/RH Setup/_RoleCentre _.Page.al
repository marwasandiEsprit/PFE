page 50105 "RoleCentre "
{
    PageType = RoleCenter;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = '';
    CardPageId = "Headline RC Accountant";

    layout
    {
        area(RoleCenter)
        {
            part(Part1; "Surveillant Headline ")
            {
                ApplicationArea = All;
            }
            group(Statistique)
            {
                caption = 'Statistique';

                part(part2; "Cue RH")
                {
                    caption = 'Cue RH';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Sections)
        {
            group(Recrutement)
            {
                action("Candidate Open")
                {
                    ApplicationArea = All;
                    RunObject = page "Candidate List";
                    Caption = 'Liste des candidats', comment = 'Ouvrir liste candiadt';
                    Image = List;
                }
                action("Recruitement Request List")
                {
                    ApplicationArea = All;
                    RunObject = page "Recruitement Request List";
                    Caption = 'Liste demande de recurtemment', comment = 'Ouvrir Liste demande de recurtemment';
                    Image = List;
                }
                action("Evaluation Table List")
                {
                    ApplicationArea = All;
                    RunObject = page "Evaluation Table List";
                    Caption = 'Liste tableau evaluation', comment = 'Ouvrir Liste evaluation';
                    Image = List;
                }
                action("Interview List")
                {
                    ApplicationArea = All;
                    RunObject = page "Interview List";
                    Caption = 'Liste des entretiens', comment = 'Ouvrir Liste entretien';
                    Image = List;
                }
                action("Position List")
                {
                    ApplicationArea = All;
                    RunObject = page "Position List";
                    Caption = 'Liste des postes', comment = 'Ouvrir Liste poste';
                    Image = List;
                }
                action("Interview Invitation  List")
                {
                    ApplicationArea = All;
                    RunObject = page "Interview Invitation List";
                    Caption = 'Liste des convocations ', comment = 'Ouvrir Liste convocations';
                    Image = List;
                }
                action("Employee Liste")
                {
                    ApplicationArea = All;
                    RunObject = page "Employee List";
                    Caption = 'Liste des salariés', comment = 'Ouvrir Liste salariés';
                    Image = List;
                }
            }
            group(Mission)
            {
                action("Mission Request List")
                {
                    ApplicationArea = All;
                    RunObject = page "Mission Request List";
                    Caption = 'Liste Demande Ordre mission';
                    Image = List;
                }
                action("Mission Order List")
                {
                    ApplicationArea = All;
                    RunObject = page "Mission Order List";
                    Caption = 'Liste Ordre de mission';
                    Image = List;
                }
                action("Mission Report List")
                {
                    ApplicationArea = All;
                    RunObject = page "Mission Report List";
                    Caption = 'Liste compte rendu mission';
                    Image = List;
                }
                action("Mission Report Archive List")
                {
                    ApplicationArea = All;
                    RunObject = page "MissionReportArchive List";
                    Caption = 'Liste des comptes rendus archivés';
                    Image = List;
                }
            }
        }
    }
}
