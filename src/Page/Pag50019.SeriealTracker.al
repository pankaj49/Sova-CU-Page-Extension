page 50019 "Serial Tracker"
{
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Serial Tracker';
    PageType = Worksheet;
    DeleteAllowed = true;
    SourceTable = "Serial Tracker Table";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the value of the Serial No. field.', Comment = '%';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                field("ILE Item No."; Rec."ILE Item No.")
                {
                    ToolTip = 'Specifies the value of the ILE Item No. field.', Comment = '%';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.', Comment = '%';
                }
                field("Not Fount in ILE"; Rec."Not Fount in ILE")
                {
                    ApplicationArea = All;
                }
                field("Open Inspection Datasheet"; Rec."Open Inspection Datasheet")
                {
                    ApplicationArea = All;
                }
                field("Posted Inspection Datasheet"; Rec."Posted Inspection Datasheet")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(navigation)
        {
            group("Process")
            {
                Caption = 'Process';
                Image = Process;
                action("Import Data")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Import Data';
                    Image = Import;
                    trigger OnAction()
                    var
                        SerialTracker: Record "Serial Tracker Table";
                    begin
                        SerialTracker.Reset();
                        SerialTracker.DeleteAll();
                        if Confirm('Do you want to upload data', true) then
                            IntsertData();
                    end;
                }
                action("Get Details")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Get Details';
                    Image = GetEntries;
                    trigger OnAction()
                    begin
                        GetILEData();
                    end;
                }
            }
            group(Inspection)
            {
                action("Create Inspection DataSheet")
                {
                    ApplicationArea = Basic, Suite;
                    Image = Create;
                    trigger OnAction()
                    var
                        SerialTracker: Record "Serial Tracker Table";
                        ItemLedgerEntry: Record "Item Ledger Entry";
                        CreateInspectionData: Codeunit "TIS_Inspection Data Sheets";
                        Created: Boolean;
                    begin
                        IF NOT CONFIRM('Do you want to create Inspection DataSheet', FALSE) THEN
                            EXIT;
                        Created := false;
                        SerialTracker.SecurityFiltering(SerialTracker.SecurityFiltering::Ignored);
                        SerialTracker.Reset();
                        SerialTracker.SetRange("Not Fount in ILE", false);
                        SerialTracker.SetRange("Get Data", true);
                        SerialTracker.SetRange("Create Inspection", false);
                        SerialTracker.SetRange("Open Inspection Datasheet", false);
                        SerialTracker.SetRange("Posted Inspection Datasheet", false);
                        if SerialTracker.FindSet() then
                            repeat
                                // if (SerialTracker."Open Inspection Datasheet" = false) and (SerialTracker."Posted Inspection Datasheet" = false) then begin
                                ItemLedgerEntry.Reset();
                                ItemLedgerEntry.SetRange(Open, true);
                                ItemLedgerEntry.SetRange("Serial No.", SerialTracker."Serial No.");
                                if ItemLedgerEntry.FindFirst() then begin
                                    CreateInspectDataSheet(ItemLedgerEntry, 0, '');
                                    SerialTracker."Create Inspection" := true;
                                    SerialTracker.Modify();
                                    Created := true;
                                end;
                            // end;
                            until SerialTracker.Next() = 0
                        else
                            Error('First Get data.');
                        // if Created = true then
                        //     Message('Inspection Data Sheet No. created successfully');
                    end;
                }
                action("Inspection Data Sheets TRI")
                {
                    Caption = '&Inspection Data Sheets';
                    Image = Insert;
                    ApplicationArea = all;
                    //  RunObject = Page "TIS_Inspection Data Sheet List";
                    // RunPageLink = "Serial No." = field("Serial No.");
                    trigger OnAction()
                    var
                        InsDatasheet_Header: Record "TIS_Ins Datasheet Header";
                        SerialNo: Text;
                        SerialTracker: Record "Serial Tracker Table";
                    Begin
                        CurrPage.SetSelectionFilter(SerialTracker);
                        if SerialTracker.FindFirst() then
                            repeat
                                if SerialNo = '' then
                                    SerialNo := SerialTracker."Serial No."
                                ELSE
                                    SerialNo := SerialNo + '|' + SerialTracker."Serial No.";
                            until SerialTracker.Next() = 0;
                        InsDatasheet_Header.Reset();
                        InsDatasheet_Header.SetFilter("Serial No.", SerialNo);
                        if InsDatasheet_Header.FindSet() then
                            Page.Run(80106, InsDatasheet_Header);
                    End;
                }
            }
        }

    }

    var
        Sales: Page "Sales Orders";
        FileName: Text;
        RowNo: Decimal;
        SheetName: Text;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        NoFileFoundMsg: Label 'No Excel file found!';

    procedure GetILEData()
    var
        ItemLedger: Record "Item Ledger Entry";
        SerialTracker: Record "Serial Tracker Table";
        OpenDatasheetHeader: Record "TIS_Ins Datasheet Header";
        PostedDataSheetHeader: Record "TIS_Posted Ins DatasheetHeader";
    begin
        SerialTracker.Reset();
        SerialTracker.SetFilter("Serial No.", '<>%1', '');
        if SerialTracker.FindSet() then
            repeat
                ItemLedger.Reset();
                ItemLedger.SetRange(Open, true);
                ItemLedger.SetFilter("Remaining Quantity", '<>%1', 0);
                ItemLedger.SetFilter("Item No.", '%1', 'FG*');
                ItemLedger.SetRange("Serial No.", SerialTracker."Serial No.");
                if ItemLedger.FindSet() then
                    repeat
                        if SerialTracker."ILE Item No." = '' then begin
                            SerialTracker."ILE Item No." := ItemLedger."Item No.";
                            SerialTracker."Location Code" := ItemLedger."Location Code";
                        end;
                    until ItemLedger.Next() = 0
                else
                    SerialTracker."Not Fount in ILE" := true;
                OpenDatasheetHeader.Reset();
                OpenDatasheetHeader.SetRange("Serial No.", SerialTracker."Serial No.");
                if OpenDatasheetHeader.FindFirst() then
                    SerialTracker."Open Inspection Datasheet" := true;
                PostedDataSheetHeader.Reset();
                PostedDataSheetHeader.SetRange("Serial No.", SerialTracker."Serial No.");
                if PostedDataSheetHeader.FindFirst() then
                    SerialTracker."Posted Inspection Datasheet" := true;
                SerialTracker."Get Data" := true;
                SerialTracker.Modify(true);
            until SerialTracker.Next() = 0;
    end;


    procedure CreateInspectDataSheet(ItemLedgerEntry: Record "Item Ledger Entry"; SampleQty: Decimal; CheckText: Text[20])
    var
        InspectionType: Option Purchase,"Purchase Lot",Rework,"Production Order","Purchase Before Inspection",Calibration,ReturnOrder,"Return Order Lot","Item Ledger Entry";
        QualityItemLedgerEntry: Record "TIS_Quality Item Ledger Entry";
        QualitySetup: Record "TIS_Quality Control Setup";
        CreateInspectionData: Codeunit "TIS_Inspection Data Sheets";
        VarSampleQty: Decimal;
        ItemLedgerEntryInspect: Record "Item Ledger Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        if SampleQty > 0 then
            VarSampleQty := SampleQty
        else
            VarSampleQty := 0;
        WITH ItemLedgerEntry DO BEGIN
            TESTFIELD(Open, TRUE);
            QualitySetup.Get();
            QualitySetup.TESTFIELD("Inspection Datasheet Nos.");
            ItemLedgerEntryInspect.COPY(ItemLedgerEntry);
            IF (ItemLedgerEntryInspect."Lot No." <> '') OR (ItemLedgerEntryInspect."Serial No." <> '') THEN
                CreateInspectionData.CreateLotTrackInspectDataSheetILE(ItemLedgerEntry)
            ELSE BEGIN
                CreateInspectionData.InitInspectionHeader(InspectionType::"Item Ledger Entry");
                CreateInspectionData.InsertInspectionDataHeader;
                IF ItemLedgEntry.GET("Entry No.") THEN BEGIN
                    QualityItemLedgerEntry.INIT;
                    QualityItemLedgerEntry.TRANSFERFIELDS(ItemLedgEntry);
                    QualityItemLedgerEntry."Posting Date" := TODAY;
                    QualityItemLedgerEntry."Document Date" := TODAY;
                    QualityItemLedgerEntry.INSERT;
                END;
            END;
        END;
    end;


    procedure IntsertData()
    begin
        ReadExcelSheet();
        ImportExcelData();
    end;

    procedure ReadExcelSheet()
    var
        FileMgt: Codeunit "File Management";
        IStream: InStream;
        FromFile: Text[100];
    begin
        UploadIntoStream(UploadExcelMsg, '', '', FromFile, IStream);
        if FromFile <> '' then begin
            FileName := FileMgt.GetFileName(FromFile);
            SheetName := TempExcelBuffer.SelectSheetsNameStream(IStream);
        end else
            Error(NoFileFoundMsg);
        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        TempExcelBuffer.OpenBookStream(IStream, SheetName);
        TempExcelBuffer.ReadSheet();
    end;

    procedure ImportExcelData()
    var
        InsertSerialTracker: Record "Serial Tracker Table";
        MaxRowNo: Decimal;
        ColNo: Decimal;
        LineNo: Decimal;
        SlNo: Code[50];
        ItemNo: Code[20];
    begin
        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        LineNo := 0;
        Clear(SlNo);
        Clear(ItemNo);

        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then
            MaxRowNo := TempExcelBuffer."Row No.";
        for RowNo := 2 to MaxRowNo do begin
            if GetValueAtCell(RowNo, 1) <> '' then
                Evaluate(SlNo, GetValueAtCell(RowNo, 1));
            if GetValueAtCell(RowNo, 2) <> '' then
                Evaluate(ItemNo, GetValueAtCell(RowNo, 2));
            InsertSerialTracker.Init();
            InsertSerialTracker."Serial No." := SlNo;
            InsertSerialTracker."Item No." := ItemNo;
            InsertSerialTracker.Insert(true);
        end;
    end;

    procedure GetValueAtCell(RowNo: Decimal; ColNo: Decimal): Text
    var
        Tm: Codeunit "Temp Blob";
    begin
        TempExcelBuffer.Reset();
        If TempExcelBuffer.Get(RowNo, ColNo) then
            exit(TempExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;
}

