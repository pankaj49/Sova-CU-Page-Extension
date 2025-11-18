tableextension 50117 RequisitionLineTabExt extends "Requisition Line"
{
    fields
    {
        field(50000; "Requisition No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50101; "Order Multiple"; Decimal)
        { DataClassification = ToBeClassified; }
        field(50102; "Inventory Posting Group"; code[20])
        {
            Caption = 'Inventory Posting Group';
        }
        field(50103; "Safety Stock"; Decimal)
        {
            Caption = 'Safety Stock';
        }
        field(50104; "Safety Lead Time"; DateFormula)
        {
            Caption = 'Safety Lead Time';
        }
        field(50105; "Minimum Quantity"; Decimal)
        {
            Caption = 'Minimum Quantity';
        }
        field(50106; "Maximum Quantity"; Decimal)
        {
            Caption = 'Maximum Quantity';
        }
        field(50107; Inventory; Decimal)
        {
            Caption = 'Inventory';
        }
        field(50108; "Required Quantity"; Decimal)
        {
            Caption = 'Required Quantity';
        }
        field(50109; "Days Available"; Decimal)
        {
            Caption = 'Days Available';
        }
        field(50110; "To Plan Before"; Decimal)
        {
            Caption = 'To Plan Before';
        }
        field(50111; "Standard Consumptions"; Decimal)
        {
            Caption = 'Standard Consumptions';
            DataClassification = ToBeClassified;
        }
        field(50112; "Qty. on Purchase"; Decimal)
        { DataClassification = ToBeClassified; }
        field(50113; "Qty. on Components"; Decimal)
        { DataClassification = ToBeClassified; }

        field(50115; Qty; Decimal)
        { DataClassification = ToBeClassified; }

        modify("No.")
        {
            trigger OnBeforeValidate()
            begin
                if "No." <> '' then begin
                    recReqWorkName.Reset();
                    recReqWorkName.SetRange("Worksheet Template Name", "Worksheet Template Name");
                    recReqWorkName.SetRange(Name, Rec."Journal Batch Name");
                    recReqWorkName.SetFilter("No. Series", '<>%1', '');
                    if recReqWorkName.Find('-') then begin
                        "Requisition No." := Noseries.PeekNextNo(recReqWorkName."No. Series", WORKDATE);
                    end
                    else
                        Error('No Series does not exists on Req. Wksh. Names');
                end;
            End;
        }
    }
    var
        recReqWorkName: Record "Requisition Wksh. Name";
        Noseries: Codeunit "No. Series - Batch";
    // Noseries: Codeunit NoSeriesManagement;
}
