table 50004 "Dispatch Details"
{
    //TRI Create New Table by RR..08-12-2023
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Date; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Prodution Order"; code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(3; Cleaning; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(4; Pack; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Stapping; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
            //TableRelation = "Sales Line"."No." where("Document No." = field(" Sales Order No."));
            trigger OnValidate()
            var
                RecItem: Record "Item";
            begin
                // RecItem.Reset();
                // RecItem.SetRange("No.", Rec."Item No.");
                // if RecItem.FindFirst() then
                //     rec."Item Name" := RecItem.Description;
                // if RecItem.Get("Item No.") then
                //     Rec."Item Name" := RecItem.Description
                // else
                //     Rec."Item Name" := '';
            end;

            trigger OnLookup()
            var
                SL: Record 37;
            begin
                SL.Reset();
                SL.SetRange("Document Type", SL."Document Type"::Order);
                SL.SetRange("Document No.", Rec." Sales Order No.");
                if Page.RunModal(Page::"Sales Lines", SL) = Action::LookupOK then begin
                    Rec."Item No." := SL."No.";
                    Rec."Item Name" := SL.Description;
                    Rec.Validate("Line No.", SL."Line No.");
                end;
            end;
        }
        field(7; "Item Name"; Text[200])
        {
            DataClassification = ToBeClassified;

        }
        field(8; "Variant Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            trigger OnValidate()
            var
                RecVarintCode: Record "Item Variant";
            begin
                RecVarintCode.Reset();
                RecVarintCode.SetRange(RecVarintCode.Code, "Variant Code");
                RecVarintCode.SetRange(RecVarintCode."Item No.", "Item No.");
                // Message('%1=%2', "Variant Code", "Item No.");
                if RecVarintCode.FindFirst() then
                    "Variant Name" := RecVarintCode.Description;
                if "Variant Code" = '' then
                    "Variant Name" := '';
            end;
        }
        field(9; "Variant Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Stapping A"; Integer)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Stapping := "Stapping A" + "Stapping A+" + "Stapping A-";
            end;
        }
        field(11; "Stapping A+"; Integer)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Stapping := "Stapping A" + "Stapping A+" + "Stapping A-";
            end;
        }
        field(12; "Stapping A-"; Integer)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Stapping := "Stapping A" + "Stapping A+" + "Stapping A-";
            end;
        }
        field(13; " Sales Order No."; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            trigger OnValidate()
            var
                SH: Record 36;
            begin

            end;
        }
        field(14; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            TableRelation = "Sales Line"."Line No." where("Document No." = field(" Sales Order No."), "No." = field("Item No."));
            trigger OnValidate()
            var
                Salesline: Record 37;
                sl: Record 36;
            begin
                Salesline.Reset();
                Salesline.SetRange("Document No.", Rec." Sales Order No.");
                Salesline.SetRange("No.", Rec."Item No.");
                Salesline.SetRange("Line No.", Rec."Line No.");
                if Salesline.FindFirst() then begin
                    Rec.Validate(Quantity, Salesline.Quantity);
                end;

            end;
        }
        field(15; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Dispatch Qty."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Transporter Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Transporter Detail"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "LR No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "LR Type"; Enum "GST Vehicle Type")
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
            trigger OnValidate()
            begin

            end;
        }
        field(22; "Transporter Address"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Date of Shipment"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Vehicle Type & Quantity"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Delivery Location"; Text[25])
        {
            DataClassification = ToBeClassified;
        }
        field(26; Remarks; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }



    keys
    {
        key(Key1; "Item No.", "Entry No.")
        {
            Clustered = true;
        }
        // key(Key1; "Entry No.")
        // {
        //     Clustered = true;
        // }
        key(Key2; Date)
        {

        }
        key(Key3; "Prodution Order")
        {

        }
    }

    // fieldgroups
    // {
    //     fieldgroup(DropDown; Code, "Port Name")
    //     {

    //     }
    // }

    var
        myInt: Integer;

    trigger OnInsert()
    var
        DispDetail: Record "Dispatch Details";
    begin
        DispDetail.Reset();
        if DispDetail.FindLast() then
            Rec."Entry No." := DispDetail."Entry No." + 1
        else
            Rec."Entry No." := 1;
    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}