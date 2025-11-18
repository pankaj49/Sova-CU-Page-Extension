pageextension 50018 SalesOrderExt extends "Sales Order"
{
    layout
    {
        modify("No.")
        {
            Visible = true;
        }
        // addafter("External Document No.")
        // {
        //     field("Po No."; Rec."Po No.")
        //     {
        //         ApplicationArea = all;
        //     }
        // }
        addafter(Status)
        {
            field("Dispatch Confirmation"; Rec."Dispatch Confirmation")
            {
                ApplicationArea = all;
                trigger OnValidate()
                var
                    UserSetup: Record "User Setup";
                begin
                    UserSetup.get(UserId);
                    if UserSetup."Allow Dispatch Confirmation" = false then
                        Error('You hace not permission');
                end;
            }
        }
        addafter("Location Code")
        {
            field("Bill-to GST Reg. No."; Rec."Bill-to GST Reg. No.")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        //Trident--Raqeeb R <<
        addafter(Release)
        {
            action(TermsCondition)
            {
                ApplicationArea = All;
                Caption = 'Terms & Conditions';
                RunObject = page "Terms & Conditions Sales";
                RunPageLink = "No." = field("No.");
            }
        }
        modify(Post)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
            begin
                Rec.TestField("Dispatch Confirmation");
            end;

            // trigger OnAfterAction()
            // var
            //     myInt: Integer;
            // begin
            //     if Rec."Dispatch Confirmation" = true then begin
            //         rec."Dispatch Confirmation" := false;
            //         rec.Modify();
            //     end;
            // end;
        }
        modify(Reopen)
        {
            trigger OnBeforeAction()
            var
                UserSetup: Record "User Setup";
            begin
                UserSetup.Get(UserId);
                if (UserSetup."Sales Order Modify" = false) then
                    Error('You do not have permission to Reopen');

            end;
        }


    }
    // trigger OnOpenPage()
    // Begin
    //     IF Rec.Status = Rec.Status::"Short Close" then
    //         CurrPage.Editable(false)
    //     else
    //         CurrPage.Editable(true);
    // End;
    // trigger OnAfterGetRecord()
    // var
    //     UserSetup: Record "User Setup";
    // begin
    //     UserSetup.Get(UserId);
    //     if (UserSetup."Sales Order Modify" = false) AND (Rec.Status = Rec.Status::Released) then
    //         Error('You can not modify');


    // end;



    var
        myInt: Integer;
        Dimension: Record "Default Dimension";
}