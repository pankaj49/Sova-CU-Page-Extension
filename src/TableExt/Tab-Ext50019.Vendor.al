tableextension 50019 Vendor extends Vendor
{
    fields
    {
        field(50000; "Vendor Type"; Option)
        {
            OptionMembers = " ","Import","Domestic";
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Vendor Type" = "Vendor Type"::Import then
                    "Currency Code" := 'USD'
                else
                    "Currency Code" := '';
            end;
        }
        field(50001; "Period Start"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Period End"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
}
