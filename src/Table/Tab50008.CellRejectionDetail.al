table 50008 "Cell Rejection Detail"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(50000; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(50001; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Shift Incharge"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Daily Shift"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Work Shift";
        }
        field(50004; "Cell Vendor"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Laser Cells feed (cut cell)"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                //TestField("Laser IQC Cell Rej.");
                "Laser Cutting" := ("Laser IQC Cell Rej." / "Laser Cells feed (cut cell)") * 100;

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50006; "Laser IQC Cell Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                "Laser Cutting" := ("Laser IQC Cell Rej." / "Laser Cells feed (cut cell)") * 100;

                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50007; "ATW100B Cells feed"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                //if "ATW100B Cells feed" > 0 then
                "Stringer ATW 100B" := ("ATW100B Machine Cell Rej." + "ATW100B IQC Cell Rej") / "ATW100B Cells feed" * 100;


                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50008; "ATW100B IQC Cell Rej"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
               "ATW100B IQC Cell Rej" +
               "ATW100B Machine Cell Rej." +
               "MS 222 IQC Cell Rejection." +
               "MS 222 IQC Machine Rej." +
               "MS 223 IQC Cell Rej." +
               "MS 223 Machine Cell Rej." +
               "Bussing M/C Cells Rej." +
               "HandalingCells Rej." +
               "Total Cell Rej. online" +
               "Module rep used");

                //if "ATW100B Cells feed" > 0 then
                "Stringer ATW 100B" := ("ATW100B Machine Cell Rej." + "ATW100B IQC Cell Rej") / "ATW100B Cells feed" * 100;
            end;
        }
        field(50009; "ATW100B Machine Cell Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                //if "ATW100B Cells feed" > 0 then
                "Stringer ATW 100B" := ("ATW100B Machine Cell Rej." + "ATW100B IQC Cell Rej") / "ATW100B Cells feed" * 100;

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50010; "MS 222 Cells feed"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                //  if "MS 222 Cells feed" > 0 then
                "Stringer ATW MS222" := ("MS 222 IQC Cell Rejection." + "MS 222 IQC Machine Rej.") / "MS 222 Cells feed" * 100;

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;

        }
        field(50011; "MS 222 IQC Machine Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                "Stringer ATW MS222" := ("MS 222 IQC Cell Rejection." + "MS 222 IQC Machine Rej.") / "MS 222 Cells feed" * 100;
                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50012; "MS 223 IQC Cell Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                "Stringer ATW MS223" := ("MS 223 IQC Cell Rej." + "MS 223 Machine Cell Rej.") / "MS 223  Cells feed" * 100;
            end;
        }
        field(50013; "MS 223  Cells feed"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;

                "Stringer ATW MS223" := ("MS 223 IQC Cell Rej." + "MS 223 Machine Cell Rej.") / "MS 223  Cells feed" * 100;
            end;
        }
        field(50014; "MS 222 IQC Cell Rejection."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                //if "MS 222 Cells feed" > 0 then
                "Stringer ATW MS222" := ("MS 222 IQC Cell Rejection." + "MS 222 IQC Machine Rej.") / "MS 222 Cells feed" * 100;



            end;
        }
        field(50015; "MS 223 Machine Cell Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                //if "MS 222 Cells feed" > 0 then
                //"Stringer ATW MS222" := ("MS 222 IQC Cell Rejection." + "MS 222 IQC Machine Rej.") / "MS 222 Cells feed" * 100;


                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
                // if "MS 222 Cells feed" > 0 then
                "Stringer ATW MS223" := ("MS 223 IQC Cell Rej." + "MS 223 Machine Cell Rej.") / "MS 223  Cells feed" * 100;

            end;
        }
        field(50016; "Bussing M/C Cells Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50017; "HandalingCells Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50018; "Total Cell Rej. online"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50019; "Module rep used"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50020; "Total Cell Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;
            end;
        }
        field(50021; "Laser Cutting"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "Stringer ATW 100B"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "Stringer ATW MS222"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Stringer ATW MS223"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Cells Rejection %"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "MS 222 Machine Cell Rej."; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("Total Cell Rej.", "Laser IQC Cell Rej." +
                 "ATW100B IQC Cell Rej" +
                 "ATW100B Machine Cell Rej." +
                 "MS 222 IQC Cell Rejection." +
                 "MS 222 IQC Machine Rej." +
                 "MS 223 IQC Cell Rej." +
                 "MS 223 Machine Cell Rej." +
                 "Bussing M/C Cells Rej." +
                 "HandalingCells Rej." +
                 "Total Cell Rej. online" +
                 "Module rep used");

                //if "MS 222 Cells feed" > 0 then
                "Stringer ATW MS222" := ("MS 222 IQC Cell Rejection." + "MS 222 IQC Machine Rej.") / "MS 222 Cells feed" * 100;

                "Cells Rejection %" := "Total Cell Rej." / ("Laser Cells feed (cut cell)" + "ATW100B Cells feed" + "MS 222 Cells feed" + "MS 223  Cells feed") * 100;

            end;
        }
        field(50027; "EL CELL Rejection"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50028; "Location Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Location.Code;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }
    local procedure TotalRecj()
    var

    begin

    end;

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}