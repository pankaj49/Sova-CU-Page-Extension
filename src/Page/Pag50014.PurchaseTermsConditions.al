page 50014 "Purchase Terms & Conditions"
{
    ApplicationArea = All;
    Caption = 'Purchase Terms & Conditions';
    PageType = List;
    SourceTable = "Purchase Terms & Conditions";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                }
                field("Terms & Conditions"; Rec."Terms & Conditions")
                {
                    ToolTip = 'Specifies the value of the Terms & Conditions field.', Comment = '%';
                }
            }
        }
    }
    var
        PurchOrderNo: Code[20];

    procedure GetPONo(PONo: Code[20])
    begin
        PurchOrderNo := PONo;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        TermCondition: Record "Terms & Conditions Purchase";
        POtermsConditions: Record "Purchase Terms & Conditions";
        TC: Record 50012;
        InsertTC: Record 50000;
        LineNo: Integer;
        ITC: Record 50000;
    begin
        if PurchOrderNo <> '' then begin
            CurrPage.SetSelectionFilter(POtermsConditions);
            LineNo := 10000;
            if POtermsConditions.FindSet() then
                repeat
                    InsertTC.Init();
                    if ITC.FindLast() then;
                    InsertTC."Sr No." := ITC."Sr No." + 1;
                    InsertTC."No." := PurchOrderNo;
                    InsertTC."Line No." := LineNo;
                    InsertTC.Code := POtermsConditions.Code;
                    InsertTC."Terms & Condition" := POtermsConditions."Terms & Conditions";
                    InsertTC."Work Date" := Today;
                    InsertTC.Insert();
                    LineNo += 10000;
                until POtermsConditions.Next() = 0;
        end;

    end;
}
