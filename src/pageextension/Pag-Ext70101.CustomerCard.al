pageextension 70101 "Customer Card" extends "Customer Card"
{
    layout
    {
        addafter(Address)
        {
            field("Contract Type"; Rec."Contract Type")
            {
                Caption = 'contract type';
            }
            field("Contract Type Name"; Rec."Contract Type Name")
            {
                Caption = 'contract type name';
            }
        }
        addafter(General)
        {
            part(AlloctedUnits; "Allocated Units List Part")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
            }
        }
    }
}