page 70107 "Payment Line"
{
    ApplicationArea = All;
    Caption = 'Payment Line';
    PageType = ListPart;
    SourceTable = "Payment Line1";
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Unit Type"; Rec."Unit Type")
                {
                    ToolTip = 'Specifies the value of the Unit Type field.', Comment = '%';
                }
                field("Unit Name"; Rec."Unit Name")
                {
                    ToolTip = 'Specifies the value of the Unit Name field.', Comment = '%';
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ToolTip = 'Specifies the value of the Total Amount field.', Comment = '%';
                }
            }
        }
    }
}
