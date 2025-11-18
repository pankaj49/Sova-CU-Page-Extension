page 50004 "Dispatch Details List"
{
    //TRI Create New Page by SK..07-11-2023
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Dispatch Details";
    Caption = 'Dispatch Details List';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(" Sales Order No."; Rec." Sales Order No.")
                {
                    ApplicationArea = all;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = all;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = all;
                }
                field("Item Name"; Rec."Item Name")
                {
                    ApplicationArea = all;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = all;
                }
                field("Variant Name"; Rec."Variant Name")
                {
                    ApplicationArea = all;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = all;
                }
                field("Dispatch Qty."; Rec."Dispatch Qty.")
                {
                    ApplicationArea = all;
                }
                field("Transporter Name"; Rec."Transporter Name")
                {
                    ApplicationArea = all;
                }
                field("Transporter Detail"; Rec."Transporter Detail")
                {
                    ApplicationArea = all;
                }
                field("Transporter Address"; Rec."Transporter Address")
                {
                    ApplicationArea = all;
                }
                field("LR No."; Rec."LR No.")
                {
                    ApplicationArea = all;
                }
                field("LR Type"; Rec."LR Type")
                {
                    ApplicationArea = all;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = all;
                }
                field("Prodution Order"; Rec."Prodution Order")
                {
                    ApplicationArea = all;
                }
                field(Cleaning; Rec.Cleaning)
                {
                    ApplicationArea = all;
                }
                field(Pack; Rec.Pack)
                {
                    ApplicationArea = all;
                }
                field("Stapping A"; Rec."Stapping A")
                {
                    ApplicationArea = all;
                }
                field("Stapping A+"; Rec."Stapping A+")
                {
                    ApplicationArea = all;
                }
                field("Stapping A-"; Rec."Stapping A-")
                {
                    ApplicationArea = all;
                }
                field(Stapping; Rec.Stapping)
                {
                    ApplicationArea = all;
                }
                field("Date of Shipment"; Rec."Date of Shipment")
                {
                    ApplicationArea = all;
                }

                field("Vehicle Type & Quantity"; Rec."Vehicle Type & Quantity")
                {
                    ApplicationArea = all;
                }
                field("Delivery Location"; Rec."Delivery Location")
                {
                    ApplicationArea = all;
                }
                field(Remarks; Rec.Remarks)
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