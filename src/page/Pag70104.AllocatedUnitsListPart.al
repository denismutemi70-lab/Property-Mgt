page 70104 "Allocated Units List Part"
{
    ApplicationArea = All;
    Caption = 'Allocated Units List Part';
    PageType = ListPart;
    SourceTable = "Allocated Units";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Property Code"; Rec."Property Code")
                {
                    ToolTip = 'Specifies the value of the Property Code field.', Comment = '%';
                }
                field("Unit Code"; Rec."Unit Code")
                {
                    ToolTip = 'Specifies the value of the Unit Code field.', Comment = '%';
                }
                field("Unit Name"; Rec."Unit Name")
                {
                    ToolTip = 'Specifies the value of the Unit Name field.', Comment = '%';
                }
                field("Unit Rate"; Rec."Unit Rate")
                {
                    ToolTip = 'Specifies the value of the Unit Rate field.', Comment = '%';
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    ToolTip = 'Specifies the value of the Contract Start Date field.', Comment = '%';
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    ToolTip = 'Specifies the value of the Contract End Date field.', Comment = '%';
                }
                field(Locked; Rec.Locked)
                {
                    ToolTip = 'Specifies the value of the Locked field.', Comment = '%';
                }
            }

        }

    }
    actions
    {
        area(Processing)
        {
            group(Edit)
            {
                caption = 'Unallocate';
                action(UnallocateUnit)
                {
                    Caption = 'Unallocate Unit';
                    Image = RemoveLine;
                    Enabled = Rec.Locked;
                    trigger OnAction()
                    var
                        PropertyMgt: Codeunit "Property Mgt";
                    begin
                        if Confirm('Are you sure you want to unallocate this unit?', false) then begin
                            if PropertyMgt.UnallocatUnit(Rec) then
                                Message('Unit unallocated successfully.')
                            else
                                Message('Failed to unallocate the unit.');
                        end else
                            Message('Unallocate action cancelled.');
                    end;
                }
            }
        }
    }
}