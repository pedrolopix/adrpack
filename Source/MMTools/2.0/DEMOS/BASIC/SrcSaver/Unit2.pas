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
{=  $Date: 06.09.98 - 14:40:48 $                                        =}
{========================================================================}
unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls;

type
  TSetupForm = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    RadioGroup1: TRadioGroup;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
  public
  end;

var
  SetupForm: TSetupForm;

implementation

uses Unit1;

{$R *.DFM}

procedure TSetupForm.FormShow(Sender: TObject);
begin
   (*with SaverForm.ScreenSaver do
   RadioGroup1.ItemIndex := IniFile.ReadInteger('SCRSAVE:MYSAVER','Mode', 0);*)
end;

procedure TSetupForm.Button1Click(Sender: TObject);
begin
   (*with SaverForm.ScreenSaver do
   IniFile.WriteInteger('SCRSAVE:MYSAVER','Mode', RadioGroup1.ItemIndex);
   if SaverForm.ScreenSaver.PreviewMode then
   begin
       if in Preview Mode change the params
      SaverForm.NoteBook.PageIndex := RadioGroup1.ItemIndex;
   end;
   *)
   Close;
end;

end.
