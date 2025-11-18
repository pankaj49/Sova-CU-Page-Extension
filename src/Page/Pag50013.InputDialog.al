page 50013 "Input Dialog"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Dialog;


    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin

                end;
            }
        }
    }
    // trigger OnQueryClosePage(CloseAction: Action): Boolean
    // var
    //     Dialog: Page "Input Dialog";
    //     Linkpage: Record "Item Journal Line";
    //     Qty: Decimal;
    // begin
    //     //Dialog.SetDateTime(InitialValue);
    //     if Page.RunModal(Page::"Input Dialog") = Action::OK then begin
    //         Linkpage.Reset();
    //         Linkpage.SetRange("Journal Template Name", 'PROD. ORDE');
    //         Linkpage.SetRange("Journal Batch Name", 'TRIDENT');
    //         Linkpage.SetRange("Entry Type", Linkpage."Entry Type"::Output);
    //         if Linkpage.FindSet() then
    //             repeat
    //                 Linkpage.Quantity := Rec.Quantity;
    //             until Linkpage.Next() = 0;
    //     end;
    // end;

}