tableextension 50121 "UsersetupExt" extends "User Setup"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Allow Dispatch Confirmation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Sales Order Modify"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Production Line change"; Boolean)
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