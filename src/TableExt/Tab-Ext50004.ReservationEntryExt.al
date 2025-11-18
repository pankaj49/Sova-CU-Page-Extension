tableextension 50004 "Reservation Entry Ext" extends "Reservation Entry"
{
    fields
    {

        field(50001; "Pallet Code"; Code[20])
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