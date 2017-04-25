program madExceptViewer;



uses
  madListHardware,
  madListProcesses,
  madListModules,
  madExcept,
  madLinkDisAsm,
  Forms,
  Windows,
  uMain in 'uMain.pas' {frmMadExceptViewer},
  uStrings in 'uStrings.pas',
  PBOnceOnly in 'PBOnceOnly.pas';

//{$R madExcept.res}
{$R *.res}

Const
  ProcessName = '{F90DC62E-1F08-4784-ABB1-2873202C3F24}';

begin
	If AlreadyRunning( ProcessName, TfrmMadExceptViewer ) Then
		Exit;
//  if (CreateMutex(nil, false, 'madExceptViewerRunOnceMutex') = 0) or
//	  (GetLastError=ERROR_ALREADY_EXISTS) then
//	 exit;
  Application.Initialize;
  Application.CreateForm(TfrmMadExceptViewer, frmMadExceptViewer);
  Application.Run;
end.
