pageextension 50137 PageExtReqWorksheet extends "Req. Worksheet"
{
    layout
    {
        // Add changes to page layout here
        addbefore(Type)
        {
            field("Requisition No."; Rec."Requisition No.")
            {
                ApplicationArea = all;
            }
        }
    }
}
