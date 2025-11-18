table 50005 "Clearing Contract Header"
{
    //TRI Create New Table by RR..12-12-2023
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
            // trigger OnValidate()
            // begin
            //     if "No." <> xRec."No." then begin
            //         PurchasePayablesetup.Get();
            //         NoSeriesMgt.TestManual(PurchasePayablesetup."Clearing Contract No.");
            //         "No. Series" := '';
            //     end;
            // end;

        }
        field(2; "Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
            trigger OnValidate()
            var
                myInt: Integer;

                RecVendor: Record Vendor;
            begin
                RecVendor.Reset();
                RecVendor.SetRange("No.", Rec."Vendor No.");
                if RecVendor.FindFirst() then
                    rec."Party Name" := RecVendor.Name;

                "Document Date" := Today;
            end;
        }
        field(3; "Party Name"; Text[200])
        {
            DataClassification = ToBeClassified;

        }
        field(4; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Contract Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Contract End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "No. Series"; code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "No. Series";
            Editable = false;
        }
    }



    keys
    {
        key(PK; "No.", "Vendor No.")
        {
            Clustered = true;
        }
        key(Key2; "Party Name")
        {

        }
        key(Key3; "Document Date")
        {

        }
    }

    // fieldgroups
    // {
    //     fieldgroup(DropDown; Code, "Port Name")
    //     {

    //     }
    // }

    var
        myInt: Integer;
        // NoseriesMgt: Codeunit NoSeriesManagement;
        NS: Codeunit "No. Series - Batch";
        NoseriesMgt: Codeunit "No. Series";
        PurchasePayablesetup: Record "Purchases & Payables Setup";

    trigger OnInsert()
    begin
        PurchasePayablesetup.GET;
        IF "No." = '' THEN BEGIN
            PurchasePayablesetup.TESTFIELD("Clearing Contract No.");
            NoSeriesMgt.AreRelated(PurchasePayablesetup."Clearing Contract No.", xRec."No. Series");
            // NoSeriesMgt.InitSeries(PurchasePayablesetup."Clearing Contract No.", xRec."No. Series", WORKDATE, "No.", "No. Series");
            exit;
            //kallol
        END;
    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}