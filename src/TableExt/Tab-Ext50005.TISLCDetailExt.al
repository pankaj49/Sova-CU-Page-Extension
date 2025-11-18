tableextension 50005 "TIS LC Detail Ext" extends "TIS LC Detail"
{
    fields
    {
        field(50001; "F.D No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "F.D margin"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Actual shipment date"; Date)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                date: Integer;
            begin
                // date := Format("Usance day");
                if "Transaction Type" = "Transaction Type"::Purchase then
                    if "Actual shipment date" <> 0D then
                        "Due/Claim Date" := CalcDate("Usance day", "Actual shipment date");

                // if "Transaction Type" = "Transaction Type"::Purchase then
                //     if "Due/Claim Date" <> 0D then begin
                //         "Expiry Date" := "Due/Claim Date" + 21;
                //     end;
            end;
        }
        // field(50004; "LC due date"; Date)
        // {
        //     DataClassification = ToBeClassified;
        //     trigger OnValidate()
        //     var
        //         Date: DateFormula;
        //         Cust: Record Customer;
        //         PAymentTerm: Record "Payment Terms";
        //     begin
        //         if "Transaction Type" = "Transaction Type"::Sale then begin
        //             Cust.Reset();
        //             Cust.get("Issued To/Received From");
        //             if Cust.FindFirst() then
        //                 PAymentTerm.Reset();
        //             PAymentTerm.SetRange(Code, Cust."Payment Terms Code");
        //             if PAymentTerm.FindFirst() then
        //                 Date := PAymentTerm."Due Date Calculation";
        //             if "Date of Issue" <> 0D then
        //                 "LC due date" := CalcDate(Date, "Date of Issue");
        //         end;
        //     end;
        // }
        field(50005; "Usance day"; DateFormula)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Transaction Type" = "Transaction Type"::Purchase then
                    if "Actual shipment date" <> 0D then
                        "Due/Claim Date" := CalcDate("Usance day", "Actual shipment date");

                if "Transaction Type" = "Transaction Type"::Purchase then
                    if "Due/Claim Date" <> 0D then
                        "Expiry Date" := "Due/Claim Date" + 21;
            end;
        }
        field(50006; "BRO No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "BRO Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Shipment To"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port Details".Code;
            // trigger OnLookup()
            // var
            //     PortDetail: Record "Port Details";
            // begin
            //     PortDetail.Reset();
            //     if Page.RunModal(Page::"Port Details List", PortDetail) = Action::LookupOK then
            //         "Shipment From" := PortDetail."Port Name";
            // end;
        }
        field(50009; "Shipment From"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port Details".Code;
            // trigger OnLookup()
            // var
            //     PortDetail: Record "Port Details";
            // begin
            //     PortDetail.Reset();
            //     if Page.RunModal(Page::"Port Details List", PortDetail) = Action::LookupOK then
            //         "Shipment From" := PortDetail."Port Name";
            // end;
        }
        field(50010; "Country of Origin Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Country/Region".Code;
            trigger OnValidate()
            var
                myInt: Integer;
                countregion: Record "Country/Region";
            begin
                // countregion.Reset();
                // countregion.SetRange(Code, Rec."Country of Origin Code");
                // if countregion.FindFirst() then
                //     Rec."Country of Origin" := countregion.Name;

                if countregion.Get(Rec."Country of Origin Code") then
                    Rec."Country of Origin" := countregion.Name
                else
                    Rec."Country of Origin" := ''

            end;
        }
        field(50011; "Country of Origin"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "F.D Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
        FieldBoolean: Boolean;
}