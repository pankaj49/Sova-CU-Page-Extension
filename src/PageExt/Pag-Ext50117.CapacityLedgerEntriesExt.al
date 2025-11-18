pageextension 50117 "Capacity Ledger Entries Ext" extends "Capacity Ledger Entries"
{
    layout
    {
        addafter("Output Quantity")
        {
            field("Scrap Cell"; Rec."Scrap Cell")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }
}
