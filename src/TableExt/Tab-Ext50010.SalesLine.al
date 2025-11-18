tableextension 50010 SalesLine extends "Sales Line"
{
    fields
    {
        field(50001; Model; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                rec."Qty. to ship in watt" := Rec."Qty. to Ship" * rec.Model;
            end;
        }
        field(50002; "Qty. Watt"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
                Item: Record Item;
            begin
                if Item.Get(Rec."No.") then
                    if (Rec."Qty. Watt" <> 0) and (Rec.Model <> 0) then
                        //   Rec.Quantity := Rec."Qty. Watt" / Rec.Model;
                        Rec.Validate(Quantity, Rec."Qty. Watt" / Rec.Model)
                    else
                        Rec.Quantity := Rec.Quantity;
            end;
        }
        field(50003; "Unit price Watt"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
                Item: Record Item;
            begin
                if Item.Get(Rec."No.") then
                    if (Rec."Unit price Watt" <> 0) and (Rec.Model <> 0) then
                        //   Rec."Unit Price" := Rec."Unit price Watt" * Rec.Model
                        Rec.Validate("Unit Price", Rec."Unit price Watt" * Rec.Model)
                    else
                        Rec."Unit Price" := Rec."Unit Price";
            end;
        }
        field(50004; "Qty. to ship in watt"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                items: Record Item;
            begin
                if items.Get(Rec."No.") then
                    rec."Qty. to ship in watt" := Rec."Qty. to Ship" * rec.Model;
            end;
        }
        field(50005; "UOM"; Enum UOM_Watt)
        {
            DataClassification = ToBeClassified;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                items: Record Item;
            begin
                if items.Get(Rec."No.") then begin
                    Rec.Model := items.Model;
                    Rec."Description 2" := items."Description 2";
                end
                else begin
                    Rec.Model := 0;
                    Rec."Description 2" := '';
                end;
            end;
        }
        modify("Qty. to Ship")
        {
            trigger OnAfterValidate()
            begin
                rec."Qty. to ship in watt" := Rec."Qty. to Ship" * rec.Model;
            end;
        }
    }
}
