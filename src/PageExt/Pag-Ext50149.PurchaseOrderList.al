pageextension 50149 "Purchase Order List" extends "Purchase Order List"
{
    layout
    {
        addafter(Amount)
        {
            field("Requisition No."; Rec."Requisition No.")
            {
                ApplicationArea = all;
            }
            field("Document PO No."; Rec."Document PO No.")
            { ApplicationArea = all; }
        }
    }
    trigger OnAfterGetRecord()
    var
        Forwcl: Record "Forwarder Clearing";
    begin
        Forwcl.Reset();
        Forwcl.SetRange("Forwarder PO No.", rec."No.");
        if Forwcl.FindFirst() then begin
            rec."Document PO No." := Forwcl."Document No.";
            rec.Modify();
        end;
    end;

    var
        myInt: Integer;
}