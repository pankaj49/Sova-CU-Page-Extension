page 50006 "Clearing Contract Card"
{
    Caption = 'Clearing Contract Card';
    //TRI Create New Page by RR..28-11-2023
    PageType = ListPlus;
    SourceTable = "Clearing Contract Header";
    UsageCategory = Administration;
    ApplicationArea = all;
    InsertAllowed = true;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = all;
                }
                field("Party Name"; Rec."Party Name")
                {
                    ApplicationArea = all;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = all;
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    ApplicationArea = all;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    ApplicationArea = all;
                }

            }
            part(Control1000000006; "Clearing Contract Subform")
            {
                SubPageLink = "Document NO." = field("No.");
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(TermsCondition)
            {
                ApplicationArea = All;
                Caption = 'Terms & Conditions';
                RunObject = page "Terms & Conditions Clearing";
                RunPageLink = "No." = field("No.");
            }
            group(Print)
            {
                Caption = 'Print';
                Image = Print;
                action("&Print")
                {
                    ApplicationArea = Suite;
                    Caption = '&Print';
                    Ellipsis = true;
                    Image = Print;
                    ToolTip = 'Prepare to print the document. The report request window for the document opens where you can specify what to include on the print-out.';

                    trigger OnAction()
                    var
                        ClearingCH: Record "Clearing Contract Header";
                    begin
                        ClearingCH.Reset();
                        ClearingCH.SetRange("No.", Rec."No.");
                        IF ClearingCH.FindFirst() then begin
                            Report.RunModal(70020, true, false, ClearingCH);
                        end;
                    end;
                }


            }
        }
    }

    var
        myInt: Integer;
}