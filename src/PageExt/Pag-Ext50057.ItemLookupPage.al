pageextension 50057 "Item Lookup Page" extends "Item Lookup"
{
    layout
    {
        addafter(Description)
        {
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }
}
