pageextension 50162 "Purch. Invoice Subform Page" extends "Purch. Invoice Subform"
{
    layout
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
                            Rec.Modify(true);
                            CurrPage.Update();
                        end;
                    end;
                end;
            end;
        }
    }
}
