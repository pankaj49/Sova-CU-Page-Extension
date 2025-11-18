tableextension 50009 "TIS LC Register Ext" extends "TIS LC Register"
{

    fields
    {

        field(50001; "Charges"; text[100])
        {
            DataClassification = ToBeClassified;

        }
        field(50002; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {

    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}