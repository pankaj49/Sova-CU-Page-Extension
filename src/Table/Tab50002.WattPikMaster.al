table 50002 "WattPik Master"
{
    DataClassification = ToBeClassified;
    //TRI Create New Page by RR..28-11-2023
    fields
    {
        field(50000; Model; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; Model)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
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