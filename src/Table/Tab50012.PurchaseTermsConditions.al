table 50012 "Purchase Terms & Conditions"
{
    Caption = 'Purchase Terms & Conditions';
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Terms & Conditions"; Text[2048])
        {
            Caption = 'Terms & Conditions';
            DataClassification = ToBeClassified;
        }
        field(3; "Sl No."; Integer)
        {
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
