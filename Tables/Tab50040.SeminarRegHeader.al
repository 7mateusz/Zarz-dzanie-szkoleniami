table 50040 "Seminar Registration Header"
{
    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            trigger OnValidate()
            begin
                TestField(Status, Status::Planning);
            end;
        }
        field(3; "Seminar Code"; Code[20])
        {
            Caption = 'Seminar Code';
            TableRelation = Seminar;
            trigger OnValidate()
            var
                Seminar: Record Seminar;
                SeminarRegLine: Record "Seminar Registration Line";
            begin
                if Seminar.Get("Seminar Code") then begin
                    Seminar.TestField(Seminar.Blocked, false);
                    "Seminar Name" := Seminar.Name;
                    "Seminar Duration" := Seminar."Seminar Duration";
                    "Maximum Participants" := Seminar."Maximum Participants";
                    Validate("Seminar Price", Seminar."Seminar Price");
                end else begin
                    "Seminar Name" := '';
                    "Seminar Duration" := 0;
                    "Maximum Participants" := 0;
                    "Minimum Participants" := 0;
                    "Seminar Price" := 0;
                end;


                SeminarRegLine.Reset();
                SeminarRegLine.SetRange(SeminarRegLine."Seminar Registration No.", "No.");
                if SeminarRegLine.FindSet() then
                    repeat
                        if SeminarRegLine.Registered then
                            Error(seminarWithRegisteredLinesModifyErr);
                    until SeminarRegLine.Next() = 0;
            end;
        }
        field(4; "Seminar Name"; Text[50])
        {
            Caption = 'Seminar Name';
            Editable = false;
        }
        field(5; "Instructor Code"; Code[20])
        {
            Caption = 'Instructor Code';
            TableRelation = Instructor;
            trigger OnValidate();
            var
                InstructorRec: Record Instructor;
            begin
                if InstructorRec.Get("Instructor Code") then begin
                    "Instructor Name" := InstructorRec.Name;
                end;
            end;
        }
        field(6; "Instructor Name"; Text[100])
        {
            Caption = 'Instructor Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Instructor.Name where(Code = field("Instructor Code")));
            Editable = false;
        }
        field(7; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Planning,Registration,Finished,Cancelled;
            OptionCaption = 'Planning,Registration,Finished,Cancelled';
        }
        field(8; "Seminar Duration"; Decimal)
        {
            Caption = 'Seminar Duration';
            DecimalPlaces = 0 : 1;
        }
        field(9; "Minimum Participants"; Integer)
        {
            Caption = 'Minimum Participants';
        }
        field(10; "Maximum Participants"; Integer)
        {
            Caption = 'Maximum Participants';
        }
        field(11; "Seminar Room Code"; Code[20])
        {
            Caption = 'Seminar Room Code';
            TableRelation = "Seminar Room";
            trigger OnValidate();
            var
                SeminarRoom: Record "Seminar Room";
            begin
                if SeminarRoom.Get("Seminar Room Code") then begin
                    if SeminarRoom."Maximum Participants" < "Maximum Participants" then begin
                        Message('wybrana sala ma pojemność mniejszą niż maksymalna')
                    end;
                    "Seminar Room Name" := SeminarRoom.Name;
                    "Seminar Room Address" := SeminarRoom.Address;
                    "Seminar Room Address 2" := SeminarRoom."Address 2";
                    "Seminar Room Post Code" := SeminarRoom."Post Code";
                    "Seminar Room City" := SeminarRoom.City;
                    "Seminar Room Phone No." := SeminarRoom."Phone No.";
                end;
            end;
        }
        field(12; "Seminar Room Name"; Text[50])
        {
            Caption = 'Seminar Room Name';
        }
        field(13; "Seminar Room Address"; Text[50])
        {
            Caption = 'Seminar Room Address';
        }
        field(14; "Seminar Room Address 2"; Text[50])
        {
            Caption = 'Seminar Room Address 2';
        }
        field(15; "Seminar Room Post Code"; Code[20])
        {
            Caption = 'Seminar Room Post Code';
            TableRelation = "Post Code";
        }
        field(16; "Seminar Room City"; Text[30])
        {
            Caption = 'Seminar Room City';
        }
        field(17; "Seminar Room Phone No."; Text[30])
        {
            Caption = 'Seminar Room Phone No';
        }
        field(18; "Posting Date"; Date)
        {
            Caption = 'Posting Date';

        }
        field(19; "Seminar Price"; Decimal)
        {
            Caption = 'Seminar Price';
            trigger OnValidate()
            var
                SeminarRegLine: Record "Seminar Registration Line";
                UpdatePriceQst: Label 'Zaktualizowac cene w istniejacych wierszach?';
            begin
                SeminarRegLine.SetRange("Seminar Registration No.", "No.");
                SeminarRegLine.SetRange(Registered, false);
                if not SeminarRegLine.IsEmpty() then begin
                    if Confirm(UpdatePriceQst, true) then begin
                        SeminarRegLine.FindSet(true);
                        repeat
                            SeminarRegLine.Validate("Seminar Price", "Seminar Price");
                            SeminarRegLine.Modify(true);
                        until SeminarRegLine.Next() = 0;
                    end;
                end;
            end;
        }
        field(20; Amount; Decimal)
        {
            Caption = 'Amount';
            FieldClass = FlowField;
            CalcFormula = sum("Seminar Registration Line".Amount where("Seminar Registration No." = field("No.")));
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }
    var
        seminarWithRegisteredLinesModifyErr: label 'Seminars with registered lines cannot be modified';

    trigger OnModify()
    begin
        "Posting Date" := WorkDate();
    end;

    trigger OnDelete()
    var
        SeminarRegLine: Record "Seminar Registration Line";
    begin
        SeminarRegLine.Reset();
        SeminarRegLine.SetRange(SeminarRegLine."Seminar Registration No.", "No.");
        SeminarRegLine.DeleteAll();
        if SeminarRegLine.FindSet() then
            repeat
                SeminarRegLine.Delete();
            until SeminarRegLine.Next() = 0;
        if Status <> Status::Cancelled then begin
            TestField(Status, Status::Planning);
        end
        else
            if Status <> Status::Planning then begin
                TestField(Status, Status::Cancelled);
            end;
    end;

}