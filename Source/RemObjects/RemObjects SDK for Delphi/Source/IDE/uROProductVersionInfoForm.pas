unit uROProductVersionInfoForm;

{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Core Library                                      }
{                                                                            }
{ compiler: Delphi 5 and up, Kylix 2 and up                                  }
{ platform: Win32, Linux                                                     }
{                                                                            }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of the RemObjects SDK             }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$IFNDEF MSWINDOWS}
{$I ../RemObjects.inc}
{$ELSE}
{$I ..\RemObjects.inc}
{$ENDIF}

interface

uses
  {$IFDEF FPC}LCLIntf, LResources,{$ENDIF}
  {$IFDEF MSWINDOWS}Windows,{$ENDIF}
  Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, uROProductVersionInfo_Intf;

type
  TProductVersionInfoForm = class(TForm)
    Label1: TLabel;
    lv_Info: TListView;
    BitBtn1: TBitBtn;
    btn_ShowDetails: TBitBtn;
    procedure btn_ShowDetailsClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure LoadFromInfo(iInfo:TProductInfoArray);
  end;

var
  ProductVersionInfoForm: TProductVersionInfoForm;

implementation

uses
  {$IFDEF VER140UO}DateUtils,{$ENDIF}
  {$IFDEF FPC}uROIDETools_laz{$ELSE}ShellAPI{$ENDIF};

{$IFNDEF FPC}
{$R *.dfm}
{$ENDIF}


{ TProductVersionInfoForm }

procedure TProductVersionInfoForm.LoadFromInfo(iInfo: TProductInfoArray);
var
  i:integer;
begin
  for i := 0 to iInfo.Count-1 do begin
    with lv_Info.Items.Add do begin
      Caption := iInfo[i].Name;
      SubItems.Add(iInfo[i].Version);
      SubItems.Add(DateToStr(iInfo[i].Date));
      SubItems.Add(iInfo[i].Url);
    end;
    if (lv_Info.Items.Count > 0) then lv_Info.Selected := lv_Info.Items[0];
  end;
end;

procedure TProductVersionInfoForm.btn_ShowDetailsClick(Sender: TObject);
begin
  if Assigned(lv_Info.Selected) then
    {$IFDEF FPC}
    RO_ShellExecute
    {$ELSE}
    ShellExecute
    {$ENDIF}(Handle,'open',pChar(lv_Info.Selected.SubItems[2]),nil,nil,SW_SHOWNORMAL);
end;

{$IFDEF FPC}
initialization
  {$I uROProductVersionInfoForm.lrs}
{$ENDIF FPC}
end.
