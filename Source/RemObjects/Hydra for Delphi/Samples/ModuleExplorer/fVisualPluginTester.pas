unit fVisualPluginTester;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fPluginTester, uHYIntf, uHYModuleManager, ExtCtrls, StdCtrls;

type
  { TVisualPluginTester }
  TVisualPluginTester = class(TPluginTester)
  private
    fVisualPlugin : IHYVisualPlugin;
    
  public
    constructor Create(aModuleManager : THYModuleManager; const aPluginName : string); override;
    destructor Destroy; override;
  end;

var
  VisualPluginTester: TVisualPluginTester;

implementation

{$R *.dfm}

{ TVisualPluginTester }

constructor TVisualPluginTester.Create(aModuleManager: THYModuleManager;
  const aPluginName: string);
begin
  inherited;

  aModuleManager.CreateVisualPlugin(aPluginName, fVisualPLugin);
  fVisualPlugin.ShowParented(pMain);
end;

destructor TVisualPluginTester.Destroy;
begin
  fVisualPlugin := NIL;
  inherited;
end;

end.
