page 70101 "Property Card"
{
    ApplicationArea = All;
    Caption = 'Property Card';
    PageType = Card;
    SourceTable = Property;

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
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                    ShowMandatory = true;
                }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                    ShowMandatory = true;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
            }
            part("Property Units List part"; "Property Units List part")
            {
                Caption = 'Property Units';
                SubPageLink = "Document No." = field("No.");
            }

        }

    }
    actions
    {
        area(Processing)
        {
            group(SendApproval)
            {
                caption = 'Send Approval';
                action(Submit)
                {
                    Caption = 'Submit Approval request';
                    Enabled = Rec.Status = Rec.Status::Open;
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction()
                    begin
                        if Confirm('Are you sure you want to submit the approval request?', false) then begin
                            if ApprovalsMgmt.PropertyApprovalsWorkflowEnabled(Rec) then
                                ApprovalsMgmt.OnSendPropertyForApproval(Rec)
                            else
                                Error('Workflow is not enabled for Property approval.');
                        end;
                    end;
                }
                action(Cancel)
                {
                    Caption = 'Cancel Approval request';
                    Enabled = Rec.Status = Rec.Status::"Pending Approval";
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction()
                    begin
                        if Confirm('Are you sure you want to cancel the approval request?', false) then begin
                            ApprovalsMgmt.OnCancelPropertyApprovalRequest(Rec)
                        end;
                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    Caption = 'Approve';
                    Enabled = Rec.Status = Rec.Status::"Pending Approval";
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction()
                    begin
                        if Confirm('Are you sure you want to approve this request?', false) then begin
                            ApprovalsMgmtSta.ApproveRecordApprovalRequest(Rec.RecordId);
                        end;
                    end;
                }
                action(Reject)
                {
                    Caption = 'Reject';
                    Enabled = Rec.Status = Rec.Status::"Pending Approval";
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction()
                    begin
                        if Confirm('Are you sure you want to reject this request?', false) then begin
                            ApprovalsMgmtSta.RejectRecordApprovalRequest(Rec.RecordId);
                        end;
                    end;
                }
                action(Delgate)
                {
                    Caption = 'Delegate Approval';
                    Enabled = Rec.Status = Rec.Status::"Pending Approval";
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction()
                    begin
                        if Confirm('Are you sure you want to delegate this request?', false) then begin
                            ApprovalsMgmtSta.DelegateRecordApprovalRequest(Rec.RecordId);
                        end;
                    end;
                }
                action(ApprovalRequest)
                {
                    Caption = 'Approval Request';
                    Enabled = Rec.Status = Rec.Status::"Pending Approval";
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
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

                action(Export)
                {
                    ApplicationArea = All;
                    Image = ImportExcel;
                    Enabled = Rec.Status = Rec.Status::Open;                  
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Caption = 'Import/Export Property Units';
                    trigger OnAction()
                    var
                        ImportPropertyUnits: XmlPort "Import Units";
                        Template: XmlPort "Export Units";
                        Choice: Integer;
                        Options: Label 'Import Property Units,Download Property Units Template';
                    begin
                        Choice := StrMenu(Options, 1, 'Please choose an Option');
                        case
                        Choice of
                            1:
                                begin
                                    Commit();
                                    Clear(ImportPropertyUnits);
                                    ImportPropertyUnits.GetHeader(Rec);
                                    ImportPropertyUnits.Run();
                                end;
                            2:
                                begin
                                    Clear(Template);
                                    Template.GetHeader(Rec);
                                    Template.Run();
                                end;
                        end;
                    end;
                }
            }
        }
    }
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt. Pro";
        ApprovalsMgmtSta: Codeunit "Approvals Mgmt.";
}
