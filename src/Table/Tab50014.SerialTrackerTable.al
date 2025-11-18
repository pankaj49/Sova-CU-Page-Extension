table 50014 "Serial Tracker Table"
{
    Caption = 'Serial Tracker Table';
    DataClassification = ToBeClassified;


    fields
    {
        // field(1; "Entry No."; Integer)
        // {
        //     Caption = 'Entry No.';
        //     AutoIncrement = true;
        // }
        field(2; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(5; "ILE Item No."; Code[20])
        {
            Caption = 'ILE Item No.';
        }
        field(6; "Not Fount in ILE"; Boolean)
        {
        }
        field(7; "Open Inspection Datasheet"; Boolean)
        {
        }
        field(8; "Posted Inspection Datasheet"; Boolean)
        {
        }
        field(9; "Get Data"; Boolean)
        {
        }
        field(10; "Create Inspection"; Boolean)
        {

        }
    }
    keys
    {
        // key(PK; "Entry No.")
        // {
        //     Clustered = true;
        // }
    }
}
