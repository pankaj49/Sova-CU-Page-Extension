tableextension 50011 SalesInvoiceLine extends "Sales Invoice Line"
{
    fields
    {
        field(50001; Model; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(50002; "Qty. Watt"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(50003; "Unit price Watt"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        // modify("No.")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         myInt: Integer;
        //         items: Record Item;
        //     begin
        //         if items.Get(Rec."No.") then
        //             Rec.Model := items.Model

        //         else
        //             Rec.Model := 0;
        //         // Rec.Modify()
        //     end;
        // }
        field(50004; "Qty. to ship in watt"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "UOM"; Enum UOM_Watt)
        {
            DataClassification = ToBeClassified;
        }
    }
}
