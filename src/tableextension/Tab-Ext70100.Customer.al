tableextension 70100 Customer extends Customer
{
    fields
    {
        field(70100; "Contract Type"; Code[20])
        {
            Caption = 'Contract Type';
            DataClassification = ToBeClassified;
        }
        field(70101; "Contract Type Name"; Text[100])
        {
            Caption = 'Contract Type Name';
            DataClassification = ToBeClassified;
        }
    }
}
