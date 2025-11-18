pageextension 50004 "Item Tracking Lines Ext" extends "Item Tracking Lines"
{

    layout
    {
        // addafter("Appl.-from Item Entry")
        // {
        //     field("Pallet Code"; Rec."Pallet Code")
        //     {
        //         ApplicationArea = all;
        //     }

        // }
        // modify("Lot No.")
        // {
        //            }

        addafter("Lot No.")
        {
            field("Source ID"; Rec."Source ID")
            {
                ApplicationArea = all;
            }
            field("Vendor Name"; "Vendor Name")
            {
                ApplicationArea = all;
                Caption = 'Vendor Name';
                Editable = false;
            }
        }
        // addafter("Manufacturing Date")
        // {
        //     field("Expiration Date";Rec."Expiration Date")
        //     {

        //     }
        // }
    }

    actions
    {
        // Add changes to page actions here
    }

    trigger OnAfterGetRecord()
    var
        myInt: Integer;


    begin
        Clear(VendorNo);
        Clear("Vendor Name");
        ILE.Reset();
        ILE.SetRange("Lot No.", Rec."Lot No.");
        ILE.SetFilter("Entry Type", 'Purchase');
        if ILE.FindFirst() then begin
            VendorNo := ILE."Source No.";
            Vendor.Reset();
            Vendor.SetRange("No.", VendorNo);
            if Vendor.FindFirst() then
                "Vendor Name" := Vendor.Name;
        end;
        ILE.Reset();
        ILE.SetRange("Lot No.", Rec."Lot No.");
        ILE.SetFilter("Entry Type", 'Output');
        if ILE.FindFirst() then begin
            VendorNo := ILE."Source No.";
            Vendor.Reset();
            Vendor.SetRange("No.", VendorNo);
            if Vendor.FindFirst() then
                "Vendor Name" := Vendor.Name;
        end;
    end;

    var
        myInt: Integer;
        ILE: Record "Item Ledger Entry";
        Vendor: Record Vendor;
        VendorNo: Code[20];
        "Vendor Name": Text[100];
}