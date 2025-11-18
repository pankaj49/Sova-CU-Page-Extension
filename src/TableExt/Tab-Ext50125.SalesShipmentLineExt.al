tableextension 50125 "Sales Shipment Line Ext" extends "Sales Shipment Line"
{
    fields
    {
        // Add changes to table fields here
        field(50004; "Qty. to ship in watt"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "UOM"; Enum UOM_Watt)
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