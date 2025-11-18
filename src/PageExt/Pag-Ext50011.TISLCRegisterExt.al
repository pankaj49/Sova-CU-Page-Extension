pageextension 50011 "TIS LC Register Ext" extends "TIS LC Register"
{

    layout
    {
        addafter("Document No.")
        {
            field(Charges; Rec.Charges)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(Amount; Rec.Amount)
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