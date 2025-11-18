tableextension 50119 "Prod Order Line" extends "Prod. Order Line"
{
    fields
    {
        field(50001; "SFG No."; Code[20])
        {

            DataClassification = ToBeClassified;
            TableRelation = "Production Order"."No.";
        }
        field(50002; "Quantity Reject"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Production Order No." = field("Prod. Order No."), "Entry Type" = filter('Transfer'), "Item No." = field("Item No."), Quantity = filter(< 0), "Location Code" = field("Location Code"), "Reason Code" = filter(<> '')));
        }
        field(50003; "Quantity Correct"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Production Order No." = field("Prod. Order No."), "Entry Type" = filter('Transfer'), "Item No." = field("Item No."), Quantity = filter(> 0), "Location Code" = field("Location Code")));
        }
        field(50004; "Scrap Quantity"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Production Order No." = field("Prod. Order No."), "Entry Type" = filter('Negative Adjmt.'), "Item No." = field("Item No.")));
        }
        //  modify("Item No.")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         UserSetup: Record "User Setup";
        //     begin
        //         if "Item No." <> '' then begin
        //             if "Line No." = 10000 then begin
        //                 UserSetup.Get(UserId);
        //                 if UserSetup."Production Line change" = false then
        //                     Error('you do not have Permission');
        //             end;
        //         end;
        //     end;
        // }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }
    // trigger OnBeforeRename()
    // var
    //     UserSetup: Record "User Setup";
    // begin
    //     if "Line No." = 10000 then begin
    //         UserSetup.Get(UserId);
    //         if UserSetup."Production Line change" = false then
    //             Error('you do not have Permission');
    //     end;
    // end;

    // trigger OnBeforeModify()
    // var
    //     UserSetup: Record "User Setup";
    // begin
    //     if "Line No." = 10000 then begin
    //         UserSetup.Get(UserId);
    //         if UserSetup."Production Line change" = false then
    //             Error('You do not have Permission');
    //     end;
    // end;

    // trigger OnBeforeDelete()
    // var
    //     UserSetup: Record "User Setup";
    // begin
    //     if "Line No." = 10000 then begin
    //         UserSetup.Get(UserId);
    //         if UserSetup."Production Line change" = false then
    //             Error('You do not have Permission');
    //     end;
    // end;

    // trigger OnAfterRename()
    // var
    //     UserSetup: Record "User Setup";
    // begin
    //     if "Line No." = 10000 then begin
    //         UserSetup.Get(UserId);
    //         if UserSetup."Production Line change" = false then
    //             Error('you do not have Permission');
    //     end;
    // end;

    // trigger OnAfterModify()
    // var
    //     UserSetup: Record "User Setup";
    // begin
    //     if "Line No." = 10000 then begin
    //         UserSetup.Get(UserId);
    //         if UserSetup."Production Line change" = false then
    //             Error('You do not have Permission');
    //     end;
    // end;

    // trigger OnAfterDelete()
    // var
    //     UserSetup: Record "User Setup";
    // begin
    //     if "Line No." = 10000 then begin
    //         UserSetup.Get(UserId);
    //         if UserSetup."Production Line change" = false then
    //             Error('You do not have Permission');
    //     end;
    // end;

    var
        myInt: Integer;
}