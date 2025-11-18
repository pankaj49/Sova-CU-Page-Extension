tableextension 50007 "Entry Summary Ext" extends "Entry Summary"
{
    fields
    {

        field(50001; "Vendor No."; code[20])
        {
            DataClassification = ToBeClassified;

        }

    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}