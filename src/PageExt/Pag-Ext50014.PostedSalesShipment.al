pageextension 50014 "Posted Sales Shipment" extends "Posted Sales Shipment"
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
