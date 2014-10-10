unit uESPConfigureForm;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, uESPConfig, Spin, ExtCtrls, Grids,
  ValEdit;

type
  TESPConfigureForm = class(TForm)
    PageControl: TPageControl;
    tsOptions: TTabSheet;
    OK: TBitBtn;
    Image2: TImage;
    ServerImage: TImage;
    Label1: TLabel;
    sePort: TSpinEdit;
    cbStartAtStarup: TCheckBox;
    cbStartMinimized: TCheckBox;
    Bevel1: TBevel;
    Label4: TLabel;
    Bevel2: TBevel;
    Label5: TLabel;
    Label2: TLabel;
    seFlushCount: TSpinEdit;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    cbEnableLog: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure OKClick(Sender: TObject);
  private
    fConfig: TESPConfig;
    procedure SetConfig(const Value: TESPConfig);

  public
    constructor Create(anESPConfig: TESPConfig); reintroduce;

    property Config: TESPConfig read fConfig write SetConfig;
  end;

var
  ESPConfigureForm: TESPConfigureForm;

implementation

{$R *.dfm}

constructor TESPConfigureForm.Create(anESPConfig: TESPConfig);
begin
  if not Assigned(anESPConfig) then Abort;

  inherited Create(nil);

  Config := anESPConfig;
end;

procedure TESPConfigureForm.SetConfig(const Value: TESPConfig);
begin
  fConfig := Value;

  cbStartAtStarup.Checked := fConfig.StartAtStartup;
  cbStartMinimized.Checked := fConfig.StartMinimized;
  sePort.Value := fConfig.Port;
  cbEnableLog.Checked := fConfig.EnableLog;
  seFlushCount.Value := fConfig.FlushAt;
end;

procedure TESPConfigureForm.FormCreate(Sender: TObject);
begin
  PageControl.ActivePageIndex := 0;
  ServerImage.Picture.Assign(Application.MainForm.Icon);
  Icon.Assign(Application.MainForm.Icon);
end;

procedure TESPConfigureForm.OKClick(Sender: TObject);
begin
  fConfig.StartAtStartup := cbStartAtStarup.Checked;
  fConfig.StartMinimized := cbStartMinimized.Checked;
  fConfig.Port := sePort.Value;
  fConfig.EnableLog := cbEnableLog.Checked;
  fConfig.FlushAt := seFlushCount.Value;
end;

end.

