namespace GetUse.Academy.Bookstore.Demo.Resources;
using GetUse.Academy.Bookstore;
using Microsoft.Sales.Customer;

pageextension 50103 "Book List Resources Demo" extends "Book List"
{
    actions
    {
        addlast(Demo)
        {
            action(ResourcesListDemo)
            {
                Caption = 'Ressourcen auflisten';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the Ressouryce auflisten action.';

                trigger OnAction()
                var
                    ResourceList: List of [Text];
                    Txt: Text;
                    TxtBuilder: TextBuilder;
                begin
                    ResourceList := NavApp.ListResources();
                    foreach Txt in ResourceList do
                        TxtBuilder.AppendLine(Txt);
                    Message(TxtBuilder.ToText());
                end;
            }
            action(ResourceCSVDemo)
            {
                Caption = 'Resource CSV Demo';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the Resource CSV Demo action.';

                trigger OnAction()
                var
                    ResourceStream: InStream;
                    ValueText: Text;
                begin
                    NavApp.GetResource('ProgrammingLanguages.csv', ResourceStream);
                    while not ResourceStream.EOS do begin
                        ResourceStream.ReadText(ValueText);
                        Message(ValueText);
                    end;
                end;
            }
            action(ResourcePNGDemo)
            {
                Caption = 'Resource PNG Demo';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the Resource PNG Demo action.';

                trigger OnAction()
                var
                    Customer: Record Customer;
                    ResourceStream: InStream;
                begin
                    NavApp.GetResource('Dynamics_365_Business_Central_logo.png', ResourceStream);
                    Customer.Init();
                    Customer.Insert(true);
                    Customer.Image.ImportStream(ResourceStream, 'Demo Picture');
                    Customer.Modify();
                    Page.Run(Page::"Customer Card", Customer);
                end;
            }
        }
    }
}