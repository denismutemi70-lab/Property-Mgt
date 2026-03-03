page 70102 "Property Units List part"
{
    ApplicationArea = All;
    Caption = 'Property Units List part';
    PageType = ListPart;
    SourceTable = "Propery Units";
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field("Unit Rate"; Rec."Unit Rate")
                {
                    ToolTip = 'Specifies the value of the Unit Rate field.', Comment = '%';
                }
            }
        }
    }
}
