namespace GetUse.Academy.Bookstore.Interface;

codeunit 50111 "Book Type Paperback Impl." implements "Book Type Process"
{
    procedure StartDeployBook()
    begin
        Message('Print on demand');
    end;

    procedure StartDeliverBook()
    begin
        Message('Mit DPD versenden');
    end;
}