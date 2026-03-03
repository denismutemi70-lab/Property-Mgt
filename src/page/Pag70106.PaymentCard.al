page 70106 "Payment Card"
{
    ApplicationArea = All;
    Caption = 'Payment Card';
    PageType = Card;
    SourceTable = Payment1;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Receiving Bank"; Rec."Receiving Bank")
                {
                    ToolTip = 'Specifies the value of the Receiving Bank field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field(Currency; Rec.Currency)
                {
                    ToolTip = 'Specifies the value of the Currency field.', Comment = '%';
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ToolTip = 'Specifies the value of the Total Amount field.', Comment = '%';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the value of the Customer No. field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
            }
            part(PVLines; "Payment Line")
            {
                SubPageLink = "Document No." = field("No.");
                ApplicationArea = Basic, Suite;
            }

        }
    }
    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("Post")
                {
                    ApplicationArea = All;
                    Image = Process;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Caption = 'Post';
                    Visible = Rec.Status = Rec.Status::Approved;
                    trigger OnAction()
                    begin
                        //call posting procedure
                    end;
                }
                action("Reopen")
                {
                    ApplicationArea = All;
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    visible = Rec.Status = Rec.Status::Approved;
                    ToolTip = 'Executes the Reopen action';
                    Caption = 'Reopen';

                    trigger OnAction()
                    var
                        Text001: label 'Are you sure you want to Reopen %1?';
                        Text002: label 'Successfully reopened.';
                    begin
                        if Confirm(Text001, false, Rec."No.") then begin
                            Rec.Status := Rec.Status::Open;
                            if Rec.Modify() then
                                Message(Text002)
                            else
                                Error('Unable to reopen %1', Rec."No.");
                        end;
                    end;
                }

            }
            group(Approvals)
            {
                Caption = 'Approvals';
                action("Send Approval Request")
                {
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Send Approval Request action';
                    ApplicationArea = All;
                    visible = (Rec.Status = Rec.Status::Open);
                    Caption = 'Send Approval Request';

                    trigger OnAction()
                    var
                        Text001: label 'Are you sure you want to send %1 for approval?';
                    begin
                        if Confirm(Text001, false, Rec."No.") then begin
                            if ApprovalsMgmt.PaymentApprovalsWorkflowEnabled(Rec) then
                                ApprovalsMgmt.OnSendPaymentForApproval(Rec)
                            else
                                Error('Workflow is not enabled for Payment approval.');
                        end;
                    end;
                }
                action("Cancel Approval Request")
                {
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Cancel Approval Request action';
                    ApplicationArea = All;
                    visible = (Rec.Status = Rec.Status::"Pending Approval");
                    Caption = 'Cancel Approval Request';

                    trigger OnAction()
                    var
                        Text001: label 'Are you sure you want to cancel approval request for %1?';
                    begin
                        if Confirm(Text001, false, Rec."No.") then
                            ApprovalsMgmt.OnCancelPaymentApprovalRequest(Rec)
                        else
                            Error('Unable to cancel approval request for %1', Rec."No.");
                    end;
                }

                group(Approval)
                {
                    Caption = 'Approval';
                    action(Approve)
                    {
                        ApplicationArea = Suite;
                        Caption = 'Approve';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        PromotedIsBig = true;
                        PromotedOnly = true;
                        ToolTip = 'Approve the requested changes.';

                        trigger OnAction()
                        var
                            ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        begin
                            ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                        end;
                    }
                    action(Reject)
                    {
                        ApplicationArea = Suite;
                        Caption = 'Reject';
                        Image = Reject;
                        Promoted = true;
                        PromotedCategory = Category4;
                        PromotedIsBig = true;
                        PromotedOnly = true;
                        ToolTip = 'Reject the requested changes.';
                        Visible = Rec.Status = Rec.Status::"Pending Approval";

                        trigger OnAction()
                        var
                            ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        begin
                            ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                        end;
                    }
                    action(Delegate)
                    {
                        ApplicationArea = Suite;
                        Caption = 'Delegate';
                        Image = Delegate;
                        Promoted = true;
                        PromotedCategory = Category4;
                        PromotedOnly = true;
                        ToolTip = 'Delegate the requested changes to the substitute approver.';
                        Visible = Rec.Status = Rec.Status::"Pending Approval";
                        trigger OnAction()
                        var
                            ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        begin
                            ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                        end;
                    }
                }
                action("View Approvals")
                {
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the View Approvals action';
                    ApplicationArea = All;
                    Caption = 'View Approvals';
                    trigger OnAction()
                    var
                        DocType: Enum "Approval Document Type";
                        ApprovalEntries: Page "Approval Entries";
                        ApprovalEntrysRec: Record "Approval Entry";
                    begin
                        ApprovalEntrysRec.Reset();
                        ApprovalEntrysRec.SetRange("Document No.", Rec."No.");
                        ApprovalEntries.SetTableView(ApprovalEntrysRec);
                        ApprovalEntries.Run;
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Document Type" := Rec."Document Type"::Receipt;
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt. Pro";
        ApprovalsMgmtSta: Codeunit "Approvals Mgmt.";

}
