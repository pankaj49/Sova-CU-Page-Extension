pageextension 50003 "Purchase & Payables Setup Ext" extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Disable Search by Name")
        {
            field("Doc. No."; Rec."Doc. No.")
            {
                ApplicationArea = all;
            }
            field("Rev. Date"; Rec."Rev. Date")
            {
                ApplicationArea = all;
            }
            field("Rev. No."; Rec."Rev. No.")
            {
                ApplicationArea = all;
            }
            field("Clearing Contract No."; Rec."Clearing Contract No.")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}