unit fVisualPlugin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYVisualPlugin, StdCtrls, ActnList, uHYActions,
  StdActns;

type
  { TVisualForm }
  TEMailComposer = class(THYVisualPlugin)
    procedure Button1Click(Sender: TObject);
  private
  protected
  public
  end;

implementation

uses
  uHYPluginFactories, uHYIntf;

{$R *.dfm}

procedure Create_VisualPlugin(out anInstance: IInterface);
begin
  anInstance := TVisualPlugin.Create(NIL);
end;

procedure TEMailComposer.Button1Click(Sender: TObject);
begin
  Memo.Lines.Add('It is now '+TimeToStr(Now))
end;

initialization
  THYPluginFactory.Create('MyFirstVisualPlugin', Create_VisualPlugin, TEMailComposer);

end.
