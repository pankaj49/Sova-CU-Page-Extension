// page 50016 "Vendor Budget Matrix"
// {
//     PageType = ListPart;
//     ApplicationArea = All;
//     UsageCategory = Administration;
//     SourceTable = Vendor;

//     layout
//     {
//         area(Content)
//         {
//             repeater(control1)
//             {
//                 field("No."; Rec."No.")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(Name; Rec.Name)
//                 { }
//                 field(Balance; Rec.Balance)
//                 { }
//                 field(Field1; MATRIX_CellData[1])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[1];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(1);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(1);
//                     end;
//                 }
//                 field(Field2; MATRIX_CellData[2])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[2];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(2);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(2);
//                     end;
//                 }
//                 field(Field3; MATRIX_CellData[3])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[3];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(3);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(3);
//                     end;
//                 }
//                 field(Field4; MATRIX_CellData[4])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[4];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(4);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(4);
//                     end;
//                 }
//                 field(Field5; MATRIX_CellData[5])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[5];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(5);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(5);
//                     end;
//                 }
//                 field(Field6; MATRIX_CellData[6])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[6];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(6);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(6);
//                     end;
//                 }
//                 field(Field7; MATRIX_CellData[7])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[7];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(7);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(7);
//                     end;
//                 }
//                 field(Field8; MATRIX_CellData[8])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[8];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(8);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(8);
//                     end;
//                 }
//                 field(Field9; MATRIX_CellData[9])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[9];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(9);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(9);
//                     end;
//                 }
//                 field(Field10; MATRIX_CellData[10])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[10];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(10);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(10);
//                     end;
//                 }
//                 field(Field11; MATRIX_CellData[11])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[11];
//                     Style = Strong;
//                     StyleExpr = Emphasize;

//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(11);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(11);
//                     end;
//                 }
//                 field(Field12; MATRIX_CellData[12])
//                 {
//                     ApplicationArea = Suite;
//                     AutoFormatExpression = FormatStr();
//                     AutoFormatType = 11;
//                     BlankZero = true;
//                     CaptionClass = '3,' + MATRIX_CaptionSet[12];
//                     Style = Strong;
//                     StyleExpr = Emphasize;
//                     trigger OnDrillDown()
//                     begin
//                         MATRIX_OnDrillDown(12);
//                     end;

//                     trigger OnValidate()
//                     begin
//                         UpdateAmount(12);
//                     end;
//                 }
//             }
//         }
//     }

//     actions
//     {
//         area(Processing)
//         {
//             action(ActionName)
//             {
//                 ApplicationArea = All;
//                 trigger OnAction()
//                 begin

//                 end;
//             }
//         }
//     }

//     var
//         PurHeade: Record "Purchase Header";

//         myInt: Integer;
//         MATRIX_CellData: array[12] of Decimal;
//         MATRIX_CaptionSet: array[12] of Text[80];
//         RoundingFactorFormatString: Text;
//         MATRIX_MatrixRecord: Record Vendor;
//         MatrixRecords: array[12] of Record Vendor;
//         MATRIX_CurrentNoOfMatrixColumn: Integer;
//         LineDimType: Enum "G/L Budget Matrix Dimensions";
//         ColumnDimType: Enum "G/L Budget Matrix Dimensions";
//         LineDimCode: Text[30];
//         GlobalDim1Filter: Code[250];
//         GlobalDim2Filter: Code[250];
//         BudgetDim1Filter: Code[250];
//         BudgetDim2Filter: Code[250];
//         BudgetDim3Filter: Code[250];
//         BudgetDim4Filter: Code[250];
//         GLBudgetName: Record "G/L Budget Name";
//         DateFilter: Text[30];
//         GLAccFilter: Code[250];
//         IncomeBalanceGLAccFilter: Enum "G/L Account Income/Balance";
//         GLAccCategoryFilter: Enum "G/L Account Category";
//         PeriodType: Enum "Analysis Period Type";
//         RoundingFactor: Enum "Analysis Rounding Factor";
//         MatrixMgt: Codeunit "Matrix Management";
//         InternalDateFilter: Text[30];
//         Emphasize: Boolean;
//         Text002: Label 'You may only edit column 1 to %1.';
//         GLAccBudgetBuf: Record "G/L Acc. Budget Buffer";
//         BusUnitFilter: Code[250];

//     local procedure FormatStr(): Text
//     begin
//         exit(RoundingFactorFormatString);
//     end;

//     local procedure MATRIX_OnDrillDown(MATRIX_ColumnOrdinal: Integer)
//     begin
//         MATRIX_MatrixRecord := MatrixRecords[MATRIX_ColumnOrdinal];
//         SetCommonFilters(GLAccBudgetBuf);
//         SetDimFilters(GLAccBudgetBuf, 0);
//         SetDimFilters(GLAccBudgetBuf, 1);
//         //BudgetDrillDown();
//     end;

//     local procedure BudgetDrillDown()
//     var
//         GLBudgetEntry: Record "G/L Budget Entry";
//     begin
//         GLBudgetEntry.SetRange("Budget Name", GLBudgetName.Name);
//         if GLAccBudgetBuf.GetFilter("G/L Account Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("G/L Account Filter", GLBudgetEntry."G/L Account No.");
//         if GLAccBudgetBuf.GetFilter("Business Unit Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("Business Unit Filter", GLBudgetEntry."Business Unit Code");
//         if GLAccBudgetBuf.GetFilter("Global Dimension 1 Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("Global Dimension 1 Filter", GLBudgetEntry."Global Dimension 1 Code");
//         if GLAccBudgetBuf.GetFilter("Global Dimension 2 Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("Global Dimension 2 Filter", GLBudgetEntry."Global Dimension 2 Code");
//         if GLAccBudgetBuf.GetFilter("Budget Dimension 1 Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("Budget Dimension 1 Filter", GLBudgetEntry."Budget Dimension 1 Code");
//         if GLAccBudgetBuf.GetFilter("Budget Dimension 2 Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("Budget Dimension 2 Filter", GLBudgetEntry."Budget Dimension 2 Code");
//         if GLAccBudgetBuf.GetFilter("Budget Dimension 3 Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("Budget Dimension 3 Filter", GLBudgetEntry."Budget Dimension 3 Code");
//         if GLAccBudgetBuf.GetFilter("Budget Dimension 4 Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("Budget Dimension 4 Filter", GLBudgetEntry."Budget Dimension 4 Code");
//         if GLAccBudgetBuf.GetFilter("Date Filter") <> '' then
//             GLAccBudgetBuf.CopyFilter("Date Filter", GLBudgetEntry.Date)
//         else
//             GLBudgetEntry.SetRange(Date, 0D, DMY2Date(31, 12, 9999));
//         if (GLBudgetEntry.GetFilter("Global Dimension 1 Code") <> '') or (GLBudgetEntry.GetFilter("Global Dimension 2 Code") <> '') or
//                (GLBudgetEntry.GetFilter("Business Unit Code") <> '')
//             then
//             GLBudgetEntry.SetCurrentKey("Budget Name", "G/L Account No.", "Business Unit Code", "Global Dimension 1 Code")
//         else
//             GLBudgetEntry.SetCurrentKey("Budget Name", "G/L Account No.", Date);
//         OnBudgetDrillDownOnBeforePageRun(GLAccBudgetBuf, GLBudgetEntry);
//         PAGE.Run(0, GLBudgetEntry);
//     end;

//     procedure LoadMatrix(NewMatrixColumns: array[32] of Text[80]; var NewMatrixRecords: array[12] of Record Vendor; CurrentNoOfMatrixColumns: Integer; NewLineDimCode: Text[30]; NewLineDimType: Enum "G/L Budget Matrix Dimensions"; NewColumnDimType: Enum "G/L Budget Matrix Dimensions"; NewGlobalDim1Filter: Code[250]; NewGlobalDim2Filter: Code[250]; NewBudgetDim1Filter: Code[250]; NewBudgetDim2Filter: Code[250]; NewBudgetDim3Filter: Code[250]; NewBudgetDim4Filter: Code[250]; var NewGLBudgetName: Record "G/L Budget Name"; NewDateFilter: Text[30]; NewGLAccFilter: Code[250]; NewIncomeBalanceGLAccFilter: Enum "G/L Account Income/Balance"; NewGLAccCategoryFilter: Enum "G/L Account Category"; NewRoundingFactor: Enum "Analysis Rounding Factor"; NewPeriodType: Enum "Analysis Period Type")
//     var
//         i: Integer;
//     begin
//         for i := 1 to 12 do
//             MATRIX_CellData[i] := 0;

//         for i := 1 to 12 do begin
//             if NewMatrixColumns[i] = '' then
//                 MATRIX_CaptionSet[i] := ' '
//             else
//                 MATRIX_CaptionSet[i] := NewMatrixColumns[i];
//             MatrixRecords[i] := NewMatrixRecords[i];
//         end;
//         if CurrentNoOfMatrixColumns > ArrayLen(MATRIX_CellData) then
//             MATRIX_CurrentNoOfMatrixColumn := ArrayLen(MATRIX_CellData)
//         else
//             MATRIX_CurrentNoOfMatrixColumn := CurrentNoOfMatrixColumns;
//         LineDimCode := NewLineDimCode;
//         LineDimType := NewLineDimType;
//         ColumnDimType := NewColumnDimType;
//         GlobalDim1Filter := NewGlobalDim1Filter;
//         GlobalDim2Filter := NewGlobalDim2Filter;
//         BudgetDim1Filter := NewBudgetDim1Filter;
//         BudgetDim2Filter := NewBudgetDim2Filter;
//         BudgetDim3Filter := NewBudgetDim3Filter;
//         BudgetDim4Filter := NewBudgetDim4Filter;
//         GLBudgetName := NewGLBudgetName;
//         DateFilter := NewDateFilter;
//         GLAccFilter := NewGLAccFilter;
//         IncomeBalanceGLAccFilter := NewIncomeBalanceGLAccFilter;
//         GLAccCategoryFilter := NewGLAccCategoryFilter;
//         RoundingFactor := NewRoundingFactor;
//         PeriodType := NewPeriodType;
//         RoundingFactorFormatString := MatrixMgt.FormatRoundingFactor(RoundingFactor, false);
//         InternalDateFilter := '';
//     end;

//     local procedure UpdateAmount(MATRIX_ColumnOrdinal: Integer)
//     var
//         NewAmount: Decimal;
//     begin
//         OnBeforeUpdateAmount(MATRIX_ColumnOrdinal);
//         if MATRIX_ColumnOrdinal > MATRIX_CurrentNoOfMatrixColumn then
//             Error(Text002, MATRIX_CurrentNoOfMatrixColumn);
//         MATRIX_MatrixRecord := MatrixRecords[MATRIX_ColumnOrdinal];
//         NewAmount := FromRoundedValue(MATRIX_CellData[MATRIX_ColumnOrdinal]);
//         if CalcAmount(true) = 0 then; // To set filters correctly
//         CalcFieldsAndSetNewBudgetedAmount(GLAccBudgetBuf, NewAmount);
//         Rec.Balance := MatrixMgt.RoundAmount(CalcAmount(false), RoundingFactor);
//         CurrPage.Update();
//         OnAfterUpdateAmount();
//     end;

//     local procedure CalcFieldsAndSetNewBudgetedAmount(var GLAccBudgetBuf: Record "G/L Acc. Budget Buffer"; NewAmount: Decimal)
//     var
//         IsHandled: Boolean;
//     begin
//         IsHandled := false;
//         OnBeforeCalcFieldsAndSetNewBudgetedAmount(GLAccBudgetBuf, NewAmount, IsHandled);
//         if IsHandled then
//             exit;

//         GLAccBudgetBuf.CalcFields("Budgeted Amount");
//         GLAccBudgetBuf.Validate("Budgeted Amount", NewAmount);
//     end;

//     local procedure FromRoundedValue(OrgAmount: Decimal): Decimal
//     var
//         NewAmount: Decimal;
//     begin
//         NewAmount := OrgAmount;
//         case RoundingFactor of
//             RoundingFactor::"1000":
//                 NewAmount := OrgAmount * 1000;
//             RoundingFactor::"1000000":
//                 NewAmount := OrgAmount * 1000000;
//         end;
//         exit(NewAmount);
//     end;

//     local procedure CalcAmount(SetColumnFilter: Boolean): Decimal
//     begin
//         SetCommonFilters(GLAccBudgetBuf);
//         SetDimFilters(GLAccBudgetBuf, 0);
//         if SetColumnFilter then
//             SetDimFilters(GLAccBudgetBuf, 1);
//         exit(CalcFieldsAndGetBudgetedAmount(GLAccBudgetBuf));
//     end;

//     local procedure SetCommonFilters(var TheGLAccBudgetBuf: Record "G/L Acc. Budget Buffer")
//     begin
//         TheGLAccBudgetBuf.Reset();
//         TheGLAccBudgetBuf.SetRange("Budget Filter", GLBudgetName.Name);
//         if BusUnitFilter <> '' then
//             TheGLAccBudgetBuf.SetFilter("Business Unit Filter", BusUnitFilter);
//         if GLAccFilter <> '' then
//             TheGLAccBudgetBuf.SetFilter("G/L Account Filter", GLAccFilter);
//         if IncomeBalanceGLAccFilter <> IncomeBalanceGLAccFilter::" " then
//             TheGLAccBudgetBuf.SetRange("Income/Balance", IncomeBalanceGLAccFilter);
//         if DateFilter <> '' then
//             TheGLAccBudgetBuf.SetFilter("Date Filter", DateFilter);
//         if GlobalDim1Filter <> '' then
//             TheGLAccBudgetBuf.SetFilter("Global Dimension 1 Filter", GlobalDim1Filter);
//         if GlobalDim2Filter <> '' then
//             TheGLAccBudgetBuf.SetFilter("Global Dimension 2 Filter", GlobalDim2Filter);
//         if BudgetDim1Filter <> '' then
//             TheGLAccBudgetBuf.SetFilter("Budget Dimension 1 Filter", BudgetDim1Filter);
//         if BudgetDim2Filter <> '' then
//             TheGLAccBudgetBuf.SetFilter("Budget Dimension 2 Filter", BudgetDim2Filter);
//         if BudgetDim3Filter <> '' then
//             TheGLAccBudgetBuf.SetFilter("Budget Dimension 3 Filter", BudgetDim3Filter);
//         if BudgetDim4Filter <> '' then
//             TheGLAccBudgetBuf.SetFilter("Budget Dimension 4 Filter", BudgetDim4Filter);
//         OnAfterSetCommonFilters(GLAccBudgetBuf);
//     end;

//     local procedure SetDimFilters(var TheGLAccBudgetBuf: Record "G/L Acc. Budget Buffer"; LineOrColumn: Option Line,Column)
//     var
//         DimCodeBuf: Record Vendor;
//         DimType: Enum "G/L Budget Matrix Dimensions";
//     begin
//         if LineOrColumn = LineOrColumn::Line then begin
//             DimCodeBuf := Rec;
//             DimType := LineDimType;
//         end else begin
//             DimCodeBuf := MATRIX_MatrixRecord;
//             DimType := ColumnDimType;
//         end;

//         // case DimType of
//         //     DimType::"G/L Account":
//         //         if DimCodeBuf.Totaling <> '' then
//         //             GLAccBudgetBuf.SetFilter("G/L Account Filter", DimCodeBuf.Totaling)
//         //         else
//         //             GLAccBudgetBuf.SetRange("G/L Account Filter", DimCodeBuf.Code);
//         //     DimType::Period:
//         //         TheGLAccBudgetBuf.SetRange("Date Filter", DimCodeBuf."Period Start", DimCodeBuf."Period End");
//         //     DimType::"Business Unit":
//         //         TheGLAccBudgetBuf.SetRange("Business Unit Filter", DimCodeBuf.Code);
//         //     DimType::"Global Dimension 1":
//         //         if DimCodeBuf.Totaling <> '' then
//         //             TheGLAccBudgetBuf.SetFilter("Global Dimension 1 Filter", DimCodeBuf.Totaling)
//         //         else
//         //             TheGLAccBudgetBuf.SetRange("Global Dimension 1 Filter", DimCodeBuf.Code);
//         //     DimType::"Global Dimension 2":
//         //         if DimCodeBuf.Totaling <> '' then
//         //             TheGLAccBudgetBuf.SetFilter("Global Dimension 2 Filter", DimCodeBuf.Totaling)
//         //         else
//         //             TheGLAccBudgetBuf.SetRange("Global Dimension 2 Filter", DimCodeBuf.Code);
//         //     DimType::"Budget Dimension 1":
//         //         if DimCodeBuf.Totaling <> '' then
//         //             TheGLAccBudgetBuf.SetFilter("Budget Dimension 1 Filter", DimCodeBuf.Totaling)
//         //         else
//         //             TheGLAccBudgetBuf.SetRange("Budget Dimension 1 Filter", DimCodeBuf.Code);
//         //     DimType::"Budget Dimension 2":
//         //         if DimCodeBuf.Totaling <> '' then
//         //             TheGLAccBudgetBuf.SetFilter("Budget Dimension 2 Filter", DimCodeBuf.Totaling)
//         //         else
//         //             TheGLAccBudgetBuf.SetRange("Budget Dimension 2 Filter", DimCodeBuf.Code);
//         //     DimType::"Budget Dimension 3":
//         //         if DimCodeBuf.Totaling <> '' then
//         //             TheGLAccBudgetBuf.SetFilter("Budget Dimension 3 Filter", DimCodeBuf.Totaling)
//         //         else
//         //             TheGLAccBudgetBuf.SetRange("Budget Dimension 3 Filter", DimCodeBuf.Code);
//         //     DimType::"Budget Dimension 4":
//         //         if DimCodeBuf.Totaling <> '' then
//         //             TheGLAccBudgetBuf.SetFilter("Budget Dimension 4 Filter", DimCodeBuf.Totaling)
//         //         else
//         //             TheGLAccBudgetBuf.SetRange("Budget Dimension 4 Filter", DimCodeBuf.Code);
//         //end;
//         OnAfterSetDimFilters(TheGLAccBudgetBuf, DimType, DimCodeBuf);
//     end;

//     local procedure CalcFieldsAndGetBudgetedAmount(var GLAccBudgetBuf: Record "G/L Acc. Budget Buffer") Result: Decimal
//     var
//         IsHandled: Boolean;
//     begin
//         IsHandled := false;
//         OnBeforeCalcFieldsAndGetBudgetedAmount(GLAccBudgetBuf, Result, IsHandled);
//         if IsHandled then
//             exit(Result);

//         GLAccBudgetBuf.CalcFields("Budgeted Amount");
//         exit(GLAccBudgetBuf."Budgeted Amount");
//     end;


//     [IntegrationEvent(true, false)]
//     local procedure OnBeforeUpdateAmount(MATRIX_ColumnOrdinal: Integer)
//     begin
//     end;

//     [IntegrationEvent(true, false)]
//     local procedure OnAfterUpdateAmount()
//     begin
//     end;

//     [IntegrationEvent(false, false)]
//     local procedure OnBeforeCalcFieldsAndSetNewBudgetedAmount(var GLAccBudgetBuf: Record "G/L Acc. Budget Buffer"; NewAmount: Decimal; var IsHandled: Boolean)
//     begin
//     end;

//     [IntegrationEvent(false, false)]
//     local procedure OnAfterSetCommonFilters(var TheGLAccBudgetBuffer: Record "G/L Acc. Budget Buffer")
//     begin
//     end;

//     [IntegrationEvent(false, false)]
//     local procedure OnAfterSetDimFilters(var TheGLAccBudgetBuffer: Record "G/L Acc. Budget Buffer"; DimType: Enum "G/L Budget Matrix Dimensions"; DimCodeBuf: Record Vendor)
//     begin
//     end;

//     [IntegrationEvent(false, false)]
//     local procedure OnBudgetDrillDownOnBeforePageRun(var GLAccBudgetBuffer: Record "G/L Acc. Budget Buffer"; var GLBudgetEntry: Record "G/L Budget Entry")
//     begin
//     end;

//     [IntegrationEvent(false, false)]
//     local procedure OnBeforeCalcFieldsAndGetBudgetedAmount(var GLAccBudgetBuffer: Record "G/L Acc. Budget Buffer"; var Result: Decimal; var IsHandled: Boolean)
//     begin
//     end;

// }
