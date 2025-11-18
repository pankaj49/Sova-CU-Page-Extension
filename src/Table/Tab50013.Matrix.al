// table 50013 "Planning Engine"
// {
//     Caption = 'Planning Engine';
//     DataClassification = ToBeClassified;

//     fields
//     {
//         field(1; "Item No"; Code[20])
//         {
//             Caption = 'Item No';
//             DataClassification = ToBeClassified;
//         }
//         field(2; Description; Text[100])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(3; "Category Code"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(4; "Inventory Posting Group"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(5; "Product Posting group"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(6; "Minimum Qty"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(7; "Maximum Qty"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(8; "Safety Stock Quantity"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//     }
//     keys
//     {
//         key(PK; "Item No")
//         {
//             Clustered = true;
//         }
//     }
//     var
//         item: Page 9203;
//         Buffer: Record 367;
//         budget: Page 113;
// }
