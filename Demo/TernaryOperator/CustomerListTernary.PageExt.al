namespace GetUse.Academy.Bookstore.Demo.TernaryOperator;
using Microsoft.Sales.Customer;

pageextension 50101 "Customer List Ternary" extends "Customer List"
{
    layout
    {
        modify("Balance (LCY)")
        {
            StyleExpr = BalanceStyleEpr;
        }
    }

    trigger OnAfterGetRecord()
    begin
        BalanceStyleEpr := Rec."Balance (LCY)" > 0
            ? Format(PageStyle::Favorable)
            : Format(PageStyle::None);
    end;

    var
        BalanceStyleEpr: Text;
}