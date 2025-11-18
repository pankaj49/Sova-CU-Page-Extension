pageextension 50157 "Posted Recp Lines" extends 528
{
    layout
    {
        addafter("Unit of Measure Code")
        {
            field("Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = all;
            }
        }
    }
}
