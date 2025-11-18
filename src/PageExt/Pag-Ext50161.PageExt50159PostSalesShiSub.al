pageextension 50161 "PageExt_50159_PostSalesShiSub" extends "Posted Sales Shpt. Subform"
{
    layout
    {
        addbefore("Location Code")
        {
            field(UOM; Rec.UOM)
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