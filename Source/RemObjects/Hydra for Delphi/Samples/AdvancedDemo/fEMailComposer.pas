unit fEmailComposer;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYVisualPlugin, StdCtrls, ActnList, uHYActions,
  StdActns, Buttons, ImgList;

type
  { TEMailComposer }
  TEMailComposer = class(THYVisualPlugin)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Memo1: TMemo;
    eTo: TEdit;
    eCC: TEdit;
    eSubject: TEdit;
    bbSend: TBitBtn;
    ActionList: TActionList;
    actSendEmail: THYHydraAction;
    ImageList1: TImageList;
    procedure actSendEmailExecute(Sender: TObject);
  private
  protected
  public
  end;

implementation

uses
  uHYPluginFactories, uHYIntf, mcModuleController;

{$R *.dfm}

procedure Create_EMailComposer(out anInstance: IInterface);
begin
  anInstance := TEMailComposer.Create(NIL);
end;

procedure TEMailComposer.actSendEmailExecute(Sender: TObject);
begin
  MessageDlg('This is a demo. The email will not be sent for real', mtInformation, [mbOK], 0);
end;

initialization
  THYPluginFactory.Create(HInstance, 'EMail Composer', Create_EMailComposer, TEMailComposer);

end.
