table 70101 "Propery Units"
{
    Caption = 'Propery Units';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(3; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = ToBeClassified;
        }
        field(4; "Unit Rate"; Decimal)
        {
            Caption = 'Unit Rate';
            DataClassification = ToBeClassified;
        }
        field(5; Allocated; Boolean)
        {
            Caption = 'Allocated';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No")
        {
            Clustered = true;
        }
    }
}
