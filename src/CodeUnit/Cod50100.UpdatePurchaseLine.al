codeunit 50100 "Update Purchase Line"
{
    trigger OnRun()
    begin
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", 'OnAfterInitPurchOrderLine', '', false, false)]
    // local procedure OnAfterInitPurchOrderLine(RequisitionLine: Record "Requisition Line";
    // var PurchaseLine: Record "Purchase Line")
    // begin
    //     PurchaseLine."Requisition No." := RequisitionLine."Requisition No.";
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", 'OnAfterInitPurchOrderLine', '', false, false)]
    local procedure OnAfterInitPurchOrderLine(var PurchaseLine: Record "Purchase Line"; RequisitionLine: Record "Requisition Line");
    var
        PurchaseHdr: Record "Purchase Header";
    begin
        PurchaseLine."Requisition No." := RequisitionLine."Requisition No.";
        PurchaseHdr.Reset;
        PurchaseHdr.SetRange("No.", PurchaseLine."Document No.");
        IF PurchaseHdr.FindFirst Then begin
            PurchaseHdr."Requisition No." := RequisitionLine."Requisition No.";
            PurchaseHdr.modify;
        End;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInitItemLedgEntry', '', false, false)]
    local procedure OnAfterInitItemLedgEntry(var ItemJournalLine: Record "Item Journal Line";
    var ItemLedgEntryNo: Integer;
    var NewItemLedgEntry: Record "Item Ledger Entry"
    )
    begin
        NewItemLedgEntry."Production Order No." := ItemJournalLine."Production Order No.";
        NewItemLedgEntry."Reason Code" := ItemJournalLine."Reason Code";
        NewItemLedgEntry."Rejection Remark" := ItemJournalLine."Rejection Remark";//DSB
    end;

    var

}


