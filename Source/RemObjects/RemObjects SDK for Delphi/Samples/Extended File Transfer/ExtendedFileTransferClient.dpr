program ExtendedFileTransferClient;

uses
//  uROComInit,
  Forms,
  ExtendedFileTransferClientMain in 'ExtendedFileTransferClientMain.pas' {ExtendedFileTransferClientMainForm},
  ExtendedFileTransferClientUploadThread in 'ExtendedFileTransferClientUploadThread.pas',
  ExtendedFileTransferClientDownloadThread in 'ExtendedFileTransferClientDownloadThread.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Extended File Transfer Client';
  Application.CreateForm(TExtendedFileTransferClientMainForm, ExtendedFileTransferClientMainForm);
  Application.Run;
end.
