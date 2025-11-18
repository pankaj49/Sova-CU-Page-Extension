pageextension 50152 "Item ledger Entries Ext" extends "Item Ledger Entries"
{
    layout
    {
        // Add changes to page layout here
        addafter("Assemble to Order")
        {
            field("Production Order No."; Rec."Production Order No.")
            {
                ApplicationArea = all;
            }
            field("Reason Code"; Rec."Reason Code")
            {
                ApplicationArea = all;
            }
            field("Rejection Remark"; Rec."Rejection Remark")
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