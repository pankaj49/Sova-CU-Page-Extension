pageextension 50013 PostedSalssinvoice extends "Posted Sales Invoice"
{
    layout
    {
        addafter("Location Code")
        {
            field("Bill-to GST Reg. No."; Rec."Bill-to GST Reg. No.")
            {
                ApplicationArea = all;
            }
        }
    }
}
