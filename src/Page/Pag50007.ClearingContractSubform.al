page 50007 "Clearing Contract Subform"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Clearing Contract line";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                }
                field(Cargo; Rec.Cargo)
                {
                    ApplicationArea = all;
                }
                field("Wieght Slab"; Rec."Wieght Slab")
                {
                    ApplicationArea = all;
                }
                field("Service Charges"; Rec."Service Charges")
                {
                    ApplicationArea = all;
                }
                field(Documentation; Rec.Documentation)
                {
                    ApplicationArea = all;
                }
                field(Transportation; Rec.Transportation)
                {
                    ApplicationArea = all;
                }
                field("FCL Shipment"; Rec."FCL Shipment")
                {
                    ApplicationArea = all;
                }
                // field("Document NO."; Rec."Document NO.")
                // {
                //     ApplicationArea = all;
                // }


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