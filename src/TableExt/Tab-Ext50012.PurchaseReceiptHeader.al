tableextension 50012 "Purchase Receipt Header" extends "Purch. Rcpt. Header"
{
    fields
    {

        field(50016; "LR/RR No."; Code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "LR/RR Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "Transporter Name"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Vehicle Nos."; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Gate Entry No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50104; "E-Way Bill Nos"; Text[250])
        {
            Caption = 'E-Way Bill Nos';
            DataClassification = CustomerContent;
        }
        field(50119; "Remarks"; Text[400])
        {
            DataClassification = ToBeClassified;
        }
        field(50121; "Legacy Purchase Order No."; Code[35])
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
}