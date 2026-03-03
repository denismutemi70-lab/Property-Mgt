table 70106 "Property Management Setup"
{
    Caption = 'Property Management Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; PK; Code[20])
        {
            Caption = 'PK';
            DataClassification = ToBeClassified;
        }
        field(2; "Payment Nos."; Code[20])
        {
            Caption = 'Payment Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(3; "Property Nos."; Code[20])
        {
            Caption = 'Property Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(4; "Invoice Nos."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(5; "Invoice Template"; code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";
        }
    }
    keys
    {
        key(PK; PK)
        {
            Clustered = true;
        }
    }
}
