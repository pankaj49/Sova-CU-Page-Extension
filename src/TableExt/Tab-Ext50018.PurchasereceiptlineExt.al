tableextension 50018 "Purchase receipt line Ext" extends "Purch. Rcpt. Line"
{
    fields
    {

        field(50001; "Shortage quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50103; "Requisition No."; Code[20])
        {
        }
        field(50005; Model; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(50006; "Qty. Watt"; Decimal)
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
                // Rec.Modify();
            end;
        }

        field(50007; "Unit price Watt"; Decimal)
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
                        Rec.Validate("Unit Price (LCY)", Rec."Unit price Watt" * Rec.Model)
                    else
                        Rec."Unit Price (LCY)" := Rec."Unit Price (LCY)";

                //Rec.Modify();
            end;
        }
    }

    var
        myInt: Integer;
}