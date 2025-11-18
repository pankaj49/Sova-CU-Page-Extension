tableextension 50015 "Sales Header Ext" extends "Sales Header"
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
        field(50003; "Dispatch Confirmation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // field(50100; "Po No."; Code[100])
        // {
        //     Caption = 'Po No.';
        //     DataClassification = ToBeClassified;
        // }
        field(50004; "Bill-to GST Reg. No."; Code[15])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                LengthGST: Integer;
            begin
                LengthGST := StrLen("Bill-to GST Reg. No.");

                if LengthGST <> 15 then
                    Error('GST Registration No. must be exactly 15 characters. You entered %1 characters.', LengthGST);
            end;
        }

    }

    var
        myInt: Integer;
}