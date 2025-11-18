tableextension 50006 "Bank Account Ext" extends "Bank Account"
{
    fields
    {

        field(50001; "LC details"; Text[100])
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