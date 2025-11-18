page 50010 "Forwarder Clearing"
{
    ApplicationArea = All;
    Caption = 'Forwarder Clearing';
    PageType = List;
    SourceTable = "Forwarder Clearing";
    UsageCategory = Lists;
    InsertAllowed = true;
    ModifyAllowed = true;
    DeleteAllowed = true;
    AutoSplitKey = true;
    DelayedInsert = true;
    //MultipleNewLines = true;
    LinksAllowed = false;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Forwarder PO No."; Rec."Forwarder PO No.")
                {
                    ToolTip = 'Specifies the value of the Forwarder PO No. field.';
                    trigger OnValidate()
                    var
                        FOrwCl: Record "Forwarder Clearing";
                    begin
                        // FOrwCl.Reset();        //pankaj
                        // FOrwCl.SetRange("Forwarder PO No.", Rec."Forwarder PO No.");
                        // if FOrwCl.FindFirst() then
                        //     Error('Forworder PO No. is already exist');
                    end;
                }
                field("Forwarder Name"; Rec."Forwarder Name")
                {
                    ToolTip = 'Specifies the value of the Forwarder Name field.';
                }
                field("Transporter PO No."; Rec."Transporter PO No.")
                {
                    ToolTip = 'Specifies the value of the Transporter Name field.';
                }
                field("Transporter Name"; Rec."Transporter Name")
                {
                    ToolTip = 'Specifies the value of the Transporter Name field.';
                }
                field("FWD Invoice No."; Rec."FWD Invoice No.")
                {
                    ToolTip = 'Specifies the value of the FWD Invoice No. field.';
                }
                field("FWD Invoice Date"; Rec."FWD Invoice Date")
                {
                    ToolTip = 'Specifies the value of the FWD Invoice Date field.';
                }
                field("FWD Amount"; Rec."FWD Amount")
                {
                    ToolTip = 'Specifies the value of the FWD Amount field.';
                }
                field("CHA WO No."; Rec."CHA WO No.")
                {
                    ToolTip = 'Specifies the value of the CHA WO No. field.';
                    trigger OnValidate()
                    var
                        FOrwCl: Record "Forwarder Clearing";
                    begin

                        FOrwCl.Reset();
                        FOrwCl.SetFilter("CHA WO No.", '<>%1', '');
                        FOrwCl.SetRange("CHA WO No.", Rec."CHA WO No.");
                        if FOrwCl.FindFirst() then
                            Error('CHA WO No. is already exist');
                    end;
                }
                field("Name of CHA"; Rec."Name of CHA")
                {
                    ToolTip = 'Specifies the value of the Name of CHA field.';
                }
                field("CHA Bill Inv No."; Rec."CHA Bill Inv No.")
                {
                    ToolTip = 'Specifies the value of the CHA Bill Inv No. field.';
                }
                field("Bill Invoice Date"; Rec."Bill Invoice Date")
                {
                    ToolTip = 'Specifies the value of the Bill Invoice Date field.';
                }
                field("CHA Amount"; Rec."CHA Amount")
                {
                    ToolTip = 'Specifies the value of the CHA Amount field.';
                }
                field("BL No."; Rec."BL No.")
                {
                    ToolTip = 'Specifies the value of the BL No. field.';
                }
                field("BL Date"; Rec."BL Date")
                {
                    ToolTip = 'Specifies the value of the BL Date field.';
                }
                field("Received Date"; Rec."Received Date")
                {
                    ToolTip = 'Specifies the value of the Received Date field.';
                }
                field("Pyamnet Status"; Rec."Pyamnet Status")
                {
                    ToolTip = 'Specifies the value of the Pyamnet Status field.';
                }
            }
        }
    }
}
