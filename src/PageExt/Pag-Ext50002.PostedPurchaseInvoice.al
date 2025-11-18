pageextension 50002 PostedPurchaseInvoice extends "Posted Purchase Invoice"
{
    layout
    {
        addlast(General)
        {
            field("Old Po No."; Rec."Old Po No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }
    var
        pag: Page 143;
}
