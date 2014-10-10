unit vpMegaDemoClientForm;

interface

uses
  {vcl:} Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls,
  {Hydra:} uHYVisualPlugin, uHYIntf, Buttons, Spin;

type
  TMegaDemoClientForm = class(THYVisualPlugin)
    gbxTestSum: TGroupBox;
    edtA: TSpinEdit;
    edtB: TSpinEdit;
    lblA: TLabel;
    lblB: TLabel;
    btnSum: TBitBtn;
    procedure btnSumClick(Sender: TObject);
  private
  protected
  public
  end;

implementation

uses
  {Hydra:} uHYPluginFactories, mcROPluginController, MegaDemoLibrary_Intf;

{$R *.dfm}

procedure Create_HYVisualPlugin2(out anInstance: IInterface);
begin
  anInstance := TMegaDemoClientForm.Create(NIL);
end;

procedure TMegaDemoClientForm.btnSumClick(Sender: TObject);
var res : integer;
begin
  res := (ROPluginController.svcNewService as IMegaDemoService).Sum(edtA.Value, edtB.Value);
  ShowMessage('The result is '+IntToStr(res));
end;

initialization
  THYPluginFactory.Create(HInstance, 'MegaDemoClientForm', Create_HYVisualPlugin2, TMegaDemoClientForm);

end.
