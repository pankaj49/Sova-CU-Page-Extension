page 50002 "WattPik Master"
{
    Caption = 'WattPik Master';
    //TRI Create New Page by RR..28-11-2023
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "WattPik Master";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Model; Rec.Model)
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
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