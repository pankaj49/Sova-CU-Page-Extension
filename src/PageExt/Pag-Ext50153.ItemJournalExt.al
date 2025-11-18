pageextension 50153 "ItemJournalExt" extends "Item Journal"
{
    layout
    {
        addafter(Quantity)
        {
            field("Rejection Remark"; Rec."Rejection Remark")
            {
                ApplicationArea = all;
            }
        }
        // Add changes to page layout here
        addafter("Document No.")
        {
            field("Production Order No."; Rec."Production Order No.")
            {
                ApplicationArea = all;
                TableRelation = "Production Order"."No." where(Status = filter('Released'));
            }
        }
    }

    actions
    {
        // Add changes to page actions here
        modify(Post)
        {
            trigger OnBeforeAction()
            var
                location: Record Location;
            begin
                location.get(Rec."Location Code");
                if location."Production Order Mendetory" = true then
                    Rec.TestField("Production Order No.");
            end;
        }
    }

    var
        myInt: Integer;
}