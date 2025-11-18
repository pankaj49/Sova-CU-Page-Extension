tableextension 50122 "ItemLedgerEntryExt" extends "Item Ledger Entry"
{
    fields
    {
        // Add changes to table fields here
        field(50002; "Production Order No."; Code[20])
        {

        }
        field(50003; "Reason Code"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(80120; "Rejection Remark"; Option)
        {
            Caption = 'Rejection Remark';
            OptionMembers = " ","LAM Rejection","Frame Rework","JB Rework";
        }
        //tri ark 27-05-2024 start ++++
        // field(50004; "Machine Name"; Text[50])
        // {

        // }
        // field(50005; "Life Cycle"; DateFormula)
        // {

        // }
        // field(50006; "Total Installed qty in Machine"; Decimal)
        // {

        // }
        //tri ark 27-05-2024 Endt ----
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