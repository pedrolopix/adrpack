unit fPluginTester;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, uHYIntf, uHYModuleManager, uHYPluginFactories, StdCtrls;

type
  TPluginTester = class(TForm)
    pInfo: TPanel;
    pMain: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    modName: TEdit;
    modVersion: TEdit;
    modUserData: TEdit;
    modPrivilege: TEdit;
    modDescription: TMemo;
  private
    fPluginName: string;
    fModuleManager: THYModuleManager;
    fPluginDescriptor: THYPluginDescriptor;

  public
    constructor Create(aModuleManager : THYModuleManager; const aPluginName : string); reintroduce; virtual;
    destructor Destroy; override;

    property ModuleManager : THYModuleManager read fModuleManager;
    property PluginName : string read fPluginName;
    property Descriptor : THYPluginDescriptor read fPluginDescriptor;
  end;

  TPluginTesterClass = class of TPluginTester;

var
  PluginTester: TPluginTester;

procedure TestPlugin(aPluginTesterClass : TPluginTesterClass; aModuleManager : THYModuleManager; const aPluginName : string);

implementation

procedure TestPlugin(aPluginTesterClass : TPluginTesterClass; aModuleManager : THYModuleManager; const aPluginName : string);
begin
  with aPluginTesterClass.Create(aModuleManager, aPluginName) do try
    ShowModal;
  finally
    Release;
  end;
end;

{$R *.dfm}

{ TPluginTester }

constructor TPluginTester.Create(aModuleManager: THYModuleManager;
  const aPluginName: string);
begin
  inherited Create(NIL);

  fModuleManager := aModuleManager;
  fPluginName := aPluginName;
  fPluginDescriptor := aModuleManager.PluginDescriptorByName(aPluginName); 

  Caption := Caption+' - '+aPluginName;

  // Displays the plugin info

  modName.Text := fPluginDescriptor.Name;
  modDescription.Lines.Text := fPluginDescriptor.Description;
  modVersion.Text := Format('%d.%d', [fPluginDescriptor.MajorVersion, fPluginDescriptor.MinorVersion]);
  modUserData.Text := fPluginDescriptor.UserData;
  modPrivilege.Text := fPluginDescriptor.RequiredPrivilege;
end;

destructor TPluginTester.Destroy;
begin
  inherited;
end;

end.
