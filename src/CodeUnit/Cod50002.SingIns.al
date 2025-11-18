codeunit 50002 "Sing_Ins"
{
    SingleInstance = true;
    trigger OnRun()
    begin

    end;

    procedure InsertVal(lot: Code[100])
    begin
        PurchLotNo := lot;
    end;

    procedure getval(): Code[100]
    begin
        exit(PurchLotNo);
    end;

    var
        PurchLotNo: Code[100];

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnAfterInsertLine', '', true, true)]
    local procedure "Sales-Get Shipment_OnAfterInsertLine"
   (SalesShptLine2: Record "Sales Shipment Line";
   TransferLine: Boolean;
    var SalesHeader: Record "Sales Header";
    var SalesLine: Record "Sales Line";
    var SalesShptLine: Record "Sales Shipment Line"
   )
    var
        SalesShpmentHeader: Record "Sales Shipment Header";
    begin
        SalesShpmentHeader.Reset();
        SalesShpmentHeader.SetRange("No.", SalesShptLine."Document No.");
        if SalesShpmentHeader.FindFirst() then begin
            SalesHeader."Posting Date" := SalesShpmentHeader."Posting Date";
            SalesHeader."Order Date" := SalesShpmentHeader."Order Date";
            SalesHeader."Document Date" := SalesShpmentHeader."Document Date";
            SalesHeader.Modify();
        end;
    end;
}