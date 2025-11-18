pageextension 50151 "UserSetupExt" extends "User Setup"
{
    layout
    {
        // Add changes to page layout here
        addafter("Allow VAT To")
        {
            field("Allow Dispatch Confirmation"; Rec."Allow Dispatch Confirmation")
            {
                ApplicationArea = all;
            }
            field("Sales Order Modify"; Rec."Sales Order Modify")
            {
                ApplicationArea = all;
            }
            field("Production Line change"; Rec."Production Line change")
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