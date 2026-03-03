page 70103 "Contract List"
{
    ApplicationArea = All;
    Caption = 'Contract List';
    PageType = List;
    SourceTable = Contract;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                }
                field("Contract Type"; Rec."Contract Type")
                {
                    ToolTip = 'Specifies the value of the Contract Type field.', Comment = '%';
                }
                field("Billing Period"; Rec."Billing Period")
                {
                    ToolTip = 'Specifies the value of the Billing Period field.', Comment = '%';
                }
                field("Revenue Account"; Rec."Revenue Account")
                {
                    ToolTip = 'Specifies the value of the Revenue Account field.', Comment = '%';
                }
            }
        }
    }
}
