codeunit 70103 "Workflow Response pro"
{

    procedure PropertyRelease(Var property: Record Property)
    begin
        property.Status := property.Status::Approved;
        property.Modify();
    end;

    procedure PaymentRelease(Var payment: Record "Payment1")
    begin
        payment.Status := payment.Status::Approved;
        payment.Modify();
    end;

}
