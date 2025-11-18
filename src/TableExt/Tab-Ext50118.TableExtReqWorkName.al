tableextension 50118 TableExtReqWorkName extends "Requisition Wksh. Name"
{
    fields
    {
        field(50100; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
        }
    }
    var
        myInt: Integer;
}
