page 50098 "Vehicles List"
{
    ApplicationArea = All;
    Caption = 'Vehicles List';
    PageType = List;
    SourceTable = Vehicles;
    UsageCategory = Documents;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Model; Rec.Model)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Model field.';
                }
                field(VIN; Rec.VIN)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VIN field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(Transmission; Rec.Transmission)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transmission field.';
                }
                field("List Price"; Rec."List Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the List Price field.';
                }
                field("Date of Manufacturing"; Rec."Date of Manufacturing")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Date of Manufacturing field.';
                }
            }
        }
    }
}
