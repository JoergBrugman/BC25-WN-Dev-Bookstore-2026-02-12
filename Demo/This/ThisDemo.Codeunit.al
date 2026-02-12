namespace GetUse.Academy.Bookstore.Demo.This;

codeunit 50101 "This-Demo"
{
    trigger OnRun()
    begin
        SetStateVar('Level 1');
        Message('In ursprünglicher CU: %1', GetStateVar());
        CallThisProcedure(this);
        Message('In ursprünglicher CU: %1', GetStateVar());
        ThisDemoClient.ThisClientProcedure(this);
        Message('In ursprünglicher CU: %1', GetStateVar());
    end;

    procedure SetStateVar(Txt: Text)
    begin
        StateVar := Txt;
    end;

    procedure GetStateVar(): Text
    var
        StateVar: Text;
    begin
        StateVar := 'XXX';
        exit(this.StateVar);
    end;

    local procedure CallThisProcedure(ThisDemo: Codeunit "This-Demo")
    begin
        Message('In Referenz-CU: %1', ThisDemo.GetStateVar());
        ThisDemo.SetStateVar('Level 2');
        Message('In Referenz-CU: %1', ThisDemo.GetStateVar());
    end;

    var
        ThisDemoClient: Codeunit "This-Demo Client";
        StateVar: Text;
}