program RoFiles;

uses
  uROCOMInit,
  Forms,
  RoFilesForm in 'RoFilesForm.pas' {RoFileTestForm},
  RoFiles_Intf in 'RoFiles_Intf.pas',
  RoFiles_Invk in 'RoFiles_Invk.pas',
  ROFiles_Impl in 'ROFiles_Impl.pas',
  ROFile1_Impl in 'ROFile1_Impl.pas',
  ServiceCgUpdate_Impl in 'ServiceCgUpdate_Impl.pas',
  cgcrc32 in 'cgcrc32.pas';

{#ROGEN:RoFiles.rodl} // RemObjects: Careful, do not remove!
{$R RODLFile.res}

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TRoFileTestForm, RoFileTestForm);
  Application.Run;
end.

