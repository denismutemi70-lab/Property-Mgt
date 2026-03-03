codeunit 70100 "Workflow Event Handling -Pr"
{
    var
        WorkFlowManagement: Codeunit "Workflow Management";
        WorkflowEvent: Codeunit "Workflow Event Handling";
        PropertySendApprovalTxt: Label 'An approval request for Property is requested';
        PropertyCancelApprovalTxt: Label 'An approval request for Property is canceled';

        //Payment
        PaymentSendApprovalTxt: Label 'An approval request for Payment is requested';
        PaymentCancelApprovalTxt: Label 'An approval request for Payment is canceled';

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', true, true)]
    local procedure OnAddWorkflowEventsToLibrary()
    begin
        //Property
        WorkflowEvent.AddEventToLibrary(RunWorkflowOnSendPropertyForApprovalCode, Database::Property, PropertySendApprovalTxt, 0, FALSE);
        WorkflowEvent.AddEventToLibrary(RunWorkflowOnCancelPropertyApprovalRequestCode, Database::Property, PropertyCancelApprovalTxt, 0, FALSE);

        //payment
        WorkflowEvent.AddEventToLibrary(RunWorkflowOnSendPaymentForApprovalCode, Database::Payment1, PaymentSendApprovalTxt, 0, FALSE);
        WorkflowEvent.AddEventToLibrary(RunWorkflowOnCancelPaymentApprovalRequestCode, Database::Payment1, PaymentCancelApprovalTxt, 0, FALSE);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowTableRelationsToLibrary', '', false, false)]
    local procedure AddWorkflowWebhookTableRelationsToLibrary()
    var
        ApprovalEntry: Record "Approval Entry";
        WorkflowSetup: Codeunit "Workflow Setup";
    begin
        WorkflowSetup.InsertTableRelation(Database::"Property", 0, DATABASE::"Approval Entry", ApprovalEntry.FieldNo("Record ID to Approve"));
        //payment
        WorkflowSetup.InsertTableRelation(Database::"Payment1", 0, DATABASE::"Approval Entry", ApprovalEntry.FieldNo("Record ID to Approve"));
    end;


    //property
    procedure RunWorkflowOnSendPropertyForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendPropertyForApproval'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Pro", 'OnSendPropertyForApproval', '', false, false)]
    procedure RunWorkflowOnSendPropertyForApproval(VAR Property: Record "Property")
    var
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendPropertyForApprovalCode(), Property);
    end;

    procedure RunWorkflowOnCancelPropertyApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelPropertyApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Pro", 'OnCancelPropertyApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelPropertyApprovalRequest(VAR Property: Record "Property")
    var
        PropertyRec: Record "Property";
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelPropertyApprovalRequestCode(), Property);
        PropertyRec.Reset();
        PropertyRec.SetRange("No.", Property."No.");
        if PropertyRec.FindFirst() then begin
            PropertyRec.Status := PropertyRec.Status::Open;
            PropertyRec.Modify();
        end;
    end;

    //payment
    procedure RunWorkflowOnSendPaymentForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendPaymentForApproval'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Pro", 'OnSendPaymentForApproval', '', false, false)]
    procedure RunWorkflowOnSendPaymentForApproval(VAR Payment: Record "Payment1")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendPaymentForApprovalCode(), Payment);
    end;

    procedure RunWorkflowOnCancelPaymentApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelPaymentApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Pro", 'OnCancelPaymentApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelPaymentApprovalRequest(VAR Payment: Record "Payment1")
    var
        PaymentRec: Record "Payment1";
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelPaymentApprovalRequestCode(), Payment);
        PaymentRec.Reset();
        PaymentRec.SetRange("No.", Payment."No.");
        if PaymentRec.FindFirst() then begin
            PaymentRec.Status := PaymentRec.Status::Open;
            PaymentRec.Modify();
        end;
    end;
}