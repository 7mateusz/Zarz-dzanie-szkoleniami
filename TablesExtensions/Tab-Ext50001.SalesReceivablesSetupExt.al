tableextension 50001 "Sales Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50001; "G/L Account No."; Code[20])
        {
            Caption = 'Nr konta K/G';
            TableRelation = "G/L Account";
        }
    }
}