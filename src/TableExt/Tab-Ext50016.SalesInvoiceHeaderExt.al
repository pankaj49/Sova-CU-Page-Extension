tableextension 50016 "Sales Invoice Header Ext" extends "Sales Invoice Header"
{
    fields
    {

        field(50001; "Net Waight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Gross Waight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50103; "Requisition No."; Code[20])
        {
        }
        field(50004; "Bill-to GST Reg. No."; Code[15])
        {
            DataClassification = ToBeClassified;
        }
    }

    var
        myInt: Integer;
}