pageextension 50020 "Blanket Purchase Order PExt" extends "Blanket Purchase Order"
{
    layout
    {
        addafter("Order Address Code")
        {
            field("Start Date"; Rec."Start Date")
            {
                ApplicationArea = All;
            }
            field("End Date"; Rec."End Date")
            {
                ApplicationArea = All;
            }
        }
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}