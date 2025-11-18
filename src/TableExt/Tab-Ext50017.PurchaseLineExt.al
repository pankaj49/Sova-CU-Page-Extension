tableextension 50017 "Purchase Line Ext" extends "Purchase Line"
{
    fields
    {
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                PurchaseHeader: Record "Purchase Header";
            begin
                if Rec.Type = Rec.Type::Item then begin
                    if Rec."GST Group Code" <> '' then begin
                        PurchaseHeader.Reset();
                        PurchaseHeader.SetRange("No.", Rec."Document No.");
                        PurchaseHeader.SetRange("GST Vendor Type", PurchaseHeader."GST Vendor Type"::Import);
                        if PurchaseHeader.FindFirst() then begin
                            Rec.Validate("GST Reverse Charge", true);
                            //  Rec.Modify();
                        end;
                    end;
                end;
            end;
        }
        field(50001; "Shortage quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Item Description"; text[1000])
        {
            DataClassification = ToBeClassified;
        }
        field(50103; "Requisition No."; Code[20])
        {
        }
        field(50104; "No. of Rolls"; Integer)
        {
            DataClassification = ToBeClassified;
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