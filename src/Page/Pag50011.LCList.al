page 50011 "LC List"
{
    ApplicationArea = All;
    Caption = 'LC List';
    PageType = List;
    SourceTable = LC;
    CardPageId = "LC Card";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    Visible = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ToolTip = 'Specifies the value of the Transaction Type field.';
                }
                field("LC/BG No."; Rec."LC/BG No.")
                {
                    ToolTip = 'Specifies the value of the LC No. field.';
                }
                field(Vendor; Rec.Vendor)
                {
                    ApplicationArea = all;
                }
                field("Actual shipment date"; Rec."Actual shipment date")
                {
                    ToolTip = 'Specifies the value of the Actual shipment date field.';
                }
                field("LC due date"; Rec."LC due date")
                {
                    ToolTip = 'Specifies the value of the LC due date field.';
                    Caption = 'LC Payment Due Date';
                }
                field("Usance day"; Rec."Usance day")
                {
                    ToolTip = 'Specifies the value of the Usance day field.';
                    Caption = 'Usage';
                }
                field("BRO No."; Rec."BRO No.")
                {
                    ToolTip = 'Specifies the value of the BRO No. field.';
                }
                field("BRO Date"; Rec."BRO Date")
                {
                    ToolTip = 'Specifies the value of the BRO Date field.';
                }
                field("Shipment To"; Rec."Shipment To")
                {
                    ToolTip = 'Specifies the value of the Shipment To field.';
                }
                field("Shipment From"; Rec."Shipment From")
                {
                    ToolTip = 'Specifies the value of the Shipment From field.';
                }
                field("Country of Origin Code"; Rec."Country of Origin Code")
                {
                    ToolTip = 'Specifies the value of the Country of Origin Code field.';
                }
                field("Country of Origin"; Rec."Country of Origin")
                {
                    ToolTip = 'Specifies the value of the Country of Origin field.';
                }
                field("F.D Value"; Rec."F.D Value")
                {
                    ToolTip = 'Specifies the value of the F.D Value field.';
                }
                field("Lodgment No."; Rec."Lodgment No.")
                {
                    ToolTip = 'Specifies the value of the Lodgment No. field.';
                }
                field("Lodgment Date"; Rec."Lodgment Date")
                {

                    ToolTip = 'Specifies the value of the Lodgment Date field.';

                }
                field("GRN No."; Rec."GRN No.")
                {
                    ApplicationArea = all;
                }
                field("GRN Date"; Rec."GRN Date")
                {
                    ApplicationArea = all;
                }
                field("Trade Credit No."; Rec."Trade Credit No.")
                {
                    ToolTip = 'Specifies the value of the Trade Credit No. field.';
                }
                field("Trade Credit Date"; Rec."Trade Credit Date")
                {
                    ToolTip = 'Specifies the value of the Trade Credit Date field.';
                }
                field("Interest on TC"; Rec."Interest on TC")
                {
                    ToolTip = 'Specifies the value of the Interest on SBLC field.';
                }
                field("Total Amount paid (USD)"; Rec."Total Amount paid (USD)")
                {
                    ToolTip = 'Specifies the value of the Total Amount paid (USD) field.';
                }
                field("Actual date of Dispatch"; Rec."Actual date of Dispatch")
                {
                    ApplicationArea = all;
                }
                field("BOE No."; Rec."BOE No.")
                {
                    ApplicationArea = all;
                }
                field("BOE date"; Rec."BOE date")
                {
                    ApplicationArea = all;
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                    ApplicationArea = all;
                }
                field("Bank Ref."; Rec."Bank Ref.")
                {
                    ApplicationArea = all;
                }
                field("Bank Charges"; Rec."Bank Charges")
                {
                    ApplicationArea = all;
                }
                field("TDS 194Q"; Rec."TDS 194Q")
                {
                    ApplicationArea = all;
                }
                field("TDS 194J"; Rec."TDS 194J")
                {
                    ApplicationArea = all;
                }
                field("Interest By cutomer"; Rec."Interest By cutomer")
                {
                    ApplicationArea = all;
                }
                field("Final Due Date"; Rec."Final Due Date")
                {
                    ApplicationArea = all;
                }
                field("LC Date"; Rec."LC Date")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
