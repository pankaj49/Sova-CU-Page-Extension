pageextension 50114 "Posted Purchase Receipts Ext" extends "Posted Purchase Receipts"
{
    layout
    {
        addafter("No.")
        {
            field("Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = all;
            }
            field("Transporter Name"; Rec."Transporter Name")
            {
                ApplicationArea = All;
            }
            field("Order No."; Rec."Order No.")
            {
                ApplicationArea = all;
            }
            field(Remarks; Rec.Remarks)
            {
                ApplicationArea = all;
            }
        }
    }
}
