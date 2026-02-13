namespace GetUse.Academy.Bookstore.ExternalFileStorage;
using System.ExternalFileStorage;
using System.IO;

page 50103 "External File Storage"
{
    Caption = 'WN BC 26 External File Storage';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;

    actions
    {
        area(Processing)
        {
            action(ExportToFileStorage)
            {
                Caption = 'Export to File Storage';
                Image = Export;
                ToolTip = 'Executes the Export to File Storage action.';

                trigger OnAction()
                var
                    ExternalFileStorage: Codeunit "External File Storage";
                    FileManagement: Codeunit "File Management";
                    FileName, NameOnly, Extension, FilePath : Text;

                    InStr: InStream;
                begin
                    if not UploadIntoStream('Select File', '', 'All Files (*.*)|*.*', FileName, InStr) then
                        exit;
                    NameOnly := FileManagement.GetFileNameWithoutExtension(FileName);
                    Extension := FileManagement.GetExtension(FileName);
                    ExternalFileStorage.Initialize(Enum::"File Scenario"::WhatsNewBC26);
                    FilePath := ExternalFileStorage.SaveFile('', NameOnly, Extension, 'Save as');
                    ExternalFileStorage.CreateFile(FilePath, InStr)

                end;

            }
        }
        area(Navigation)
        {
            action(FileAccouts)
            {
                Caption = 'File Accounts';
                Image = Account;
                ToolTip = 'Executes the File Accounts action.';
                RunObject = page "File Accounts";
            }
        }
        area(Promoted)
        {
            actionref(ExportToFileStorage_Promoted; ExportToFileStorage) { }
            actionref(FileAccouts_Promoted; FileAccouts) { }
        }
    }
}