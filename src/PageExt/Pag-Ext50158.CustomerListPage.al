pageextension 50158 "Customer List Page" extends "Customer List"
{
    layout
    {
        addafter("Location Code")
        {
            field("State Code"; Rec."State Code")
            {
                ApplicationArea = All;
            }
        }
    }
}
