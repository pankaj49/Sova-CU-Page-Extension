pageextension 50118 "Purchase Order Subform Ext" extends "Purchase Order Subform"
{
    layout
    {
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
        addafter("Quantity")
        {

            field("Shortage quantity"; Rec."Shortage quantity")
            {
                ApplicationArea = all;
                Caption = 'Shortage quantity';
            }
            field("No. of Rolls"; Rec."No. of Rolls")
            {
                ApplicationArea = all;
            }

        }
        addafter(description)
        {
            field("Item Description"; Rec."Item Description")
            {
                ApplicationArea = All;
                Caption = 'Item Description';
            }
            field("Requisition No."; Rec."Requisition No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }
}
