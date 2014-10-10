unit dmNonVisualPlugin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYNonVisualPlugin, StdCtrls, ActnList, uHYActions, uHYIntf,
  StdActns, ExtCtrls;

type
  { TNonVisualPlugin }
  TNonVisualPlugin = class(THYNonVisualPlugin)
    Timer: TTimer;
    procedure TimerTimer(Sender: TObject);
    procedure HYNonVisualPluginStart(Sender: TObject);
    procedure HYNonVisualPluginStop(Sender: TObject);
    procedure HYNonVisualPluginPause(Sender: TObject);
    procedure HYNonVisualPluginResume(Sender: TObject);
    procedure HYNonVisualPluginDestroy(Sender: TObject);
    procedure HYNonVisualPluginSetHost(const Sender: IHYHostAware;
      const aHost: IHYHost);
  private
  protected
    procedure SendTextMessage(const aMessage : string);
  public
  end;

implementation

uses
  uHYPluginFactories;

{$R *.dfm}

procedure Create_NonVisualPlugin(out anInstance: IInterface);
begin
  anInstance := TNonVisualPlugin.Create(NIL);
end;

procedure TNonVisualPlugin.TimerTimer(Sender: TObject);
begin
  SendTextMessage('It is now '+TimeToStr(Now));
end;

procedure TNonVisualPlugin.HYNonVisualPluginStart(Sender: TObject);
begin
  SendTextMessage('Plugin has been started');
  Timer.Enabled := TRUE;
end;

procedure TNonVisualPlugin.HYNonVisualPluginStop(Sender: TObject);
begin
  SendTextMessage('Plugin has been stopped');
  Timer.Enabled := FALSE;
end;

procedure TNonVisualPlugin.HYNonVisualPluginPause(Sender: TObject);
begin
  SendTextMessage('Plugin has been paused');
  Timer.Enabled := FALSE;
end;

procedure TNonVisualPlugin.HYNonVisualPluginResume(Sender: TObject);
begin
  SendTextMessage('Plugin has been resumed');
  Timer.Enabled := TRUE;
end;

procedure TNonVisualPlugin.SendTextMessage(const aMessage: string);
begin
  Host.SendMessage(Self, 1, PChar(aMessage));
end;

procedure TNonVisualPlugin.HYNonVisualPluginSetHost(
  const Sender: IHYHostAware; const aHost: IHYHost);
begin
  // Do not reference the property Host in the OnCreate event since it won't be set yet at that point
  // Always use OnSetHost if you need to perform plugin initialization that depends on a IHYHost
  
  SendTextMessage('------ PLUGIN CREATED -------');
end;

procedure TNonVisualPlugin.HYNonVisualPluginDestroy(Sender: TObject);
begin
  SendTextMessage('------ PLUGIN DESTROYED -------');
end;

initialization
  THYPluginFactory.Create(HInstance, 'MyFirstNonVisualPlugin', Create_NonVisualPlugin, TNonVisualPlugin);

end.
