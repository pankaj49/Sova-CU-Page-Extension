page 50001 "Port Details List"
{
    //TRI Create New Page by SK..07-11-2023
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Port Details";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;

                }
                field("Port Name"; Rec."Port Name")
                {
                    ApplicationArea = All;

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}