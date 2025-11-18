tableextension 50123 "Location Ext" extends Location
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Production Order Mendetory"; Boolean)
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