
//////////////////////////////////////////////////
//  Copyright © 1998-2016 Devart. All right reserved.
//  DEC Util
//////////////////////////////////////////////////

{$I Dac.inc}
unit CRDECUtil;

interface
{$IFNDEF FPC}
  {$A+,Q-,R-,Y-}
{$ELSE}
  {$A+,Q-,R-}
{$ENDIF}

uses
  SysUtils,
  CLRClasses, CRTypes, CRFunctions;

// Result := Value shl Shift or Value shr (32 - Shift)
function ROL(Value: Cardinal; Shift: Integer): Cardinal;
// XOR's buffers Data and XORBlock ByteSize bytes to Data
procedure XORBuffers(Data: TCardinalArray; Offset: Integer; const XORBlock: TCardinalArray; ByteSize: Integer);
// XOR Buffer Size Bytes with Seed Randoms,
// the initial State from Buffer have effect on the Output
function RndXORBuffer(Seed: Integer; const Buf: TValueArr; Size: Integer): Integer;
function RndXORBufferL(Seed: Integer; const Buf: TCardinalArray; Size: Integer): Integer;
function SwapInteger(Value: Cardinal): Cardinal; register;
function SwapInt64(Value: UInt64): UInt64;
procedure SwapIntegerBuffer(const Source: TCardinalArray; const Dest: TCardinalArray; Count: Integer); register;
procedure SwapInt64Buffer(const Source: TUInt64Array; const Dest: TUInt64Array; Count: Integer);
// Compare Memory, D2 have no CompareMem, Result can be -1, 0, 1
function MemCompare(P1, P2: PByteArray; Size: Integer): Integer; register;
procedure ArrayReverse(const Arr: TBytes; const Offset: Integer; const Length: Integer);

implementation

uses
{$IFNDEF FPC}
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
{$ENDIF}
  DAConsts;

function ROL(Value: Cardinal; Shift: Integer): Cardinal; {$IFDEF UseASM}assembler;{$ENDIF}
{$IFNDEF UseASM}
begin
  Result := (Value shl Shift) or (Value shr (32 - Shift));

{$ELSE}
asm
       MOV   ECX,EDX
       ROL   EAX,CL
{$ENDIF}
end;

function SwapInteger(Value: Cardinal): Cardinal; {$IFDEF UseASM}assembler; register;{$ENDIF}
{$IFNDEF UseASM}
begin
  Result := ((Value and $ff) shl 24) or ((Value and $ff00) shl 8) or ((Value and $ff0000) shr 8) or ((Value and $ff000000) shr 24);

{$ELSE}
asm
       BSWAP  EAX
{$ENDIF}
end;

function SwapInt64(Value: UInt64): UInt64;
begin
  Result := (UInt64(SwapInteger(Cardinal(Value and $ffffffff))) shl 32) or UInt64(SwapInteger(Cardinal(Value shr 32)));
end;

procedure SwapIntegerBuffer(const Source: TCardinalArray; const Dest: TCardinalArray; Count: Integer); {$IFDEF UseASM}assembler; register;{$ENDIF}
{$IFNDEF UseASM}
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    Dest[i] := SwapInteger(Source[i]);

{$ELSE}
asm
       TEST   ECX,ECX
       JLE    @Exit
       PUSH   EBX
       SUB    EAX,4
       SUB    EDX,4
@@1:   MOV    EBX,[EAX + ECX * 4]
       BSWAP  EBX
       MOV    [EDX + ECX * 4],EBX
       DEC    ECX
       JNZ    @@1
       POP    EBX
@Exit:
{$ENDIF}
end;

procedure SwapInt64Buffer(const Source: TUInt64Array; const Dest: TUInt64Array; Count: Integer);
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    Dest[i] := SwapInt64(Source[i]);
end;

procedure XORBuffers(Data: TCardinalArray; Offset: Integer; const XORBlock: TCardinalArray; ByteSize: Integer); {$IFDEF UseASM}assembler;{$ENDIF}
{$IFNDEF UseASM}
var
  LenInt, LenBytes: Integer;
  Last: Cardinal;
  i: Integer;
begin
  if Data = nil then
    Exit;

  LenInt := ByteSize shr 2;
  LenBytes := ByteSize and $3;
  for i := 0 to LenInt - 1 do
    Data[Offset + i] := Data[Offset + i] xor XORBlock[i];

  if LenBytes > 0 then begin
    Last := Data[Offset + LenInt] xor XORBlock[LenInt];

    for i := LenBytes downto 1 do begin
      Buffer.SetByte(Data, (Offset shl 2) + ByteSize - i, Byte(Last));
      Last := Last shr 8;
    end;
  end;

{$ELSE}
asm
       PUSH  ESI
       PUSH  EBX
       MOV   EBX,ByteSize

       AND   EBX,EBX
       JZ    @@4
       SHL   EDX,2
       ADD   EAX,EDX
       MOV   ESI,EAX
@@1:   TEST  EBX,3
       JNZ   @@3
@@2:   SUB   EBX,4
       JL    @@4
       MOV   EAX,[ESI + EBX]
       XOR   EAX,[ECX + EBX]
       MOV   [ESI + EBX],EAX
       JMP   @@2
@@3:   DEC   EBX
       MOV   AL,[ESI + EBX]
       XOR   AL,[ECX + EBX]
       MOV   [ESI + EBX],AL
       JMP   @@1
@@4:   POP   EBX
       POP   ESI
{$ENDIF}
end;

function RndXORBuffer(Seed: Integer; const Buf: TValueArr; Size: Integer): Integer; {$IFDEF UseASM}assembler;{$ENDIF}
{$IFNDEF UseASM}
var
  i: Integer;
begin
  Result := Seed;
  if Buf = nil then
    Exit;

  for i := 0 to Size - 1 do begin
    Result := (Result xor byte(Buf[i])) * 134775813;
    Inc(Result);
    PByte(Buf)[i] := byte(Result shr 24);
  end;

{$ELSE}
asm
      AND     EDX,EDX
      JZ      @@2
      AND     ECX,ECX
      JLE     @@2
      PUSH    EBX
@@1:  XOR     AL,[EDX]
      IMUL    EAX,EAX,134775813
      INC     EAX
      MOV     EBX,EAX
      SHR     EBX,24
      MOV     [EDX],BL
      INC     EDX
      DEC     ECX
      JNZ     @@1
      POP     EBX
@@2:
{$ENDIF}
end;

function RndXORBufferL(Seed: Integer; const Buf: TCardinalArray; Size: Integer): Integer; {$IFDEF UseASM}assembler;{$ENDIF}
begin
  Result := RndXORBuffer(Seed, Pointer(Buf), Size);
end;

function MemCompare(P1, P2: PByteArray; Size: Integer): Integer; {$IFDEF UseASM}assembler; register;{$ENDIF}
{$IFNDEF UseASM}
var
  i: Integer;
begin
  for i := 0 to Size - 1 do
    if P1[i] <> P2[i] then begin
      Result := Integer(P2[i] - P1[i]);
      Exit;
    end;

  Result := 0;
{$ELSE}
asm
       PUSH    ESI
       PUSH    EDI
       MOV     ESI,P1
       MOV     EDI,P2
       XOR     EAX,EAX
       REPE    CMPSB
       JE      @@1
       MOVZX   EAX,BYTE PTR [ESI-1]
       MOVZX   EDX,BYTE PTR [EDI-1]
       SUB     EAX,EDX
@@1:   POP     EDI
       POP     ESI
{$ENDIF}
end;

procedure ArrayReverse(const Arr: TBytes; const Offset: Integer; const Length: Integer);
var
  i, j: Integer;
  t: Byte;
begin
  j := Length + Offset - 1;
  for i := Offset to Length shr 1 + Offset - 1 do begin
    t := Arr[i];
    Arr[i] := Arr[j];
    Arr[j] := t;
    Dec(j);
  end;
end;

end.
