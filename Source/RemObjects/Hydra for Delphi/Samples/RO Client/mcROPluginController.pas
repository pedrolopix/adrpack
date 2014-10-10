unit mcROPluginController;

interface

{
Testing:

$(Module):    Unit1	        Unit Name	Unit1
$(FormName):  HYModuleController1	        Form Class	TMyForm1
$(FormClass): THYModuleController1	        Form Name	MyForm1
$(Ancestor):  THYModuleController	        Ancestor Class	TForm
$(Project):   ROPlugin	        Project Name	Project1
}

uses
  {vcl:} SysUtils, Classes, 
  {Hydra:} uHYModuleController, uHYIntf, 
  uRORemoteService, uROClient;

type
  TROPluginController = class(THYModuleController)
    svcNewService: TRORemoteService;
    procedure HYModuleControllerSetHost(const Sender: IHYHostAware;
      const aHost: IHYHost);
  private
  public
  end;

 var
   ROPluginController : TROPluginController = NIL;

implementation

uses
  uHYRes, uHYROIntf;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := ROPluginController;
end;

exports
  HYGetModuleController name name_HYGetModuleController;

procedure TROPluginController.HYModuleControllerSetHost(
  const Sender: IHYHostAware; const aHost: IHYHost);
begin
  with (aHost as IHYRemObjectsHost) do begin
    svcNewService.Channel := ROChannel;
    svcNewService.Message := ROMessage;
  end;
end;

initialization
  ROPluginController := TROPluginController.Create('New Library');

finalization
  FreeAndNIL(ROPluginController);

end.
