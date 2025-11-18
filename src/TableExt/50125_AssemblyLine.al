// tableextension 50126 "TRIAssembly Line" extends "Assembly Header"
// {
//     fields
//     {
//         modify("Quantity to Assemble")
//         {

//             trigger OnAfterValidate()
//             var
//                 ReservatEntries: Record "Reservation Entry";
//                 SingleInst: Codeunit Sing_Ins;
//             begin
//                 AssLine.Reset();
//                 AssLine.SetRange("Document No.", rec."No.");
//                 if AssLine.FindFirst() then begin
//                     ReservatEntries.Reset();
//                     ReservatEntries.Init();
//                     if ReservatEntries.FindLast() then
//                         ReservatEntries.Validate("Entry No.", ReservatEntries."Entry No." + 1);
//                     ReservatEntries.validate("Item No.", AssLine."No.");
//                     ReservatEntries."Quantity (Base)" := AssLine.Quantity;
//                     ReservatEntries.Validate("Reservation Status", ReservatEntries."Reservation Status"::Surplus);
//                     ReservatEntries.Validate("Lot No.", SingleInst.getval());
//                     ReservatEntries.Validate("Item Tracking", ReservatEntries."Item Tracking"::"Lot No.");
//                     ReservatEntries.Validate("Shipment Date", Today);
//                     ReservatEntries.Validate("Source ID", AssLine."Document No.");
//                     ReservatEntries.Validate("Source Type", 901);
//                     ReservatEntries.Validate("Source Subtype", 1);
//                     ReservatEntries.Validate("Location Code", AssLine."Location Code");
//                     ReservatEntries.insert();
//                 end;
//             end;
//         }
//     }

//     keys
//     {
//         // Add changes to keys here
//     }

//     fieldgroups
//     {
//         // Add changes to field groups here
//     }



//     var
//         AssLine: Record "Assembly Line";
// }