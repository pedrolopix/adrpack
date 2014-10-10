unit fVCLMainForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYModuleManager, uHYIntf, ComCtrls, ToolWin, Menus, uHYUserInterface,
  uHYStdVCLUI, ActnList, ImgList, ExtCtrls, StdCtrls, fBaseMainForm,
  uHYPluginControlsRepository;

type
  TVCLMainForm = class(TBaseMainForm)
    MainMenu: TMainMenu;
    File1: TMenuItem;
    Exit1: TMenuItem;
    Help1: TMenuItem;
    About1: TMenuItem;
    Contents1: TMenuItem;
    ToolBar1: TToolBar;
    HYStdVCLMenuController1: THYStdVCLMenuController;
    HYStdVCLToolbarController1: THYStdVCLToolbarController;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    MainPanel: TPanel;
    ToolButton4: TToolButton;
    cbPlugins: TComboBox;
    ToolButton5: TToolButton;
    StatusBar: TStatusBar;
    HYPluginControlsRepository1: THYPluginControlsRepository;
  private
    { Private declarations }

  protected
    { Overrides }
    procedure AddPluginName(const aName : string); override;
    function GetSelectedPluginName : string; override;

  public
    { Public declarations }
  end;

var
  VCLMainForm: TVCLMainForm;

implementation

uses
  ShellAPI;

{$R *.dfm}

{ TVCLMainForm }

procedure TVCLMainForm.AddPluginName(const aName: string);
begin
  cbPlugins.Items.Add(aName);
end;

function TVCLMainForm.GetSelectedPluginName: string;
begin
  result := cbPlugins.Text;
end;

end.
