unit fVisualPlugin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYVisualPlugin, StdCtrls, ActnList, uHYActions, uHYIntf,
  StdActns, uCustomInterfaces;

type
  { TVisualForm }
  TVisualPlugin = class(THYVisualPlugin, IMessageReceiver)
    Memo: TMemo;
    Button1: TButton;
    eMessage: TEdit;
    procedure Button1Click(Sender: TObject);
    procedure HYVisualPluginCreate(Sender: TObject);
  private
  protected
    { IMessageReceiver }
    procedure GetMessage(aSenderID : integer; const aMessageText : string);
  public
  end;

implementation

uses
  uHYPluginFactories;

{$R *.dfm}

procedure Create_VisualPlugin(out anInstance: IInterface);
begin
  anInstance := TVisualPlugin.Create(NIL);
end;

procedure TVisualPlugin.Button1Click(Sender: TObject);
begin
  (Host as IMessageBroadcaster).BroadCastMessage(GetInstanceID, eMessage.Text);
end;

procedure TVisualPlugin.GetMessage(aSenderID : integer; const aMessageText: string);
begin
  Memo.Lines.Add(Format('%d) %s', [aSenderID, aMessageText]))
end;

procedure TVisualPlugin.HYVisualPluginCreate(Sender: TObject);
begin
  eMessage.Text := Format('Test message from plugin %d', [GetInstanceID]);
end;

initialization
  THYPluginFactory.Create(HInstance, 'MessageReceiverPlugin', Create_VisualPlugin, TVisualPlugin);

end.
