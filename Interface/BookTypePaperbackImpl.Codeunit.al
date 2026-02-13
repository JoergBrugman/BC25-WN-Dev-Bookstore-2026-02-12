namespace GetUse.Academy.Bookstore.Interface;

codeunit 50111 "Book Type Paperback Impl." implements "Book Type Process V2"
{
    procedure StartDeployBook()
    begin
        Message('Print on demand');
    end;

    procedure StartDeliverBook()
    begin
        Message('Mit DPD versenden');
    end;

    procedure CheckPreCondition()
    begin
        Message('Das Buch kann weiterverarbeitet werden.');
    end;
}