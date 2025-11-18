pageextension 50010 "Finished Production Order Ext" extends "Finished Production Order"
{

    layout
    {
        addafter("Last Date Modified")
        {
            field("Customer No."; Rec."Customer No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Customer Name"; Rec."Customer Name")
            {
                ApplicationArea = all;
                Editable = false;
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