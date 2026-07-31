page 50099 "Test Page"
{
    Caption = 'Test Page';
    ApplicationArea = All;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

            }
            group(Details)
            {
                Caption = 'Details';

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Export G/L Accounts to XML")
            {
                ApplicationArea = All;
                Image = XMLFile;

                trigger OnAction()
                begin
                    Xmlport.Run(Xmlport::"G/L Account Export XML");
                end;
            }
            action("G/L Account Export Fixed")
            {
                ApplicationArea = All;
                Image = XMLFile;

                trigger OnAction()
                begin
                    Xmlport.Run(Xmlport::"G/L Account Export Fixed");
                end;
            }
            action("G/L Account Export Variable")
            {
                ApplicationArea = All;
                Image = XMLFile;

                trigger OnAction()
                begin
                    Xmlport.Run(Xmlport::"G/L Account Export Variable");
                end;
            }
            action("Vehicle Import Variable")
            {
                ApplicationArea = All;
                Image = XMLFile;

                trigger OnAction()
                begin
                    Xmlport.Run(Xmlport::"Vehicle Import Variable");
                end;
            }
        }
    }

    var
        myInt: Integer;
}