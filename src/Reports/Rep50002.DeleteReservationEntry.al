report 50002 "Delete Reservation Entry"
{
    ApplicationArea = All;
    Caption = 'Delete Reservation Entry';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    Permissions = tabledata "Reversal Entry" = RIMD;
    dataset
    {
        dataitem("Reservation Entry"; "Reservation Entry")
        {
            DataItemTableView = where("Source Type" = filter(83), "Source Ref. No." = filter(10000), "Source ID" = filter('ITEM'), "Item No." = filter('SFG018'));
            trigger OnAfterGetRecord()
            begin
                "Reservation Entry".DeleteAll();
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        ResverEntry: Record "Reservation Entry";
}
