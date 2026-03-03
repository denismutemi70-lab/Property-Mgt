page 70110 "Prperty Management Role centre"
{
    ApplicationArea = All;
    Caption = 'Prperty Management Role centre';
    PageType = RoleCenter;

    layout
    {

    }
    actions
    {
        area(Sections)
        {

            group(Property)
            {
                Caption = 'Property';
                action(Propertys)
                {
                    Caption = 'Property list';
                    RunObject = page "Property List";
                }
            }
            group(Invoice)
            {
                Caption = 'Invoice';
                action("Invoice1")
                {
                    Caption = 'Invoice';
                    RunObject = page "Invoice List";
                    RunPageView = Where(Status = filter(Open | "Pending Approval"));
                }
                action("Approved Invoice")
                {
                    Caption = 'Approved Invoice';
                    RunObject = page "Invoice List";
                    RunPageView = Where(Status = filter(Approved), Posted = const(false));
                }
                action("Posted Invoice")
                {
                    Caption = 'Posted Invoice';
                    RunObject = page "Invoice List";
                    RunPageView = Where(Status = filter(Approved), Posted = const(True));
                }
            }
            group(Receipt)
            {
                action("Receipts")
                {
                    Caption = 'Receipts';
                    RunObject = page "Payment List";
                    RunPageView = Where(Status = filter(Open | "Pending Approval"));
                }
                action("Approved Receipts")
                {
                    Caption = 'Approved Receipts';
                    RunObject = page "Payment List";
                    RunPageView = Where(Status = filter(Approved), Posted = const(false));
                }

                action("Posted Receipts")
                {
                    Caption = 'Posted Receipts';
                    RunObject = page "Payment List";
                    RunPageView = Where(Status = filter(Approved), Posted = const(True));
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                action("Property Management Setup")
                {
                    Caption = 'Property Management Setup';
                    RunObject = page "Property Management Setup";

                }
                action(Contract)
                {
                    Caption = 'Contract Types';
                    RunObject = page "Contract List";
                }

            }
            group(Reports)
            {
                Caption = 'Reports';
            }
        }
    }
}

