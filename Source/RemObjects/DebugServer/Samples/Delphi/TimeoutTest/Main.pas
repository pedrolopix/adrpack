unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses uDSDebugServer;

{$R *.dfm}


procedure TForm1.Button1Click(Sender: TObject);
begin
  DebugServer.TimeoutTest('Name and Details of the timeout test',5);
  try
    ShowMessage('test. don''t press Ok.');
  finally
    DebugServer.EndTimeoutTest();
  end;
end;

end.
 