
//////////////////////////////////////////////////
//  DB Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  Core Access
//////////////////////////////////////////////////

{$I Dac.inc}
unit CRJson;

interface

uses
  Classes, SysUtils,
  CRTypes, CLRClasses, CRParser;

const
  lxLeftCurBracket = lxMaxSymbolValue + 1;
  lxRightCurBracket = lxLeftCurBracket + 1;

type
  TJSONTag = (jtNone, jtEnd, jtObject, jtObjectEnd, jtPair, jtArray, jtArrayEnd, jtString, jtNumber, jtBoolean, jtNull, jtComma, jtColon,
              jtObjectId, jtInt32, jtInt64, jtDateTime, jtJavaCode, jtDeprecated, jtJavaScopeCode, jtRegex, jtTimeStamp, jtBinary, jtDouble);

  TJSONValue = class abstract
  private
    FTag: TJSONTag;
    FParent: TJSONValue;
    FLevel: integer;
    FOffset: Int64;
    FSize: integer;
    FActualName: string;
  protected
    constructor Create(const Tag: TJSONTag; const Parent: TJSONValue); overload;

    function GetAsString: string; virtual;
    function GetValuePtr: IntPtr; virtual;
  public
    constructor Create(const Parent: TJSONValue); overload; virtual;

    property Parent: TJSONValue read FParent;
    property Tag: TJSONTag read FTag;
    property Offset: Int64 read FOffset write FOffset;
    property Size: integer read FSize write FSize;
    property ActualName: string read FActualName write FActualName;

    property AsString: string read GetAsString;
    property ValuePtr: IntPtr read GetValuePtr;
  end;

  TJSONNull = class(TJSONValue)
  public
    constructor Create(const Parent: TJSONValue); override;
  end;

  TJSONString = class abstract(TJSONValue)
  private
    function GetValue: string;
    procedure SetValue(const AValue: string);

    function GetAsAnsiString: AnsiString; virtual;
    procedure SetAsAnsiString(const AValue: AnsiString); virtual;
    function GetAsWideString: WideString; virtual;
    procedure SetAsWideString(const AValue: WideString); virtual;
  protected
    function GetAsString: string; override;
  public
    constructor Create(const Parent: TJSONValue); override;

    property Value: string read GetValue write SetValue;
    property AsAnsiString: AnsiString read GetAsAnsiString write SetAsAnsiString;
    property AsWideString: WideString read GetAsWideString write SetAsWideString;
  end;

  TJSONAnsiString = class(TJSONString)
  private
    FValue: AnsiString;

    function GetAsAnsiString: AnsiString; override;
    procedure SetAsAnsiString(const AValue: AnsiString); override;
    function GetAsWideString: WideString; override;
    procedure SetAsWideString(const AValue: WideString); override;
  protected
    function GetValuePtr: IntPtr; override;
  end;

  TJSONWideString = class(TJSONString)
  private
    FValue: WideString;

    function GetAsAnsiString: AnsiString; override;
    procedure SetAsAnsiString(const AValue: AnsiString); override;
    function GetAsWideString: WideString; override;
    procedure SetAsWideString(const AValue: WideString); override;
  protected
    function GetValuePtr: IntPtr; override;
  end;

  TJSONNumber = class(TJSONAnsiString)
  private
    FSubtype: TJSONTag;
  public
    constructor Create(const Parent: TJSONValue); override;

    property Subtype: TJSONTag read FSubtype;
  end;

  TJSONBoolean = class(TJSONValue)
  private
    FValue: boolean;
  protected
    function GetAsString: string; override;
  public
    constructor Create(const Parent: TJSONValue); override;

    property Value: boolean read FValue write FValue;
  end;

  TJSONPair = class(TJSONValue)
  private
    FName: TJSONString;
    FValue: TJSONValue;
  public
    constructor Create(const Parent: TJSONValue); override;
    destructor Destroy; override;

    property Name: TJSONString read FName write FName;
    property Value: TJSONValue read FValue write FValue;
  end;

  TJSONPairs = class(TList)
  private
    function Get(Index: Integer): TJSONPair;
    procedure Put(Index: Integer; const Value: TJSONPair);
  public
    function GetPair(const Name: string): TJSONPair;

    property Items[Index: Integer]: TJSONPair read Get write Put; default;
  end;

  TJSONObject = class(TJSONValue)
  private
    FPairs: TJSONPairs;

    procedure Clear;
    function GetValue(const Name: string): TJSONValue;
  public
    constructor Create(const Parent: TJSONValue); override;
    destructor Destroy; override;

    procedure AddPair(const Pair: TJSONPair);

    property Pairs: TJSONPairs read FPairs;
    property ValueByName[const Name: string]: TJSONValue read GetValue; default;
  end;

  TJSONArray = class(TJSONValue)
  private
    FElements: TList;

    procedure Clear;
  public
    constructor Create(const Parent: TJSONValue); override;
    destructor Destroy; override;

    procedure AddValue(const Value: TJSONValue);

    property Elements: TList read FElements;
  end;

  TCustomJSONReader = class
  private
    FEncoding: Encoding;

    FCurrentTag: TJSONTag;
  protected
    FStream: TStream;
    FRootValue,
    FCurrentValue: TJSONValue;

    procedure Initialize; virtual;
    procedure Finalize; virtual; abstract;

    procedure SetValueNames(const Value: TJSONValue; Name: string);

    function ReadNext: TJSONTag; virtual; abstract;

    function InternalRead(out Tag: TJSONTag): TJSONValue; virtual;
    procedure InternalReadObject(const Obj: TJSONObject);
    function ReadObject: TJSONObject; virtual;
    function ReadArray: TJSONArray; virtual;
    function ReadPair: TJSONPair; virtual;
    function ReadString: TJSONString; virtual;
    function ReadNumber: TJSONNumber; virtual;
    function ReadBoolean: TJSONBoolean; virtual;
    function ReadNull: TJSONNull; virtual;

    function Read(const Stream: TStream; AEncoding: Encoding = nil; const Name: string = ''): TJSONValue; virtual;
  end;

  TJSONReader = class(TCustomJSONReader)
  private
    FParser: TParser;
    Code: integer;
    Lexem: string;
  protected
    procedure Initialize; override;
    procedure Finalize; override;

    function ReadNext: TJSONTag; override;
    function ReadString: TJSONString; override;
    function ReadNumber: TJSONNumber; override;
    function ReadBoolean: TJSONBoolean; override;
  public
    function Read(const JSON: string; const Name: string = ''): TJSONValue; reintroduce; overload;
    function Read(const Stream: TStream; AEncoding: Encoding = nil; const Name: string = ''): TJSONValue; overload; override;
  end;

  TCustomJSONWriter = class
  protected
    procedure Initialize; virtual; abstract;
    procedure Finalize; virtual; abstract;

    function InternalWrite(const Value: TJSONValue): string; virtual;

    procedure WriteObjectBegin(const Value: TJSONObject); virtual; abstract;
    procedure WriteObjectEnd(const Value: TJSONObject); virtual; abstract;
    procedure WriteObject(const Value: TJSONObject); virtual;
    procedure WriteArrayBegin(const Value: TJSONArray); virtual; abstract;
    procedure WriteArrayEnd(const Value: TJSONArray); virtual; abstract;
    procedure WriteArray(const Value: TJSONArray); virtual;
    procedure WritePair(const Value: TJSONPair); virtual; abstract;
    procedure WriteNumber(const Value: TJSONNumber); virtual; abstract;
    procedure WriteString(const Value: TJSONString); virtual; abstract;
    procedure WriteBoolean(const Value: TJSONBoolean); virtual; abstract;
    procedure WriteNull(const Value: TJSONNull); virtual; abstract;
    procedure WriteSeparator; virtual; abstract;

    procedure Write(const Value: TJSONValue; out JSON: string); virtual;
  end;

  TJSONWriter = class(TCustomJSONWriter)
  private
    FBuilder: StringBuilder;
  protected
    procedure Initialize; override;
    procedure Finalize; override;

    function InternalWrite(const Value: TJSONValue): string; override;

    procedure WriteObjectBegin(const Value: TJSONObject); override;
    procedure WriteObjectEnd(const Value: TJSONObject); override;
    procedure WriteArrayBegin(const Value: TJSONArray); override;
    procedure WriteArrayEnd(const Value: TJSONArray); override;
    procedure WritePair(const Value: TJSONPair); override;
    procedure WriteNumber(const Value: TJSONNumber); override;
    procedure WriteString(const Value: TJSONString); override;
    procedure WriteBoolean(const Value: TJSONBoolean); override;
    procedure WriteNull(const Value: TJSONNull); override;
    procedure WriteSeparator; override;
  public
    procedure Write(const Value: TJSONValue; out JSON: string); override;
  end;

implementation

uses
  Windows;

function IsQuoted(const Value: string): boolean;
var
  l: integer;
begin
  l := Length(Value);
  if (l <= 1) then
    Result := False
  else
    Result := (Value[1] = '"') and (Value[l] = '"');
end;

function Quote(const Value: string): string;
begin
  if not IsQuoted(Value) then
    Result := '"' + Value + '"'
  else
    Result := Value;
end;

function UnQuote(const Value: string): string;
begin
  if IsQuoted(Value) then
    Result := Copy(Value, 2, length(Value) - 2)
  else
    Result := Value;
end;

{ TJSONValue }

constructor TJSONValue.Create(const Tag: TJSONTag; const Parent: TJSONValue);
begin
  inherited Create;

  FTag := Tag;
  FParent := Parent;
  if FParent = nil then
    FLevel := 0
  else
    FLevel := FParent.FLevel + 1;

  FActualName := '';
  FSize := 0;
  FOffset := 0;
end;

constructor TJSONValue.Create(const Parent: TJSONValue);
begin
  Create(jtNone, Parent);
end;

function TJSONValue.GetAsString: string;
begin
  Result := '';
end;

function TJSONValue.GetValuePtr: IntPtr;
begin
  raise Exception.Create('Cannot access ValuePtr');
end;

{ TJSONNull }

constructor TJSONNull.Create(const Parent: TJSONValue);
begin
  inherited Create(jtNull, Parent);
end;

{ TJSONString }

constructor TJSONString.Create(const Parent: TJSONValue);
begin
  inherited Create(jtString, Parent);

  SetValue('');
end;

function TJSONString.GetValue: string;
begin
  if (Self is TJSONAnsiString) then
    Result := string(AsAnsiString)
  else
    Result := string(AsWideString);
end;

procedure TJSONString.SetValue(const AValue: string);
begin
  if (Self is TJSONAnsiString) then
    AsAnsiString := AnsiString(AValue)
  else
    AsWideString := WideString(AValue);
end;

function TJSONString.GetAsAnsiString: AnsiString;
begin
  Assert(False);
end;

procedure TJSONString.SetAsAnsiString(const AValue: AnsiString);
begin
  Assert(False);
end;

function TJSONString.GetAsWideString: WideString;
begin
  Assert(False);
end;

procedure TJSONString.SetAsWideString(const AValue: WideString);
begin
  Assert(False);
end;

function TJSONString.GetAsString: string;
begin
  Result := GetValue;
end;

{ TJSONAnsiString }

function TJSONAnsiString.GetAsAnsiString: AnsiString;
begin
  Result := FValue;
end;

procedure TJSONAnsiString.SetAsAnsiString(const AValue: AnsiString);
begin
  FValue := AValue;
end;

function TJSONAnsiString.GetAsWideString: WideString;
begin
  Result := WideString(FValue);
end;

procedure TJSONAnsiString.SetAsWideString(const AValue: WideString);
begin
  FValue := AnsiString(AValue);
end;

function TJSONAnsiString.GetValuePtr: IntPtr;
begin
  if Length(FValue) > 0 then
    Result := @FValue[1]
  else
    Result := nil;
end;

{ TJSONWideString }

function TJSONWideString.GetAsAnsiString: AnsiString;
begin
  Result := AnsiString(FValue);
end;

procedure TJSONWideString.SetAsAnsiString(const AValue: AnsiString);
begin
  FValue := WideString(AValue);
end;

function TJSONWideString.GetAsWideString: WideString;
begin
  Result := FValue;
end;

procedure TJSONWideString.SetAsWideString(const AValue: WideString);
begin
  FValue := AValue;
end;

function TJSONWideString.GetValuePtr: IntPtr;
begin
  if Length(FValue) > 0 then
    Result := @FValue[1]
  else
    Result := nil;
end;

{ TJSONNumber }

constructor TJSONNumber.Create(const Parent: TJSONValue);
begin
  inherited Create(jtNumber, Parent);

  SetValue('0');
  FSubtype := jtInt64;
end;

{ TJSONBoolean }

constructor TJSONBoolean.Create(const Parent: TJSONValue);
begin
  inherited Create(jtBoolean, Parent);

  FValue := False;
end;

function TJSONBoolean.GetAsString: string;
begin
  Result := BoolToStr(FValue, True);
end;

{ TJSONPair }

constructor TJSONPair.Create(const Parent: TJSONValue);
begin
  inherited Create(jtPair, Parent);

  FName := nil;
  FValue := nil;
end;

destructor TJSONPair.Destroy;
begin
  FName.Free;
  FValue.Free;

  inherited;
end;

{ TJSONPairs }

function TJSONPairs.Get(Index: Integer): TJSONPair;
begin
  Result := TJSONPair(inherited Get(Index));
end;

procedure TJSONPairs.Put(Index: Integer; const Value: TJSONPair);
begin
  inherited Put(Index, Pointer(Value));
end;

function TJSONPairs.GetPair(const Name: string): TJSONPair;
var
  i: integer;
  TmpPair: TJSONPair;
begin
  Result := nil;

  for i := 0 to Count - 1 do begin
    TmpPair := Get(i);
    if SameText(TmpPair.FName.GetValue, Name) then begin
      Result := TmpPair;
      Break;
    end;
  end;
end;

{ TJSONObject }

constructor TJSONObject.Create(const Parent: TJSONValue);
begin
  inherited Create(jtObject, Parent);

  FPairs := TJSONPairs.Create;
end;

destructor TJSONObject.Destroy;
begin
  Clear;
  FPairs.Free;

  inherited;
end;

procedure TJSONObject.Clear;
var
  i: integer;
begin
  for i := 0 to FPairs.Count - 1 do
    TJSONValue(FPairs[i]).Free;
  FPairs.Clear;
end;

function TJSONObject.GetValue(const Name: string): TJSONValue;

  function InternalGetValue(const Value: TJSONValue; const Name: string): TJSONValue;
  var
    i: integer;
  begin
    Result := nil;

    if Value = nil then
      Exit
    else
    case Value.FTag of
      jtObject: begin
        for i := 0 to TJSONObject(Value).FPairs.Count - 1 do begin
          Result := InternalGetValue(TJSONObject(Value).FPairs[i], Name);
          if Result <> nil then
            Break;
        end;
      end;
      jtArray: begin
        for i := 0 to TJSONArray(Value).FElements.Count - 1 do begin
          if SameText(TJSONValue(TJSONArray(Value).FElements[i]).ActualName, Name) then
            Result := TJSONValue(TJSONArray(Value).FElements[i])
          else
            Result := InternalGetValue(TJSONArray(Value).FElements[i], Name);
          if Result <> nil then
            Break;
        end;
      end;
      jtPair:
        if SameText(TJSONPair(Value).FValue.ActualName, Name) then
          Result := TJSONPair(Value).FValue
        else
          Result := InternalGetValue(TJSONPair(Value).FValue, Name);
    end;
  end;

begin
  Result := InternalGetValue(Self, Name);
end;

procedure TJSONObject.AddPair(const Pair: TJSONPair);
begin
  Pair.FParent := Self;
  FPairs.Add(Pair);
end;

{ TJSONArray }

constructor TJSONArray.Create(const Parent: TJSONValue);
begin
  inherited Create(jtArray, Parent);

  FElements := TList.Create;
end;

destructor TJSONArray.Destroy;
begin
  Clear;
  FElements.Free;

  inherited;
end;

procedure TJSONArray.Clear;
var
  i: integer;
begin
  for i := 0 to FElements.Count - 1 do
    TJSONValue(FElements[i]).Free;
  FElements.Clear;
end;

procedure TJSONArray.AddValue(const Value: TJSONValue);
begin
  FElements.Add(Value);
end;

{ TJOSNReader }

procedure TCustomJSONReader.Initialize;
begin
  FRootValue := nil;
  FCurrentValue := nil;
  FCurrentTag := jtNone;
end;

procedure TCustomJSONReader.SetValueNames(const Value: TJSONValue; Name: string);
var
  i: integer;
begin
  if Value = nil then
    Exit;

  Value.ActualName := Name;

  if Value is TJSONObject then begin
    if Name <> '' then
      Name := Name + '.';

    for i := 0 to TJSONObject(Value).Pairs.Count - 1 do
      SetValueNames(TJSONObject(Value).Pairs[i].Value, Name + TJSONObject(Value).Pairs[i].Name.Value);
  end
  else if Value is TJSONArray then begin
    if Name <> '' then
      Name := Name + '.';

    for i := 0 to TJSONArray(Value).Elements.Count - 1 do
      SetValueNames(TJSONArray(Value).Elements[i], Name + 'item[' + IntToStr(i) + ']');
  end;
end;

function TCustomJSONReader.InternalRead(out Tag: TJSONTag): TJSONValue;
begin
  Result := nil;
  Tag := ReadNext;

  case Tag of
    jtNone,
    jtEnd:;
    jtObject: Result := ReadObject;
    jtArray: Result := ReadArray;
    jtString: Result := ReadString;
    jtNumber: Result := ReadNumber;
    jtBoolean: Result := ReadBoolean;
    jtNull: Result := ReadNull;
  end;
end;

procedure TCustomJSONReader.InternalReadObject(const Obj: TJSONObject);
var
  Pair: TJSONPair;
begin
  while True do begin
    Pair := ReadPair;
    if Pair <> nil then
      Obj.AddPair(Pair)
    else
      Break;
  end;
end;

function TCustomJSONReader.ReadObject: TJSONObject;
var
  OldValue: TJSONValue;
begin
  OldValue := FCurrentValue;

  try
    Result := TJSONObject.Create(FCurrentValue);
    if FRootValue = nil then
      FRootValue := Result;
    FCurrentValue := Result;

    InternalReadObject(Result);
  finally
    FCurrentValue := OldValue;
  end;
end;

function TCustomJSONReader.ReadArray: TJSONArray;
var
  Tag: TJSONTag;
  Value: TJSONValue;
  OldValue: TJSONValue;
begin
  OldValue := FCurrentValue;

  try
    Result := TJSONArray.Create(FCurrentValue);
    FCurrentValue := Result;

    while True do begin
      Value := InternalRead(Tag);

      if Tag in [jtEnd, jtArrayEnd] then
        Exit;

      if Tag = jtComma then
        Continue;

      Result.AddValue(Value);
    end;
  finally
    FCurrentValue := OldValue;
  end;
end;

function TCustomJSONReader.ReadPair: TJSONPair;
var
  Tag: TJSONTag;
  OldValue: TJSONValue;
  Name: TJSONString;
  Value: TJSONValue;
begin
  OldValue := FCurrentValue;

  try
    Result := TJSONPair.Create(FCurrentValue);
    FCurrentValue := Result;

    while True do begin
      Tag := ReadNext;
      if Tag in [jtEnd, jtObjectEnd] then begin
        FreeAndNil(Result);
        Exit;
      end;

      if Tag = jtComma then
        Continue;

      Break;
    end;

    Name := ReadString;
    if Name = nil then
      raise Exception.Create('Invalid pair name');

    Tag := ReadNext;
    if Tag <> jtColon then
      raise Exception.Create('Invalid pair, a colon is missing');

    Value := InternalRead(Tag);
    if Value = nil then
      raise Exception.Create('Invalid pair value');

    Result.FName := Name;
    Result.FValue := Value;
  finally
    FCurrentValue := OldValue;
  end;
end;

function TCustomJSONReader.ReadString: TJSONString;
begin
  Result := TJSONWideString.Create(FCurrentValue);
end;

function TCustomJSONReader.ReadNumber: TJSONNumber;
begin
  Result := TJSONNumber.Create(FCurrentValue);
end;

function TCustomJSONReader.ReadBoolean: TJSONBoolean;
begin
  Result := TJSONBoolean.Create(FCurrentValue);
end;

function TCustomJSONReader.ReadNull: TJSONNull;
begin
  Result := TJSONNull.Create(FCurrentValue);
end;

function TCustomJSONReader.Read(const Stream: TStream; AEncoding: Encoding = nil; const Name: string = ''): TJSONValue;
var
  Tag: TJSONTag;
begin
  FStream := Stream;
  FEncoding := AEncoding;

  Initialize;
  try
    InternalRead(Tag);
    Result := FRootValue;
    FRootValue := nil;

    if Result <> nil then
      SetValueNames(Result, Name);
  finally
    Finalize;
  end;
end;

{ TJSONReader }

procedure TJSONReader.Initialize;
begin
  inherited;

  FStream.Position := 0;
  FParser := TParser.Create(FStream, FEncoding);
  FParser.QuotedString := True;
  FParser.DecSeparator := '.';
end;

procedure TJSONReader.Finalize;
begin
  FParser.Free;
end;

function TJSONReader.ReadNext: TJSONTag;
begin
  Code := FParser.GetNext(Lexem);

  if Lexem = '{' then
    Result := jtObject
  else if Lexem = '}' then
    Result := jtObjectEnd
  else if Code = lxComma then
    Result := jtComma
  else if Code = lxColon then
    Result := jtColon
  else if Code = lxLeftSqBracket then
    Result := jtArray
  else if Code = lxRightSqBracket then
    Result := jtArrayEnd
  else if (Code = lcString) and IsQuoted(Lexem) then
    Result := jtString
  else if (Code = lcNumber) or (Code = lxDash) or (Code = lxPlus) then
    Result := jtNumber
  else if (Code = lcIdent) then begin
    if (LowerCase(Lexem) = 'false') or (LowerCase(Lexem) = 'true') then
      Result := jtBoolean
    else
      Result := jtNull
  end
  else
    Result := jtNone;
end;

function TJSONReader.ReadString: TJSONString;
var
  Value: string;
  n: integer;
  LastChar,
  PreLastChar: string;
begin
  Result := inherited ReadString;

  Value := '';
  try
    FParser.OmitBlank := False;
    repeat
      Value := Value + Lexem;
      n := Length(Value);
      if n >= 2 then
        LastChar := Value[n - 1]
      else
        LastChar := '';
      if n >= 3 then
        PreLastChar := Value[n - 2]
      else
        PreLastChar := '';

      if IsQuoted(Value) and ((LastChar <> '\') or (PreLastChar = '\')) then
        Break;
      Code := FParser.GetNext(Lexem);
    until Code = lcEnd;

    Result.Value := UnQuote(Value);
  finally
    FParser.OmitBlank := True;
  end;
end;

function TJSONReader.ReadNumber: TJSONNumber;
var
  Value: string;
begin
  Result := inherited ReadNumber;

  Value := '';
  FParser.OmitBlank := False;
  try

    while (Code <> lcEnd) and (Code <> lcBlank) and (Code <> lxComma) and (Code <> lxRightSqBracket) and (Lexem <> '}') do begin
      if (Pos('.', Lexem) > 0) or SameText(Lexem, 'e') then
        Result.FSubtype := jtDouble;
      Value := Value + Lexem;
      Code := FParser.GetNext(Lexem);
    end;

    Result.Value := Value;

    if Code <> lcEnd then
      FParser.Back;
  finally
    FParser.OmitBlank := True;
  end;
end;

function TJSONReader.ReadBoolean: TJSONBoolean;
begin
  Result := inherited ReadBoolean;

  Result.FValue := LowerCase(Lexem) = 'true';
end;

function TJSONReader.Read(const JSON: string; const Name: string = ''): TJSONValue;
var
  Buffer: TBytes;
begin
  FStream := TMemoryStream.Create;
  try
    Buffer := Encoding.Default.GetBytes(JSON);
    FStream.WriteBuffer(Buffer, Length(Buffer));
    Result := Read(FStream, Encoding.Default, Name);
  finally
    FStream.Free;
  end;
end;

function TJSONReader.Read(const Stream: TStream; AEncoding: Encoding = nil; const Name: string = ''): TJSONValue;
begin
  Result := inherited Read(Stream, AEncoding, Name);
end;

{ TCustomJSONWriter }

function TCustomJSONWriter.InternalWrite(const Value: TJSONValue): string;
begin
  case Value.FTag of
    jtObject: WriteObject(TJSONObject(Value));
    jtArray: WriteArray(TJSONArray(Value));
    jtString: WriteString(TJSONString(Value));
    jtNumber: WriteNumber(TJSONNumber(Value));
    jtBoolean: WriteBoolean(TJSONBoolean(Value));
    jtNull: WriteNull(TJSONNull(Value));
  end;
end;

procedure TCustomJSONWriter.WriteObject(const Value: TJSONObject);
var
  i, n: integer;
begin
  WriteObjectBegin(Value);
  n := Value.FPairs.Count - 1;
  for i := 0 to n do begin
    WritePair(TJSONPair(Value.FPairs[i]));
    if i < n then
      WriteSeparator;
  end;
  WriteObjectEnd(Value);
end;

procedure TCustomJSONWriter.WriteArray(const Value: TJSONArray);
var
  i, n: integer;
begin
  WriteArrayBegin(Value);
  n := Value.FElements.Count - 1;
  for i := 0 to n do begin
    InternalWrite(TJSONValue(Value.FElements[i]));
    if i < n then
      WriteSeparator;
  end;
  WriteArrayEnd(Value);
end;

procedure TCustomJSONWriter.Write(const Value: TJSONValue; out JSON: string);
begin
  Initialize;
  try
    JSON := InternalWrite(Value);
  finally
    Finalize;
  end;
end;

{ TJSONWriter }

procedure TJSONWriter.Initialize;
begin
  FBuilder := StringBuilder.Create(1024);
end;

procedure TJSONWriter.Finalize;
begin
  FBuilder.Free;
end;

function TJSONWriter.InternalWrite(const Value: TJSONValue): string;
begin
  inherited;

  if Value.FParent = nil then
    Result := FBuilder.ToString;
end;

procedure TJSONWriter.WriteObjectBegin(const Value: TJSONObject);
begin
  FBuilder.Append('{'#13#10);
end;

procedure TJSONWriter.WriteObjectEnd(const Value: TJSONObject);
begin
  FBuilder.Append(#13#10'}');
end;

procedure TJSONWriter.WriteArrayBegin(const Value: TJSONArray);
begin
  FBuilder.Append('['#13#10);
end;

procedure TJSONWriter.WriteArrayEnd(const Value: TJSONArray);
begin
  FBuilder.Append(#13#10']');
end;

procedure TJSONWriter.WritePair(const Value: TJSONPair);
begin
  WriteString(Value.FName);
  FBuilder.Append(':');
  InternalWrite(Value.FValue);
end;

procedure TJSONWriter.WriteNumber(const Value: TJSONNumber);
begin
  FBuilder.Append(Value.Value);
end;

procedure TJSONWriter.WriteString(const Value: TJSONString);
begin
  FBuilder.Append('"');
  FBuilder.Append(Value.Value);
  FBuilder.Append('"');
end;

procedure TJSONWriter.WriteBoolean(const Value: TJSONBoolean);
begin
  if Value.FValue then
    FBuilder.Append('true')
  else
    FBuilder.Append('false');
end;

procedure TJSONWriter.WriteNull(const Value: TJSONNull);
begin
  FBuilder.Append('null')
end;

procedure TJSONWriter.WriteSeparator;
begin
  FBuilder.Append(','#13#10);
end;

procedure TJSONWriter.Write(const Value: TJSONValue; out JSON: string);
begin
  inherited Write(Value, JSON);
end;

end.

