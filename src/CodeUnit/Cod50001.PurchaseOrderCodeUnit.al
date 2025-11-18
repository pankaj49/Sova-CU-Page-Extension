codeunit 50001 "Purchase Order Code Unit"
{
    // //RR_Without attaching the Hard Copy of GRN Sheet, Purchase Order should not be Invoiced._20-11-2023++
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", 'OnBeforeSelectPostOrderOption', '', false, false)]
    // local procedure OnBeforeSelectPostOrderOption(var PurchaseHeader: Record "Purchase Header"; DefaultOption: Integer; var Result: Boolean; var IsHandled: Boolean);
    // begin

    // end;
    // //RR_Without attaching the Hard Copy of GRN Sheet, Purchase Order should not be Invoiced._20-11-2023++
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", 'OnAfterInsertInvoiceLineFromReceiptLine', '', false, false)]
    local procedure "Purch.-Get Receipt_OnAfterInsertInvoiceLineFromReceiptLine"(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchRcptLine2: Record "Purch. Rcpt. Line"; TransferLine: Boolean)
    var
        Purch_Line: Record "Purchase Line";
        PurchaseHeader: Record "Purchase Header";
    begin

    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforePostGenJnlLine', '', false, false)]
    local procedure OnBeforePostGenJnlLine
    (var
     Sender: Codeunit "Gen. Jnl.-Post Line";
     var GenJournalLine: Record "Gen. Journal Line";
      Balancing: Boolean);
    var
        TISLCRegister: Record "TIS LC Register";
    begin
        TISLCRegister.Reset();
        TISLCRegister.SetRange("Document No.", GenJournalLine."Document No.");
        TISLCRegister.SetRange("LC/BG No.", GenJournalLine."LC/BG No.");
        IF TISLCRegister.FindFirst() then begin
            TISLCRegister.Amount := ABS(GenJournalLine.Amount);
            TISLCRegister.Charges := GenJournalLine.Description;
            TISLCRegister.Modify()
        end;
    end;
    //RR_08-12-2023 for Scrap Cell++
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertCapLedgEntry', '', false, false)]
    local procedure OnBeforeInsertCapLedgEntry(var CapLedgEntry: Record "Capacity Ledger Entry";
    ItemJournalLine: Record "Item Journal Line");
    begin
        CapLedgEntry."Scrap Cell" := ItemJournalLine."Scrap Cell";
    end;

    //RR_08-12-2023 for Scrap Cell++
    //RR Can Not Post GRN 13-12-2023++
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", 'OnBeforeSelectPostOrderOption', '', false, false)]
    local procedure OnBeforeSelectPostOrderOption(
    var PurchaseHeader: Record "Purchase Header";
    DefaultOption: Integer;
    var Result: Boolean;
     var IsHandled: Boolean);
    var
        Selection: Integer;
    //PurchLine: Record "Purchase Line";

    begin

        // with PurchaseHeader do begin
        //     Selection := StrMenu(ReceiveInvoiceQst, DefaultOption);
        //     if Selection in [1, 3] then begin
        //         PurchaseHeader.TestField("Vendor Shipment No.");
        //     end;
        //     if Selection = 0 then
        //         Result := false
        //     else
        //         Result := true;
        //     Receive := Selection in [1, 3];
        //     Invoice := Selection in [2, 3];
        // end;


        Selection := StrMenu(ReceiveInvoiceQst, DefaultOption);
        if Selection in [1, 3] then begin
            PurchaseHeader.TestField("Vendor Shipment No.");
        end;
        if Selection = 0 then
            Result := false
        else
            Result := true;

        IsHandled := true;
        PurchaseHeader.Receive := Selection in [1, 3];
        PurchaseHeader.Invoice := Selection in [2, 3];
    end;
    //RR Can Not Post GRN 13-12-2023--

    trigger OnRun()
    begin

    end;





    [EventSubscriber(ObjectType::Table, Database::"Production Order", 'OnAfterInsertEvent', '', True, True)]
    local procedure MyProcedure(var Rec: Record "Production Order"; RunTrigger: Boolean)
    begin
        Rec.Validate("Location Code", 'PRODUCTION');

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostItemLine', '', false, false)]
    local procedure "Purch.-Post_OnBeforePostItemLine"(PurchHeader: Record "Purchase Header"; PurchLine: Record "Purchase Line"; PurchRcptHeader: Record "Purch. Rcpt. Header"; var RemQtyToBeInvoiced: Decimal; var TempPurchLineGlobal: Record "Purchase Line" temporary; var TempDropShptPostBuffer: Record "Drop Shpt. Post. Buffer" temporary; var RemQtyToBeInvoicedBase: Decimal; var IsHandled: Boolean)
    var
        ReservatEntries: Record "Reservation Entry";
        AssBOMComponent: Record "BOM Component";
        //PurchaseLine: Record "Purchase Line";
        Item: Record Item;
        AssemblyHeader: Record "Assembly Header";
        // NoSeriesMgmt: Codeunit NoSeriesManagement;
        NoSeriesMgmt: Codeunit "No. Series - Batch";
        Rec_No_Series: Record "No. Series";
        AssemblySetup: Record "Assembly Setup";
        a: Page "Assembly Order";
        AssemblyLine: Record "Assembly Line";
        SingleInst: Codeunit Sing_Ins;
    begin
        ReservatEntries.Reset();
        ReservatEntries.SetRange("Source ID", PurchHeader."No.");
        ReservatEntries.SetRange("Source Type", 39);
        if ReservatEntries.FindFirst() then
            LotNo := ReservatEntries."Lot No.";

        SingleInst.InsertVal(LotNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnPostItemJnlLineOnAfterItemJnlPostLineRunWithCheck', '', true, true)]
    local procedure "Sales-Post_OnAfterPostItemJnlLine"
           (
             var PurchaseHeader: Record "Purchase Header";
             QtyToBeReceived: Decimal;
             QtyToBeReceivedBase: Decimal;
             var ItemJnlLine: Record "Item Journal Line";
             var PurchaseLine: Record "Purchase Line";
             var TempWhseRcptHeader: Record "Warehouse Receipt Header" temporary;
             WhseReceive: Boolean
           )
    var
        AssBOMComponent: Record "BOM Component";
        //PurchaseLine: Record "Purchase Line";
        Item: Record Item;
        AssemblyHeader: Record "Assembly Header";
        // NoSeriesMgmt: Codeunit NoSeriesManagement;
        NoSeriesMgmt: Codeunit "No. Series - Batch";
        Rec_No_Series: Record "No. Series";
        AssemblySetup: Record "Assembly Setup";
        a: Page "Assembly Order";
        AssemblyLine: Record "Assembly Line";
        ReservatEntries: Record "Reservation Entry";
        SingleInst: Codeunit Sing_Ins;

    begin
        if PurchaseHeader.Receive = true then begin
            AssemblySetup.Get();
            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
            if PurchaseLine.FindSet() then
                repeat
                    if Item.get(PurchaseLine."No.") then;
                    // Item.SetRange("No.", PurchaseLine."No.");
                    if Item."Item Conversion" = true then begin
                        Item.CalcFields(Inventory);
                        if Item.Inventory > 0 then begin
                            AssBOMComponent.Reset();
                            AssBOMComponent.SetRange("No.", PurchaseLine."No.");
                            if AssBOMComponent.FindSet() then
                                repeat
                                    AssemblyHeader.Init();
                                    AssemblyHeader."No." := NoSeriesMgmt.GetNextNo(AssemblySetup."Assembly Order Nos.", TODAY, TRUE);
                                    AssemblyHeader."Document Type" := AssemblyHeader."Document Type"::Order;
                                    AssemblyHeader."Location Code" := PurchaseHeader."Location Code";
                                    AssemblyHeader.Insert(true);
                                    AssemblyHeader.Validate("Item No.", AssBOMComponent."Parent Item No.");
                                    AssemblyHeader.Validate(Quantity, 2 * PurchaseLine."Qty. to Receive");
                                    //AssemblyHeader.validate("Variant Code", PurchaseLine."Variant Code");
                                    AssemblyHeader.Modify();

                                    AssemblyLine.Reset();
                                    AssemblyLine.SetRange("Document No.", AssemblyHeader."No.");
                                    if AssemblyLine.FindFirst() then begin
                                        AssemblyLine.Validate("Variant Code", PurchaseLine."Variant Code");//TRI-NAV
                                        AssemblyLine.Modify();
                                        ReservatEntries.Reset();
                                        ReservatEntries.Init();
                                        if ReservatEntries.FindLast() then
                                            ReservatEntries.Validate("Entry No.", ReservatEntries."Entry No." + 1);
                                        ReservatEntries.Validate("Quantity (Base)", (-1) * assemblyLine.Quantity);
                                        ReservatEntries.validate(Quantity, (-1) * AssemblyLine.Quantity);
                                        ReservatEntries.validate("Quantity Invoiced (Base)", (-1) * AssemblyLine.Quantity);
                                        ReservatEntries.Validate("Qty. to Handle (Base)", (-1) * AssemblyLine.Quantity);
                                        ReservatEntries.validate("Item No.", AssemblyLine."No.");
                                        ReservatEntries.Validate("Reservation Status", ReservatEntries."Reservation Status"::Surplus);
                                        ReservatEntries.Validate("Lot No.", SingleInst.getval());
                                        ReservatEntries.Validate("Item Tracking", ReservatEntries."Item Tracking"::"Lot No.");
                                        ReservatEntries.Validate("Shipment Date", Today);
                                        ReservatEntries.Validate("Creation Date", Today);
                                        ReservatEntries.Validate("Created By", UserId);
                                        ReservatEntries.Validate("Source ID", AssemblyHeader."No.");
                                        ReservatEntries.Validate("Source Type", 901);
                                        ReservatEntries.Validate("Source Subtype", 1);
                                        ReservatEntries.Validate("Variant Code", AssemblyLine."Variant Code");
                                        ReservatEntries.Validate("Location Code", AssemblyLine."Location Code");
                                        ReservatEntries.insert();
                                    end;
                                    CODEUNIT.Run(CODEUNIT::"Assembly-Post (Yes/No)", AssemblyHeader);
                                until AssBOMComponent.Next() = 0;

                        end;
                    end;

                    if Item."Rolls Parent Item" = true then begin
                        AssBOMComponent.Reset();
                        AssBOMComponent.SetRange("No.", PurchaseLine."No.");
                        if AssBOMComponent.FindSet() then
                            repeat
                                AssemblyHeader.Init();
                                AssemblyHeader."No." := NoSeriesMgmt.GetNextNo(AssemblySetup."Assembly Order Nos.", TODAY, TRUE);
                                AssemblyHeader."Document Type" := AssemblyHeader."Document Type"::Order;
                                AssemblyHeader."Location Code" := PurchaseHeader."Location Code";
                                AssemblyHeader.Insert(true);
                                AssemblyHeader.Validate("Item No.", AssBOMComponent."Parent Item No.");
                                AssemblyHeader.Validate(Quantity, PurchaseLine."No. of Rolls");

                                AssemblyHeader.Modify();
                                AssemblyLine.Reset();
                                AssemblyLine.SetRange("Document Type", AssemblyHeader."Document Type");
                                AssemblyLine.SetRange("Document No.", AssemblyHeader."No.");
                                if AssemblyLine.FindFirst() then begin
                                    AssemblyLine.Validate("Variant Code", PurchaseLine."Variant Code");//TRI-NAV

                                    AssemblyLine.Validate("Quantity per", ((PurchaseLine."Qty. to Receive" / PurchaseLine."No. of Rolls")));
                                    AssemblyLine.Modify();
                                end;


                                CODEUNIT.Run(CODEUNIT::"Assembly-Post (Yes/No)", AssemblyHeader);
                            until AssBOMComponent.Next() = 0;
                    end;
                until PurchaseLine.Next() = 0;
        end;

    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterInsertPostedHeaders', '', true, true)]
    local procedure "Sales-Post_OnAfterPostItemJnlLinenew"
    (
       var ReceiptHeader: Record "Return Receipt Header";
       var SalesCrMemoHdr: Record "Sales Cr.Memo Header";
       var SalesHeader: Record "Sales Header";
       var SalesInvoiceHeader: Record "Sales Invoice Header";
       var SalesShipmentHeader: Record "Sales Shipment Header"
    )
    begin
        if SalesHeader.Ship = true then begin
            if SalesHeader."Dispatch Confirmation" = true then
                SalesHeader."Dispatch Confirmation" := false;
        end;
    end;


    [EventSubscriber(ObjectType::Page, Page::"Item Tracking Lines", 'OnBeforeUpdateUndefinedQty', '', false, false)]
    local procedure "Item Tracking Lines_OnBeforeUpdateUndefinedQty"(var TrackingSpecification: Record "Tracking Specification"; var TotalItemTrackingSpecification: Record "Tracking Specification"; var UndefinedQtyArray: array[3] of Decimal; var SourceQuantityArray: array[5] of Decimal; var ReturnValue: Boolean; var IsHandled: Boolean; var ProdOrderLineHandling: Boolean)
    begin
        IsHandled := true;
        ReturnValue := true;
    end;


    var
        TempGlobalChangedEntrySummary: Record "Entry Summary" temporary;
        TempGlobalReservEntry: Record "Reservation Entry" temporary;
        TempGlobalEntrySummary: Record "Entry Summary" temporary;
        CurrItemTrackingCode: Record "Item Tracking Code";
        CurrBinCode: Code[20];
        SkipLot: Boolean;
        HideValidationDialog: Boolean;
        PartialGlobalDataSetExists: Boolean;
        TempGlobalAdjustEntry: Record "Reservation Entry" temporary;
        TempGlobalTrackingSpec: Record "Tracking Specification" temporary;
        LastSummaryEntryNo: Integer;
        ItemTrackingSummaryForm: Page "Item Tracking Summary";
        myInt: Integer;
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        Tracking: Codeunit "Item Tracking Data Collection";
        LotNo: Code[50];


}