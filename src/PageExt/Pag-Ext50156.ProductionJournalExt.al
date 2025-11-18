pageextension 50156 "Production Journal Ext" extends "Production Journal"
{
    layout
    {
        // Add changes to page layout here

    }

    actions
    {
        // Add changes to page actions here
        addafter(Post)
        {
            action("Update Output Qty.")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "Input Dialog";

                trigger OnAction()

                var
                    Dialog: Page "Input Dialog";
                    Linkpage: Record "Item Journal Line";
                    Qty: Decimal;
                begin
                    //Dialog.SetDateTime(InitialValue);
                    if Page.RunModal(Page::"Input Dialog") = Action::OK then begin
                        Linkpage.Reset();
                        Linkpage.SetRange("Journal Template Name", 'PROD. ORDE');
                        Linkpage.SetRange("Journal Batch Name", 'TRIDENT');
                        Linkpage.SetRange("Entry Type", Linkpage."Entry Type"::Output);
                        if Linkpage.FindSet() then
                            repeat
                                Linkpage.Quantity := Rec.Quantity;
                            until Linkpage.Next() = 0;
                    end;
                end;
            }
        }
    }

    var
        myInt: Integer;
}