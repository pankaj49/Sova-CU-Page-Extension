tableextension 50014 "Capacity Ledger Entry Ext" extends "Capacity Ledger Entry"
{
    fields
    {

        field(50001; "Scrap Cell"; Integer)
        {
            DataClassification = ToBeClassified;
        }

    }

    var
        myInt: Integer;
}