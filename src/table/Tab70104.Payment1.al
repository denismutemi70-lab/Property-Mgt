table 70104 Payment1
{
    Caption = 'Payment';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(3; "Document Type"; Enum "Payment Type")
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
        }
        field(4; "Receiving Bank"; Code[20])
        {
            Caption = 'Receiving Bank';
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account";
        }
        field(5; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
        }
        field(6; Currency; Code[10])
        {
            Caption = 'Currency';
            DataClassification = ToBeClassified;
        }
        field(7; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
            FieldClass = FlowField;
            CalcFormula = Sum("Payment Line1"."Total Amount" where("Document No." = field("No.")));
            Editable = false;

        }
        field(10; MyField; Decimal)
        {
            FieldClass = FlowFilter;
            Editable = false;

        }
        field(8; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                PropertyMgt: Codeunit "Property Mgt";
            begin
                PropertyMgt.PopulatePaymentLines("Customer No.", "No.");
            end;
        }
        field(9; Status; Enum "Approval Status")
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
        }
        field(11; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "Created By"; code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; "Date Created"; DateTime)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(14; Applied; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; "Invoice No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Payment1 where("Document Type" = const(Invoice), Applied = const(false), Posted = const(true));
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        if PropertyMgtSetup.Get() then;
        if "No." = '' then begin
            if "Document Type" = "Payment Type"::Receipt then begin
                PropertyMgtSetup.TestField("Payment Nos.");
                "No." := NoSeriesMgt.GetNextNo(PropertyMgtSetup."Payment Nos.", 0D, true)
            end else if "Document Type" = "Payment Type"::Invoice then begin
                PropertyMgtSetup.TestField("Invoice Nos.");
                "No." := NoSeriesMgt.GetNextNo(PropertyMgtSetup."Invoice Nos.", 0D, true);
            end;
            "Created By" := UserId();
            "Date Created" := CurrentDateTime;
            Status := Status::Open;
            "Created By" := UserId;
            "Date Created" := CurrentDateTime;
        end;
    end;

    var
        PropertyMgtSetup: Record "Property Management Setup";

}
