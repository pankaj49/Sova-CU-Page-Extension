pageextension 50120 "Release Prod Order Line" extends "Released Prod. Order Lines"
{
    layout
    {
        addafter(Quantity)
        {
            field("SFG No."; Rec."SFG No.")
            {
                ApplicationArea = all;
            }
            field("Quantity Reject"; Rec."Quantity Reject")
            {
                ApplicationArea = all;
            }
            field("Quantity Correct"; Rec."Quantity Correct")
            {
                ApplicationArea = all;
            }
            field("Scrap Quantity"; Rec."Scrap Quantity")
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