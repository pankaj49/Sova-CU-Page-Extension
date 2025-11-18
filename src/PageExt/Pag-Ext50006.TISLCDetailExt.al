pageextension 50006 "TIS LC Detail Ext" extends "TIS LC Detail"
{
    layout
    {
        modify("LC/BG Value")
        {
            trigger OnBeforeValidate()
            var
                myInt: Integer;
            begin
                Rec."F.D Value" := (Rec."LC Value LCY" * 10) / 100;
            end;
        }
        addafter("Lodgment No.")//"LC/BG Value"
        {
            field("F.D No."; Rec."F.D No.")
            {
                ApplicationArea = all;
                // Editable = FieldBoo;
                Editable = Permission;
            }
            field("F.D margin"; Rec."F.D margin")
            {
                ApplicationArea = all;
                // Editable = FieldBoo;
                Editable = Permission;
            }
            field("F.D Value"; Rec."F.D Value")
            {
                ApplicationArea = all;
                Caption = 'F.D Value(INR)';
                Editable = Permission;
            }
            field("Latest Shipment Date"; Rec."Actual shipment date")
            {
                ApplicationArea = all;
                Caption = 'Latest Shipment Date';
                Editable = FieldBoo;
                trigger OnValidate()
                var
                    myInt: Integer;
                begin
                    Rec."LC due date" := CalcDate(rec."Usance day", rec."Actual shipment date")
                end;
            }
            // field("LC due date"; Rec."LC due date")
            // {
            //     ApplicationArea = all;
            //     Editable = FieldBoo;
            // }
            field("Usance day"; Rec."Usance day")
            {
                ApplicationArea = all;
                Editable = FieldBoo;
                trigger OnValidate()
                var
                    myInt: Integer;
                begin
                    Rec."LC due date" := CalcDate(rec."Usance day", rec."Actual shipment date")
                end;
            }
            field("BRO No."; Rec."BRO No.")
            {
                ApplicationArea = all;
                Editable = FieldBoo;
            }
            field("BRO Date"; Rec."BRO Date")
            {
                ApplicationArea = all;
                Editable = FieldBoo;
            }
            field("Shipment To"; Rec."Shipment To")
            {
                ApplicationArea = all;
                Editable = FieldBoo;
            }
            field("Shipment From"; Rec."Shipment From")
            {
                ApplicationArea = all;
                Editable = FieldBoo;
            }
            field("Country of Origin Code"; Rec."Country of Origin Code")
            {
                ApplicationArea = all;
                Editable = FieldBoo;
            }
            field("Country of Origin"; Rec."Country of Origin")
            {
                ApplicationArea = all;
                Editable = FieldBoo;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
        addafter(Amendments)
        {
            action("LC")
            {
                ApplicationArea = All;
                PromotedCategory = Process;
                Promoted = true;
                RunObject = page "LC List";
                RunPageLink = "LC/BG No." = field("LC/BG No."), "Transaction Type" = field("Transaction Type");

            }
        }
    }
    trigger OnModifyRecord(): Boolean
    begin
        FieldEditable();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        FieldEditable();
    end;

    trigger OnAfterGetRecord()
    begin
        FieldEditable();
    end;

    trigger OnOpenPage()
    begin
        FieldBoo := true;

        if Rec.Type = Rec.Type::BG then
            FieldBoo := false;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        myInt: Integer;
    begin
        Rec."F.D margin" := 10.0;
    end;

    var
        myInt: Integer;
        FieldBoo: Boolean;
        Permission: Boolean;

    local procedure FieldEditable()
    begin
        if Rec."Transaction Type" = Rec."Transaction Type"::Sale then begin
            Permission := false;
        end;
        if Rec."Transaction Type" = Rec."Transaction Type"::Purchase then begin
            Permission := true;
        end;
    end;
}