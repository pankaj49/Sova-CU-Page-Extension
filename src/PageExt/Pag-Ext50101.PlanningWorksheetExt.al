pageextension 50101 "Planning Worksheet Ext" extends "Planning Worksheet"
{
    layout
    {
        addafter("No.")
        {

            field("Inventory Posting Group"; Rec."Inventory Posting Group")
            {
                ToolTip = 'Specifies the value of the Inventory Posting Group field.', Comment = '%';
                ApplicationArea = all;
            }
            field("Safety Stock"; Rec."Safety Stock")
            {
                ToolTip = 'Specifies the value of the Safety Stock field.', Comment = '%';
                ApplicationArea = all;
            }
            field("Safety Lead Time"; Rec."Safety Lead Time")
            {
                ToolTip = 'Specifies the value of the Safty Lead Time field.', Comment = '%';
                ApplicationArea = all;
            }
            field("Minimum Quantity"; Rec."Minimum Quantity")
            {
                ToolTip = 'Specifies the value of the Minimum Quantity field.', Comment = '%';
                ApplicationArea = all;
            }
            field("Maximum Quantity"; Rec."Maximum Quantity")
            {
                ToolTip = 'Specifies the value of the Maximum Quantity field.', Comment = '%';
                ApplicationArea = ALL;
            }
            field(Inventory; Rec.Inventory)
            {
                ToolTip = 'Specifies the value of the Inventory field.', Comment = '%';
                ApplicationArea = ALL;
            }
            field("Required Quantity"; Rec."Required Quantity")
            {
                ToolTip = 'Specifies the value of the Required Quantity field.', Comment = '%';
                ApplicationArea = ALL;
            }
            field("Days Available"; Rec."Days Available")
            {
                ToolTip = 'Specifies the value of the Days Available field.', Comment = '%';
                ApplicationArea = ALL;
            }
            field("To Plan Before"; Rec."To Plan Before")
            {
                ToolTip = 'Specifies the value of the To Plan Before field.', Comment = '%';
                ApplicationArea = all;
            }
            field("Standard Consumptions"; Rec."Standard Consumptions")
            { ApplicationArea = all; }
            field("Qty. on Purchase"; Rec."Qty. on Purchase")
            { ApplicationArea = all; }
            field("Qty. on Components"; Rec."Qty. on Components")
            { ApplicationArea = all; }
            field("Order Multiple"; Rec."Order Multiple")
            { ApplicationArea = all; }
        }
    }
    actions
    {
        addafter(CarryOutActionMessage)
        {


            action(CreatePlanning)
            {
                ApplicationArea = all;
                Caption = 'Insert Planning';
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ProductionForecastName: Record "Production Forecast Name";
                    ProductionBOMLine: Record "Production BOM Line";
                    ProductionBOMLine1: Record "Production BOM Line";
                    RequisitionLine: Record "Requisition Line";
                    RequisitionLine1: Record "Requisition Line";
                    Item: Record Item;
                    Line: Integer;
                    ItemNo: code[20];
                    ItemRep: Record Item;
                begin
                    ProductionBOMLine.Reset();
                    ProductionBOMLine.SetCurrentKey(Type, "No.");
                    IF ProductionBOMLine.FindFirst() then
                        repeat
                            ItemRep.Get(ProductionBOMLine."No.");
                            if ItemRep."Replenishment System" = ItemRep."Replenishment System"::Purchase then begin
                                RequisitionLine.Reset();
                                RequisitionLine.SetRange("Worksheet Template Name", 'PLANNING');
                                RequisitionLine.SetRange("Journal Batch Name", 'DEFAULT');
                                RequisitionLine.SetRange("No.", ProductionBOMLine."No.");
                                IF not RequisitionLine.FindFirst() then begin
                                    RequisitionLine1.Reset();
                                    RequisitionLine1.SetRange("Worksheet Template Name", 'PLANNING');
                                    RequisitionLine1.SetRange("Journal Batch Name", 'DEFAULT');
                                    if not RequisitionLine1.FindLast() then
                                        Line := 10000
                                    else
                                        Line := RequisitionLine1."Line No." + 10000;
                                    RequisitionLine.Init();
                                    RequisitionLine."Worksheet Template Name" := 'PLANNING';
                                    RequisitionLine."Journal Batch Name" := 'DEFAULT';
                                    RequisitionLine."Line No." := Line;
                                    RequisitionLine.Insert(true);

                                    RequisitionLine.Type := RequisitionLine.Type::Item;
                                    RequisitionLine.Validate("No.", ProductionBOMLine."No.");
                                    RequisitionLine.Description := ProductionBOMLine.Description;
                                    Item.Reset();
                                    Item.Get(ProductionBOMLine."No.");
                                    Item.CalcFields("Qty. on Purch. Order");
                                    Item.CalcFields("Qty. on Component Lines");
                                    Item.CalcFields(Inventory);
                                    RequisitionLine."Item Category Code" := Item."Item Category Code";
                                    RequisitionLine."Inventory Posting Group" := Item."Inventory Posting Group";
                                    RequisitionLine."Safety Stock" := Item."Safety Stock Quantity";
                                    RequisitionLine."Safety Lead Time" := Item."Safety Lead Time";
                                    RequisitionLine."Minimum Quantity" := Item."Minimum Order Quantity";
                                    RequisitionLine."Maximum Quantity" := Item."Maximum Order Quantity";
                                    RequisitionLine."Standard Consumptions" := Item."Standard Consumptions";
                                    RequisitionLine."Qty. on Purchase" := Item."Qty. on Purch. Order";
                                    RequisitionLine."Qty. on Components" := Item."Qty. on Component Lines";
                                    RequisitionLine.Inventory := Item.Inventory;
                                    RequisitionLine."Order Multiple" := Item."Order Multiple";
                                    RequisitionLine."Supply From" := Item."Vendor No.";
                                    RequisitionLine.Qty += ProductionBOMLine.Quantity;
                                    Clear(DFEQty);
                                    Clear(PlanQtyt);
                                    Clear(RoundOffQty);
                                    Clear(ReqQty);
                                    ProductionBOMLine1.Reset();
                                    ProductionBOMLine1.SetRange("No.", ProductionBOMLine."No.");
                                    if ProductionBOMLine1.FindSet() then
                                        repeat
                                            DemandForecastEntry.Reset();
                                            DemandForecastEntry.SetLoadFields("Forecast Quantity (Base)");
                                            DemandForecastEntry.SetRange("Item No.", ProductionBOMLine1."Production BOM No.");
                                            // DemandForecastEntry.CalcSums("Forecast Quantity (Base)");
                                            // DFEQty := DemandForecastEntry."Forecast Quantity (Base)";
                                            if DemandForecastEntry.FindSet() then
                                                repeat
                                                    DFEQty += DemandForecastEntry."Forecast Quantity (Base)";
                                                until DemandForecastEntry.Next() = 0;
                                        until ProductionBOMLine1.Next() = 0;


                                    RequisitionLine."Required Quantity" := RequisitionLine.Qty * DFEQty;
                                    ReqQty := RequisitionLine."Required Quantity" - RequisitionLine.Inventory - RequisitionLine."Qty. on Purchase";
                                    if ReqQty > RequisitionLine."Order Multiple" then begin
                                        if (ReqQty <> 0) AND (RequisitionLine."Order Multiple" <> 0) then begin
                                            PlanQtyt := ReqQty / RequisitionLine."Order Multiple";
                                            RoundOffQty := Round(PlanQtyt, 1, '>');
                                            //RequisitionLine.Quantity := RoundOffQty * RequisitionLine."Order Multiple";
                                            RequisitionLine.Validate(Quantity, RoundOffQty * RequisitionLine."Order Multiple");
                                        end else
                                            //RequisitionLine.Quantity := ReqQty;
                                            RequisitionLine.Validate(Quantity, ReqQty);
                                    end
                                    else begin
                                        if (RequisitionLine."Order Multiple" <> 0) and (ReqQty <> 0) then begin
                                            PlanQtyt := RequisitionLine."Order Multiple" / ReqQty;
                                            RoundOffQty := Round(PlanQtyt, 1, '>');
                                            RequisitionLine.Validate(Quantity, RoundOffQty * ReqQty);
                                            // RequisitionLine.Quantity := RoundOffQty * ReqQty;
                                        end else
                                            RequisitionLine.Validate(Quantity, RequisitionLine."Order Multiple");
                                        //RequisitionLine.Quantity := RequisitionLine."Order Multiple";
                                    end;
                                    RequisitionLine.Modify();
                                end else begin
                                    Clear(DFEQty);
                                    Clear(PlanQtyt);
                                    Clear(RoundOffQty);
                                    Clear(ReqQty);
                                    ProductionBOMLine1.Reset();
                                    ProductionBOMLine1.SetRange("No.", ProductionBOMLine."No.");
                                    if ProductionBOMLine1.FindSet() then
                                        repeat
                                            DemandForecastEntry.Reset();
                                            DemandForecastEntry.SetLoadFields("Forecast Quantity (Base)");
                                            DemandForecastEntry.SetRange("Item No.", ProductionBOMLine1."Production BOM No.");
                                            // DemandForecastEntry.CalcSums("Forecast Quantity (Base)");
                                            // DFEQty := DemandForecastEntry."Forecast Quantity (Base)";
                                            if DemandForecastEntry.FindSet() then
                                                repeat
                                                    DFEQty += DemandForecastEntry."Forecast Quantity (Base)";
                                                until DemandForecastEntry.Next() = 0;
                                        until ProductionBOMLine1.Next() = 0;

                                    RequisitionLine.Qty := RequisitionLine.Qty + ProductionBOMLine.Quantity;
                                    RequisitionLine."Required Quantity" := RequisitionLine.Qty * DFEQty;

                                    ReqQty := RequisitionLine."Required Quantity" - RequisitionLine.Inventory - RequisitionLine."Qty. on Purchase";
                                    if (ReqQty <> 0) and (RequisitionLine."Standard Consumptions" <> 0) then
                                        RequisitionLine."Days Available" := Round(Abs((ReqQty) / RequisitionLine."Standard Consumptions"), 0.01, '>');

                                    if ReqQty > RequisitionLine."Order Multiple" then begin
                                        if (ReqQty <> 0) AND (RequisitionLine."Order Multiple" <> 0) then begin
                                            PlanQtyt := ReqQty / RequisitionLine."Order Multiple";
                                            RoundOffQty := Round(PlanQtyt, 1, '>');
                                            //RequisitionLine.Quantity := RoundOffQty * RequisitionLine."Order Multiple";
                                            RequisitionLine.Validate(Quantity, RoundOffQty * RequisitionLine."Order Multiple");
                                        end else
                                            //RequisitionLine.Quantity := ReqQty;
                                            RequisitionLine.Validate(Quantity, ReqQty);
                                    end
                                    else begin
                                        if (RequisitionLine."Order Multiple" <> 0) and (ReqQty <> 0) then begin
                                            PlanQtyt := RequisitionLine."Order Multiple" / ReqQty;
                                            RoundOffQty := Round(PlanQtyt, 1, '>');
                                            RequisitionLine.Validate(Quantity, RoundOffQty * ReqQty);
                                            // RequisitionLine.Quantity := RoundOffQty * ReqQty;
                                        end else
                                            RequisitionLine.Validate(Quantity, RequisitionLine."Order Multiple");
                                        //RequisitionLine.Quantity := RequisitionLine."Order Multiple";
                                    end;
                                    RequisitionLine.Modify();

                                end;
                            end;
                        until ProductionBOMLine.Next() = 0;

                end;


            }
        }
    }


    var
        qty: decimal;
        DemandForecastEntry: Record 99000852;
        DFEQty: Decimal;
        ILE: Record "Item Ledger Entry";
        PlanQtyt: Decimal;
        RoundOffQty: Decimal;
        ReqQty: Decimal;

}
