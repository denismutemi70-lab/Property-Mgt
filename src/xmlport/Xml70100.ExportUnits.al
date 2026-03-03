xmlport 70100 "Export Units"
{
    Caption = 'Export Units';
    Format = VariableText;
    Direction = Export;
    UseRequestPage = false;

    schema
    {
        textelement(RootNodeName)
        {
            tableelement(Integer; Integer)
            {
                SourceTableView = where(Number = const(1));
                textelement(Name)
                {
                    trigger OnBeforePassVariable()
                    begin
                        Name := PropertyUnits.FieldCaption(Name);
                    end;
                }
                textelement(UnitRate)
                {
                    trigger OnBeforePassVariable()
                    begin
                        UnitRate := PropertyUnits.FieldCaption("Unit Rate");
                    end;
                }
                textelement(Allocated)
                {
                    trigger OnBeforePassVariable()
                    begin
                        Allocated := PropertyUnits.FieldCaption(Allocated);
                    end;
                }
            }
        }
    }

    trigger OnPostXmlPort()
    begin
        currXMLport.Filename := StrSubstNo('%1_ProperTyUnits.csv', PropertyHeader."No.");
    end;

    procedure GetHeader(var Property: Record Property)
    begin
        PropertyHeader := Property;
    end;

    var
        PropertyHeader: Record Property;
        PropertyUnits: Record "Propery Units";
}
