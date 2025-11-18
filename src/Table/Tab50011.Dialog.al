table 50011 Dialog
{
    DataClassification = ToBeClassified;

    fields
    {
        field(50000; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(50001; "Production No."; Code[20])
        {

        }
    }

    keys
    {
        key(Key1; Quantity)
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