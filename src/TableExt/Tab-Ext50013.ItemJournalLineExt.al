tableextension 50013 "Item Journal Line Ext" extends "Item Journal Line"
{
    fields
    {

        field(50001; "Scrap Cell"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Production Order No."; Code[20])
        {

        }
        field(80120; "Rejection Remark"; Option)
        {
            Caption = 'Rejection Remark';
            OptionMembers = " ","LAM Rejection","Frame Rework","JB Rework";
        }

    }
    var
        a: page "Item Tracking Lines";
}