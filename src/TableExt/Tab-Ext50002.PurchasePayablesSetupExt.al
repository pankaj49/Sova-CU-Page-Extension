tableextension 50002 "Purchase & Payables Setup Ext." extends "Purchases & Payables Setup"
{
    fields
    {

        field(50001; "Doc. No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Rev. Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Rev. No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Clearing Contract No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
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