pageextension 50150 "PosteDPurchInvoice" extends "Purchase Invoice"
{
    layout
    {
        // Add changes to page layout here
        addafter("Payment Terms Code")
        {
            field("LC/BG No."; Rec."LC/BG No.")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}