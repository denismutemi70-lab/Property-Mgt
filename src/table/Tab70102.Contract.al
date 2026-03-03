table 70102 Contract
{
    Caption = 'Contract';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Contract Type"; Option)
        {
            Caption = 'Contract Type';
            DataClassification = ToBeClassified;
            OptionMembers = "","Rent","Lease";
        }
        field(3; "Billing Period"; Enum "ABS Blob Access Tier")
        {
            Caption = 'Billing Period';
            DataClassification = ToBeClassified;
        }
        field(4; "Revenue Account"; Code[20])
        {
            Caption = 'Revenue Account';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
