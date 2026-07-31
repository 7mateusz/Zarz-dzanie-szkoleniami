page 50060 "Seminar Manager RC"
{
    PageType = RoleCenter;
    Caption = 'Manager szkoleń';

    layout
    {
        area(rolecenter)
        {
        }
    }

    actions
    {
        area(Sections)
        {
            group(Lists)
            {
                Caption = 'Listy';
                action(Seminars)
                {
                    Caption = 'Szkolenia';
                    RunObject = page "Seminar List";
                    ApplicationArea = All;
                }
                action(Instructors)
                {
                    Caption = 'Instruktorzy';
                    RunObject = page "Instructor";
                    ApplicationArea = All;
                }
                action(Rooms)
                {
                    Caption = 'Sale szkoleniowe';
                    RunObject = page "Seminar Room List";
                    ApplicationArea = All;
                }
                action(Registrations)
                {
                    Caption = 'Rejestracja szkolenia';
                    RunObject = page "Seminar Registration List";
                    ApplicationArea = All;
                }
            }
            group(Tasks)
            {
                Caption = 'Zadania';
                action("Export Seminar Participants")
                {
                    Caption = 'Eksport uczestników szkolenia';
                    RunObject = xmlport "Seminar Participant List XML";
                }
            }
        }
    }
}