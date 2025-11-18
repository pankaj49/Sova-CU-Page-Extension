pageextension 50000 PurchOrderExt extends "Purchase Order"
{
    layout
    {
        addafter("Vendor Shipment No.")
        {
            field("Legacy Purchase Order No."; Rec."Legacy Purchase Order No.")
            {
                ApplicationArea = All;
            }
            field("No. Series"; Rec."No. Series")
            {
                ApplicationArea = all;
                Editable = true;
            }
            field("Posting No."; Rec."Posting No.")
            {
                ApplicationArea = all;
            }
            field("Receiving No. Series"; Rec."Receiving No. Series")
            {
                ApplicationArea = all;
            }
            field("Receiving No."; Rec."Receiving No.")
            {
                ApplicationArea = all;
            }
            field("Old Po No."; Rec."Old Po No.")
            {
                ApplicationArea = all;
                caption = 'Revised PO No.';
            }
        }
        modify("Your Reference")
        {
            Caption = 'Revised PO Date';
        }
        modify("No.")
        {
            Visible = true;
        }
        addafter("LC/BG No.")
        {
            field("LC Date"; Rec."LC Date")
            {
                ApplicationArea = all;
                Caption = 'LC/TT Date';
            }
            field("Supplier Name"; Rec."Supplier Name")
            {
                ApplicationArea = all;
            }
            field("Invoice Date"; Rec."Invoice Date")
            {
                ApplicationArea = all;
            }
            field("Inv No"; Rec."Inv No")
            {
                ApplicationArea = all;
            }
            field("Cargo Details"; Rec."Cargo Details")
            {
                ApplicationArea = all;
            }
            field(Incoterms; Rec.Incoterms)
            {
                ApplicationArea = all;
            }
            field("Ex-work Charge"; Rec."Ex-work Charge")
            {
                ApplicationArea = all;
            }
            field(Others; Rec.Others)
            {
                ApplicationArea = all;
            }
            field("Other Charges"; Rec."Other Charges")
            {
                ApplicationArea = all;
            }

            field("Airport Rent"; Rec."Airport Rent")
            {
                ApplicationArea = all;
            }
            field("E-Way Bill Nos"; Rec."E-Way Bill Nos")
            {
                ApplicationArea = all;
            }
        }
        addafter(Status)
        {
            field("Requisition No."; Rec."Requisition No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Terms Conditions"; Rec."Terms Conditions")
            {
                // ApplicationArea = All;
                Editable = true;
                // Caption = 'Large Text';
                ApplicationArea = basic, Suite;
                Importance = Additional;
                MultiLine = true;
                ShowCaption = false;
                ToolTip = 'Specifies the products or service being offered.';
                trigger OnValidate()
                begin
                    rec.SetLargeText(LargeText);
                end;
            }
        }
        addafter("Include GST in TDS Base")
        {
            field("PO Type"; Rec."PO Type")
            {
                ApplicationArea = All;
                trigger OnValidate()
                var
                    myInt: Integer;
                begin
                    if rec."PO Type" = Rec."PO Type"::AMC then
                        Visiblef := false
                    else
                        Visiblef := true;
                end;
            }
            field("Forwarding PO No."; Rec."Forwarding PO No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Clearing PO No."; Rec."Clearing PO No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Bill of Lading Date"; Rec."Bill of Lading Date")
            {
                ApplicationArea = All;
            }
            field("Bill of Lading"; Rec."Bill of Lading")
            {
                ApplicationArea = all;
            }
            field("Origin Country"; Rec."Origin Country")
            {
                ApplicationArea = all;
            }
            field("Delivery Term"; Rec."Delivery Term")
            {
                ApplicationArea = all;
            }
            field("Start Date"; Rec."Start Date")
            {
                ApplicationArea = all;
                //Visible = Visiblef;
            }
            field("End Date"; Rec."End Date")
            {
                ApplicationArea = all;
                //Visible = Visiblef;
            }
        }
        addafter("Shipping and Payment")
        {
            //TRI..Field added by SK..07-11-2023..Start

            group("Forwarding & Clearing")
            {
                Caption = 'Forwarding & Clearing';
                field(POL; Rec.POL)
                {
                    ApplicationArea = All;


                }
                field(POD; Rec.POD)
                {
                    ApplicationArea = All;
                }

                field("Air Freight"; Rec."Air Freight")
                {
                    ApplicationArea = All;
                }
                field("Leg Security Filling"; Rec."Leg Security Filling")
                {
                    ApplicationArea = All;
                }
                field("CC feess"; Rec."CC feess")
                {
                    ApplicationArea = All;
                }
                field("Air Line DO"; Rec."Air Line DO")
                {
                    ApplicationArea = All;
                    Caption = 'Line DO';
                }
                field("NOC Charges"; Rec."NOC Charges")
                {
                    ApplicationArea = All;
                }
                field("Fuel Surcharge"; Rec."Fuel Surcharge")
                {
                    ApplicationArea = All;
                }
                field("Sea Freight"; Rec."Sea Freight")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = all;
                }
                field(Commodity; Rec.Commodity)
                {
                    ApplicationArea = all;
                }
                field("Customs Clearance Charge"; Rec."Customs Clearance Charge")
                {
                    ApplicationArea = all;
                }
                field("Transporttation Charge"; Rec."Transporttation Charge")
                {
                    ApplicationArea = all;
                }
                field("Loading Unloading Chage"; Rec."Loading Unloading Chage")
                {
                    ApplicationArea = all;
                }
                field("Documentation Charge"; Rec."Documentation Charge")
                {
                    ApplicationArea = all;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = all;
                }
                field("Tracking Number"; Rec."Tracking Number")
                {
                    ApplicationArea = all;
                }
            }
            //TRI..Field added by SK..07-11-2023..End
        }
        addafter("Remit-to Code")
        {
            field("LR/RR No."; Rec."LR/RR No.")
            {
                ApplicationArea = all;
            }
            field("LR/RR Date"; Rec."LR/RR Date")
            {
                ApplicationArea = all;
            }
            field("Transporter Name"; Rec."Transporter Name")
            {
                ApplicationArea = All;
            }
            field("Vehicle Nos."; Rec."Vehicle Nos.")
            {
                ApplicationArea = all;
            }
            field("Gate Entry No."; Rec."Gate Entry No.")
            {
                ApplicationArea = all;
            }

        }
        //moveafter("Transporter Name"; "Vehicle No.")

    }

    actions
    {
        //Trident--Deepak R <<
        // modify(Release)
        // {
        //     trigger OnBeforeAction()
        //     var
        //         PaymentTerms: Record "Payment Terms";
        //     begin
        //         IF Rec."GST Vendor Type" = REc."GST Vendor Type"::Import then begin
        //             IF PaymentTerms.GET(Rec."Payment Terms Code") then;
        //             //Rec.TestField("Bill of Lading Date");
        //             Rec."Due Date" := CalcDate(PaymentTerms."Due Date Calculation", Rec."Bill of Lading Date");
        //         end;
        //     end;
        // }
        //Trident--Deepak R <<
        addafter(AttachAsPDF)
        {
            action(ImportOrder)
            {
                PromotedCategory = Report;
                Promoted = true;
                ApplicationArea = All;
                Caption = 'Import Order Report';
                trigger OnAction()
                var
                    PH_: Record 38;
                begin
                    PH_.Reset();
                    PH_.SetRange("No.", Rec."No.");
                    IF PH_.FindFirst() then begin
                        Report.RunModal(70022, true, false, PH_);
                    end;
                end;
            }

            action(Forwarder)
            {
                Caption = 'Forwarder/Tranporter';
                ApplicationArea = all;
                PromotedCategory = Report;
                Promoted = true;
                Image = ListPage;
                RunObject = page "Forwarder Clearing";
                RunPageView = sorting("Document No.", "Line No.");
                RunPageLink = "Document No." = field("No.");

            }
            action(PurchaseOrderReport)
            {
                PromotedCategory = Report;
                Promoted = true;
                ApplicationArea = All;
                Caption = 'Purchase Order Report';
                trigger OnAction()
                var
                    PH_: Record 38;
                begin
                    PH_.Reset();
                    PH_.SetRange("No.", Rec."No.");
                    IF PH_.FindFirst() then begin
                        Report.RunModal(70012, true, false, PH_);
                    end;
                end;
            }
            action(PurchaseWorkOrderReport)
            {
                PromotedCategory = Report;
                Promoted = true;
                ApplicationArea = All;
                Caption = 'Purchase Work Order Report';
                trigger OnAction()
                var
                    PH_: Record 38;
                begin
                    PH_.Reset();
                    PH_.SetRange("No.", Rec."No.");
                    IF PH_.FindFirst() then begin
                        Report.RunModal(70013, true, false, PH_);
                    end;
                end;
            }

            action(ForworderPO)
            {
                PromotedCategory = Report;
                Promoted = true;
                ApplicationArea = All;
                Caption = 'Forwarding Purchase Order';
                trigger OnAction()
                var
                    PH_: Record 38;
                begin
                    PH_.Reset();
                    PH_.SetRange("No.", Rec."No.");
                    IF PH_.FindFirst() then begin
                        Report.RunModal(70009, true, false, PH_);
                    end;
                end;
            }

            action(TermsCondition)
            {
                PromotedCategory = Report;
                Promoted = true;
                ApplicationArea = All;
                Caption = 'Terms & Conditions';
                RunObject = page "Terms & Conditions Purchase";
                RunPageLink = "No." = field("No.");
            }
        }
        // modify(Post)
        // {
        //     trigger OnAfterAction()
        //     var
        //         AssBOMComponent: Record "BOM Component";
        //         PurchaseLine: Record "Purchase Line";
        //         Item: Record Item;
        //         AssemblyHeader: Record "Assembly Header";
        //         NoSeriesMgmt: Codeunit NoSeriesManagement;
        //         Rec_No_Series: Record "No. Series";
        //         AssemblySetup: Record "Assembly Setup";
        //         a: Page "Assembly Order";

        //     begin
        //         if rec.Receive = true then begin
        //             AssemblySetup.Get();
        //             PurchaseLine.Reset();
        //             PurchaseLine.SetRange("Document Type", Rec."Document Type");
        //             PurchaseLine.SetRange("Document No.", Rec."No.");
        //             if PurchaseLine.FindSet() then
        //                 repeat
        //                     Item.get(PurchaseLine."No.");
        //                     // Item.SetRange("No.", PurchaseLine."No.");
        //                     if Item."Item Conversion" = true then begin
        //                         AssBOMComponent.Reset();
        //                         AssBOMComponent.SetRange("No.", PurchaseLine."No.");
        //                         if AssBOMComponent.FindSet() then
        //                             repeat
        //                                 AssemblyHeader.Init();
        //                                 AssemblyHeader."No." := NoSeriesMgmt.GetNextNo(AssemblySetup."Assembly Order Nos.", TODAY, TRUE);
        //                                 AssemblyHeader."Document Type" := AssemblyHeader."Document Type"::Order;
        //                                 AssemblyHeader."Location Code" := Rec."Location Code";
        //                                 AssemblyHeader.Insert(true);
        //                                 AssemblyHeader.Validate("Item No.", AssBOMComponent."Parent Item No.");
        //                                 AssemblyHeader.Validate(Quantity, PurchaseLine.Quantity);

        //                                 AssemblyHeader.Modify();
        //                                 CODEUNIT.Run(CODEUNIT::"Assembly-Post (Yes/No)", AssemblyHeader);
        //                             until AssBOMComponent.Next() = 0;
        //                     end;
        //                 until PurchaseLine.Next() = 0;
        //         end;
        //     end;
        // }

        // addafter(Release)
        // {

        // }
        modify(Post)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
                ReservatEntries: Record "Reservation Entry";
            // LotNo: Code[10];
            begin
                if Rec."GST Vendor Type" = rec."GST Vendor Type"::Import then begin
                    Rec.TestField("Bill of Lading");
                    Rec.TestField("Bill of Lading Date");
                    rec.TestField("Bill of Entry No.");
                    Rec.TestField("Bill of Entry Date");
                    //rec.TestField("Bill of Entry Value");
                end;

                // Clear(LotNo);
                // ReservatEntries.Reset();
                // ReservatEntries.SetRange("Source ID", rec."No.");
                // ReservatEntries.SetRange("Source Type", 39);
                // if ReservatEntries.FindFirst() then
                //     LotNo := ReservatEntries."Lot No.";
            end;

            // trigger OnAfterAction()
            // var
            //     AssBOMComponent: Record "BOM Component";
            //     PurchaseLine: Record "Purchase Line";
            //     Item: Record Item;
            //     AssemblyHeader: Record "Assembly Header";
            //     NoSeriesMgmt: Codeunit NoSeriesManagement;
            //     Rec_No_Series: Record "No. Series";
            //     AssemblySetup: Record "Assembly Setup";
            //     a: Page "Assembly Order";

            // begin
            //     if xRec.Receive = true then begin
            //         AssemblySetup.Get();
            //         PurchaseLine.Reset();
            //         PurchaseLine.SetRange("Document Type", xRec."Document Type");
            //         PurchaseLine.SetRange("Document No.", xRec."No.");
            //         if PurchaseLine.FindSet() then
            //             repeat
            //                 Item.get(PurchaseLine."No.");
            //                 // Item.SetRange("No.", PurchaseLine."No.");
            //                 if Item."Item Conversion" = true then begin
            //                     AssBOMComponent.Reset();
            //                     AssBOMComponent.SetRange("No.", PurchaseLine."No.");
            //                     if AssBOMComponent.FindSet() then
            //                         repeat
            //                             AssemblyHeader.Init();
            //                             AssemblyHeader."No." := NoSeriesMgmt.GetNextNo(AssemblySetup."Assembly Order Nos.", TODAY, TRUE);
            //                             AssemblyHeader."Document Type" := AssemblyHeader."Document Type"::Order;
            //                             AssemblyHeader."Location Code" := Rec."Location Code";
            //                             AssemblyHeader.Insert(true);
            //                             AssemblyHeader.Validate("Item No.", AssBOMComponent."Parent Item No.");
            //                             AssemblyHeader.Validate(Quantity, PurchaseLine.Quantity);

            //                             AssemblyHeader.Modify();
            //                             CODEUNIT.Run(CODEUNIT::"Assembly-Post (Yes/No)", AssemblyHeader);
            //                         until AssBOMComponent.Next() = 0;
            //                 end;
            //             until PurchaseLine.Next() = 0;
            //     end;
            // end;

        }
        addafter(Release)
        {
            // action("Create Assembly Order")
            // {
            //     ApplicationArea = All;
            //     //ApplicationArea = All;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         AssBOMComponent: Record "BOM Component";
            //         PurchaseLine: Record "Purchase Line";
            //         Item: Record Item;
            //         AssemblyHeader: Record "Assembly Header";
            //         NoSeriesMgmt: Codeunit NoSeriesManagement;
            //         Rec_No_Series: Record "No. Series";
            //         AssemblySetup: Record "Assembly Setup";
            //         a: Page "Assembly Order";

            //     begin
            //         if xRec.Receive = true then begin
            //             AssemblySetup.Get();
            //             PurchaseLine.Reset();
            //             PurchaseLine.SetRange("Document Type", xRec."Document Type");
            //             PurchaseLine.SetRange("Document No.", xRec."No.");
            //             if PurchaseLine.FindSet() then
            //                 repeat
            //                     Item.get(PurchaseLine."No.");
            //                     // Item.SetRange("No.", PurchaseLine."No.");
            //                     if Item."Item Conversion" = true then begin
            //                         AssBOMComponent.Reset();
            //                         AssBOMComponent.SetRange("No.", PurchaseLine."No.");
            //                         if AssBOMComponent.FindSet() then
            //                             repeat
            //                                 AssemblyHeader.Init();
            //                                 AssemblyHeader."No." := NoSeriesMgmt.GetNextNo(AssemblySetup."Assembly Order Nos.", TODAY, TRUE);
            //                                 AssemblyHeader."Document Type" := AssemblyHeader."Document Type"::Order;
            //                                 AssemblyHeader."Location Code" := Rec."Location Code";
            //                                 AssemblyHeader.Insert(true);
            //                                 AssemblyHeader.Validate("Item No.", AssBOMComponent."Parent Item No.");
            //                                 AssemblyHeader.Validate(Quantity, 2 * PurchaseLine."Quantity Received");

            //                                 AssemblyHeader.Modify();
            //                                 CODEUNIT.Run(CODEUNIT::"Assembly-Post (Yes/No)", AssemblyHeader);
            //                             until AssBOMComponent.Next() = 0;
            //                     end;
            //                 until PurchaseLine.Next() = 0;
            //         end;
            //     end;
            // }

            action(ShortClose)
            {
                Caption = 'Short Close';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    PurchHdr: Record "Purchase Header";
                    PurchLine: Record "Purchase Line";
                Begin
                    IF NOT CONFIRM('Do you want to short close Document No. %1  ?. After short close document will be uneditable', FALSE, Rec."No.") THEN
                        EXIT;
                    PurchLine.Reset();
                    PurchLine.SetRange("Document No.", Rec."No.");
                    PurchLine.SetRange("Document Type", Rec."Document Type");
                    if PurchLine.FindSet() then
                        repeat
                            IF PurchLine."Quantity Invoiced" <> PurchLine."Quantity Received" then
                                Error('Quanity Invoiced & Quantity Received must be same on Line No. %1', PurchLine."Line No.");
                            PurchLine."Outstanding Quantity" := 0;
                            PurchLine."Outstanding Amount" := 0;
                            PurchLine."Outstanding Amount (LCY)" := 0;
                            PurchLine."Outstanding Amt. Ex. VAT (LCY)" := 0;
                            PurchLine."Outstanding Qty. (Base)" := 0;
                            PurchLine.Modify();
                        until PurchLine.Next() = 0;

                    PurchHdr.Reset();
                    IF PurchHdr.GET(Rec."Document Type", Rec."No.") then begin
                        PurchHdr.Status := PurchHdr.Status::"Short Close";
                        PurchHdr.Modify();

                        Message('PO %1 is short close', Rec."No.");
                    end;

                End;
            }
        }

    }
    trigger OnOpenPage()
    Begin
        IF Rec.Status = Rec.Status::"Short Close" then
            CurrPage.Editable(false)
        else
            CurrPage.Editable(true);
    End;

    trigger OnAfterGetRecord()
    begin
        LargeText := Rec.GetLargeText();
    end;

    var
        myInt: Integer;
        LargeText: text;
        Visiblef: Boolean;
        avbbb: page "Vendor Ledger Entries";
        cnj: Page "Consumption Journal";

}