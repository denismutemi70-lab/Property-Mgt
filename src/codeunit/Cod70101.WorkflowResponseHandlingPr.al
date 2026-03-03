codeunit 70101 "Workflow Response Handling Pr"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAddWorkFlowResponsePredecessorsToLibrary', '', true, true)]
    local procedure OnAddWorkFlowResponsePredecessorsToLibrary(ResponseFunctionName: Code[128])
    var
        WorkFlowResponse: Codeunit "Workflow Response Handling";
        WorkflowEventHandling: Codeunit "Workflow Event Handling -Pr";
    begin
        case ResponseFunctionName of
            WorkFlowResponse.SetStatusToPendingApprovalCode:
                begin
                    //property
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendPropertyForApprovalCode());
                    //payment
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendPaymentForApprovalCode());
                end;
            WorkFlowResponse.CreateApprovalRequestsCode:
                begin
                    //property
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendPropertyForApprovalCode());
                    //payment
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendPaymentForApprovalCode());
                end;
            WorkFlowResponse.SendApprovalRequestForApprovalCode:
                begin
                    //property
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendPropertyForApprovalCode());
                    //payment
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendPaymentForApprovalCode());
                end;
            WorkFlowResponse.OpenDocumentCode:
                begin
                    //property
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelPropertyApprovalRequestCode());
                    //payment
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.OpenDocumentCode, WorkflowEventHandling.RunWorkflowOnCancelPaymentApprovalRequestCode());
                end;
            WorkFlowResponse.CancelAllApprovalRequestsCode:
                begin
                    //propery
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelPropertyApprovalRequestCode());
                    //payment
                    WorkFlowResponse.AddResponsePredecessor(WorkFlowResponse.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelPaymentApprovalRequestCode());
                end;
        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', true, true)]
    local procedure OnOpenDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        VarVariant: Variant;
        WorkflowResponses: Codeunit "Workflow Response pro";
    begin
        VarVariant := RecRef;
        case RecRef.Number of
            Database::Property:
                begin
                    Handled := true;
                end;
            Database::"Payment1":
                begin
                    Handled := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', true, true)]
    local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        WorkflowResponses: Codeunit "Workflow Response pro";
        VarVariant: Variant;
    begin
        VarVariant := RecRef;
        case RecRef.Number of
            Database::Property:
                begin
                    Handled := true;
                    WorkflowResponses.PropertyRelease(VarVariant);
                end;
            Database::"Payment1":
                begin
                    Handled := true;
                    WorkflowResponses.PaymentRelease(VarVariant);
                end;
        end;
    end;
}
