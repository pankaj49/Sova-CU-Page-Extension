tableextension 50001 ItemsExt extends Item
{
    fields
    {
        field(50000; "Panel Size"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        // field(50001; "Model No."; Option)
        // {
        //     DataClassification = ToBeClassified;
        //     OptionMembers = " ","520WP","525WP","530WP","535WP","540WP","545WP","550WP","555WP";
        //     OptionCaption = ' ,520WP,525WP,530WP,535WP,540WP,545WP,550WP,555WP';
        // }
        field(50001; "Model"; Decimal)
        {
            DataClassification = ToBeClassified;
            TableRelation = "WattPik Master";
        }
        field(50002; "Item Conversion"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Rolls Parent Item"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //tri ark 27-05-2024 start ++++
        field(50004; "Machine Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Machine Center".Name;
            // ValidateTableRelation = false;
            // trigger OnLookup()
            // var
            //     MachineCentr: Record "Machine Center";
            // begin
            //     MachineCentr.Reset();
            //     if Page.RunModal(Page::"Machine Center List", MachineCentr) = Action::LookupOK then
            //         Rec."Machine Name" := MachineCentr.Name
            //     else
            //         Rec."Machine Name" := '';
            // end;
        }
        field(50005; "Life Cycle"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Total Installed qty in Machine"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        //tri ark 27-05-2024 Endt ----
        field(50100; "Standard Consumptions"; Decimal)
        {
            Caption = 'Standard Consumptions';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}