tableextension 50120 "Purchase Invoice HeaderExt" extends "Purch. Inv. Header"
{
    fields
    {
        // Add changes to table fields here
        field(50104; "E-Way Bill Nos"; Text[250])
        {
            Caption = 'E-Way Bill Nos';
            DataClassification = CustomerContent;
        }
        field(50119; "Remarks"; Text[400])
        {
            DataClassification = ToBeClassified;
        }
         field(50123; "Old Po No."; Code[20])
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