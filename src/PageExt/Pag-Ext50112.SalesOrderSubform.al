pageextension 50112 SalesOrderSubform extends "Sales Order Subform"
{
    layout
    {
        modify("Description 2")
        {
            Visible = true;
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
                DecimalPlaces = 0 : 5;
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
        addafter("Location Code")
        {
            field(UOM; Rec.UOM)
            {
                ApplicationArea = all;
            }
        }
    }
}
