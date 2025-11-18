// pageextension 50001 ItemCardExt extends "Item Card"
// {
//     layout
//     {
// addafter("Print Pack Label")
// {
//     field("QC Enabled TRI"; Rec."QC Enabled TRI")
//     {
//         ApplicationArea = All;
//     }
//     field("Spec ID TRI"; Rec."Spec ID TRI")
//     {
//         ApplicationArea = All;
//     }
// }
// addafter("Purchasing Code")
// {
//     field("Panel Size"; Rec."Panel Size")
//     {
//         ApplicationArea = All;
//     }
//     field(Model; Rec.Model)
//     {
//         ApplicationArea = All;
//     }
// }
//}

//     actions
//     {
//         // Add changes to page actions here
//     }

//     var
//         myInt: Integer;
// }
pageextension 50001 "Item Card Ext New" extends "Item Card"
{
    layout
    {
        modify("Description 2")
        {
            Visible = true;
        }
        addafter(AssemblyBOM)
        {
            field("Item Conversion"; Rec."Item Conversion")
            {
                ApplicationArea = all;
                // trigger OnValidate()
                // var
                //     myInt: Integer;
                // begin
                //     if Rec."Assembly BOM" = false then
                //         Error('First Enable the Assembly BOM');


                // end;
            }
            field("Rolls Parent Item"; Rec."Rolls Parent Item")
            {
                ApplicationArea = all;
            }
        }
        //tri ark 27-05-2024 start ++++
        addafter("Purchasing Code")
        {
            field("Machine Name"; Rec."Machine Name")
            {
                ApplicationArea = All;

            }
            field("Life Cycle"; Rec."Life Cycle")
            {
                ApplicationArea = All;
            }
            field("Total Installed qty in Machine"; Rec."Total Installed qty in Machine")
            {
                ApplicationArea = All;
            }
        }
        modify("Inventory Value Zero")
        {
            Visible = true;
        }
        //tri ark 27-05-2024 Endt ----
        // Add changes to page layout here
        addafter(Description)
        {
            field("Standard Consumptions"; Rec."Standard Consumptions")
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