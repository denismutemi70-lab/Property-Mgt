codeunit 70102 "Approvals Mgmt. Pro"
{

    var
        WorkFlowManagement: Codeunit "Workflow Management";
        WorkflowEventHandling: Codeunit "Workflow Event Handling -Pr";
        NoWorkFlowEnabledErr: TextConst ENU = 'No Approval WorkFlow for this record type is enabled';
        UnsupportedRecordTypeErr: Label 'Record type %1 is not supported by this workflow response.', Comment = 'Record type Customer is not supported by this workflow response.';
        NothingToApproveErr: TextConst ENU = 'Lines Must Contain Record(s)';


    //property
    procedure PropertyApprovalsWorkflowEnabled(VAR Property: Record Property): Boolean
    begin
        IF NOT IsPropertyApprovalsWorkflowEnabled(Property) THEN
            ERROR(NoWorkFlowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsPropertyApprovalsWorkflowEnabled(VAR Property: Record Property): Boolean
    begin
        EXIT(WorkFlowManagement.CanExecuteWorkflow(Property, WorkflowEventHandling.RunWorkflowOnSendPropertyForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendPropertyForApproval(VAR Property: Record Property)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelPropertyApprovalRequest(VAR Property: Record Property)
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', true, true)]
    local procedure OnPopulateApprovalEntryArgument(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry";
     WorkflowStepInstance: Record "Workflow Step Instance")
    var
        Property: Record Property;
        Payment: Record "Payment1";
    begin
        case
            RecRef.Number of
            Database::Property:
                begin
                    RecRef.SETTABLE(Property);
                    ApprovalEntryArgument."Document No." := Property."No.";
                end;
            Database::"Payment1":
                begin
                    RecRef.SETTABLE(Payment);
                    ApprovalEntryArgument."Document No." := Payment."No.";
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', true, true)]
    local procedure OnSetStatusToPendingApproval(RecRef: RecordRef; var Variant: Variant; var IsHandled: Boolean)
    var
        Property: Record Property;
        Payment: Record "Payment1";
    begin
        case RecRef.Number of
            Database::Property:
                begin
                    RecRef.SetTable(Property);
                    Property.Validate(Status, Property.Status::"Pending Approval");
                    Property.Modify(true);
                    Variant := Property;
                    IsHandled := true;
                end;
            Database::"Payment1":
                begin
                    RecRef.SetTable(Payment);
                    Payment.Validate(Status, Payment.Status::"Pending Approval");
                    Payment.Modify(true);
                    Variant := Payment;
                    IsHandled := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnRejectApprovalRequest', '', false, false)]
    local procedure RejectApproval(var ApprovalEntry: Record "Approval Entry")
    var
        RecRef: RecordRef;
        Property: Record Property;
        Payment: Record "Payment1";
    begin
        RecRef.Get(ApprovalEntry."Record ID to Approve");
        case
            RecRef.Number of
            Database::Property:
                begin
                    RecRef.SetTable(Property);
                    Property.Status := Property.Status::Open;
                    Property.Modify(true);
                end;
            Database::"Payment1":
                begin
                    RecRef.SetTable(Payment);
                    Payment.Status := Payment.Status::Open;
                    Payment.Modify(true);
                end;
        end;
    end;


    //payment
    procedure PaymentApprovalsWorkflowEnabled(VAR Payment: Record "Payment1"): Boolean
    begin
        IF NOT IsPaymentApprovalsWorkflowEnabled(Payment) THEN
            ERROR(NoWorkFlowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsPaymentApprovalsWorkflowEnabled(VAR Payment: Record "Payment1"): Boolean
    begin
        EXIT(WorkFlowManagement.CanExecuteWorkflow(Payment, WorkflowEventHandling.RunWorkflowOnSendPaymentForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendPaymentForApproval(VAR Payment: Record "Payment1")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelPaymentApprovalRequest(VAR Payment: Record "Payment1")
    begin
    end;
}