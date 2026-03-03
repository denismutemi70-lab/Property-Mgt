table 70100 Property
{
    Caption = 'Property';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Type"; Enum "ABS Blob Public Access")
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        field(4; Location; Code[20])
        {
            Caption = 'Location';
            DataClassification = ToBeClassified;
            TableRelation = Location;
            trigger OnValidate()
            begin
                PopulateLoaction(Location);
            end;
        }
        field(6; "Location Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; Status; Enum "Approval Status")
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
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
    begin
        if PropertyMgtSetup.Get() then;
        If PropertyMgtSetup."Property Nos." = '' then
            Error('Property Nos. must have a value in property management setup');

        If "No." = '' then
            "No." := NoSeriesMgt.GetNextNo(PropertyMgtSetup."Property Nos.", 0D, true);

    end;

    trigger OnDelete()
    begin
        if Status = Status::Approved then
            Error('You cannot delete an approved property');
    end;

    procedure PopulateLoaction(LocationCode: Code[20])
    var
        Location: Record Location;
    begin
        if Location.Get(LocationCode) then
            "Location Name" := Location.Name;

    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        PropertyMgtSetup: Record "Property Management Setup";
}

