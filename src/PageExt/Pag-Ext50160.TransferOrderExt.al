pageextension 50160 TransferOrderExt extends "Transfer Orders"
{
    layout
    {
        // Add changes to page layout here
        addafter(Status)
        {
            field("Posting Date"; Rec."Posting Date")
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