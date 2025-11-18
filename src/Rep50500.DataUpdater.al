report 50500 "Data Updater"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Data Updater';
    ProcessingOnly = true;
    Permissions = TableData "Purch. Rcpt. Line" = IMD, TableData "G/L Entry" = IMD, TableData "Item Ledger Entry" = IMD, TableData "Value Entry" = IMD;
    dataset
    {

    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(OldDocNo; OldDocNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Document No.';

                    }
                    field(NewDocDate; NewDocDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Posting Date';

                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }
    trigger OnPreReport()
    var
        ILE: Record 32;
        PurchRcLine: Record 121;
        GLE: Record 17;
        ValueEntry: Record 5802;
    begin
        ILE.Reset();
        ILE.SetRange("Document No.", OldDocNo);
        if ILE.FindSet() then
            repeat
                ILE."Posting Date" := NewDocDate;
                ILE.Modify();
            until ILE.Next() = 0;
        GLE.Reset();
        GLE.SetRange("Document No.", OldDocNo);
        if GLE.FindSet() then
            repeat
                GLE."Posting Date" := NewDocDate;
                GLE.Modify();
            until GLE.Next() = 0;
        ValueEntry.Reset();
        ValueEntry.SetRange("Document No.", OldDocNo);
        if ValueEntry.FindSet() then
            repeat
                ValueEntry."Posting Date" := NewDocDate;
                ValueEntry.Modify();
            until ValueEntry.Next() = 0;
        PurchRcLine.Reset();
        PurchRcLine.SetRange("Document No.", OldDocNo);
        if PurchRcLine.FindSet() then
            repeat
                PurchRcLine."Posting Date" := NewDocDate;
                PurchRcLine.Modify();
            until PurchRcLine.Next() = 0;
        Message('Data Modified');
    end;


    var
        myInt: Integer;
        OldDocNo: Code[20];
        NewDocNo: Code[20];
        NewDocDate: Date;
}