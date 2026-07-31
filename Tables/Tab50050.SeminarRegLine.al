table 50050 "Seminar Registration Line"
{
    fields
    {
        field(1; "Seminar Registration No."; Code[20])
        {
            Caption = 'Seminar Registration No.';
            TableRelation = "Seminar Registration Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;

            trigger OnValidate()
            begin
                TestField(Registered, false);
            end;
        }
        field(4; "Participant Contact No."; Code[20])
        {
            Caption = 'Participant Contact No.';
            TableRelation = Contact;
            trigger OnLookup()
            var
                contactBusinessRelation: Record "Contact Business Relation";
                contact: Record Contact;
            begin
                contactBusinessRelation.Reset();
                contactBusinessRelation.SetRange("Link to Table", contactBusinessRelation."Link to Table"::Customer);
                contactBusinessRelation.SetRange("No.", "Bill-to Customer No.");
                if contactBusinessRelation.FindFirst() then begin
                    contact.Reset();
                    contact.SetRange("Company No.", contactBusinessRelation."Contact No.");
                    if Page.RunModal(Page::"Contact List", contact) = Action::LookupOK then begin
                        Validate("Participant Contact No.", Contact."No.");
                    end;
                end;
            end;

            trigger OnValidate()
            var
                Contact: Record Contact;
            begin
                if Contact.get("Participant Contact No.") then begin
                    "Participant Name" := Contact.Name;
                end;
            end;
        }
        field(5; "Participant Name"; Text[100])
        {
            Caption = 'Participant Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Contact.Name where("No." = field("Participant Contact No.")));
            Editable = false;
        }
        field(6; "Register Date"; Date)
        {
            Caption = 'Register Date';
            Editable = false;
        }
        field(7; "To Invoice"; Boolean)
        {
            Caption = 'To Invoice';
            InitValue = false;
        }
        field(8; Participated; Boolean)
        {
            Caption = 'Participated';
        }
        field(9; "Confirmation Date"; Date)
        {
            Caption = 'Confirmation Date';
        }
        field(10; "Seminar Price"; Decimal)
        {
            Caption = 'Seminar Price';
            AutoFormatType = 2;

            trigger OnValidate()
            begin
                "Line Discount Amount" := Round("Seminar Price" * "Line Discount %" / 100);
                Amount := "Seminar Price" - "Line Discount Amount";
            end;
        }
        field(11; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                "Line Discount Amount" := Round("Seminar Price" * "Line Discount %" / 100);
                Amount := "Seminar Price" - "Line Discount Amount";
            end;
        }
        field(12; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount';
            AutoFormatType = 1;
            trigger OnValidate()
            begin
                if "Line Discount Amount" > "Seminar Price" then begin
                    Message('Wpisano zniżkę wyższą niż cena szkolenia');
                    "Line Discount Amount" := "Seminar Price";
                end;
                if "Seminar Price" <> 0 then
                    "Line Discount %" := Round("Line Discount Amount" / "Seminar Price" * 100, 0.00001)
                else
                    "Line Discount %" := 0;

                Amount := "Seminar Price" - "Line Discount Amount";
            end;
        }
        field(13; Amount; Decimal)
        {
            MinValue = 0;
            Caption = 'Amount';
            AutoFormatType = 1;

            trigger OnValidate()
            begin
                if Amount > "Seminar Price" then begin
                    Message('Wpisano kwotę wyższą niż cena szkolenia');
                    Amount := "Seminar Price";
                end;
                "Line Discount Amount" := "Seminar Price" - Amount;

                if "Seminar Price" <> 0 then
                    "Line Discount %" := Round("Line Discount Amount" / "Seminar Price" * 100, 0.00001)
                else
                    "Line Discount %" := 0;
            end;
        }
        field(14; Registered; Boolean)
        {
            Caption = 'Registered';
            trigger OnValidate()
            begin
                if Registered then
                    "Register Date" := WorkDate()
                else
                    "Register Date" := 0D;
            end;
        }
        field(15; "Invoice No."; Code[20])
        {
            Caption = 'Invoice No.';
            Editable = false;
            TableRelation = "Sales Header"."No." where("Document Type" = const(Invoice));
        }
    }
    keys
    {
        key(Key1; "Seminar Registration No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = Amount;
        }
    }
    trigger OnInsert()
    var
        SeminarRegHeader: Record "Seminar Registration Header";
    begin
        if SeminarRegHeader.Get("Seminar Registration No.") then begin
            "Seminar Price" := SeminarRegHeader."Seminar Price";
            Amount := "Seminar Price";
        end;
        "Register Date" := WorkDate();
    end;

    trigger OnDelete()
    begin
        TestField(Registered, false);
    end;
}