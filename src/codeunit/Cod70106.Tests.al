codeunit 70107 "Simple Sales Tests"
{
    Subtype = Test;
    TestPermissions = Disabled;


    [Test]
    procedure TestCustomerNameMustNotBeBlank()
    var
        Customer: Record Customer;
    begin
        Customer.Init();
        Customer."No." := 'TEST-001';
        asserterror Customer.Validate(Name, '');
    end;

    [Test]
    procedure TestSalesHeaderDocumentTypeIsOrder()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
    begin
        Customer.Init();
        Customer."No." := 'TC-001';
        Customer.Name := 'Test Customer';
        Customer.Insert(false);

        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader."No." := 'SO-TEST-001';
        SalesHeader.Validate("Sell-to Customer No.", Customer."No.");
        SalesHeader.Insert(false);

        // [THEN] Document Type is Order
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            Error('Document Type should be Order but was %1', SalesHeader."Document Type");

        // Cleanup
        SalesHeader.Delete(false);
        Customer.Delete(false);
    end;

    [Test]
    procedure TestSalesLineAmountCalculation()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Item: Record Item;
        ExpectedAmount: Decimal;
    begin
        Customer.Init();
        Customer."No." := 'TC-002';
        Customer.Name := 'Test Customer 2';
        Customer.Insert(false);

        Item.Init();
        Item."No." := 'ITEM-001';
        Item.Description := 'Test Item';
        Item."Unit Price" := 50;
        Item.Insert(false);

        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader."No." := 'SO-TEST-002';
        SalesHeader."Sell-to Customer No." := Customer."No.";
        SalesHeader.Insert(false);

        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := 10000;
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := Item."No.";
        SalesLine.Quantity := 3;
        SalesLine."Unit Price" := 50;
        SalesLine.Amount := SalesLine.Quantity * SalesLine."Unit Price";
        SalesLine.Insert(false);

        ExpectedAmount := 3 * 50;
        if SalesLine.Amount <> ExpectedAmount then
            Error('Expected Amount %1 but got %2', ExpectedAmount, SalesLine.Amount);

        SalesLine.Delete(false);
        SalesHeader.Delete(false);
        Item.Delete(false);
        Customer.Delete(false);
    end;



    [Test]
    procedure TestItemUnitPriceCannotBeNegative()
    var
        Item: Record Item;
    begin

        Item.Init();
        Item."No." := 'ITEM-NEG';
        Item.Description := 'Test Item';
        Item.Insert(false);

        asserterror Item.Validate("Unit Price", -10);

        // Cleanup
        Item.Delete(false);
    end;

    [Test]
    procedure TestCustomerBlockedCannotBeUsedOnSalesOrder()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
    begin

        Customer.Init();
        Customer."No." := 'TC-BLOCKED';
        Customer.Name := 'Blocked Customer';
        Customer.Blocked := Customer.Blocked::All;
        Customer.Insert();

        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader."No." := 'SO-BLOCKED';

        asserterror SalesHeader.Validate("Sell-to Customer No.", Customer."No.");

        Customer.Delete(false);
    end;



    [Test]
    procedure TestCustomerIsCreatedSuccessfully()
    var
        Customer: Record Customer;
    begin
        Customer.Init();
        Customer."No." := 'TC-NEW';
        Customer.Name := 'New Test Customer';
        Customer."E-Mail" := 'test@example.com';
        Customer.Insert(false);

        Customer.Reset();
        if not Customer.Get('TC-NEW') then
            Error('Customer TC-NEW should exist after being inserted.');

        if Customer.Name <> 'New Test Customer' then
            Error('Customer name mismatch. Expected: %1, Got: %2',
                'New Test Customer', Customer.Name);

        // Cleanup
        Customer.Delete();
    end;

    [Test]
    procedure TestSalesOrderCanBeCreatedAndDeleted()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
    begin
        Customer.Init();
        Customer."No." := 'TC-003';
        Customer.Name := 'Test Customer 3';
        Customer.Insert(false);

        // [WHEN] A Sales Order is created
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader."No." := 'SO-TEST-003';
        SalesHeader."Sell-to Customer No." := Customer."No.";
        SalesHeader.Insert();

        // [THEN] It exists
        if not SalesHeader.Get(SalesHeader."Document Type"::Order, 'SO-TEST-003') then
            Error('Sales Order SO-TEST-003 should exist.');

        // Cleanup
        SalesHeader.Delete();
        Customer.Delete();
    end;
}
