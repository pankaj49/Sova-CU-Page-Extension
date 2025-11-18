tableextension 50008 "Production Order Ext" extends "Production Order"
{

    fields
    {
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                myInt: Integer;
            begin

            end;

        }

        field(50001; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Customer;

            trigger OnValidate()
            var
                myInt: Integer;
                Cust: Record Customer;
            begin
                Cust.Reset();
                Cust.SetRange("No.", "Customer No.");
                if Cust.FindFirst() then
                    "Customer Name" := Cust.Name;
            end;
        }

        field(50002; "Customer Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Name';
        }
        field(50003; "Sales Order No."; Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order), "Sell-to Customer No." = field("Customer No."), Status = const(Open));
        }
        modify("Source No.")
        {
            trigger OnAfterValidate()
            var
                UserSetup: Record "User Setup";
            begin
                if "Source No." <> '' then begin
                    UserSetup.Get(UserId);
                    if UserSetup."Production Line change" = false then
                        Error('you do not have Permission');
                end;
            end;
        }
        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                UserSetup: Record "User Setup";
            begin
                if Quantity <> 0 then begin
                    UserSetup.Get(UserId);
                    if UserSetup."Production Line change" = false then
                        Error('you do not have Permission');
                end;
            end;
        }
    }
    var
        myInt: Integer;
}