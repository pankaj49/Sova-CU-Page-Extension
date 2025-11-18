page 50008 "Terms & Conditions Clearing"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Terms & Conditions Clearing";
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
                field("Terms & Condition"; Rec."Terms & Condition")
                {
                    ApplicationArea = All;

                }
                field(Date_1; Date_1)
                {
                    ApplicationArea = All;
                    Caption = 'Work Date';
                    Editable = false;
                }

            }
        }
    }

    /*   actions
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
      } */
    trigger OnNewRecord(BelowxRec: Boolean)
    Begin
        Date_1 := WorkDate();
    End;

    var
        myInt: Integer;
        Date_1: Date;
}