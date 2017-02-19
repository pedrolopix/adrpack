
//////////////////////////////////////////////////
//  Virtual Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I Dac.inc}
{$I VirtualQuery.inc}
unit VirtualQuery;

interface

uses
{$IFDEF FPC}
  variants,
{$ENDIF}
  SysUtils, Classes, DB,
  CRTypes, MemData, CRAccess,
  {$IFDEF FPC}MemDataSet{$ELSE}MemDS{$ENDIF},
  DBAccess, DASQLGenerator,
  LiteCallVirtual,
  CRVirtualData, CRVirtualQuery, CRVirtualConsts;


type
  TCustomVirtualQuery = class;
  TDataSetLink = class;

  TMemDataSetData = class(TVirtualData)
  private
    FMemDataSet: TMemDataSet;
    FMemData: TMemData;
    FBuffer: IntPtr;
    FBookmark: TRecBookmark;
    FBufferAllocated: boolean;
  protected
    procedure InternalGetCurrentRecord; override;
    procedure InternalGetNextRecord; override;
    function InternalEof: boolean; override;

    function InternalCompareFieldValue(FieldIndex: integer; Operation: TExpressionType; const Value: variant): boolean; override;
    function IsSupportedDataType(DataType: word): boolean; override;

    function GetFieldDefinition(const Field: TVirtualFieldDesc): string; override;

    procedure InternalPutRecord(const Values: TVirtualValues; Buffer: TRecordBuffer);
  public
    constructor Create(const MemDataSet: TMemDataSet);

    function Active: boolean; override;

    procedure DescribeFields(const SpecificTypes: TSpecificTypes); override;

    function Open(const Filter: TVirtualConstraints): TVirtualBookmark; override;
    procedure Close; override;

    function GetBookmark: TVirtualBookmark; override;
    procedure GotoBookmark(const Bookmark: TVirtualBookmark); override;

    function GetRecordCount: integer; override;
    function GetFieldType(FieldIndex: integer): word; override;
    function GetFieldNull(FieldIndex: integer): boolean; override;
    function GetFieldValue(FieldIndex: integer): variant; override;

    procedure EditRecord(const Values: TVirtualValues); override;
    procedure InsertRecord(const Values: TVirtualValues); override;
    procedure DeleteRecord; override;

    function InTransaction: boolean; override;
    procedure StartTransaction; override;
    procedure Commit; override;
    procedure Rollback; override;
  end;

  TDataSetData = class(TVirtualData)
  private
    FDataSet: TDataSet;
    FBookmark,
    FSavedBookmark: TBookmark;
    FSavedRecNo: integer;
    FOpening,
    FNeedDisableControls: boolean;
  protected
    procedure InternalGetNextRecord; override;
    function InternalEof: boolean; override;

    function InternalCompareFieldValue(FieldIndex: integer; Operation: TExpressionType; const Value: variant): boolean; override;
  public
    constructor Create(const DataSet: TDataSet);
    destructor Destroy; override;

    function Active: boolean; override;

    procedure DescribeFields(const SpecificTypes: TSpecificTypes); override;

    function Open(const Filter: TVirtualConstraints): TVirtualBookmark; override;

    function GetBookmark: TVirtualBookmark; override;
    procedure GotoBookmark(const Bookmark: TVirtualBookmark); override;

    function GetRecordCount: integer; override;
    function GetFieldNull(FieldIndex: integer): boolean; override;
    function GetFieldValue(FieldIndex: integer): variant; override;

    procedure DisableControls(SaveRecNo: boolean); override;
    procedure EnableControls; override;

    procedure EditRecord(const Values: TVirtualValues); override;
    procedure InsertRecord(const Values: TVirtualValues); override;
    procedure DeleteRecord; override;

    function InTransaction: boolean; override;
    procedure StartTransaction; override;
    procedure Commit; override;
    procedure Rollback; override;
  end;

  TSourceDataLink = class(TDataLink)
  private
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FOwner: TDataSetLink;
  protected
    procedure ActiveChanged; override;
  public
    constructor Create(Owner: TDataSetLink);
  end;

  TDataSetLink = class(TCollectionItem)
  private
    FSchemaName,
    FTableName: string;
    FDataSource: TDataSource;
    FDataLink: TSourceDataLink;

    function GetDataSet: TDataSet;
    procedure SetDataSet(const Value: TDataSet);
    function GetSchemaName: string;
    procedure SetSchemaName(const Value: string);
    function GetTableName: string;
    procedure SetTableName(const Value: string);

    function GetTableNameStored: boolean;
  protected
    procedure AssignTo(Dest: TPersistent); override;
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
  published
    property SchemaName: string read GetSchemaName write SetSchemaName;
    property TableName: string read GetTableName write SetTableName stored GetTableNameStored;
    property DataSet: TDataSet read GetDataSet write SetDataSet;
  end;

  TDataSetLinks = class(TCollection)
  private
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FOwner: TCustomVirtualQuery;

    function GetItem(Index: Integer): TDataSetLink;
    procedure SetItem(Index: Integer; Value: TDataSetLink);
  protected
    function GetOwner: TPersistent; override;
    procedure Update(Item: TCollectionItem); override;
  public
    constructor Create(AOwner: TCustomVirtualQuery);
    destructor Destroy; override;

    function Add: TDataSetLink; overload;
    function Add(DataSet: TDataSet): TDataSetLink; overload;
    function Add(DataSet: TDataSet; const TableName: string): TDataSetLink; overload;
    function Add(DataSet: TDataSet; const SchemaName: string; const TableName: string): TDataSetLink; overload;

    property Items[Index: Integer]: TDataSetLink read GetItem write SetItem; default;
  end;

  TVirtualSQLGenerator = class(TDASQLGenerator)
  end;

  TVirtualDataSetUpdater = class(TDADataSetUpdater)
  protected
    procedure SetUpdateQueryOptions(const StatementType: TStatementType); override;
  public
    function PerformSQL(const SQL: string; const StatementTypes: TStatementTypes): boolean; override;
  end;

  TVirtualDataSetService = class(TDADataSetService)
  protected
    procedure CreateDataSetUpdater; override;
    procedure CreateSQLGenerator; override;
    function DetectCanModify: boolean; override;
    function GetRecCount: integer; override;
  end;

  TVirtualTransaction = class(TDATransaction)
  protected
    function GetITransactionClass: TCRTransactionClass; override;
  end;

  TVirtualConnection = class(TCustomDAConnection)
  private
    FVirtualQuery: TCustomVirtualQuery;
  protected
    function GetIConnectionClass: TCRConnectionClass; override;
    function GetIRecordSetClass: TCRRecordSetClass; override;
    function GetITransactionClass: TCRTransactionClass; override;
    function GetIMetaDataClass: TCRMetaDataClass; override;

    procedure CreateIConnection; override;
    procedure DoConnect; override;
  public
    constructor Create(Owner: TComponent); override;

    function CreateTransaction: TDATransaction; override;
    function CreateDataSet(AOwner: TComponent = nil): TCustomDADataSet; override;

    procedure RegisterDataSetLinks;
  end;

  TVirtualQueryOptions = class(TDADataSetOptions)
  private
    FTableCreationMode: TTableCreationMode;

    procedure SetTableCreationMode(const Value: TTableCreationMode);
  protected
    property TableCreationMode: TTableCreationMode read FTableCreationMode write SetTableCreationMode default cmAll;
  public
    constructor Create(Owner: TCustomDADataSet);
  published
    property FullRefresh;
    property TrimVarChar;
    property SetEmptyStrToNull;
    property ExtendedFieldsInfo default True;
    property SetFieldsReadOnly default True;
    property RequiredFields;
    property StrictUpdate;
    property PrepareUpdateSQL;
    property NumberRange;
    property QueryRecCount;
    property AutoPrepare;
    property ReturnParams;
    property TrimFixedChar;
    property LongStrings;
    property RemoveOnRefresh;
    property QuoteNames;
    property DetailDelay;
    property CacheCalcFields;
    property FieldsOrigin;
    property UpdateBatchSize;
    property UpdateAllFields;
    property MasterFieldsNullable;
  end;

  TCustomVirtualQuery = class(TCustomDADataSet)
  private
    FInternalConnection: TVirtualConnection;
    FSourceDataSets: TDataSetLinks;
    FStreamedActive,
    FLockRegisterLinks,
    FOwnConnection: boolean;

    function GetKeepDesignConnected: boolean;
    procedure SetKeepDesignConnected(Value: boolean);
    procedure SetSourceDataSets(const Value: TDataSetLinks);
    function GetOptions: TVirtualQueryOptions;
    procedure SetOptions(const Value: TVirtualQueryOptions);
    procedure SetInternalConnection(const Value: TVirtualConnection);
    procedure SetLockRegisterLinks(Value: boolean);

    procedure LinkActiveChanged(Value: boolean);
    procedure InternalRegisterLinks;
  protected
    function GetDataSetServiceClass: TDataSetServiceClass; override;

    function CreateOptions: TDADataSetOptions; override;
    procedure AssignTo(Dest: TPersistent); override;

    procedure Loaded; override;
    function UsedConnection: TCustomDAConnection; override;

    procedure SetActive(Value: boolean); override;
    procedure Disconnect(NeedClose: boolean = True); override;

    procedure InternalExecute(Iters: integer; Offset: integer); override;
    procedure InternalClose; override;
    procedure BeforeOpenCursor(InfoQuery: boolean); override;

    procedure InitFieldDefs; override;
  public
    constructor Create(Owner: TComponent); override;
    destructor Destroy; override;

    procedure Prepare; override;

    property KeepDesignConnected: boolean read GetKeepDesignConnected write SetKeepDesignConnected default False;
    property SourceDataSets: TDataSetLinks read FSourceDataSets write SetSourceDataSets;
    property Options: TVirtualQueryOptions read GetOptions write SetOptions;
  end;

{$IFDEF VER16P}
  [ComponentPlatformsAttribute(pidWin32 or pidWin64 or pidOSX32{$IFDEF VER18P} or pidiOSSimulator{$IFNDEF VER22P} or pidiOSDevice{$ELSE} or pidiOSDevice32 or pidiOSDevice64{$ENDIF}{$IFDEF VER19P} or pidAndroid{$ENDIF}{$ENDIF})]
{$ENDIF}
  TVirtualQuery = class(TCustomVirtualQuery)
  published
    property Active;
    property AutoCalcFields;
    property CachedUpdates;
    property DataTypeMap;
    property Options;
    property Debug;
    property DetailFields;
    property FetchAll;
    property FetchRows;
    property Filter;
    property Filtered;
    property FilterOptions;
    property FilterSQL;
    property IndexFieldNames;
    property KeyFields;
    property Macros;
    property MasterFields;
    property MasterSource;
    property ParamCheck;
    property Params;
    property ReadOnly;
    property RefreshOptions;
    property SourceDataSets;
    property SQL;
    property SQLDelete;
    property SQLInsert;
    property SQLLock;
    property SQLRefresh;
    property SQLUpdate;
    property SQLRecCount;
    property UniDirectional;
    property UpdatingTable;

    property BeforeExecute;
    property AfterExecute;
    property BeforeUpdateExecute;
    property AfterUpdateExecute;
    property OnUpdateError;
    property OnUpdateRecord;
    property BeforeOpen;
    property AfterOpen;
    property BeforeFetch;
    property AfterFetch;
    property BeforeClose;
    property AfterClose;
    property BeforeInsert;
    property AfterInsert;
    property BeforeEdit;
    property AfterEdit;
    property BeforePost;
    property AfterPost;
    property BeforeCancel;
    property AfterCancel;
    property BeforeDelete;
    property AfterDelete;
    property BeforeScroll;
    property AfterScroll;
    property OnCalcFields;
    property OnDeleteError;
    property OnEditError;
    property OnFilterRecord;
    property OnNewRecord;
    property OnPostError;
    property AfterRefresh;
    property BeforeRefresh;
  end;


implementation

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
  CRProps,
  LiteClassesVirtual, LiteErrorVirtual, LitePropsVirtual;

type
  TMemDataHelper = class(TMemData)
  end;

  TMemDataSetHelper = class(TMemDataSet)
  end;

{ TMemDataSetData }

constructor TMemDataSetData.Create(const MemDataSet: TMemDataSet);
begin
  inherited Create;

  FMemDataSet := MemDataSet;
  FMemData := TMemDataSetHelper(MemDataSet).Data as TMemData;
end;

procedure TMemDataSetData.InternalGetCurrentRecord;
begin
  FMemData.GetRecord(FBuffer);
  TMemDataHelper(FMemData).FilterRecBuf := FBuffer;
end;

procedure TMemDataSetData.InternalGetNextRecord;
begin
  FMemData.GetNextRecord(FBuffer);
  TMemDataHelper(FMemData).FilterRecBuf := FBuffer;
end;

function TMemDataSetData.InternalEof: boolean;
begin
  Result := FMemData.Eof;
end;

function TMemDataSetData.InternalCompareFieldValue(FieldIndex: integer; Operation: TExpressionType; const Value: variant): boolean;
var
  FieldNode,
  OperationNode,
  ValueNode: TExpressionNode;
begin
  FieldNode := TExpressionNode.Create;
  OperationNode := TExpressionNode.Create;
  ValueNode := TExpressionNode.Create;

  try
    FieldNode.NodeType := ntField;
    FieldNode.FieldDesc := FMemData.Fields[FIeldIndex];

    ValueNode.NodeType := ntValue;
    ValueNode.Value := Value;

    OperationNode.NodeType := Operation;
    OperationNode.LeftOperand := FieldNode;
    OperationNode.RightOperand := ValueNode;

    Result := FMemData.Eval(OperationNode);
  finally
    FieldNode.Free;
    OperationNode.Free;
    ValueNode.Free;
  end;
end;

function TMemDataSetData.IsSupportedDataType(DataType: word): boolean;
begin
  Result := TMemDataHelper(FMemData).IsSupportedDataType(DataType);
  if not Result then
    Result := inherited IsSupportedDataType(DataType);
end;

function TMemDataSetData.GetFieldDefinition(const Field: TVirtualFieldDesc): string;
var
  TypeDesc: TSpecificTypeDesc;
begin
  if Field.FieldObject <> nil then begin
    TypeDesc := Field.FieldObject as TSpecificTypeDesc;

    Result := TypeDesc.DataTypeName;
//    if (TypeDesc.Length <> -1) or (TypeDesc.Scale <> -1) then begin
//      Result := Result + '(';
//      if TypeDesc.Length <> -1 then
//        Result := Result + IntToStr(TypeDesc.Length);
//      if TypeDesc.Scale <> -1 then begin
//        if TypeDesc.Length <> -1 then
//          Result := Result + ', ';
//        Result := Result + IntToStr(TypeDesc.Scale);
//      end;
//      Result := Result + ')';
//    end;
  end
  else
    Result := inherited GetFieldDefinition(Field);
end;

procedure TMemDataSetData.InternalPutRecord(const Values: TVirtualValues; Buffer: TRecordBuffer);
var
  i: integer;
  val_date: TDateTime;
  Fractions: string;
begin
  for i := 0 to Length(Values) - 1 do
    case FMemData.Fields[i].DataType of
      dtDate, dtTime, dtDateTime: begin
        val_date := ConvertStrToDateTime(FMemData.Fields[i].DataType, Values[i].Value,
                                         '-', ':', 'yyyy-mm-dd', 'hh:nn:ss', False, Fractions);

        FMemData.PutFieldAsVariant(FMemData.Fields[i], Buffer, val_date);
      end;
    else
      FMemData.PutFieldAsVariant(FMemData.Fields[i], Buffer, Values[i].Value);
    end;
end;

function TMemDataSetData.Active: boolean;
begin
  Result := FMemData.Active;
end;

procedure TMemDataSetData.DescribeFields(const SpecificTypes: TSpecificTypes);
var
  i, n, Len, Scale: integer;
  DataTypeName: string;
  DataType: word;
begin
  inherited;

  SetLength(FFields, FMemData.Fields.Count);

  for i := 0 to Length(FFields) - 1 do begin
    FFields[i].Name := FMemData.Fields[i].Name;
    FFields[i].DataType := FMemData.Fields[i].DataType;
    FFields[i].Length := FMemData.Fields[i].Length;
    FFields[i].Scale := FMemData.Fields[i].Scale;
    FFields[i].IsKey := FMemData.Fields[i].IsKey;
    FFields[i].IsAutoIncrement := FMemData.Fields[i].IsAutoIncrement;
    FFields[i].Required := FMemData.Fields[i].Required;
    FFields[i].ReadOnly := FMemData.Fields[i].ReadOnly;

    if TMemDataHelper(FMemData).IsSpecificType(FMemData.Fields[i], DataType, DataTypeName, Len, Scale) then begin
      n := SpecificTypes.IndexOf(DataTypeName);
      if n = -1 then
        n := SpecificTypes.AddObject(LowerCase(DataTypeName), TSpecificTypeDesc.Create(DataTypeName, DataType, Len, Scale));
      FFields[i].FieldObject := SpecificTypes.Objects[n];
    end
  end;
end;

function TMemDataSetData.Open(const Filter: TVirtualConstraints): TVirtualBookmark;
begin
  if not FBufferAllocated then begin
    FMemData.AllocRecBuf(FBuffer);
    FBufferAllocated := True;
  end;
  FMemData.SetToBegin;

  Result := inherited Open(Filter);
end;

procedure TMemDataSetData.Close;
begin
  if FBufferAllocated then
    FMemData.FreeRecBuf(FBuffer);

  inherited;
end;

function TMemDataSetData.GetBookmark: TVirtualBookmark;
begin
  FMemData.GetBookmark(@FBookmark);
  Result := FBookmark.Item;
end;

procedure TMemDataSetData.GotoBookmark(const Bookmark: TVirtualBookmark);
begin
  FBookmark.Item := Bookmark;
  FMemData.SetToBookmark(@FBookmark);
end;

function TMemDataSetData.GetRecordCount: integer;
begin
  Result := FMemData.RecordCount;
end;

function TMemDataSetData.GetFieldType(FieldIndex: integer): word;
begin
  if FFields[FieldIndex].FieldObject <> nil then
    Result := (FFields[FieldIndex].FieldObject as TSpecificTypeDesc).DataType
  else
    Result := inherited GetFieldType(FieldIndex);
end;

function TMemDataSetData.GetFieldNull(FieldIndex: integer): boolean;
begin
  Result := FMemData.GetNull(FMemData.Fields[FieldIndex], FBuffer);
end;

function TMemDataSetData.GetFieldValue(FieldIndex: integer): variant;
begin
  if IsSupportedDataType(FMemData.Fields[FieldIndex].DataType) then
    FMemData.GetMappedFieldAsVariant(FMemData.Fields[FieldIndex], FBuffer, Result)
  else
    VarClear(Result);
end;

procedure TMemDataSetData.EditRecord(const Values: TVirtualValues);
var
  TmpBuf: TRecordBuffer;
begin
  TmpBuf := TMemDataSetHelper(FMemDataSet).GetNewRecBuf;
  FMemData.GetRecord(TmpBuf);
  InternalPutRecord(Values, TmpBuf);

  FMemData.UpdateRecord(TmpBuf);
end;

procedure TMemDataSetData.InsertRecord(const Values: TVirtualValues);
var
  TmpBuf: TRecordBuffer;
begin
  TmpBuf := TMemDataSetHelper(FMemDataSet).GetNewRecBuf;
  InternalPutRecord(Values, TmpBuf);

  FMemData.InsertRecord(TmpBuf);
end;

procedure TMemDataSetData.DeleteRecord;
begin
  FMemData.DeleteRecord;
end;

function TMemDataSetData.InTransaction: boolean;
begin
  if TMemDataSetHelper(FMemDataSet).Data is TCRRecordSet then
    Result := TCRRecordSet(TMemDataSetHelper(FMemDataSet).Data).GetConnection.GetInternalTransaction.GetInTransaction
  else
    Result := False;
end;

procedure TMemDataSetData.StartTransaction;
begin
  if TMemDataSetHelper(FMemDataSet).Data is TCRRecordSet then begin
    TCRRecordSet(TMemDataSetHelper(FMemDataSet).Data).GetConnection.GetInternalTransaction.CheckInactive;
    TCRRecordSet(TMemDataSetHelper(FMemDataSet).Data).GetConnection.GetInternalTransaction.StartTransaction;
  end;
end;

procedure TMemDataSetData.Commit;
begin
  if (TMemDataSetHelper(FMemDataSet).Data is TCRRecordSet) and InTransaction then
    TCRRecordSet(TMemDataSetHelper(FMemDataSet).Data).GetConnection.GetInternalTransaction.Commit;
end;

procedure TMemDataSetData.Rollback;
begin
  if (TMemDataSetHelper(FMemDataSet).Data is TCRRecordSet) and InTransaction then
    TCRRecordSet(TMemDataSetHelper(FMemDataSet).Data).GetConnection.GetInternalTransaction.Rollback;
end;

{ TDataSetData }

constructor TDataSetData.Create(const DataSet: TDataSet);
begin
  inherited Create;

  FDataSet := DataSet;
  FSavedRecNo := -1;
end;

destructor TDataSetData.Destroy;
begin
  FDataSet := nil;

  inherited;
end;

procedure TDataSetData.InternalGetNextRecord;
begin
  if not FOpening then
    FDataSet.Next
  else
    FOpening := False;
end;

function TDataSetData.InternalEof: boolean;
begin
  Result := FDataSet.Eof;
end;

function TDataSetData.InternalCompareFieldValue(FieldIndex: integer; Operation: TExpressionType; const Value: variant): boolean;
var
  FieldValue: variant;

  function MatchesMask(St: string; Mask: string): boolean;
  const
    WildcardAst = '*';
    WildcardPct = '%';
    WildcardOne = '_';
  type
    TMatchesResult = (mrFalse, mrTrue, mrEnd);

    function SubMatchesMask(StIndex, MaskIndex: integer): TMatchesResult;
    begin
      while (MaskIndex <= Length(Mask)) and
        ((StIndex <= Length(St)) or
        ((Mask[MaskIndex] = WildcardAst) or (Mask[MaskIndex] = WildcardPct))) do begin
        if ((Mask[MaskIndex] = WildcardAst) or (Mask[MaskIndex] = WildcardPct)) then begin
          if MaskIndex = Length(Mask) then begin
            Result := mrTrue;
            Exit;
          end
          else
            case SubMatchesMask(StIndex, MaskIndex + 1) of
              mrTrue: begin
                Result := mrTrue;
                Exit;
              end;
              mrFalse:
                if StIndex > Length(St) then begin
                  Result := mrEnd;
                  Exit;
                end
                else
                  Inc(StIndex);
              mrEnd: begin
                Result := mrEnd;
                Exit;
              end;
            end;
        end
        else begin
          if (Mask[MaskIndex] = '\') and (MaskIndex < Length(Mask)) then
            Inc(MaskIndex);
          if (St[StIndex] = Mask[MaskIndex]) or ((Mask[MaskIndex] = WildcardOne) and (Mask[MaskIndex - 1] <> '\'))
          then begin
            Inc(StIndex);
            Inc(MaskIndex);
          end
          else begin
            Result := mrFalse;
            Exit;
          end;
        end;
      end;

      if StIndex > Length(St) then
        if MaskIndex > Length(Mask) then
          Result := mrTrue
        else
          Result := mrEnd
      else
        Result := mrFalse;
    end;
  begin
    Result := SubMatchesMask(1, 1) = mrTrue;
  end;

begin
  case FDataSet.Fields[FieldIndex].DataType of
    ftBCD,
    ftFMTBcd:
      FieldValue := FDataSet.Fields[FieldIndex].AsFloat;
  else
    FieldValue := FDataSet.Fields[FieldIndex].Value;
  end;

  case Operation of
    ntEqual: Result := FieldValue = Value;
    ntMore: Result := FieldValue > Value;
    ntLess: Result := FieldValue < Value;
    ntMoreEqual: Result := FieldValue >= Value;
    ntLessEqual: Result := FieldValue <= Value;
    ntNoEqual: Result := FieldValue <> Value;
    ntLike: Result := MatchesMask(FieldValue, Value);
  else
    Result := False;
  end;
end;

function TDataSetData.Active: boolean;
begin
  Result := FDataSet.Active;
end;

procedure TDataSetData.DescribeFields(const SpecificTypes: TSpecificTypes);
const
  DataTypeMap: array [TFieldType] of word = (
    // ftUnknown, ftString, ftSmallint, ftInteger, ftWord
    dtUnknown, dtString, dtInt16, dtInteger, dtUInt16,
    // ftBoolean, ftFloat, ftCurrency, ftBCD, ftDate, ftTime, ftDateTime,
    dtBoolean, dtFloat, dtCurrency, dtBCD, dtDate, dtTime, dtDateTime,
    // ftBytes, ftVarBytes, ftAutoInc, ftBlob, ftMemo, ftGraphic, ftFmtMemo,
    dtBytes, dtVarBytes, dtInteger, dtBlob, dtMemo, dtBlob, dtMemo,
    // ftParadoxOle, ftDBaseOle, ftTypedBinary, ftCursor, ftFixedChar, ftWideString,
    0, 0, 0, dtCursor, dtString, dtWideString,
    // ftLargeint, ftADT, ftArray, ftReference, ftDataSet, ftOraBlob, ftOraClob,
    dtInt64, dtObject, dtArray, dtReference, dtTable, 0, 0,
    // ftVariant, ftInterface, ftIDispatch, ftGuid
    dtVariant, 0, 0, dtGuid
    // ftTimeStamp, ftFMTBcd
    {$IFNDEF FPC}, dtSQLTimeStamp{$ELSE}, 0{$ENDIF}, dtFmtBCD
  {$IFDEF FPC}
    // ftFixedWideChar, ftWideMemo
    , dtWideString, dtWideMemo
  {$ENDIF}
  {$IFDEF VER10P}
    // ftFixedWideChar, ftWideMemo, ftOraTimeStamp, ftOraInterval
    , dtWideString, dtWideMemo, 0, 0
  {$IFDEF VER12P}
    // ftLongWord, ftShortint, ftByte, ftExtended, ftConnection, ftParams, ftStream
    , dtUInt32, dtInt8, dtUInt8, dtExtended, 0, 0, 0
  {$IFDEF VER14P}
    // ftTimeStampOffset, ftObject, ftSingle
    , dtSQLTimeStampOffset, 0, dtSingle
  {$ENDIF}
  {$ENDIF}
  {$ENDIF}
    );
var
  i: integer;
begin
  inherited;

  SetLength(FFields, FDataSet.Fields.Count);

  for i := 0 to Length(FFields) - 1 do begin
    FFields[i].Name := FDataSet.Fields[i].FieldName;
    if FDataSet.Fields[i].DataType > High(TFieldType) then
      FFields[i].DataType := dtUnknown
    else
      FFields[i].DataType := DataTypeMap[FDataSet.Fields[i].DataType];
    FFields[i].Length := FDataSet.Fields[i].Size;
//    FFields[i].Scale := FDataSet.Fields[i].Scale;
    FFields[i].IsKey := pfInKey in FDataSet.Fields[i].ProviderFlags;
    FFields[i].IsAutoIncrement := FFields[i].IsKey;
    FFields[i].Required := FDataSet.Fields[i].Required;
    FFields[i].ReadOnly := FDataSet.Fields[i].ReadOnly;
  end;
end;

function TDataSetData.Open(const Filter: TVirtualConstraints): TVirtualBookmark;
begin
  FOpening := True;
  try
    FDataSet.First;

    Result := inherited Open(Filter);
  finally
    FOpening := False;
  end;
end;

function TDataSetData.GetBookmark: TVirtualBookmark;
begin
  FBookmark := FDataSet.GetBookmark;
  Result := @FBookmark;
end;

procedure TDataSetData.GotoBookmark(const Bookmark: TVirtualBookmark);
begin
  FDataSet.GotoBookmark(TBookmark(Bookmark^));
end;

function TDataSetData.GetRecordCount: integer;
begin
  Result := FDataSet.RecordCount;
end;

function TDataSetData.GetFieldNull(FieldIndex: integer): boolean;
begin
  Result := FDataSet.Fields[FieldIndex].IsNull;
end;

function TDataSetData.GetFieldValue(FieldIndex: integer): variant;
begin
  Result := FDataSet.Fields[FieldIndex].Value;
end;

procedure TDataSetData.DisableControls(SaveRecNo: boolean);
begin
  FNeedDisableControls := not FDataSet.ControlsDisabled;
  if FNeedDisableControls then
    FDataSet.DisableControls;

  if SaveRecNo then
    FSavedRecNo := FDataSet.RecNo
  else if FSavedRecNo = -1 then
    FSavedBookmark := FDataSet.GetBookmark;
end;

procedure TDataSetData.EnableControls;
begin
  if FSavedRecNo <> -1 then
    FDataSet.RecNo := FSavedRecNo
  else
    FDataSet.GotoBookmark(FSavedBookmark);

  FSavedRecNo := -1;

  if FNeedDisableControls then
    FDataSet.EnableControls;
end;

procedure TDataSetData.EditRecord(const Values: TVirtualValues);
var
  i: integer;
begin
  FDataSet.Edit;
  try
    for i := 0 to Length(Values) - 1 do
      FDataSet.Fields[i].Value := Values[i].Value;
    FDataSet.Post;
  except
    FDataSet.Cancel;
    raise;
  end;
end;

procedure TDataSetData.InsertRecord(const Values: TVirtualValues);
var
  i: integer;
begin
  FDataSet.Insert;
  try
    for i := 0 to Length(Values) - 1 do
      FDataSet.Fields[i].Value := Values[i].Value;
    FDataSet.Post;
  except
    FDataSet.Cancel;
    raise;
  end;
end;

procedure TDataSetData.DeleteRecord;
begin
  FDataSet.Delete;
end;

function TDataSetData.InTransaction: boolean;
begin
  Result := False;
end;

procedure TDataSetData.StartTransaction;
begin

end;

procedure TDataSetData.Commit;
begin

end;

procedure TDataSetData.Rollback;
begin

end;

{ TSourceDataLink }

constructor TSourceDataLink.Create(Owner: TDataSetLink);
begin
  inherited Create;

  FOwner := Owner;
end;

procedure TSourceDataLink.ActiveChanged;
begin
  (FOwner.Collection as TDataSetLinks).FOwner.LinkActiveChanged(Active);
end;


{ TDataSetLink }

constructor TDataSetLink.Create(Collection: TCollection);
begin
  inherited;

  FDataLink := TSourceDataLink.Create(Self);
  FDataSource := TDataSource.Create(nil);
  FDataLink.DataSource := FDataSource;
end;

destructor TDataSetLink.Destroy;
begin
  FDataSource.DataSet := nil;
  FDataLink.DataSource := nil;
  FDataSource.Free;
  FDataLink.Free;

  inherited;
end;

function TDataSetLink.GetDataSet: TDataSet;
begin
  if FDataSource <> nil then
    Result := FDataSource.DataSet
  else
    Result := nil;
end;

procedure TDataSetLink.SetDataSet(const Value: TDataSet);
begin
  if DataSet <> Value then
    FDataSource.DataSet := Value;
end;

function TDataSetLink.GetSchemaName: string;
begin
  Result := FSchemaName;
end;

procedure TDataSetLink.SetSchemaName(const Value: string);
begin
  FSchemaName := Value;
end;

function TDataSetLink.GetTableName: string;
begin
  if FTableName <> '' then
    Result := FTableName
  else if DataSet <> nil then
    Result := DataSet.Name
  else
    Result := '';
end;

procedure TDataSetLink.SetTableName(const Value: string);
begin
  if FTableName <> Value then
    FTableName := Value;
end;

function TDataSetLink.GetTableNameStored: boolean;
begin
  Result := FTableName <> '';
end;

procedure TDataSetLink.AssignTo(Dest: TPersistent);
begin
  if Dest is TDataSetLink then begin
    TDataSetLink(Dest).DataSet := DataSet;
    TDataSetLink(Dest).SchemaName := FSchemaName;
    TDataSetLink(Dest).TableName := FTableName;
  end
  else
    inherited;
end;

function TDataSetLink.GetDisplayName: string;
begin
  Result := GetSchemaName;
  if Result <> '' then
    Result := Result + '.';
  Result := Result + GetTableName;

  if Result = '' then
    Result := ClassName;
end;

{ TDataSetLinks }

constructor TDataSetLinks.Create(AOwner: TCustomVirtualQuery);
begin
  inherited Create(TDataSetLink);

  FOwner := AOwner;
end;

destructor TDataSetLinks.Destroy;
begin
  inherited;
end;


function TDataSetLinks.GetItem(Index: Integer): TDataSetLink;
begin
  Result := TDataSetLink(inherited Items[Index]);
end;

procedure TDataSetLinks.SetItem(Index: Integer; Value: TDataSetLink);
begin
  inherited Items[Index] := Value;
end;

function TDataSetLinks.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

procedure TDataSetLinks.Update(Item: TCollectionItem);
begin
  if (not (csLoading in FOwner.ComponentState)) and FOwner.Active then
    FOwner.Close;
end;

function TDataSetLinks.Add: TDataSetLink;
begin
  Result := TDataSetLink(inherited Add);
end;

function TDataSetLinks.Add(DataSet: TDataSet): TDataSetLink;
begin
  Result := Add(DataSet, '', DataSet.Name);
end;

function TDataSetLinks.Add(DataSet: TDataSet; const TableName: string): TDataSetLink;
begin
  Result := Add(DataSet, '', TableName);
end;

function TDataSetLinks.Add(DataSet: TDataSet; const SchemaName: string; const TableName: string): TDataSetLink;
begin
  Result := Add;

  Result.DataSet := DataSet;
  if TableName <> '' then
    Result.TableName := TableName;
  Result.FSchemaName := SchemaName;
end;

{ TVirtualDataSetUpdater }

procedure TVirtualDataSetUpdater.SetUpdateQueryOptions(const StatementType: TStatementType);
var
  DestRecordSet: TCRRecordSet;
begin
  CheckIRecordSet; // can be inactive
  DestRecordSet := TDBAccessUtils.GetIRecordSet(FUpdateQuery as TCustomDADataSet);

  DestRecordSet.SetProp(prExtendedFieldsInfo, False);
end;

function TVirtualDataSetUpdater.PerformSQL(const SQL: string; const StatementTypes: TStatementTypes): boolean;
begin
  try
    Result := inherited PerformSQL(SQL, StatementTypes);
  except
    on E: Exception do begin
      if (E is ESQLiteError) and (ESQLiteError(E).ErrorCode = SQLITE_EMPTY) then
        raise EVirtualQueryError.Create(SDataSetNotOpened)
      else
        raise;
    end;
  end;
end;

{ TVirtualDataSetService }

procedure TVirtualDataSetService.CreateDataSetUpdater;
begin
  SetDataSetUpdater(TVirtualDataSetUpdater.Create(Self));
end;

procedure TVirtualDataSetService.CreateSQLGenerator;
begin
  SetSQLGenerator(TVirtualSQLGenerator.Create(TDASQLGeneratorService));
end;

function TVirtualDataSetService.DetectCanModify: boolean;
begin
  Result := inherited DetectCanModify or
    not FDataSet.ReadOnly and FIsAnyFieldCanBeModified;
end;

function TVirtualDataSetService.GetRecCount: integer;
var
  St: string;
  UpdateQuery: TCustomDADataSet;
//  MonitorClass: TDASQLMonitorClass;
//  MessageID: cardinal;
begin
//  if Options.FTableCreationMode = cmOnDemand then
//    InternalRegisterLinks;

  Result := 0;
  St := Trim(FDataSet.SQLRecCount.Text);
  if St = '' then
    St := FSQLGenerator.GenerateRecCountSQL;

  TVirtualDataSetUpdater(FUpdater).CheckUpdateQuery(stCustom);
  UpdateQuery := TCustomDADataSet(FUpdater.UpdateQuery);
  UpdateQuery.SQL.Text := St;
  UpdateQuery.Params.Assign(FDataSet.Params);

//  MonitorClass := TDASQLMonitorClass(TDBAccessUtils.SQLMonitorClass(UsedConnection));
//  if MonitorClass.HasMonitor or FDataSet.Debug then
//    MonitorClass.SQLExecute(FDataSet, St, UpdateQuery.Params, 'Get RecordCount', MessageID, True);

  UpdateQuery.Open;
  if not UpdateQuery.EOF then
    Result := UpdateQuery.Fields[0].AsInteger;

//  if MonitorClass.HasMonitor or FDataSet.Debug then
//    MonitorClass.SQLExecute(FDataSet, St, UpdateQuery.Params, 'Get RecordCount', MessageID, False);
end;

{ TVirtualTransaction }

function TVirtualTransaction.GetITransactionClass: TCRTransactionClass;
begin
  Result := TCRVirtualTransaction;
end;

{ TVirtualConnection }

constructor TVirtualConnection.Create(Owner: TComponent);
begin
  inherited;

  LoginPrompt := False;
end;

function TVirtualConnection.GetIConnectionClass: TCRConnectionClass;
begin
  Result := TCRVirtualConnection;
end;

function TVirtualConnection.GetIRecordSetClass: TCRRecordSetClass;
begin
  Result := TCRVirtualRecordSet;
end;

function TVirtualConnection.GetITransactionClass: TCRTransactionClass;
begin
  Result := TCRVirtualTransaction;
end;

function TVirtualConnection.GetIMetaDataClass: TCRMetaDataClass;
begin
  Result := TCRVirtualMetaData;
end;

procedure TVirtualConnection.CreateIConnection;
begin
  if FIConnection = nil then begin
    SetIConnection(GetIConnectionClass.Create);
    FIConnection.SetProp(prTableCreationMode, TVirtualQueryOptions(FVirtualQuery.Options).FTableCreationMode);
  end;
end;

procedure TVirtualConnection.DoConnect;
begin

  inherited;

  if TVirtualQueryOptions(FVirtualQuery.Options).FTableCreationMode = cmAll then
    FVirtualQuery.InternalRegisterLinks;
end;

function TVirtualConnection.CreateTransaction: TDATransaction;
begin
  Result := TVirtualTransaction.Create(nil);
  Result.DefaultConnection := Self;
end;

function TVirtualConnection.CreateDataSet(AOwner: TComponent = nil): TCustomDADataSet;
begin
  Result := TCustomVirtualQuery.Create(AOwner);
  TCustomVirtualQuery(Result).SetInternalConnection(Self);
  TCustomVirtualQuery(Result).SetLockRegisterLinks(True);
end;

procedure TVirtualConnection.RegisterDataSetLinks;
var
  i: integer;
  SourceDataSet: TDataSetLink;
begin
  for i := 0 to FVirtualQuery.FSourceDataSets.Count - 1 do begin
    SourceDataSet := FVirtualQuery.FSourceDataSets[i];

    if (SourceDataSet.DataSet is TMemDataSet) and (TMemDataSetHelper(SourceDataSet.DataSet).Data is TMemData) then
      TCRVirtualConnection(FIConnection).RegisterVirtualData(SourceDataSet.SchemaName, SourceDataSet.TableName,
        TMemDataSetData.Create(TMemDataSet(SourceDataSet.DataSet)))
    else if SourceDataSet.DataSet is TDataSet then
      TCRVirtualConnection(FIConnection).RegisterVirtualData(SourceDataSet.SchemaName, SourceDataSet.TableName,
        TDataSetData.Create(SourceDataSet.DataSet));
  end;
end;

{ TVirtualQueryOptions }

constructor TVirtualQueryOptions.Create(Owner: TCustomDADataSet);
begin
  inherited;

  FTableCreationMode := cmAll;
  ExtendedFieldsInfo := True;
  SetFieldsReadOnly := True;
end;

procedure TVirtualQueryOptions.SetTableCreationMode(const Value: TTableCreationMode);
begin
  if Value <> FTableCreationMode then begin
    TCustomVirtualQuery(FOwner).CheckInactive;
    FTableCreationMode := Value;
    if (TCustomVirtualQuery(FOwner).FIRecordSet <> nil) and (TCustomVirtualQuery(FOwner).FIRecordSet.GetConnection <> nil) then
      TCustomVirtualQuery(FOwner).FIRecordSet.GetConnection.SetProp(prTableCreationMode, Value);
  end;
end;

{ TCustomVirtualQuery }

constructor TCustomVirtualQuery.Create(Owner: TComponent);
begin
  inherited;

  FSourceDataSets := TDataSetLinks.Create(Self);

  FOwnConnection := not (Owner is TVirtualQuery);
  if FOwnConnection then begin
    FInternalConnection := TVirtualConnection.Create(nil);
    FInternalConnection.FVirtualQuery := Self;
    KeepDesignConnected := False;
  end;
end;

destructor TCustomVirtualQuery.Destroy;
begin
  inherited;

  if FOwnConnection then
    FInternalConnection.Free;
  FSourceDataSets.Free;
end;

procedure TCustomVirtualQuery.Prepare;
begin
  if not Prepared and not Active then
    BeginConnection;

  if Options.FTableCreationMode = cmOnDemand then
    InternalRegisterLinks;

  inherited;
end;

function TCustomVirtualQuery.GetKeepDesignConnected: boolean;
begin
  Result := FInternalConnection.Options.KeepDesignConnected;
end;

procedure TCustomVirtualQuery.SetKeepDesignConnected(Value: boolean);
begin
  FInternalConnection.Options.KeepDesignConnected := Value;
end;

procedure TCustomVirtualQuery.SetSourceDataSets(const Value: TDataSetLinks);
begin
  FSourceDataSets.Assign(Value);
end;

function TCustomVirtualQuery.GetOptions: TVirtualQueryOptions;
begin
  Result := TVirtualQueryOptions(inherited Options);
end;

procedure TCustomVirtualQuery.SetOptions(const Value: TVirtualQueryOptions);
begin
  Options.Assign(Value);
end;

procedure TCustomVirtualQuery.SetInternalConnection(const Value: TVirtualConnection);
begin
  FInternalConnection := Value;
end;

procedure TCustomVirtualQuery.SetLockRegisterLinks(Value: boolean);
begin
  FLockRegisterLinks := Value;
end;

procedure TCustomVirtualQuery.LinkActiveChanged(Value: boolean);
begin
  if Value and FStreamedActive then
    SetActive(True);
end;

procedure TCustomVirtualQuery.InternalRegisterLinks;
begin
  if not FLockRegisterLinks then begin
    FLockRegisterLinks := True;
    FInternalConnection.RegisterDataSetLinks;
  end;
end;

function TCustomVirtualQuery.GetDataSetServiceClass: TDataSetServiceClass;
begin
  Result := TVirtualDataSetService;
end;

function TCustomVirtualQuery.CreateOptions: TDADataSetOptions;
begin
  Result := TVirtualQueryOptions.Create(Self);
end;


procedure TCustomVirtualQuery.AssignTo(Dest: TPersistent);
var
  stIdx: TStatementType;
begin
  if Dest is TCustomVirtualQuery then begin
    TCustomVirtualQuery(Dest).CachedUpdates := CachedUpdates;
    TCustomVirtualQuery(Dest).LocalConstraints := LocalConstraints;
    TCustomVirtualQuery(Dest).LocalUpdate := LocalUpdate;
    TCustomVirtualQuery(Dest).MasterSource := MasterSource;
    TCustomVirtualQuery(Dest).MasterFields := MasterFields;
    TCustomVirtualQuery(Dest).DetailFields := DetailFields;
    TCustomVirtualQuery(Dest).DetailDelay := DetailDelay;

    TCustomVirtualQuery(Dest).ParamCheck := ParamCheck;  // before SQL
    TCustomVirtualQuery(Dest).SQL.Text := SQL.Text;
    for stIdx := Low(FUpdateSQL) to High(FUpdateSQL) do
      if Assigned(TCustomVirtualQuery(Dest).FUpdateSQL[stIdx]) and Assigned(FUpdateSQL[stIdx]) then
        TCustomVirtualQuery(Dest).FUpdateSQL[stIdx].Text := FUpdateSQL[stIdx].Text;

    TCustomVirtualQuery(Dest).FilterSQL := FilterSQL;
    TCustomVirtualQuery(Dest).Macros.Assign(Macros);
    TCustomVirtualQuery(Dest).Params.Assign(Params);
    TCustomVirtualQuery(Dest).Debug := Debug;

    TCustomVirtualQuery(Dest).FetchRows := FetchRows;
    TCustomVirtualQuery(Dest).UniDirectional := UniDirectional;
    TCustomVirtualQuery(Dest).AutoCommit := AutoCommit;
    TCustomVirtualQuery(Dest).RefreshOptions := RefreshOptions;
    TCustomVirtualQuery(Dest).UpdatingTable := UpdatingTable;
    TCustomVirtualQuery(Dest).KeyFields := KeyFields;
    TCustomVirtualQuery(Dest).LockMode := LockMode;
    TCustomVirtualQuery(Dest).DMLRefresh := DMLRefresh;
    TCustomVirtualQuery(Dest).Options.Assign(Options);
    TCustomVirtualQuery(Dest).DataTypeMap.Assign(DataTypeMap);
    TCustomVirtualQuery(Dest).Encryption.Assign(Encryption);
    TCustomVirtualQuery(Dest).SmartFetch.Assign(SmartFetch);
    TCustomVirtualQuery(Dest).Conditions.Assign(Conditions);

    TCustomVirtualQuery(Dest).FSourceDataSets.Assign(FSourceDataSets);
  end;
end;

procedure TCustomVirtualQuery.Loaded;
begin
  inherited;

  SetActive(FStreamedActive);
end;

function TCustomVirtualQuery.UsedConnection: TCustomDAConnection;
begin
  Result := FInternalConnection;
end;

procedure TCustomVirtualQuery.SetActive(Value: boolean);
var
  i: integer;
begin
  if Value <> Active then begin
    if (csLoading in ComponentState) then
      FStreamedActive := Value
    else if FStreamedActive then begin
      for i := 0 to FSourceDataSets.Count - 1 do
        if not FSourceDataSets[i].FDataLink.Active then begin
          inherited SetActive(False);
          Exit;
        end;

      FStreamedActive := False;

      inherited SetActive(True);
    end
    else
      inherited SetActive(Value);
  end;
end;

procedure TCustomVirtualQuery.Disconnect(NeedClose: boolean = True);
begin
  if NeedClose then begin
    Close;
    UnPrepare;
    if FieldDefs <> nil then
      FieldDefs.Updated := False;
  end
  else
    if FIRecordSet <> nil then
      FIRecordSet.Disconnect;
end;

procedure TCustomVirtualQuery.InternalExecute(Iters: integer; Offset: integer);
begin
  if Options.FTableCreationMode = cmOnDemand then
    InternalRegisterLinks;

  inherited;
end;

procedure TCustomVirtualQuery.InternalClose;
begin
  inherited;

  if FOwnConnection then begin
    FInternalConnection.Disconnect;
    FLockRegisterLinks := False;
  end;
end;

procedure TCustomVirtualQuery.BeforeOpenCursor(InfoQuery: boolean);
begin
  if Options.FTableCreationMode = cmOnDemand then
    InternalRegisterLinks;

  inherited;
end;

procedure TCustomVirtualQuery.InitFieldDefs;
begin
  FInternalConnection.Connect;

  inherited;
end;

end.
