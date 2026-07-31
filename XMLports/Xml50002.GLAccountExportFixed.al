xmlport 50002 "G/L Account Export Fixed"
{
    Direction = Export;
    Format = FixedText;
    TextEncoding = UTF8;

    schema
    {
        textelement(Root)
        {
            tableelement(GL_Account; "G/L Account")
            {
                CalcFields = "Balance at Date", "Net Change";
                fieldattribute(No; GL_Account."No.")
                {
                    Width = 20;
                }
                fieldattribute(Name; GL_Account."Name")
                {
                    Width = 35;
                }
                fieldattribute(BalanceAtDate; GL_Account."Balance at Date")
                {
                    Width = 20;
                }
                fieldattribute(NetChange; GL_Account."Net Change")
                {
                    Width = 20;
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