xmlport 70101 "Import Units"
{
    Caption = 'Import Property Units';
    Format = VariableText;
    Direction = Import;
    UseRequestPage = false;

    schema
    {
        textelement(RootNodeName)
        {
            tableelement(PropertyUnit; "Propery Units")
            {
                AutoSave = false;
                fieldelement(Name; PropertyUnit.Name)
                {
                }
                fieldelement(UnitRate; PropertyUnit."Unit Rate")
                {
                }
                fieldelement(Allocated; PropertyUnit.Allocated)
                {
                }

                trigger OnAfterInitRecord()
                begin
                    if CaptionRow then begin
                        CaptionRow := false;
                        currXMLport.Skip();
                    end;
                end;

                trigger OnBeforeInsertRecord()
                begin
                    if not ExistingRecordsDeleted then begin
                        DeleteExistingRecords();
                        ExistingRecordsDeleted := true;
                    end;

                    if PropertyUnit.Name = '' then begin
                        currXMLport.Skip();
                        exit;
                    end;

                    LineNo += 10000;
                    PropertyUnit."Document No." := PropertyHeader."No.";
                    PropertyUnit."Line No" := LineNo;
                end;

                trigger OnAfterInsertRecord()
                begin
                    PropertyUnit.Insert(true);
                end;
            }
        }
    }

    trigger OnInitXmlPort()
    begin
        CaptionRow := true;
        ExistingRecordsDeleted := false;
        LineNo := 0;
    end;

    trigger OnPreXmlPort()
    begin
        if PropertyHeader."No." = '' then
            Error('Property No. must be set before importing units.');
    end;

    trigger OnPostXmlPort()
    begin
        Message('Property Units imported successfully.');
    end;

    local procedure DeleteExistingRecords()
    var
        ExistingUnits: Record "Propery Units";
    begin
        ExistingUnits.Reset();
        ExistingUnits.SetRange("Document No.", PropertyHeader."No.");
        if not ExistingUnits.IsEmpty() then
            ExistingUnits.DeleteAll(true);
    end;

    procedure GetHeader(var pPropertyHeader: Record Property)
    begin
        PropertyHeader := pPropertyHeader;
    end;

    var
        PropertyHeader: Record Property;
        LineNo: Integer;
        CaptionRow: Boolean;
        ExistingRecordsDeleted: Boolean;
}
