pageextension 50100 "Assembly Order" extends "Assembly Order"
{
    actions
    {
        addafter("&Reserve")
        {
            action("Import Excel")
            {
                ApplicationArea = All;
                Image = ImportExcel;
                Caption = 'Import Data';
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                PromotedOnly = true;
                AccessByPermission = tabledata "Reservation Entry" = RIMD;
                trigger OnAction()
                begin
                    ReadExcelSheet();
                    ImportExcelData();
                    ReservationCreation();
                end;
            }
        }
    }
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
        ReservationEnt: Record "Reservation Entry";
        ReservationEnt1: Record "Reservation Entry";
        serial: Record "Serial Table";
        RowNo: Decimal;
        ColNo: Decimal;
        LineNo: Decimal;
        MaxRowNo: Decimal;
        LastEntryNo: Decimal;
    begin
        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        LineNo := 0;
        ReservationEnt.Reset();
        if ReservationEnt.FindLast() then
            //LineNo := ReservationEnt."Line No.";
        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then begin
            MaxRowNo := TempExcelBuffer."Row No.";
        end;

        for RowNo := 1 to MaxRowNo do begin

            serial.Init();
            Evaluate(serial."Serial No", GetValueAtCell(RowNo, 1));
            if GetValueAtCell(RowNo, 2) <> '' then
                Evaluate(serial."Quantity", GetValueAtCell(RowNo, 2));
            serial.Insert();

        end;
        Message(ExcelImportSucess);
    end;

    procedure GetValueAtCell(RowNo: Decimal; ColNo: Decimal): Text
    begin
        TempExcelBuffer.Reset();
        If TempExcelBuffer.Get(RowNo, ColNo) then
            exit(TempExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;

    procedure ReservationCreation()
    var
        Serial: Record "Serial Table";
        ReservationEnt: Record "Reservation Entry";
        ReservationEnt1: Record "Reservation Entry";
        LastEntryNo: Decimal;
    begin
        Serial.Reset();
        If Serial.FindSet() then
            repeat
                ReservationEnt1.Reset();
                if ReservationEnt1.FindLast() then
                    LastEntryNo := ReservationEnt1."Entry No.";
                ReservationEnt.Init();
                ReservationEnt."Entry No." := LastEntryNo + 1;
                ReservationEnt.VALIDATE(Positive, true);
                ReservationEnt.VALIDATE("Reservation Status", ReservationEnt."Reservation Status"::Surplus);
                ReservationEnt.VALIDATE("Suppressed Action Msg.", FALSE);
                ReservationEnt.VALIDATE("Planning Flexibility", ReservationEnt."Planning Flexibility"::Unlimited);
                ReservationEnt.VALIDATE("Item No.", Rec."Item No.");
                ReservationEnt.Validate("Location Code", Rec."Location Code");
                ReservationEnt."Source ID" := Rec."No.";
                //ReservationEnt."Source Batch Name" := rec."Journal Batch Name";
                ReservationEnt."Source Type" := 900;
                ReservationEnt."Source Subtype" := 1;
                // ReservationEnt."Source Ref. No." := Rec."Line No.";
                ReservationEnt."Variant Code" := Rec."Variant Code";
                ReservationEnt.Validate("Serial No.", Serial."Serial No");
                ReservationEnt.Validate("Quantity (Base)", Serial.Quantity);
                ReservationEnt.Validate("Item Tracking", ReservationEnt."Item Tracking"::"Serial No.");
                ReservationEnt.Insert();
                AssemblyLine.Reset();
                AssemblyLine.SetRange("Document No.", Rec."No.");
                if AssemblyLine.FindFirst() then begin
                    ReservationEnt1.Reset();
                    if ReservationEnt1.FindLast() then
                        LastEntryNo := ReservationEnt1."Entry No.";
                    ReservationEnt.Init();
                    ReservationEnt."Entry No." := LastEntryNo + 1;
                    ReservationEnt.VALIDATE(Positive, false);
                    ReservationEnt.VALIDATE("Reservation Status", ReservationEnt."Reservation Status"::Surplus);
                    ReservationEnt.VALIDATE("Suppressed Action Msg.", FALSE);
                    ReservationEnt.VALIDATE("Planning Flexibility", ReservationEnt."Planning Flexibility"::Unlimited);
                    ReservationEnt.VALIDATE("Item No.", AssemblyLine."No.");
                    ReservationEnt.Validate("Location Code", AssemblyLine."Location Code");
                    ReservationEnt."Source ID" := AssemblyLine."Document No.";
                    //ReservationEnt."Source Batch Name" := rec."Journal Batch Name";
                    ReservationEnt."Source Type" := 901;
                    ReservationEnt."Source Subtype" := 1;
                    ReservationEnt."Source Ref. No." := AssemblyLine."Line No.";
                    ReservationEnt."Variant Code" := AssemblyLine."Variant Code";
                    ReservationEnt.Validate("Serial No.", Serial."Serial No");
                    ReservationEnt.Validate("Quantity (Base)", Serial.Quantity * -1);
                    ReservationEnt.Validate("Item Tracking", ReservationEnt."Item Tracking"::"Serial No.");
                    ReservationEnt.Insert();
                end;
            until Serial.Next() = 0;
        Serial.Reset();
        if Serial.FindSet() then begin
            Serial.DeleteAll();
            //Message('hi');
        end;
    end;

    var
        AssemblyLine: Record "Assembly Line";
        TempExcelBuffer: Record "Excel Buffer" temporary;
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        FileName: Text;
        SheetName: Text;
        ExcelImportSucess: Label 'Excel is successfully imported.';
        NoFileFoundMsg: Label 'No Excel file found!';
}

