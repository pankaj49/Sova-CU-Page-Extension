pageextension 50148 PostedPurchInvoiceLineExt extends "Posted Purch. Invoice Subform"
{
    layout
    {
        addafter(Description)
        {
            field("Requisition No."; Rec."Requisition No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
        addbefore(Quantity)
        {
            field(Model; Rec.Model)
            {
                ApplicationArea = all;
            }
            field("Qty. Watt"; Rec."Qty. Watt")
            {
                ApplicationArea = all;
            }
            field("Unit price Watt"; Rec."Unit price Watt")
            {
                ApplicationArea = all;

            }
            // field(WattPik; Rec.WattPik)
            // {
            //     ApplicationArea = all;

            //     trigger OnValidate()
            //     var
            //         myInt: Integer;
            //         RecWattMaster: Record "WattPik Master";
            //     begin
            //         if xRec.WattPik = 0 then
            //             exit;

            //         Rec.validate("Unit Price", ((Rec.Quantity / xRec.WattPik) * Rec.WattPik));
            //         Rec.Modify(true);
            //     end;
            // }
        }
    }
    var
        PP: Page "Purch. Invoice Subform";
        cc: Codeunit "Calculate Tax";
}
