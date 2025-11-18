table 50010 "LC"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(50000; "No."; Code[20])
        {
            Caption = 'No.';
            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN BEGIN
                    LCSetup.GET;
                    NoSeriesMgt.TestManual(LCSetup."Detail Nos.");
                    "No. Series" := '';
                END;
            end;

        }
        field(50001; "Transaction Type"; Option)
        {
            Caption = 'Transaction Type';
            OptionCaption = 'Sale,Purchase';
            OptionMembers = Sale,Purchase;

            // trigger OnValidate()
            // begin
            //     IF "Transaction Type" <> xRec."Transaction Type" THEN BEGIN
            //         rec."Issued To/Received From" := '';
            //         "Issuing Bank" := '';
            //         "LC/BG Value" := 0;
            //     END;
            // end;
        }
        field(50002; "LC/BG No."; Code[20])
        {
            Caption = 'LC No.';
        }
        field(50003; "Actual shipment date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "LC due date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Usance day"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "BRO No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "BRO Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Shipment To"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port Details".Code;
        }
        field(50009; "Shipment From"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port Details".Code;
        }
        field(50010; "Country of Origin Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Country/Region".Code;
            trigger OnValidate()
            var
                myInt: Integer;
                countregion: Record "Country/Region";
            begin
                // countregion.Reset();
                // countregion.SetRange(Code, Rec."Country of Origin Code");
                // if countregion.FindFirst() then
                //     Rec."Country of Origin" := countregion.Name;

                if countregion.Get(Rec."Country of Origin Code") then
                    Rec."Country of Origin" := countregion.Name
                else
                    Rec."Country of Origin" := ''

            end;
        }
        field(50011; "Country of Origin"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "F.D Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "Lodgment No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Lodgment No.';
        }
        field(50014; "Lodgment Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Lodgment Date';
        }
        field(50015; "Trade Credit No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Trade Credit No.';
        }
        field(50016; "Trade Credit Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Trade Credit Date';
        }
        field(50017; "Interest on TC"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Interest on SBLC';
        }
        field(50018; "Total Amount paid (USD)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Total Amount paid (USD)';
        }
        field(50019; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(50020; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(50021; "Actual date of Dispatch"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "BOE No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "BOE date"; date)
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Bank Ref."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Bank Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "TDS 194Q"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "TDS 194J"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50028; "Interest By cutomer"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50029; "Final Due Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50030; "GRN No."; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Purch. Rcpt. Header"."No." where("Bank LC No." = field("LC/BG No."));
        }
        field(50031; "GRN Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50032; "Invoice No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Sales Invoice Header"."No.";
        }
        field(50033; "LC Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50034; "Vendor"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
        }

    }

    keys
    {
        key(PK; "Entry No.", "LC/BG No.", "Transaction Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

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



    var


        LCSetup: Record "TIS LC Setup";
        LCDetails: Record "TIS LC Detail";
        CustBank: Record "Customer Bank Account";
        Bank: Record "Bank Account";
        BankCrLimit: Record "TIS Bank LC Limit Details";
        LCTerms: Record "TIS LC Terms";
        LCAmendments: Record "TIS LC Amended Details";
        CustBankform: Page "Customer Bank Account List";
        Bankform: Page "Bank Account List";
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeriesMgt: Codeunit "No. Series";
        VendBank: Record "Vendor Bank Account";
        VendBankForm: Page "Vendor Bank Account List";
        CurrExchRate: Record "Currency Exchange Rate";
        Text13700: Label 'Expiry Date cannot be before Issue Date.';
        Text13701: Label 'You cannot modify.';
        Text13702: Label 'You cannot delete.';
        Text13703: Label 'Issue Date cannot be after Expiry Date.';
        Text13704: Label 'LC(s) value exceeds the credit limit available for this bank.';
        Text13705: Label 'Bank''''s credit limit is zero.';
        Vendor: Record Vendor;
        Customer: Record Customer;
}