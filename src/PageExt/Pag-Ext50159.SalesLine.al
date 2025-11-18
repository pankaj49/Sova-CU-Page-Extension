pageextension 50159 SalesLine extends "Sales Lines"
{
    layout
    {
        addafter(Quantity)
        {
            field("GST Credit"; Rec."GST Credit")
            {
                ApplicationArea = all;
            }
        }
    }
}

