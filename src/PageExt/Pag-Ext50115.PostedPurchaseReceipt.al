pageextension 50115 "Posted Purchase Receipt" extends "Posted Purchase Receipt"
{
    layout
    {
        addafter("Vendor Shipment No.")
        {
            field("Legacy Purchase Order No."; Rec."Legacy Purchase Order No.")
            {
                ApplicationArea = All;
            }
            field("Old Po No."; Rec."Old Po No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
        addafter("Expected Receipt Date")
        {
            field("LR/RR No."; Rec."LR/RR No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("LR/RR Date"; Rec."LR/RR Date")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Transporter Name"; Rec."Transporter Name")
            {
                ApplicationArea = All;
            }
            field("Vehicle Nos."; Rec."Vehicle Nos.")
            {
                ApplicationArea = all;
            }
            field("Gate Entry No."; Rec."Gate Entry No.")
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
