table 50001 "Port Details"
{
    //TRI Create New Table by SK..07-11-2023
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Port Name"; Text[50])
        {
            DataClassification = ToBeClassified;

        }


    }



    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
        key(Key2; "Port Name")
        {

        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, "Port Name")
        {

        }
    }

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