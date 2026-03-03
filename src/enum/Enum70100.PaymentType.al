enum 70100 "Payment Type"
{
    Extensible = true;
    
    value(0; "")
    {
        Caption = '';
    }
    value(1; Invoice)
    {
        Caption = 'Invoice';
    }
    value(2; Receipt)
    {
        Caption = 'Receipt';
    }
}
