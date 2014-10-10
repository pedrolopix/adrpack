unit fNewWinEXEWizard;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - IDE Integration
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
  Dialogs, StdCtrls, Buttons, ExtCtrls, HTTPApp;

type
  TProjectOptions = record
    EmbeddResources: boolean;
    ProjectName,
    ProjectDir,
    ServerClassName,

    DMClassName,
    DMFileName,
    WHMClassName,
    WHMFileName,
    DefPageClassName,
    DefPageFileName : string;
  end;

  TNewWinEXEWizard = class(TForm)
    btn_Ok: TBitBtn;
    Button2: TBitBtn;
    GroupBox1: TGroupBox;
    cbServerClass: TComboBox;
    Label7: TLabel;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label1: TLabel;
    ePrjDir: TEdit;
    BitBtn1: TBitBtn;
    ePrjName: TEdit;
    eDMFilename: TEdit;
    eDMClassName: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    eWHMFilename: TEdit;
    Label6: TLabel;
    eWHMClassname: TEdit;
    Label8: TLabel;
    eDefPagefilename: TEdit;
    Label9: TLabel;
    eDefPageClassname: TEdit;
    Panel1: TPanel;
    rbInternalRes: TRadioButton;
    rbExternalRes: TRadioButton;
    GroupBox3: TGroupBox;
    Image2: TImage;
    Image1: TImage;
    Label10: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure eDMClassNameChange(Sender: TObject);
    procedure eWHMClassnameChange(Sender: TObject);
    procedure eDefPageClassnameChange(Sender: TObject);
  private
    function GetProjectOptions: TProjectOptions;

  public
    property ProjectOptions : TProjectOptions read GetProjectOptions;
  end;

var
  NewWinEXEWizard: TNewWinEXEWizard;

implementation

uses TypInfo, uESPCore, FileCtrl;

{$R *.dfm}

procedure TNewWinEXEWizard.FormCreate(Sender: TObject);
var i  : integer;
begin
  cbServerClass.Items.Clear;
  for i := 0 to GetESPServerClassCount-1 do begin

    cbServerClass.Items.Add(GetESPServerClass(i).ClassName);
  end;

  cbServerClass.ItemIndex := 0;
end;

procedure TNewWinEXEWizard.BitBtn1Click(Sender: TObject);
var dir : string;
begin
  dir := ePrjDir.Text;

  if SelectDirectory('Select Project Directory','', Dir)
    then ePrjDir.Text := Dir;
end;

function TNewWinEXEWizard.GetProjectOptions: TProjectOptions;
begin
  with result do begin

    EmbeddResources := rbInternalRes.Checked;
                     
    ProjectName := ChangeFileExt(ePrjName.Text, '');
    ProjectDir := IncludeTrailingPathDelimiter(ePrjDir.Text);
    ServerClassName := cbServerClass.Text;

    DMClassName := eDMClassName.Text;
    DMFileName := ChangeFileExt(eDMFilename.Text, '');
    WHMClassName := eWHMClassname.Text;
    WHMFileName := ChangeFileExt(eWHMFilename.Text, '');
    DefPageClassName := eDefPageClassname.Text;
    DefPageFileName := ChangeFileExt(eDefPagefilename.Text, '');
  end;
end;

procedure TNewWinEXEWizard.eDMClassNameChange(Sender: TObject);
begin
  eDMFilename.Text := 'dm'+eDMClassName.Text;
end;

procedure TNewWinEXEWizard.eWHMClassnameChange(Sender: TObject);
begin
  eWHMFilename.Text := 'whm'+eWHMClassName.Text;
end;

procedure TNewWinEXEWizard.eDefPageClassnameChange(Sender: TObject);
begin
  eDefPagefilename.Text := 'wp'+eDefPageClassname.Text;
end;

end.
