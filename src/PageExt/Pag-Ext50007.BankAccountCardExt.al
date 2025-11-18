pageextension 50007 "Bank Account Card Ext" extends "Bank Account Card"
{
    layout
    {
        addafter("Match Tolerance Value")
        {
            field("LC details"; Rec."LC details")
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