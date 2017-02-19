
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFUtilsUni;

interface

uses
  SysUtils, FMTBcd,
{$IFNDEF UNIDACPRO}
  DBFStructs;
{$ELSE}
  DBFStructsUni;
{$ENDIF}

function FastSwap(Value: SmallInt): SmallInt; overload;
function FastSwap(Value: Word): Word; overload;
function FastSwap(Value: Integer): Integer; overload;
function FastSwap(Value: Cardinal): Cardinal; overload;
function FastSwap(Value: Int64): Int64; overload;
function FastSwap(Value: Double): Double; overload;
{$IFDEF VER7P}
function FastSwap(Value: UInt64): UInt64; overload;
{$ENDIF}
function DBase7DataToDouble(D: double): double;
function DoubleToDBase7Data(D: double): double;
function DBase7DataToInteger(I: integer): integer;
function IntegerToDBase7Data(I: integer): integer;
function DBaseTimeStampToDateTime(TS: Int64): TDateTime;
function DateTimeToDBaseTimeStamp(DT: TDateTime): Int64;

function DB3NameToString(const DBFField: PDBFField): string;
function DB7NameToString(const DBFField: PDBFField): string;
function Ver3TagNameToString(const Tag: TMDXTag): string;
function Ver2TagNameToString(const Tag: TMDXTag): string;

function Int64ToBcd( const AValue: Int64): TBcd;

implementation

{$IFDEF NEXTGEN}
uses
  CRTypes, CRFunctions;
{$ENDIF}

{ FastSwap }

function FastSwap(Value: SmallInt): SmallInt;
{$IFDEF PUREPASCAL}
begin
  Result := (Value and $FF shl 8) or (Value and $FF00 shr 8);
{$ELSE}
asm
{$IFDEF CPU64}
      MOV   AX, Value
{$ENDIF}
      XCHG  AH, AL
{$ENDIF PUREPASCAL}
end;

function FastSwap(Value: Word): Word;
{$IFDEF PUREPASCAL}
begin
  Result := (Value and $FF shl 8) or (Value and $FF00 shr 8);
{$ELSE}
asm
{$IFDEF CPU64}
      MOV   AX, Value
{$ENDIF}
      XCHG  AH, AL
{$ENDIF PUREPASCAL}
end;

function FastSwap(Value: Integer): Integer;
{$IFDEF PUREPASCAL}
begin
  Result := (Value and $FF shl 24) or (Value and $FF00 shl 8) or (Value and $FF0000 shr 8) or (Value and Integer($FF000000) shr 24);
{$ELSE}
asm
{$IFDEF CPU64}
      MOV   EAX, Value
{$ENDIF}
      BSWAP  EAX
{$ENDIF PUREPASCAL}
end;

function FastSwap(Value: Cardinal): Cardinal;
{$IFDEF PUREPASCAL}
begin
  Result := (Value and $FF shl 24) or (Value and $FF00 shl 8) or (Value and $FF0000 shr 8) or (Value and $FF000000 shr 24);
{$ELSE}
asm
{$IFDEF CPU64}
      MOV   EAX, Value
{$ENDIF}
      BSWAP  EAX
{$ENDIF PUREPASCAL}
end;

function FastSwap(Value: Int64): Int64;
begin
  Int64Rec(Result).Lo := FastSwap(Int64Rec(Value).Hi);
  Int64Rec(Result).Hi := FastSwap(Int64Rec(Value).Lo);
end;

function FastSwap(Value: Double): Double;
begin
  Int64Rec(Result).Lo := FastSwap(Int64Rec(Value).Hi);
  Int64Rec(Result).Hi := FastSwap(Int64Rec(Value).Lo);
end;

{$IFDEF VER7P}
function FastSwap(Value: UInt64): UInt64;
begin
  Int64Rec(Result).Lo := FastSwap(Int64Rec(Value).Hi);
  Int64Rec(Result).Hi := FastSwap(Int64Rec(Value).Lo);
end;
{$ENDIF}

function DBase7DataToDouble(D: double): double;
var
  i64: Int64;
  sign: boolean;
begin
  i64 := PInt64(@d)^;
  i64 := FastSwap(i64);
  if i64 <> 0 then begin // else -NAN
    sign := (i64 and $8000000000000000) <> 0;
    if sign then
      i64 := i64 xor $8000000000000000
    else
      i64 := not i64;
  end;
  Result := PDouble(@i64)^;
end;

function DoubleToDBase7Data(D: double): double;
var
  i64: Int64;
begin
  if D >= 0 then
    i64 := PInt64(@D)^ xor $8000000000000000
  else
    i64 := not PInt64(@D)^;
  i64 := FastSwap(i64);
  Result := PDouble(@i64)^;
end;

function DBase7DataToInteger(I: integer): integer;
begin
  // 4 bytes. Leftmost bit used to indicate sign, 0 negative.
  Result := integer(FastSwap(I) xor integer($80000000));
end;

function IntegerToDBase7Data(I: integer): integer;
begin
  Result := FastSwap(I xor integer($80000000));
end;

function BDETimeStampToDateTime(BdeTS: Int64): TDateTime;
var
  ts: TTimeStamp;
begin
  ts := MSecsToTimeStamp(BdeTS);
  Result := TimeStampToDateTime(ts);
end;

function DBaseTimeStampToDateTime(TS: Int64): TDateTime;
var
  i64: Int64;
begin
  if TS <> 0 then begin
    i64 := FastSwap(TS);
    Result := BDETimeStampToDateTime(Trunc(PDouble(@i64)^));
  end
  else
    Result := 0;
end;

function DateTimeToBDETimeStamp(DT: TDateTime): Double;
var
  ts: TTimeStamp;
begin
  ts := DateTimeToTimeStamp(DT);
  Result := TimeStampToMSecs(ts);
end;

function DateTimeToDBaseTimeStamp(DT: TDateTime): Int64;
begin
  if DT <> 0 then begin
    PDouble(@Result)^ := DateTimeToBDETimeStamp(DT);
    Result := FastSwap(Result);
  end
  else
    Result := 0;
end;

function DB3NameToString(const DBFField: PDBFField): string;
{$IFDEF NEXTGEN}
var
  AStr: AnsiString;
{$ENDIF}
begin
{$IFNDEF NEXTGEN}
  Result := string(DBFField^.DB3Name);
{$ELSE}
  if Length(DBFField^.DB3Name) > 0 then begin
    AStr.SetLength(Length(DBFField^.DB3Name));
    Move(DBFField^.DB3Name[0], AStr.Ptr^, AStr.Length);
    Result := string(AStr);
  end
  else
    Result := '';
{$ENDIF}
end;

function DB7NameToString(const DBFField: PDBFField): string;
{$IFDEF NEXTGEN}
var
  AStr: AnsiString;
{$ENDIF}
begin
{$IFNDEF NEXTGEN}
  Result := string(DBFField^.DB3Name);
{$ELSE}
  if Length(DBFField^.DB7Name) > 0 then begin
    AStr.SetLength(Length(DBFField^.DB7Name));
    Move(DBFField^.DB7Name[0], AStr.Ptr^, AStr.Length);
    Result := string(AStr);
  end
  else
    Result := '';
{$ENDIF}
end;

function Ver3TagNameToString(const Tag: TMDXTag): string;
{$IFDEF NEXTGEN}
var
  AStr: AnsiString;
{$ENDIF}
begin
{$IFNDEF NEXTGEN}
  Result := string(Tag.Ver3TagName);
{$ELSE}
  if Length(Tag.Ver3TagName) > 0 then begin
    AStr.SetLength(Length(Tag.Ver3TagName));
    Move(Tag.Ver3TagName[0], AStr.Ptr^, AStr.Length);
    Result := string(AStr);
  end
  else
    Result := '';
{$ENDIF}
end;

function Ver2TagNameToString(const Tag: TMDXTag): string;
{$IFDEF NEXTGEN}
var
  AStr: AnsiString;
{$ENDIF}
begin
{$IFNDEF NEXTGEN}
  Result := string(Tag.Ver2TagName);
{$ELSE}
  if Length(Tag.Ver2TagName) > 0 then begin
    AStr.SetLength(Length(Tag.Ver2TagName));
    Move(Tag.Ver2TagName[0], AStr.Ptr^, AStr.Length);
    Result := string(AStr);
  end
  else
    Result := '';
{$ENDIF}
end;

function Int64ToBcd( const AValue: Int64): TBcd;
begin
  Result := StrToBcd(IntToStr(AValue));
end;

end.
