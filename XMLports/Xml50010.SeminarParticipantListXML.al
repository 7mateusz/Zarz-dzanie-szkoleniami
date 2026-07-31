xmlport 50010 "Seminar Participant List XML"
{
    Caption = 'Eksport listy uczestników szkolenia';
    Direction = Export;
    Format = XML;
    UseRequestPage = true;

    schema
    {
        textelement(Seminar_Registration_Participant_List)
        {
            tableelement(SeminarRegHeader; "Seminar Registration Header")
            {
                XmlName = 'Seminar';
                fieldelement(No; SeminarRegHeader."No.")
                {
                }
                fieldelement(Seminar_Code; SeminarRegHeader."Seminar Code")
                {
                }
                fieldelement(Seminar_Name; SeminarRegHeader."Seminar Name")
                {
                }
                fieldelement(Starting_Date; SeminarRegHeader."Starting Date")
                {
                }
                fieldelement(Seminar_Duration; SeminarRegHeader."Seminar Duration")
                {
                }
                fieldelement(Instructor_Name; SeminarRegHeader."Instructor Name")
                {
                }
                fieldelement(Room_Name; SeminarRegHeader."Seminar Room Name")
                {
                }
                tableelement(SeminarRegLine; "Seminar Registration Line")
                {
                    LinkTable = "SeminarRegHeader";
                    LinkFields = "Seminar Registration No." = FIELD("No.");
                    MinOccurs = Zero;

                    fieldelement(Customer_No; SeminarRegLine."Bill-to Customer No.")
                    {
                    }
                    textelement(Customer_Name)
                    {
                        trigger OnBeforePassVariable()
                        var
                            Customer: Record Customer;
                        begin
                            Customer.Reset();
                            if (Customer.Get(SeminarRegLine."Bill-to Customer No.")) then begin
                                Customer_Name := Customer.name;
                            end;
                        end;
                    }
                    fieldelement(Contact_No; SeminarRegLine."Participant Contact No.")
                    {
                    }
                    fieldelement(Participant_Name; SeminarRegLine."Participant Name")
                    {
                    }
                }
            }
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {

                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {

                }
            }
        }
    }

    var
        myInt: Integer;
}