unit fDXMainForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYModuleManager, fBaseMainForm, ImgList, ActnList, ExtCtrls,
  dxBar, uHYUserInterface, uHYDXUI, StdCtrls;

type
  TDXMainForm = class(TBaseMainForm)
    HYDXMenuController1: THYDXMenuController;
    HYDXToolbarController1: THYDXToolbarController;
    dxBarManager: TdxBarManager;
    Exit1: TdxBarButton;
    File1: TdxBarSubItem;
    Contents1: TdxBarButton;
    About1: TdxBarButton;
    Help1: TdxBarSubItem;
    dxBarButton1: TdxBarButton;
    dxBarButton2: TdxBarButton;
    dxBarButton3: TdxBarButton;
    cbPluginNames: TdxBarCombo;
    dxBarDockControl1: TdxBarDockControl;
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
  DXMainForm: TDXMainForm;

implementation

{$R *.dfm}

{ TDXMainForm }

procedure TDXMainForm.AddPluginName(const aName: string);
begin
  cbPluginNames.Items.Add(aName);
end;

function TDXMainForm.GetSelectedPluginName: string;
begin
  result := cbPluginNames.Text
end;

end.
