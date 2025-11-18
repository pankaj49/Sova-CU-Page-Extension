report 50001 "Update Sales Data"
{
    ApplicationArea = All;
    Caption = 'Update Sales Data';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    Permissions = tabledata "Sales Shipment Line" = rimd, tabledata "Item Ledger Entry" = rimd, tabledata "Value Entry" = rimd;
    dataset
    {
        dataitem("Sales Shipment Line"; "Sales Shipment Line")
        {
            DataItemTableView = where("Document No." = filter('PSS2425-0856' | 'PSS2425-0857' | 'PSS2425-0858' | 'PSS2425-0859' | 'PSS2425-0860'), "No." = filter('FG425'));
            trigger OnAfterGetRecord()
            begin
                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Document No.", "Sales Shipment Line"."Document No.");
                ItemLedgerEntry.SetRange("Item No.", "Sales Shipment Line"."No.");
                if ItemLedgerEntry.FindSet() then begin
                    ItemLedgerEntry.ModifyAll("Item No.", 'FG124');
                end;
                ValueEntry.Reset();
                ValueEntry.SetRange("Document No.", "Sales Shipment Line"."Document No.");
                ValueEntry.SetRange("Item No.", "Sales Shipment Line"."No.");
                IF ValueEntry.FindSet() then begin
                    ValueEntry.ModifyAll("Item No.", 'FG124');
                end;
                SaleShipmentline.Reset();
                SaleShipmentline.SetRange("Document No.", "Sales Shipment Line"."Document No.");
                SaleShipmentline.SetRange("No.", "Sales Shipment Line"."No.");
                if SaleShipmentline.FindFirst() then begin
                    SaleShipmentline."No." := 'FG124';
                    SaleShipmentline.Modify();
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        ValueEntry: Record "Value Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        SaleShipmentline: Record "Sales Shipment Line";
}
