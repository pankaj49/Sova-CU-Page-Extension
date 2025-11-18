pageextension 50116 "Output Journal Ext" extends "Output Journal"
{
    layout
    {
        addafter("Output Quantity")
        {
            field("Scrap Cell"; Rec."Scrap Cell")
            {
                ApplicationArea = all;
            }
        }
    }
}
