
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2020 Devart. All right reserved.
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFFunctionUni;

interface

{$IFDEF DBFENGINE}

uses
  SysUtils,
  CRTypes, CRFunctions,
  LiteCallVirtual, LiteFunctionVirtual,
{$IFNDEF UNIDACPRO}
  DBFParser;
{$ELSE}
  DBFParserUni;
{$ENDIF}

type
  TDBFArgumentType = (atString, atOrdinal, atNumeric, atBoolean, atDate, atAny);
  TDBFArgumentTypes = array of TDBFArgumentType;
  TDBFCheckArgumentNull = (caFirst, caAll, caNone);

  TDBFFunctionInfo = class
  private
    FFunctionName: string;
    FCode: integer;
    FArgumentCount: integer;
    FArgumentTypes: TDBFArgumentTypes;
    FCheckArgumentNull: TDBFCheckArgumentNull;
  public
    constructor Create(const FunctionName: string; Code: integer; ArgumentCount: integer; ArgumentTypes: TDBFArgumentTypes; CheckArgumentNull: TDBFCheckArgumentNull);
    destructor Destroy; override;
  end;

  TDBFFunctions = class
  private
    FFunctionInfos: TCRObjectList;

    function GetCount: integer;
    function GetFunctionInfo(Index: integer): TDBFFunctionInfo;

    procedure Check(const FunctionInfo: TDBFFunctionInfo; InValues: array of Variant);
  public
    constructor Create;
    destructor Destroy; override;

    procedure Add(const FunctionName: string; Code: integer; ArgumentCount: integer; ArgumentTypes: Variant; CheckArgumentNull: TDBFCheckArgumentNull);
    function Find(const FunctionName: string; ArgumentCount: integer): TDBFFunctionInfo; overload;
    function Find(const Code: integer; ArgumentCount: integer): TDBFFunctionInfo; overload;
    procedure Execute(const FunctionInfo: TDBFFunctionInfo; InValues: array of Variant; var ResultValue: Variant);

    property Count: integer read GetCount;
    property FunctionInfos[Index: Integer]: TDBFFunctionInfo read GetFunctionInfo; default;
  end;

  TDBFFunctionDesc = class(TLiteFunctionDesc)
  protected
    procedure DoFunction(Context: pSQLite3Context; ParamCount: Integer; pData: IntPtr); override;
  end;

  TDBFFunctionManager = class(TSQLiteFunctionManager)
  private
    procedure InternalFunction(InValues: array of Variant; var ResultValue: Variant);
  protected
    function GetFunctionDescClass: TLiteFunctionDescClass; override;
  public
    procedure RegisterDBFFunctions;
  end;

function VarIsDate(const Value: Variant): Boolean;
function VarIsBoolean(const Value: Variant): Boolean;
function CanCast(const Value: variant; const ToType: TVarType): boolean;
//function CastTo(const Value: variant; const ToType: TVarType): Variant;
function CastValue(const Value: variant; const ToType: TVarType; var ResultValue: variant): boolean;

var
  DBFFunctions: TDBFFunctions;

{$ENDIF}

implementation

{$IFDEF DBFENGINE}

uses
  Variants, Math,
  MemData, CRVirtualData,
  LiteClassesVirtual;

function VarIsDate(const Value: Variant): Boolean;
begin
  Result := TVarData(Value).VType = varDate;
end;

function VarIsBoolean(const Value: Variant): Boolean;
begin
  Result := TVarData(Value).VType = vtBoolean;
end;

function CanCast(const Value: variant; const ToType: TVarType): boolean;
begin
  case ToType of
    varDate: Result := VarIsNumeric(Value) or VarIsStr(Value);
  else
    Result := False;
  end;
end;

function CastValue(const Value: variant; const ToType: TVarType; var ResultValue: variant): boolean;
var
  IntValue: integer;
  DoubleValue: double;
//  DateValue: TDateTime;
begin
  Result := False;

  case ToType of
    varInteger:
      if VarIsOrdinal(Value) then begin
        ResultValue := integer(Value);
        Result := True;
      end
      else if VarIsStr(Value) and TryStrToInt(string(Value), IntValue) then begin
        ResultValue := IntValue;
        Result := True;
      end;
    varDouble:
      if VarIsFloat(Value) then begin
        ResultValue := double(Value);
        Result := True;
      end
      else if VarIsOrdinal(Value) then begin
        ResultValue := double(Value);
        Result := True;
      end
      else if VarIsStr(Value) and TryStrToFloat(string(Value), DoubleValue) then begin
        ResultValue := DoubleValue;
        Result := True;
      end;
    varDate:
      if VarIsDate(Value) then begin
        ResultValue := Value;
        Result := True;
      end
      else if VarIsNumeric(Value) then begin
        ResultValue := TDateTime(Value);
        Result := True;
      end
      else if VarIsStr(Value) then begin //and TryStrToDate(string(Value), DateValue{$IFDEF FPC}, 'YYYY-MM-DD', '-'{$ENDIF}) then begin
        ResultValue := ConvertStringToDateTime(dtDate, string(Value));
//        ResultValue := DateValue;
        Result := True;
      end;
    varString:
      if VarIsStr(Value) then begin
        ResultValue := string(Value);
        Result := True;
      end
      else if VarIsOrdinal(Value) then begin
        ResultValue := IntToStr(Value);
        Result := True;
      end
      else if VarIsFloat(Value) then begin
        ResultValue := FloatToStr(Value);
        Result := True;
      end
      else if VarIsDate(Value) then begin
        ResultValue := FormatDateTime('YYYYMMDD', Value);
        Result := True;
      end
      else begin
        ResultValue := VarToStr(Value);
        Result := True;
      end;
  else
    Result := False;
  end;
end;

{ TDBFFunctionInfo }

constructor TDBFFunctionInfo.Create(const FunctionName: string; Code: integer; ArgumentCount: integer; ArgumentTypes: TDBFArgumentTypes; CheckArgumentNull: TDBFCheckArgumentNull);
begin
  inherited Create;

  FFunctionName := FunctionName;
  FCode := Code;
  FArgumentCount := ArgumentCount;
  FArgumentTypes := ArgumentTypes;
  FCheckArgumentNull := CheckArgumentNull;
end;

destructor TDBFFunctionInfo.Destroy;
begin

  inherited;
end;

{ TDBFFunctions }

constructor TDBFFunctions.Create;
begin
  inherited;

  FFunctionInfos := TCRObjectList.Create;
end;

destructor TDBFFunctions.Destroy;
begin
  FFunctionInfos.Free;
end;

function TDBFFunctions.GetCount: integer;
begin
  Result := FFunctionInfos.Count;
end;

function TDBFFunctions.GetFunctionInfo(Index: integer): TDBFFunctionInfo;
begin
  Result := TDBFFunctionInfo(FFunctionInfos[Index]);
end;

procedure TDBFFunctions.Check(const FunctionInfo: TDBFFunctionInfo; InValues: array of Variant);
var
  i: integer;
  b: boolean;
begin
  for i := 0 to High(InValues) do
    if FunctionInfo.FCheckArgumentNull <> caNone then begin
      case FunctionInfo.FArgumentTypes[i] of
        atString: b := VarIsStr(InValues[i]);
        atOrdinal: b := VarIsOrdinal(InValues[i]);
        atNumeric: b := VarIsNumeric(InValues[i]);
        atBoolean: b := VarIsBoolean(InValues[i]);
        atDate: b := VarIsDate(InValues[i]) or CanCast(InValues[i], varDate);
        atAny: b := VarIsStr(InValues[i]) or
                    VarIsNumeric(InValues[i]) or
                    VarIsBoolean(InValues[i]) or
                    VarIsDate(InValues[i]) or CanCast(InValues[i], varDate);
      else
        b := False;
      end;

      if not b then
        raise Exception.CreateFmt('Invalid type of argument #%d for function %s', [i + 1, FunctionInfo.FFunctionName]);
  end;
end;

procedure TDBFFunctions.Add(const FunctionName: string; Code: integer; ArgumentCount: integer; ArgumentTypes: Variant; CheckArgumentNull: TDBFCheckArgumentNull);
var
  Info: TDBFFunctionInfo;
  Arr: TDBFArgumentTypes;
  i: integer;
begin
  Assert(ArgumentCount = (VarArrayHighBound(ArgumentTypes, 1) + 1));

  SetLength(Arr, ArgumentCount);
  for i := 0 to ArgumentCount - 1 do
    Arr[i] := TDBFArgumentType(ArgumentTypes[i]);
  Info := TDBFFunctionInfo.Create(FunctionName, Code, ArgumentCount, Arr, CheckArgumentNull);
  FFunctionInfos.Add(Info)
end;

function TDBFFunctions.Find(const FunctionName: string; ArgumentCount: integer): TDBFFunctionInfo;
var
  i: integer;
  Info: TDBFFunctionInfo;
begin
  Result := nil;

  for i := 0 to FFunctionInfos.Count - 1 do begin
    Info := GetFunctionInfo(i);
    if SameText(Info.FFunctionName, FunctionName) and (Info.FArgumentCount = ArgumentCount) then begin
      Result := Info;
      Break;
    end;
  end;
end;

function TDBFFunctions.Find(const Code: integer; ArgumentCount: integer): TDBFFunctionInfo;
var
  i: integer;
  Info: TDBFFunctionInfo;
begin
  Result := nil;

  for i := 0 to FFunctionInfos.Count - 1 do begin
    Info := GetFunctionInfo(i);
    if (Info.FCode = Code) and (Info.FArgumentCount = ArgumentCount) then begin
      Result := Info;
      Break;
    end;
  end;
end;

procedure TDBFFunctions.Execute(const FunctionInfo: TDBFFunctionInfo; InValues: array of Variant; var ResultValue: Variant);
var
  i, n, n1, n2: integer;
  IntVal: integer;
  StrVal, s, s1, s2: string;
  FloatVal: double;
  BoolVal: boolean;
  VarVal: Variant;
  ExprLen,
  ExprDecimals,
  DecimalPos,
  StrLen: integer;
  ExprChar: char;
begin
  if FunctionInfo.FCheckArgumentNull = caAll then begin
    for i := 0 to High(InValues) do
      if VarIsNull(InValues[i]) then
        Exit;
  end
  else if (FunctionInfo.FCheckArgumentNull = caFirst) and VarIsNull(InValues[0]) then
    Exit;

  Check(FunctionInfo, InValues);

  case FunctionInfo.FCode of
    lxVAL: begin
      StrVal := InValues[0];
      if TryStrToInt(StrVal, IntVal) then
        ResultValue := IntVal
      else if TryStrToFloat(StrVal, FloatVal) then
        ResultValue := FloatVal
      else
        Exit;
    end;
    lxABS:
      ResultValue := Abs(double(InValues[0]));
    lxFLOOR:
      ResultValue := Floor(double(InValues[0]));
    lxCEIL:
      ResultValue := Ceil(double(InValues[0]));
    lxROUND:
      ResultValue := Round(double(InValues[0]));
    lxINT:
      ResultValue := Trunc(double(InValues[0]));
    lxSQRT:
      ResultValue := Sqrt(double(InValues[0]));
    lxLOG:
      ResultValue := Ln(double(InValues[0]));
    lxLOG10:
      ResultValue := Log10(double(InValues[0]));
    lxSTR: begin
      ExprLen := 10;
      ExprDecimals := 0;
      ExprChar := ' ';

      if Length(InValues) > 1 then begin
        ExprLen := integer(InValues[1]);
        if (ExprLen < 1) or (ExprLen > 20) then
          ExprLen := 10;
      end;
      if Length(InValues) > 2 then begin
        ExprDecimals := integer(InValues[2]);
        if ExprDecimals < 0 then
          ExprDecimals := 0;
      end;
      if (Length(InValues) > 3) and (string(InValues[3]) <> '') then
        ExprChar := string(InValues[3])[1];

      if VarIsOrdinal(InValues[0]) then begin
        StrVal := IntToStr(integer(InValues[0]));
        DecimalPos := 0;
      end
      else if (ExprLen = 0) or (ExprDecimals = 0) then begin
        StrVal := IntToStr(Round(double(InValues[0])));
        DecimalPos := 0;
      end
      else begin
        StrVal := FloatToStr(double(InValues[0]));
        DecimalPos := Pos({$IFDEF USE_TFORMATSETTINGS}FormatSettings.{$ENDIF}DecimalSeparator, StrVal);
        StrLen := Length(StrVal);
        i := Max(ExprDecimals, StrLen - DecimalPos);
        if (DecimalPos + i) > ExprLen then
          i := ExprLen - DecimalPos;
        StrVal := Format('%.' + IntToStr(i) + 'f', [double(InValues[0])])
      end;

      if ExprLen > 0 then begin
        StrLen := Length(StrVal);
        if (StrLen > ExprLen) and (DecimalPos = 0) then
          StrVal := StringOfChar('*', ExprLen)
        else if StrLen < ExprLen then
          StrVal := StringOfChar(ExprChar, ExprLen - StrLen) + StrVal;
      end;

      ResultValue := StrVal;
    end;
    lxCHR:
      ResultValue := Chr(integer(InValues[0]));
    lxASC: begin
      StrVal := string(InValues[0]);
      if Length(StrVal) > 0 then
        ResultValue := Ord(StrVal[1])
      else
        ResultValue := 0;
    end;
    lxLTRIM:
      ResultValue := TrimLeft(string(InValues[0]));
    lxALLTRIM,
    lxTRIM:
      ResultValue := Trim(string(InValues[0]));
    lxLEN:
      ResultValue := Length(string(InValues[0]));
    lxLOWER:
      ResultValue := LowerCase(string(InValues[0]));
    lxUPPER:
      ResultValue := UpperCase(string(InValues[0]));
    lxPROPER: begin
      StrVal := LowerCase(string(InValues[0]));
      BoolVal := True;
      for i := 1 to Length(StrVal) do begin
        if StrVal[i] = ' ' then
          BoolVal := True
        else if BoolVal then begin
          StrVal[i] := UpperCase(StrVal[i])[1];
          BoolVal := False;
        end;
      end;
      ResultValue := StrVal;
    end;
    lxISUPPER: begin
      StrVal := string(InValues[0]);
      if Length(StrVal) > 0 then
        ResultValue := UpperCase(StrVal[1]) = StrVal[1]
      else
        ResultValue := False;
    end;
    lxISLOWER: begin
      StrVal := string(InValues[0]);
      if Length(StrVal) > 0 then
        ResultValue := LowerCase(StrVal[1]) = StrVal[1]
      else
        ResultValue := False;
    end;
    lxISDIGIT: begin
      StrVal := string(InValues[0]);
      if Length(StrVal) > 0 then
        ResultValue := CharInSet(StrVal[1], ['0'..'9'])
      else
        ResultValue := False;
    end;
    lxISALPHA: begin
      StrVal := string(InValues[0]);
      if Length(StrVal) > 0 then
        ResultValue := CharInSet(StrVal[1], ['a'..'z', 'A'..'Z'])
      else
        ResultValue := False;
    end;
    lxLEFT:
      ResultValue := Copy(string(InValues[0]), 1, integer(InValues[1]));
    lxRIGHT:
      ResultValue := Copy(string(InValues[0]), Length(string(InValues[0])) - integer(InValues[1]) + 1, Length(string(InValues[0])));
    lxSUBSTR:
      ResultValue := Copy(string(InValues[0]), integer(InValues[1]), integer(InValues[2]));
    lxPADL: begin
      if Length(InValues) = 3 then
        StrVal := string(InValues[2])
      else
        StrVal := ' ';
      if StrVal = '' then
        StrVal := ' ';

      ResultValue := StringOfChar(StrVal[1], integer(InValues[1]) - Length(string(InValues[0]))) + string(InValues[0]);
    end;
    lxPADR: begin
      if Length(InValues) = 3 then
        StrVal := string(InValues[2])
      else
        StrVal := ' ';
      if StrVal = '' then
        StrVal := ' ';

      ResultValue := string(InValues[0]) + StringOfChar(StrVal[1], integer(InValues[1]) - Length(string(InValues[0])));
    end;
    lxPADC: begin
      if Length(InValues) = 3 then
        s := string(InValues[2])
      else
        s := ' ';
      if s = '' then
        s := ' ';

      StrVal := string(InValues[0]);
      i := Trunc((integer(InValues[1]) - Length(StrVal)) / 2);
      StrVal := StringOfChar(s[1], i) + StrVal + StringOfChar(s[1], i);
      if Length(StrVal) < integer(InValues[1]) then
        StrVal := StrVal + s[1];
      ResultValue := StrVal;
    end;
    lxAT: begin
      s := string(InValues[1]);
      StrVal := string(InValues[0]);
      i := integer(InValues[2]);
      if i = 1 then
        ResultValue := Pos(StrVal, s)
      else begin
        s := Copy(s, i, Length(s));
        ResultValue := Pos(StrVal, s) + i;
      end;
    end;
    lxIIF: begin
      if boolean(InValues[0]) then
        ResultValue := InValues[1]
      else
        ResultValue := InValues[2];
    end;
    lxMIN:
      ResultValue := Min(double(InValues[0]), double(InValues[1]));
    lxMAX:
      ResultValue := Max(double(InValues[0]), double(InValues[1]));
    lxMOD:
      ResultValue := integer(InValues[0]) mod integer(InValues[1]);
    lxRECNO:;
    lxREPLICATE: begin
      StrVal := string(InValues[0]);
      ResultValue := '';
      for i := 0 to integer(InValues[1]) do
        ResultValue := ResultValue + StrVal;
    end;
    lxSPACE:
      ResultValue := StringOfChar(' ', integer(InValues[0]));
    lxDTOC: begin
      if VarIsNull(InValues[0]) or not CastValue(InValues[0], varDate, VarVal) then begin
        StrVal := FormatDateTime('YYYY-MM-DD', 0);
        for i := 1 to Length(StrVal) do
          if CharInSet(StrVal[i], ['a'..'z', 'A'..'Z', '0'..'9']) then
            StrVal[i] := ' ';
        ResultValue := StrVal;
        Exit;
      end;

      ResultValue := FormatDateTime('YYYY-MM-DD', TDateTime(VarVal));
    end;
    lxCTOD: begin
      if VarIsNull(InValues[0]) then begin
        ResultValue := 0;
        Exit;
      end;

      StrVal := string(InValues[0]);
      if TryStrToInt(Copy(StrVal, 1, 4), n) and TryStrToInt(Copy(StrVal, 5, 2), n1) and TryStrToInt(Copy(StrVal, 7, 2), n2) then
        ResultValue := EncodeDate(n, n1, n2)
      else
        ResultValue := ConvertStringToDateTime(dtDate, StrVal);
    end;
    lxDTOS: begin
      if VarIsNull(InValues[0]) or not CastValue(InValues[0], varDate, VarVal) then begin
        ResultValue := '        ';
        Exit;
      end;

      ResultValue := FormatDateTime('YYYYMMDD', TDateTime(VarVal));
    end;
    lxTTOC:
      ResultValue := FormatDateTime('hh:nn:ss', TDateTime(InValues[0]));
    lxTTOD:
      ResultValue := Trunc(TDateTime(InValues[0]));
    lxEMPTY: begin
      ResultValue := False;

      if VarIsNull(InValues[0]) then begin
        ResultValue := True;
        Exit;
      end;

      if VarIsStr(InValues[0]) then
        ResultValue := string(InValues[0]) = ''
      else if VarIsNumeric(InValues[0]) then
        ResultValue := double(InValues[0]) = 0
      else if VarIsBoolean(InValues[0]) then
        ResultValue := boolean(InValues[0]);
    end;
    lxSTRTRAN: begin
      if Length(InValues) > 2 then
        StrVal := string(InValues[2])
      else
        StrVal := '';
      ResultValue := StringReplace(string(InValues[0]), string(InValues[1]), StrVal, [rfReplaceAll]);
    end;
    lxCHRTRAN: begin
      StrVal := '';
      s := string(InValues[0]);
      s1 := string(InValues[1]);
      s2 := string(InValues[2]);
      n1 := Length(s);
      n2 := Length(s2);
      i := 1;
      while i <= n1 do begin
        n := Pos(s[i], s1);
        if n > 0 then begin
          if n <= n2 then
            StrVal := StrVal + s2[n];
        end
        else
          StrVal := StrVal + s[i];
        Inc(i);
      end;
      ResultValue := StrVal;
    end;
    lxDELETED:
      ResultValue := False;
    lxSTRIPF:;
  end;
end;

{ TDBFFunctionDesc }

procedure TDBFFunctionDesc.DoFunction(Context: pSQLite3Context; ParamCount: Integer; pData: IntPtr);
var
  Info: TDBFFunctionInfo;
  ResultValue: Variant;
begin
  Info := DBFFunctions.Find(Name, ParamCount);
  Assert(Info <> nil);

  DBFFunctions.Execute(Info, GetInParams(Context, ParamCount, pData), ResultValue);
  SetResult(Context, ResultValue);
end;

{ TDBFFunctionManager }

function TDBFFunctionManager.GetFunctionDescClass: TLiteFunctionDescClass;
begin
  Result := TDBFFunctionDesc;
end;

procedure TDBFFunctionManager.RegisterDBFFunctions;
var
  i: integer;
  Info: TDBFFunctionInfo;
begin
  for i := 0 to DBFFunctions.Count - 1 do begin
    Info := DBFFunctions[i];
    RegisterFunction(Info.FFunctionName, Info.FArgumentCount, InternalFunction);
  end;
end;

procedure TDBFFunctionManager.InternalFunction(InValues: array of Variant; var ResultValue: Variant);
begin
  // do nothing
end;

initialization
  DBFFunctions := TDBFFunctions.Create;
  DBFFunctions.Add('VAL',       lxVAL,        1, VarArrayOf([atAny]),     caFirst);
  DBFFunctions.Add('ABS',       lxABS,        1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('FLOOR',     lxFLOOR,      1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('CEIL',      lxCEIL,       1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('ROUND',     lxROUND,      1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('INT',       lxINT,        1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('SQRT',      lxSQRT,       1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('LOG',       lxLOG,        1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('LOG10',     lxLOG10,      1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('STR',       lxSTR,        1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('STR',       lxSTR,        2, VarArrayOf([atNumeric, atOrdinal]), caAll);
  DBFFunctions.Add('STR',       lxSTR,        3, VarArrayOf([atNumeric, atOrdinal, atOrdinal]), caAll);
  DBFFunctions.Add('STR',       lxSTR,        4, VarArrayOf([atNumeric, atOrdinal, atOrdinal, atString]), caAll);
  DBFFunctions.Add('CHR',       lxCHR,        1, VarArrayOf([atOrdinal]), caFirst);
  DBFFunctions.Add('ASC',       lxASC,        1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('LTRIM',     lxLTRIM,      1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('TRIM',      lxTRIM,       1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('ALLTRIM',   lxALLTRIM,    1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('LEN',       lxLEN,        1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('LOWER',     lxLOWER,      1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('UPPER',     lxUPPER,      1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('PROPER',    lxPROPER,     1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('ISUPPER',   lxISUPPER,    1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('ISLOWER',   lxISLOWER,    1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('ISDIGIT',   lxISDIGIT,    1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('ISALPHA',   lxISALPHA,    1, VarArrayOf([atString]),  caFirst);
  DBFFunctions.Add('LEFT',      lxLEFT,       2, VarArrayOf([atString, atOrdinal]), caAll);
  DBFFunctions.Add('RIGHT',     lxRIGHT,      2, VarArrayOf([atString, atOrdinal]), caAll);
  DBFFunctions.Add('SUBSTR',    lxSUBSTR,     2, VarArrayOf([atString, atOrdinal]), caAll);
  DBFFunctions.Add('PADL',      lxPADL,       2, VarArrayOf([atString, atOrdinal]), caAll);
  DBFFunctions.Add('PADL',      lxPADL,       3, VarArrayOf([atString, atOrdinal, atString]), caAll);
  DBFFunctions.Add('PADR',      lxPADR,       2, VarArrayOf([atString, atOrdinal]), caAll);
  DBFFunctions.Add('PADR',      lxPADR,       3, VarArrayOf([atString, atOrdinal, atString]), caAll);
  DBFFunctions.Add('PADC',      lxPADC,       2, VarArrayOf([atString, atOrdinal]), caAll);
  DBFFunctions.Add('PADC',      lxPADC,       3, VarArrayOf([atString, atOrdinal, atString]), caAll);
  DBFFunctions.Add('AT',        lxAT,         3, VarArrayOf([atString, atString, atOrdinal]), caAll);
  DBFFunctions.Add('IIF',       lxIIF,        3, VarArrayOf([atBoolean, atAny, atAny]), caFirst);
  DBFFunctions.Add('MIN',       lxMIN,        2, VarArrayOf([atNumeric, atNumeric]), caAll);
  DBFFunctions.Add('MAX',       lxMAX,        2, VarArrayOf([atNumeric, atNumeric]), caAll);
  DBFFunctions.Add('MOD',       lxMOD,        2, VarArrayOf([atOrdinal, atOrdinal]), caAll);
  DBFFunctions.Add('RECNO',     lxRECNO,      0, VarArrayOf([]), caAll);
  DBFFunctions.Add('REPLICATE', lxREPLICATE,  2, VarArrayOf([atString, atOrdinal]), caAll);
  DBFFunctions.Add('SPACE',     lxSPACE,      1, VarArrayOf([atOrdinal]), caFirst);
  DBFFunctions.Add('DTOC',      lxDTOC,       1, VarArrayOf([atDate]), caNone);
  DBFFunctions.Add('CTOD',      lxCTOD,       1, VarArrayOf([atString]), caNone);
  DBFFunctions.Add('DTOS',      lxDTOS,       1, VarArrayOf([atDate]), caNone);
  DBFFunctions.Add('TTOC',      lxTTOC,       1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('TTOD',      lxTTOD,       1, VarArrayOf([atNumeric]), caFirst);
  DBFFunctions.Add('EMPTY',     lxEMPTY,      1, VarArrayOf([atAny]), caNone);
  DBFFunctions.Add('STRTRAN',   lxSTRTRAN,    2, VarArrayOf([atString, atString]), caAll);
  DBFFunctions.Add('STRTRAN',   lxSTRTRAN,    3, VarArrayOf([atString, atString, atString]), caAll);
  DBFFunctions.Add('STRTRAN',   lxSTRTRAN,    4, VarArrayOf([atString, atString, atString, atOrdinal]), caAll);
  DBFFunctions.Add('STRTRAN',   lxSTRTRAN,    5, VarArrayOf([atString, atString, atString, atOrdinal, atOrdinal]), caAll);
  DBFFunctions.Add('CHRTRAN',   lxCHRTRAN,    3, VarArrayOf([atString, atString, atString]), caAll);
  DBFFunctions.Add('DELETED',   lxDELETED,    0, VarArrayOf([]), caAll);
  DBFFunctions.Add('STRIPF',    lxSTRIPF,     0, VarArrayOf([]), caAll);

finalization
  DBFFunctions.Free;

{$ENDIF}

end.
