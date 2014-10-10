{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Fax.: +49 (0)351-8037944              =}
{=  Loewenstr.7a                = info@swiftsoft.de                     =}
{========================================================================}
{=  Actual versions on http://www.swiftsoft.de/mmtools.html             =}
{========================================================================}
{=  This code is for reference purposes only and may not be copied or   =}
{=  distributed in any format electronic or otherwise except one copy   =}
{=  for backup purposes.                                                =}
{=                                                                      =}
{=  No Delphi Component Kit or Component individually or in a collection=}
{=  subclassed or otherwise from the code in this unit, or associated   =}
{=  .pas, .dfm, .dcu, .asm or .obj files may be sold or distributed     =}
{=  without express permission from SwiftSoft.                          =}
{=                                                                      =}
{=  For more licence informations please refer to the associated        =}
{=  HelpFile.                                                           =}
{========================================================================}
{=  $Date: 06.09.98 - 14:19:24 $                                        =}
{========================================================================}
unit Unit2;

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, ExtCtrls, MMObj, MMGauge;

type
  TSaveProgress = class(TForm)
    Label1: TLabel;
    LblSize: TLabel;
    Button1: TButton;
    lblPercent: TLabel;
    Label2: TLabel;
    lblDone: TLabel;
    Gauge1: TMMGauge;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
  public
    Cancel: Boolean;
  end;
            
var
  SaveProgress: TSaveProgress;

implementation

{$R *.DFM}

{-- TCvtProgress ---------------------------------------------------------}
procedure TSaveProgress.FormShow(Sender: TObject);
begin
   Cancel := False;
end;

{-- TCvtProgress ---------------------------------------------------------}
procedure TSaveProgress.Button1Click(Sender: TObject);
begin
   Cancel := True;
end;

{-- TCvtProgress ---------------------------------------------------------}
procedure TSaveProgress.FormClose(Sender: TObject;
                                 var Action: TCloseAction);
begin
   Cancel := True;
end;

end.
 
