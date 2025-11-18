pageextension 50012 VendorExt extends "Vendor Card"
{
    layout
    {
        addlast(General)
        {
            field("Vendor Type"; Rec."Vendor Type")
            {
                ApplicationArea = all;
            }
            field("Period Start"; Rec."Period Start")
            {
                ApplicationArea = all;
            }
            field("Period End"; Rec."Period End")
            {
                ApplicationArea = all;
            }
        }
    }
}
