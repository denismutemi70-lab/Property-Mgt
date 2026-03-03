table 70103 "Allocated Units"
{
    Caption = 'Allocated Units';
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Property Code"; Code[20])
        {
            Caption = 'Property Code';
            DataClassification = ToBeClassified;
            TableRelation = Property."No." where(Status = const(Approved));
        }
        field(4; "Unit Code"; Integer)
        {
            Caption = 'Unit Code';
            DataClassification = ToBeClassified;
            TableRelation = "Propery Units"."Line No" where("Document No." = field("Property Code"), Allocated = const(false));
            trigger OnValidate()
            var
                PropertyUnit: Record "Propery Units";
            begin
                "Unit Name" := '';
                "Unit Rate" := 0;
                if PropertyUnit.Get("Property Code", "Unit Code") then begin
                    "Unit Name" := PropertyUnit.Name;
                    "Unit Rate" := PropertyUnit."Unit Rate";
                    if ("Contract End Date" <> 0D) and ("Contract Start Date" <> 0D) then
                        if PropertyMgt.AllocatUnit(Rec) then
                            PropertyMgt.SendNotification(Rec, "Document No.");
                end;
            end;
        }
        field(5; "Unit Name"; Text[100])
        {
            Caption = 'Unit Name';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Unit Rate"; Decimal)
        {
            Caption = 'Unit Rate';
            DataClassification = ToBeClassified;
            //Editable = false;
        }
        field(7; "Contract Start Date"; Date)
        {
            Caption = 'Contract Start Date';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Contract End Date" <> 0D then
                    if PropertyMgt.AllocatUnit(Rec) then
                        PropertyMgt.SendNotification(Rec, "Document No.");
            end;
        }
        field(8; "Contract End Date"; Date)
        {
            Caption = 'Contract End Date';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Contract Start Date" <> 0D then
                    if PropertyMgt.AllocatUnit(Rec) then
                        PropertyMgt.SendNotification(Rec, "Document No.");
            end;
        }
        field(9; Locked; Boolean)
        {
            Caption = 'Locked';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        PropertyMgt: Codeunit "Property Mgt";

}
