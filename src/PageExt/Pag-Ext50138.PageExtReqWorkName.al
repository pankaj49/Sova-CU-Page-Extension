pageextension 50138 PageExtReqWorkName extends "Req. Wksh. Names"
{
    Editable = true;

    layout
    {
        // Add changes to page layout here
        addafter(Description)
        {
            field("No. Series";rec."No. Series")
            {
                ApplicationArea = all;
                Editable = true;
            }
        }
    }
    var myInt: Integer;
}
