table 50006 "Clearing Contract line"
{
    //TRI Create New Table by RR..12-12-2023
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Sea,Air;
            OptionCaption = 'Sea, Air';
        }
        field(2; "Document NO."; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(3; "FCL Shipment"; Text[100])
        {
            DataClassification = ToBeClassified;

        }
        field(4; "Cargo"; text[300])
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Wieght Slab"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Service Charges"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Documentation"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Transportation"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
    }



    keys
    {
        key(PK; "Document NO.", "Line No.")
        {
            Clustered = true;
        }


    }

    // fieldgroups
    // {
    //     fieldgroup(DropDown; Code, "Port Name")
    //     {

    //     }
    // }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}