
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFConnectionUni;

interface

uses
  SysUtils,
{$IFNDEF LITE}
  CRDataTypeMap,
{$ENDIF}
{$IFNDEF UNIDACPRO}
  {$IFDEF ODBC_PROVIDER}ODBCClasses,{$ENDIF}
  DBFConsts,
{$ELSE}
  {$IFDEF ODBC_PROVIDER}ODBCClassesUni,{$ENDIF}
  DBFConstsUni,
{$ENDIF}
  CRAccess;

type
  TDBFConnection = class;

  TCustomDBFDirectConnector = class
  protected
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FOwner: TDBFConnection;
    FInternalConnection: TCRConnection;
  public
    constructor Create(Owner: TDBFConnection; const Database: string); virtual;
    destructor Destroy; override;

    procedure Connect; virtual; abstract;
    procedure Disconnect; virtual; abstract;

    function GetInternalConnection: TCRConnection;
  end;

  TDBFConnection = class({$IFDEF ODBC_PROVIDER}TODBCConnection{$ELSE}TCRConnection{$ENDIF})
  private
    FConnector: TCustomDBFDirectConnector;
    FDatabase: string;
    FCollatingSequence: string;
    FDirect: boolean;
    FDBFFormat: TDBFFormat;
  protected
  {$IFDEF ODBC_PROVIDER}
    function GetConnectionString: string; override;
  {$ENDIF}
    procedure SetDirect(const Value: Boolean);
    procedure SetFormat(const Value: TDBFFormat);
    procedure CreateConnector(const Database: string);
  public
    constructor Create; override;
    destructor Destroy; override;

    function GetCommandClass: TCRCommandClass; override;
    function GetRecordSetClass: TCRRecordSetClass; override;
    function GetTransactionClass: TCRTransactionClass; override;
    function GetLoaderClass: TCRLoaderClass; override;
    function GetMetaDataClass: TCRMetaDataClass; override;
    class function GetMapRulesClass: TCRMapRulesClass; override;

    procedure Connect(const ConnectString: string); override;
    procedure Disconnect; override;

    function GetInternalTransaction: TCRTransaction; override;

    function SetProp(Prop: integer; const Value: variant): boolean; override;
    function GetProp(Prop: integer; out Value: variant): boolean; override;

    procedure Assign(Source: TCRConnection); override;

    property Connector: TCustomDBFDirectConnector read FConnector;
  end;

implementation

uses
{$IFNDEF UNIDACPRO}
  {$IFDEF DBFENGINE}DBFEngine,{$ENDIF}
  {$IFDEF ODBC_PROVIDER}DBFClasses,{$ENDIF}
  DBFProps,
{$ELSE}
  {$IFDEF DBFENGINE}DBFEngineUni,{$ENDIF}
  {$IFDEF ODBC_PROVIDER}DBFClassesUni,{$ENDIF}
  DBFPropsUni,
{$ENDIF}
  CRProps;

{ TCustomDBFDirectConnector }

constructor TCustomDBFDirectConnector.Create(Owner: TDBFConnection; const Database: string);
begin
  inherited Create;

  FOwner := Owner;
  FInternalConnection := nil;
end;

destructor TCustomDBFDirectConnector.Destroy;
begin
  if Assigned(FInternalConnection) then begin
    FInternalConnection.Disconnect;
    FInternalConnection.Free;
  end;

  inherited;
end;

function TCustomDBFDirectConnector.GetInternalConnection: TCRConnection;
begin
  Result := FInternalConnection;
end;

{ TDBFConnection }

constructor TDBFConnection.Create;
begin
  inherited;

  FConnector := nil;
  FDirect := False;
  FDBFFormat := dfdBaseVII;
end;

destructor TDBFConnection.Destroy;
begin
  FConnector.Free;

  inherited;
end;

{$IFDEF ODBC_PROVIDER}
function TDBFConnection.GetConnectionString: string;
var
  DefaultDir: string;
begin
  DefaultDir := ExtractFilePath(FDatabase);
  Result := Format('DRIVER={Microsoft dBase Driver (*.dbf)};DefaultDir=%s;DBQ=%s;UID=%s;PWD=%s',
    [DefaultDir, FDatabase, FUsername, FPassword]);

  if FCollatingSequence <> '' then
    Result := Result + ';CollatingSequence=' + FCollatingSequence;
end;
{$ENDIF}

procedure TDBFConnection.SetDirect(const Value: Boolean);
begin
{$IFNDEF ODBC_PROVIDER}
  if not Value then
    raise Exception.Create(SNonDirectNotSupported);
{$ENDIF}

  if Value <> FDirect then
    FDirect := Value;
end;

procedure TDBFConnection.SetFormat(const Value: TDBFFormat);
begin
  if Value <> FDBFFormat then
    FDBFFormat := Value;
end;

procedure TDBFConnection.CreateConnector(const Database: string);
begin
  Assert(FDirect);
{$IFDEF DBFENGINE}
  FConnector := TDBFDirectConnector.Create(Self, Database);
{$ELSE}
  raise Exception.Create(SDirectNotSupported)
{$ENDIF}
end;

function TDBFConnection.GetCommandClass: TCRCommandClass;
begin
  if FDirect then
  {$IFDEF DBFENGINE}
    Result := TDBFDirectCommand
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TDBFCommand;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TDBFConnection.GetRecordSetClass: TCRRecordSetClass;
begin
  if FDirect then
  {$IFDEF DBFENGINE}
    Result := TDBFDirectRecordSet
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TDBFRecordSet;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TDBFConnection.GetTransactionClass: TCRTransactionClass;
begin
  if FDirect then
  {$IFDEF DBFENGINE}
    Result := TDBFDirectTransaction
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TDBFTransaction;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TDBFConnection.GetLoaderClass: TCRLoaderClass;
begin
  if FDirect then
    raise Exception.Create(SDirectNotSupported)
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TDBFLoader;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TDBFConnection.GetMetaDataClass: TCRMetaDataClass;
begin
  if FDirect then
  {$IFDEF DBFENGINE}
    Result := TDBFMetaData
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TODBCMetaData;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

class function TDBFConnection.GetMapRulesClass: TCRMapRulesClass;
begin
{$IFDEF ODBC_PROVIDER}
  Result := TDBFCommand.GetMapRulesClass;
{$ELSE}
{$IFDEF DBFENGINE}
  Result := TDBFDirectCommand.GetMapRulesClass
{$ELSE}
  Result := TCRCommand.GetMapRulesClass;
{$ENDIF}
{$ENDIF}
end;

procedure TDBFConnection.Connect(const ConnectString: string);
begin
  if not FDirect then
    inherited
  else if not FConnected then begin
    try
      if FConnector <> nil then
        FreeAndNil(FConnector);

      CreateConnector(FDatabase);
      FConnector.Connect;

      FConnected := True;
      FNativeConnection := True;
    except
      on EFailOver do;
      else begin
        FConnected := False;
        raise;
      end;
    end;
  end;
end;

procedure TDBFConnection.Disconnect;
begin
  if FDirect and FConnected then begin
    FConnector.Disconnect;
    FConnected := False;
  end
  else
    inherited;
end;

function TDBFConnection.GetInternalTransaction: TCRTransaction;
var
  ClassType: TCRTransactionClass;
begin
  ClassType := GetTransactionClass;

  if not (FInternalTransaction is ClassType) then begin
    FInternalTransaction.CheckInactive;
    FInternalTransaction.Free;
    FInternalTransaction := ClassType.Create;
    FInternalTransaction.AddConnection(Self);
  end;

  Result := inherited GetInternalTransaction;
end;

function TDBFConnection.SetProp(Prop: integer; const Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prDatabase:
      FDatabase := Value;
    prCollatingSequence:
      FCollatingSequence := Value;
    prDirect:
      SetDirect(Value);
    prDBFFormat:
      SetFormat(Value);
  {$IFNDEF ODBC_PROVIDER}
    prUseUnicode:;
  {$ENDIF}
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

function TDBFConnection.GetProp(Prop: integer; out Value: variant): boolean;
begin
  Result := True;
  case Prop of
    // max string parameter length
    prMaxStringSize:
      Value := 254;
    prDatabase:
      Value := FDatabase;
    prCollatingSequence:
      Value := FCollatingSequence;
    prDirect:
      Value := FDirect;
    prDBFFormat:
      Value := FDBFFormat;
  {$IFNDEF ODBC_PROVIDER}
    prUseUnicode:
      Value := False;
  {$ENDIF}
  else
    Result := inherited GetProp(Prop, Value);
  end;
end;

procedure TDBFConnection.Assign(Source: TCRConnection);
begin
  inherited;

  FDatabase := TDBFConnection(Source).FDatabase;
end;

end.
