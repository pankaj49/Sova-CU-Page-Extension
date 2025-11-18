tableextension 50000 PurchHdrExt extends "Purchase Header"
{
    fields
    {
        field(50000; "PO Type"; Option)
        {
            OptionMembers = " ",Forwarding,Clearing,Transporter,Service,AMC,Domestic,Import,Capital,NonInventory,Sample;
            OptionCaption = ' ,Forwarding,Clearing,Transporter,Service,AMC,Domestic,Import,Capital,Non-Inventory,Sample';
        }
        field(50001; "Forwarding PO No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Purchase Header"."No." where("PO Type" = const(Forwarding));
        }
        field(50002; "Clearing PO No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Purchase Header"."No." where("PO Type" = const(Clearing));
        }
        field(50004; "Bill of Lading Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "POL"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port Details";
        }
        field(50006; "POD"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port Details";
        }

        field(50007; "Air Freight"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Fuel Surcharge"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Leg Security Filling"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "CC feess"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50011; "Air Line DO"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "NOC Charges"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "Sea Freight"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Origin Country"; code[10])
        {
            TableRelation = "Country/Region";
        }
        field(50015; "Delivery Term"; text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "LR/RR No."; Code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "LR/RR Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50018; Quantity; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50019; Commodity; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50020; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "Transporter Name"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "Bill of Lading"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Vehicle Nos."; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Gate Entry No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "Terms Conditions"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(50103; "Requisition No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50104; "E-Way Bill Nos"; Text[500])
        {
            Caption = 'E-Way Bill Nos';
            DataClassification = CustomerContent;
        }
        field(50105; "Document PO No."; Code[20])
        {
            //DataClassification = CustomerContent;
            // FieldClass = FlowField;
            // CalcFormula = lookup("Forwarder Clearing"."Document No." where("Forwarder PO No." = field("No.")));
        }
        field(50106; "Supplier Name"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(50107; "Incoterms"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50108; "Ex-work Charge"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50109; "Others"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50110; "LC Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50111; "Customs Clearance Charge"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(50112; "Transporttation Charge"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(50113; "Documentation Charge"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(50114; "Airport Rent"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50115; "Loading Unloading Chage"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(50116; "Invoice Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50117; "Inv No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50118; "Cargo Details"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(50119; "Remarks"; Text[400])
        {
            DataClassification = ToBeClassified;
        }
        field(50120; "Other Charges"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50121; "Legacy Purchase Order No."; Code[35])
        {
            DataClassification = ToBeClassified;
        }
        field(50122; "Tracking Number"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50123; "Old Po No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    var
        myInt: Integer;

    procedure SetLargeText(NewLargeText: Text)
    var
        OutStream: OutStream;
    begin
        Clear("Terms Conditions");
        "Terms Conditions".CreateOutStream(OutStream, TEXTENCODING::UTF8);
        OutStream.WriteText(NewLargeText);
        Rec.Modify();
    end;

    procedure GetLargeText() NewLargeText: Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
    begin
        CalcFields("Terms Conditions");
        "Terms Conditions".CreateInStream(InStream, TEXTENCODING::UTF8);
        exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName("Terms Conditions")));
    end;
}