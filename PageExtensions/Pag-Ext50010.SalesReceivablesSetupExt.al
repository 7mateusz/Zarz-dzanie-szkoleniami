pageextension 50010 "Sales Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast(content)
        {
            group("Training Module")
            {
                Caption = 'Moduł szkoleń';

                field("G/L Account No."; Rec."G/L Account No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Konto K/G dla modułu szkoleń';
                }
            }
        }
    }
}