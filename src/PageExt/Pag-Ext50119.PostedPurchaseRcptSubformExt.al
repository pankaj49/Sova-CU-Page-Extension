pageextension 50119 "PostedPurchaseRcptSubform Ext" extends "Posted Purchase Rcpt. Subform"
{
    layout
    {
        addafter("Quantity")
        {

            field("Shortage quantity"; Rec."Shortage quantity")
            {
                ApplicationArea = all;
                Caption = 'Shortage quantity';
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
}
