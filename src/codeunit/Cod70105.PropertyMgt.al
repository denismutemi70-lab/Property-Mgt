codeunit 70105 "Property Mgt"
{

    procedure SendNotification(var AllocatedUnit: Record "Allocated Units"; CustNo: Code[20]): Boolean
    var
        Property: Record Property;
        Customeer: Record Customer;
        EmailBody: Text;
        EmailMessage: Codeunit "Email Message";
        Recipient: List of [Text];
        Subject: Text;
        Email: Codeunit Email;
    begin
        if Property.Get(AllocatedUnit."Property Code") and Customeer.Get(CustNo) then begin
            EmailBody := 'Dear ' + Customeer.Name + ',<br/><br/>';
            EmailBody += 'The following property unit has been allocated to you:<br/><br/>';
            EmailBody += '<strong>Property:</strong> ' + Property.Name + '<br/>';
            EmailBody += '<strong>Unit Name:</strong> ' + AllocatedUnit."Unit Name" + '<br/>';
            EmailBody += '<strong>Unit Rate:</strong> ' + Format(AllocatedUnit."Unit Rate") + '<br/>';
            EmailBody += '<strong>Contract Start Date:</strong> ' + Format(AllocatedUnit."Contract Start Date", 0, '<Day,2>/<Month,2>/<Year4>') + '<br/>';
            EmailBody += '<strong>Contract End Date:</strong> ' + Format(AllocatedUnit."Contract End Date", 0, '<Day,2>/<Month,2>/<Year4>') + '<br/><br/>';
            EmailBody += 'Please contact us if you have any questions.<br/><br/>';
            EmailBody += 'Best regards,<br/>Property Management Team';

            Subject := 'New Property Unit Allocation - ' + AllocatedUnit."Unit Name";
            Recipient.Add(Customeer."E-mail");
            EmailMessage.Create(Recipient, Subject, EmailBody, true);
            if Email.Send(EmailMessage) then
                exit(true)
            else
                exit(false);
        end else
            exit(false);

    end;


    procedure AllocatUnit(var Allocated: Record "Allocated Units"): Boolean
    var
        PropertyUnit: Record "Propery Units";
    begin
        if PropertyUnit.Get(Allocated."Property Code", Allocated."Unit Code") then begin
            PropertyUnit.Allocated := true;
            if PropertyUnit.Modify() then
                exit(true)
            else
                exit(false);
        end else
            exit(false);
    end;

    procedure UnallocatUnit(var Allocated: Record "Allocated Units"): Boolean
    var
        PropertyUnit: Record "Propery Units";
    begin
        if PropertyUnit.Get(Allocated."Property Code", Allocated."Unit Code") then begin
            PropertyUnit.Allocated := false;
            if PropertyUnit.Modify() then
                exit(true)
            else
                exit(false);
        end else
            exit(false);
    end;

    procedure PopulatePaymentLines(CustomerNo: Code[20]; DocNo: Code[20])
    var
        AllocatedUnits: Record "Allocated Units";
        PaymentLine: Record "Payment Line1";
        LineNo: Integer;
        PaymentHeader: Record Payment1;
        Property: Record Property;
    begin
        LineNo := 0;
        PaymentLine.Reset();
        PaymentLine.SetRange("Document No.", DocNo);
        If PaymentLine.FindFirst() then
            PaymentLine.DeleteAll();

        AllocatedUnits.Reset();
        AllocatedUnits.SetRange("Document No.", CustomerNo);
        if AllocatedUnits.FindSet() then begin
            repeat
                LineNo := LineNo + 10000;
                PaymentLine.init();
                PaymentLine."Document No." := DocNo;
                PaymentLine."Line No." := LineNo;
                if PaymentHeader.Get(DocNo) then begin
                    if PaymentHeader."Document Type" = PaymentHeader."Document Type"::Invoice then
                        PaymentLine.Description := 'Invoice for ' + AllocatedUnits."Unit Name"
                    else
                        PaymentLine.Description := 'Payment for ' + AllocatedUnits."Unit Name";
                end;
                PaymentLine."Total Amount" := AllocatedUnits."Unit Rate";
                if Property.Get(AllocatedUnits."Property Code") then
                    PaymentLine."Unit Type" := Property.Type;
                PaymentLine.Insert();
            Until AllocatedUnits.Next() = 0;
        end;
    end;


    procedure PostInvoice(var Payment: Record "Payment1"): Boolean
    var
        PaymentLines: Record "Payment Line1";
        GeneJornalBatch: Record "Gen. Journal Batch";
        GnJTemplateName: code[10];
        GenJourLine: Record "Gen. Journal Line";
        GenJpost: Codeunit "Gen. Jnl.-Post Batch";
        BatchName: Code[10];
        LineNo: Integer;
        Contract: Record Contract;
        Customer: Record Customer;
    begin
        LineNo := 10000;
        if PropertyMgtSetup.Get() then;
        PropertyMgtSetup.TestField("Invoice Template");
        if Customer.Get(Payment."Customer No.") then begin
            Customer.TestField("Contract Type");
            if Contract.Get(Customer."Contract Type") then
                Contract.TestField("Revenue Account")
            else
                Error('No contract found for the customer');
        end;

        BatchName := CopyStr(Payment."No.", 1, 10);
        if GeneJornalBatch.Get(PropertyMgtSetup."Invoice Template", BatchName) then
            GeneJornalBatch.Delete();
        GeneJornalBatch.Init();
        GeneJornalBatch."Journal Template Name" := PropertyMgtSetup."Invoice Template";
        GeneJornalBatch.Name := BatchName;
        GeneJornalBatch.Insert();

        PaymentLines.Reset();
        PaymentLines.SetRange("Document No.", Payment."No.");
        if PaymentLines.FindSet() then begin
            repeat
                GenJourLine.Init();
                GenJourLine."Journal Template Name" := PropertyMgtSetup."Invoice Template";
                GenJourLine."Journal Batch Name" := BatchName;
                GenJourLine."Line No." := LineNo;
                GenJourLine."Document No." := Payment."No.";
                GenJourLine."Posting Date" := Payment."Posting Date";
                GenJourLine."Account Type" := GenJourLine."Account Type"::Customer;
                GenJourLine.Validate("Account No.", Payment."Customer No.");
                GenJourLine."Description" := PaymentLines.Description;
                GenJourLine.Validate("Amount", PaymentLines."Total Amount");
                GenJourLine.Validate("Currency Code", Payment."Currency");
                GenJourLine.Validate("Shortcut Dimension 1 Code", PaymentLines."Global Dimension 1 Code");
                GenJourLine.Validate("Shortcut Dimension 2 Code", PaymentLines."Global Dimension 2 Code");
                if PaymentLines."Total Amount" <> 0 then
                    GenJourLine.Insert();

                GenJourLine.Init();
                GenJourLine."Journal Template Name" := PropertyMgtSetup."Invoice Template";
                GenJourLine."Journal Batch Name" := BatchName;
                GenJourLine."Line No." := LineNo;
                GenJourLine."Document No." := Payment."No.";
                GenJourLine."Posting Date" := Payment."Posting Date";
                GenJourLine."Account Type" := GenJourLine."Account Type"::"G/L Account";
                GenJourLine.Validate("Account No.", Contract."Revenue Account");
                GenJourLine."Description" := PaymentLines.Description;
                GenJourLine.Validate("Amount", -PaymentLines."Total Amount");
                GenJourLine.Validate("Currency Code", Payment."Currency");
                GenJourLine.Validate("Shortcut Dimension 1 Code", PaymentLines."Global Dimension 1 Code");
                GenJourLine.Validate("Shortcut Dimension 2 Code", PaymentLines."Global Dimension 2 Code");
                if PaymentLines."Total Amount" <> 0 then
                    GenJourLine.Insert();

                LineNo := LineNo + 10000;
            until PaymentLines.Next() = 0;
        end;
        Codeunit.Run(Codeunit::"Gen. Jnl.-Post Batch", GenJourLine);
        Payment.Posted := true;
        if Payment.Modify() then
            exit(true)
        else
            exit(false);
    end;

    var
        PropertyMgtSetup: Record "Property Management Setup";
}
