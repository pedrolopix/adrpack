unit DatasnapServerData;

interface

uses {vcl:} SysUtils, Classes, DB, DBClient, 
     {RemObjects:} uRODataSnapModule, Provider, DBXpress, SqlExpr,
  FMTBcd;

type
  TDataSnapServerDataModule = class(TRODataSnapModule)
    prv_Employees: TDataSetProvider;
    SQLConnection1: TSQLConnection;
    SQLQuery1: TSQLQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataSnapServerDataModule: TDataSnapServerDataModule;

implementation

uses {RemObjects:} uROServer, uRODataSnap_Invk, uROClassFactories;

{$R *.xfm}

procedure Create_DataSnapModule(out oInstance:IUnknown);
begin
  oInstance := TDataSnapServerDataModule.Create(nil);
end;

initialization
  TROClassFactory.Create('IAppServer', Create_DataSnapModule, TAppServer_Invoker);
  //TROPooledClassFactory.Create('IAppServer', Create_DataSnapModule, TIAppServer_Invoker, 10, pbCreateAdditional);
end.
