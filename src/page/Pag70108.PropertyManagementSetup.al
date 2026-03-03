page 70108 "Property Management Setup"
{
    ApplicationArea = All;
    Caption = 'Property Management Setup';
    PageType = Card;
    SourceTable = "Property Management Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Payment Nos."; Rec."Payment Nos.")
                {
                    ToolTip = 'Specifies the value of the Payment Nos. field.', Comment = '%';
                }
                field("Property Nos."; Rec."Property Nos.")
                {
                    ToolTip = 'Specifies the value of the Property Nos. field.', Comment = '%';
                }
                field("Invoice Nos."; Rec."Invoice Nos.")
                {
                    ToolTip = 'Specifies the value of the Invoice Nos. field.', Comment = '%';
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
