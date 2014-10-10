unit mcModuleController2;

interface

{
Testing:

$(Module):    Unit1	        Unit Name	Unit1
$(FormName):  HYModuleController1	        Form Class	TMyForm1
$(FormClass): THYModuleController1	        Form Name	MyForm1
$(Ancestor):  THYModuleController	        Ancestor Class	TForm
$(Project):   HydraServicesSecond	        Project Name	Project1
}

uses
  {vcl:} SysUtils, Classes, 
  {Hydra:} uHYModuleController, uHYIntf;

type
  TModuleController2 = class(THYModuleController)
  private
  public
  end;

 var
   ModuleController2 : TModuleController2 = NIL;

implementation

uses
  uHYRes;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := ModuleController2;
end;

exports
  HYGetModuleController name name_HYGetModuleController;

initialization
  ModuleController2 := TModuleController2.Create('Second Hydra Library');

finalization
  FreeAndNIL(ModuleController2);

end.
