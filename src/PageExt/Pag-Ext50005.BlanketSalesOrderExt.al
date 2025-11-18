pageextension 50005 "Blanket Sales Order Ext" extends "Blanket Sales Order"
{
    layout
    {
    }

    actions
    {
        //Trident--Raqeeb R <<

        addafter(Release)
        {
            action(ShortClose)
            {
                Caption = 'Short Close';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    SalesHdr: Record "Sales Header";
                    SalesLine: Record "Sales Line";
                Begin
                    IF NOT CONFIRM('Do you want to short close Document No. %1  ?. After short close document will be uneditable', FALSE, Rec."No.") THEN
                        EXIT;
                    SalesLine.Reset();
                    SalesLine.SetRange("Document No.", Rec."No.");
                    SalesLine.SetRange("Document Type", Rec."Document Type");
                    if SalesLine.FindSet() then
                        repeat
                            IF SalesLine."Quantity Invoiced" <> SalesLine."Quantity Shipped" then
                                Error('Quanity Invoiced & Quantity Shipped must be same on Line No. %1', SalesLine."Line No.");
                            SalesLine."Outstanding Quantity" := 0;
                            SalesLine."Outstanding Amount" := 0;
                            SalesLine."Outstanding Amount (LCY)" := 0;
                            // SalesLine."Outstanding Amt. Ex. VAT (LCY)" := 0;
                            SalesLine."Outstanding Qty. (Base)" := 0;
                            SalesLine.Modify();
                        until SalesLine.Next() = 0;

                    SalesHdr.Reset();
                    IF SalesHdr.GET(Rec."Document Type", Rec."No.") then begin
                        SalesHdr.Status := SalesHdr.Status::"Short Close";
                        SalesHdr.Modify();

                        Message('BSO %1 is short close', Rec."No.");
                    end;

                End;
            }
        }

    }
    trigger OnOpenPage()
    Begin
        IF Rec.Status = Rec.Status::"Short Close" then
            CurrPage.Editable(false)
        else
            CurrPage.Editable(true);
    End;

    var
        myInt: Integer;
}