pageextension 50113 PostedSalesInvoiceOrderSubform extends "Posted Sales Invoice Subform"
{
    layout
    {
        // modify("No.")
        // {

        // }
        addbefore(Quantity)
        {
            field(Model; Rec.Model)
            {
                ApplicationArea = all;
                Editable = true;
            }
            field("Qty. Watt"; Rec."Qty. Watt")
            {
                ApplicationArea = all;
                Editable = true;
            }
            field("Unit price Watt"; Rec."Unit price Watt")
            {
                ApplicationArea = all;
                Editable = true;
            }
        }
        addafter("Location Code")
        {
            field(UOM; Rec.UOM)
            {
                ApplicationArea = all;
            }
        }
    }

}
