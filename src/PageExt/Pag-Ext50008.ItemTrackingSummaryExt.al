pageextension 50008 "Item Tracking Summary Ext" extends "Item Tracking Summary"
{
    layout
    {
        addafter("Lot No.")
        {
            field("Vendor Name"; "Vendor Name")
            {
                ApplicationArea = all;
                Caption = 'Vendor Name';
                Editable = false;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
    trigger OnAfterGetRecord()
    var
        myInt: Integer;
        ILE: Record "Item Ledger Entry";
        Vendor: Record Vendor;

    begin
        Clear(VendorNo);
        Clear("Vendor Name");
        ILE.Reset();
        ILE.SetRange("Lot No.", Rec."Lot No.");
        ILE.SetFilter("Entry Type", 'Purchase');
        if ILE.FindFirst() then
            VendorNo := ILE."Source No.";

        Vendor.Reset();
        Vendor.SetRange("No.", VendorNo);
        if Vendor.FindFirst() then
            "Vendor Name" := Vendor.Name;

    end;

    var
        myInt: Integer;
        VendorNo: Code[20];
        "Vendor Name": Text[100];
}