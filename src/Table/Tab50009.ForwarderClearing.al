table 50009 "Forwarder Clearing"
{
    Caption = 'Forwarder Clearing';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Forwarder PO No."; Code[20])
        {
            Caption = 'Forwarder PO No.';
            TableRelation = "Purchase Header"."No.";// where("PO Type" = filter(Forwarding), Status = filter(Released));
            trigger OnValidate()
            var
                Prcahse_H: Record "Purchase Header";
                myInt: Integer;
            begin
                Prcahse_H.Reset();
                Prcahse_H.SetRange(Prcahse_H."No.", "Forwarder PO No.");
                if Prcahse_H.FindFirst() then
                    "Forwarder Name" := Prcahse_H."Buy-from Vendor Name"
                else
                    "Forwarder Name" := '';
            end;
        }
        field(5; "Forwarder Name"; Text[50])
        {
            Caption = 'Forwarder Name';
            Editable = false;
        }
        field(6; "FWD Invoice No."; Code[20])
        {
            Caption = 'FWD Invoice No.';
        }
        field(7; "FWD Invoice Date"; Date)
        {
            Caption = 'FWD Invoice Date';
        }
        field(8; "FWD Amount"; Decimal)
        {
            Caption = 'FWD Amount';
        }
        field(9; "CHA WO No."; Code[20])
        {
            Caption = 'CHA WO No.';
            TableRelation = "Purchase Header"."No." where("PO Type" = filter(Clearing), Status = filter(Released));
            trigger OnValidate()
            var
                myInt: Integer;
                Prcahse_H: Record "Purchase Header";
            begin
                Prcahse_H.Reset();
                Prcahse_H.SetRange(Prcahse_H."No.", "Forwarder PO No.");
                if Prcahse_H.FindFirst() then
                    "Name of CHA" := Prcahse_H."Buy-from Vendor Name"
                else
                    "Name of CHA" := '';
            end;
        }
        field(10; "Name of CHA"; Text[50])
        {
            Caption = 'Name of CHA';
            Editable = false;
        }
        field(11; "CHA Bill Inv No."; Code[20])
        {
            Caption = 'CHA Bill Inv No.';
        }
        field(12; "Bill Invoice Date"; Date)
        {
            Caption = 'Bill Invoice Date';
        }
        field(13; "CHA Amount"; Decimal)
        {
            Caption = 'CHA Amount';
        }
        field(14; "BL No."; Code[20])
        {
            Caption = 'BL No.';
        }
        field(15; "BL Date"; Date)
        {
            Caption = 'BL Date';
        }
        field(16; "Received Date"; Date)
        {
            Caption = 'Received Date';
        }
        field(17; "Pyamnet Status"; Option)
        {
            Caption = 'Pyamnet Status';
            OptionMembers = " ",Complete,Partial,Open;
            OptionCaption = ' ,Complete,Partial,Open';

        }
        field(18; "Transporter PO No."; Code[20])
        {
            Caption = 'Transporter PO No.';
            TableRelation = "Purchase Header"."No.";// where("PO Type" = filter(Forwarding), Status = filter(Released));
            trigger OnValidate()
            var
                Prcahse_H: Record "Purchase Header";
                myInt: Integer;
            begin
                Prcahse_H.Reset();
                Prcahse_H.SetRange(Prcahse_H."No.", "Forwarder PO No.");
                if Prcahse_H.FindFirst() then
                    "Transporter Name" := Prcahse_H."Buy-from Vendor Name"
                else
                    "Transporter Name" := '';
            end;
        }
        field(19; "Transporter Name"; Text[50])
        {
            Caption = 'Transporter Name';
            Editable = false;
        }

    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
