page 50009 "Cell Rejection Details"
{
    ApplicationArea = All;
    Caption = 'Cell Rejection Details';
    PageType = List;
    SourceTable = "Cell Rejection Detail";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.';
                }
                field("Date"; Rec."Date")
                {
                    ToolTip = 'Specifies the value of the Date field.';
                }
                field("Shift Incharge"; Rec."Shift Incharge")
                {
                    ToolTip = 'Specifies the value of the Shift Incharge field.';
                }
                field("Daily Shift"; Rec."Daily Shift")
                {
                    ToolTip = 'Specifies the value of the Daily Shift field.';
                }
                field("Cell Vendor"; Rec."Cell Vendor")
                {
                    ToolTip = 'Specifies the value of the Cell Vendor field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = ALL;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Laser Cells feed (cut cell)"; Rec."Laser Cells feed (cut cell)")
                {
                    ToolTip = 'Specifies the value of the Laser Cells feed (cut cell) field.';
                }
                field("Laser IQC Cell Rej."; Rec."Laser IQC Cell Rej.")
                {
                    ToolTip = 'Specifies the value of the Laser IQC Cell Rej. field.';
                }
                field("ATW100B Cells feed"; Rec."ATW100B Cells feed")
                {
                    ToolTip = 'Specifies the value of the ATW100B Cells feed field.';
                }
                field("ATW100B IQC Cell Rej"; Rec."ATW100B IQC Cell Rej")
                {
                    ToolTip = 'Specifies the value of the ATW100B IQC Cell Rej field.';
                }
                field("ATW100B Machine Cell Rej."; Rec."ATW100B Machine Cell Rej.")
                {
                    ToolTip = 'Specifies the value of the ATW100B Machine Cell Rej. field.';
                }
                field("MS 222 Cells feed"; Rec."MS 222 Cells feed")
                {
                    ToolTip = 'Specifies the value of the MS 222 Cells feed field.';
                }
                field("MS 222 IQC Cell Rejection."; Rec."MS 222 IQC Cell Rejection.")
                {
                    ToolTip = 'Specifies the value of the MS 222 IQC Cell Rejection field.';
                }
                field("MS 222 Machine Machine Rej."; Rec."MS 222 IQC Machine Rej.")
                {
                    ToolTip = 'Specifies the value of the MS 222 IQC Machine Rej. field.';
                }
                field("MS 223  Cells feed"; Rec."MS 223  Cells feed")
                {
                    ToolTip = 'Specifies the value of the MS 223  Cells feed field.';
                }
                field("MS 223 Machine Cell Rej."; Rec."MS 223 IQC Cell Rej.")
                {
                    ToolTip = 'Specifies the value of the MS 223 IQC Cell Rej. field.';
                }
                field("MS 222 Machine Cell Rejection"; Rec."MS 223 Machine Cell Rej.")
                {
                    ToolTip = 'Specifies the value of the MS 223 Machine Cell Rej. field.';
                }
                field("Bussing M/C Cells Rej."; Rec."Bussing M/C Cells Rej.")
                {
                    ToolTip = 'Specifies the value of the Bussing M/C Cells Rej. field.';
                }
                field("HandalingCells Rej."; Rec."HandalingCells Rej.")
                {
                    ToolTip = 'Specifies the value of the HandalingCells Rej. field.';
                }
                field("Total Cell Rej. online"; Rec."Total Cell Rej. online")
                {
                    ToolTip = 'Specifies the value of the Total Cell Rej. online field.';
                }
                field("Module rep used"; Rec."Module rep used")
                {
                    ToolTip = 'Specifies the value of the Module rep used field.';
                }
                field("Total Cell Rej."; Rec."Total Cell Rej.")
                {
                    ToolTip = 'Specifies the value of the Total Cell Rej. field.';
                }
                field("Laser Cutting"; Rec."Laser Cutting")
                {
                    ToolTip = 'Specifies the value of the Laser Cutting field.';
                }
                field("Stringer ATW 100B"; Rec."Stringer ATW 100B")
                {
                    ToolTip = 'Specifies the value of the Stringer ATW 100B field.';
                }
                field("Stringer ATW MS222"; Rec."Stringer ATW MS222")
                {
                    ToolTip = 'Specifies the value of the Stringer ATW MS222 field.';
                }
                field("Stringer ATW MS223"; Rec."Stringer ATW MS223")
                {
                    ToolTip = 'Specifies the value of the Stringer ATW MS223 field.';
                }
                field("Cells Rejection %"; Rec."Cells Rejection %")
                {
                    ToolTip = 'Specifies the value of the Cells Rejection % field.';
                }
                field("EL CELL Rejection"; Rec."EL CELL Rejection")
                {
                    ToolTip = 'Specifies the value of the EL CELL Rejection % field.';
                }
                //DSB

                /*
                  field("MS 222 IQC Cell Rej."; Rec."MS 222 IQC Cell Rej.")
                {
                    ToolTip = 'Specifies the value of the MS 222 IQC Cell Rej. field.';
                }
                */

            }
        }
    }
}
