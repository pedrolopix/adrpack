program BabelFish;

uses
  Forms,
  BabelFishMain in 'BabelFishMain.pas' {BabelFishMainForm},
  BabelFishImportedService in 'BabelFishImportedService.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'RO Babelfish Client';
  Application.CreateForm(TBabelFishMainForm, BabelFishMainForm);
  Application.Run;
end.
