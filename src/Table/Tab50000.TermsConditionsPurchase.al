table 50000 "Terms & Conditions Purchase"
{
    DataClassification = ToBeClassified;
    DrillDownPageId = "Terms & Conditions Purchase";
    LookupPageId = "Terms & Conditions Purchase";

    fields
    {
        field(1; "Sr No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Terms & Condition"; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Code; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
            // TableRelation = "Standard Text";

            // trigger OnValidate()
            // var
            //     StandardText: Record "Standard Text";
            // begin
            //     if StandardText.Get("Standard Text Code") then
            //         Rec."Terms & Condition" := StandardText.Description
            //     else
            //         Rec."Terms & Condition" := '';
            // end;
        }
        field(6; "Work Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Sr No.", "No.", "Line No.")
        {
            Clustered = true;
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