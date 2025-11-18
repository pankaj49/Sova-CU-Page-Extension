page 50000 "Terms & Conditions Purchase"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Terms & Conditions Purchase";
    DataCaptionFields = "No.";
    DelayedInsert = true;
    MultipleNewLines = true;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Terms & Condition"; Rec."Terms & Condition")
                {
                    ApplicationArea = All;

                }
                field("Work Date"; Rec."Work Date")
                {
                    ApplicationArea = All;
                }
                // field(Date_1; Date_1)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Work Date';
                //     Editable = false;
                // }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("InsertT&C")
            {
                ApplicationArea = All;
                Caption = 'Insert Terms & Conditions';
                //RunObject = page "Purchase Terms & Conditions";
                trigger OnAction()
                var
                    TermCondition: Record "Terms & Conditions Purchase";
                    TC: Record 50012;
                    InsertTC: Record 50000;
                    LineNo: Integer;
                    Page50014: page 50014;
                begin
                    Page50014.GetPONo(Rec."No.");
                    Page50014.Runmodal;
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    Begin
        Rec."Work Date" := WorkDate();
    End;

    var
        myInt: Integer;
        Date_1: Date;
}