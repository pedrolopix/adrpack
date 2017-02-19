
//////////////////////////////////////////////////
//  Copyright © 1998-2016 Devart. All right reserved.
//  Include a Selection of various cipher's (Encryption Algo)
//////////////////////////////////////////////////

{$I Dac.inc}
unit CRSymmetricAlgorithm;

interface
{$IFNDEF FPC}
  {$A+,Q-,R-,Y-}
{$ELSE}
  {$A+,Q-,R-}
{$ENDIF}

uses
  SysUtils,
  CLRClasses, CRTypes, CRDECUtil, CRCryptoTransformIntf;

type
  TKeySizes = class
  public
    MaxSize: Integer;
    MinSize: Integer;
    SkipSize: Integer;
  end;

  TCipherMode = (cmECB, cmCBC, cmCTR);
//  TCipherMode = (cmCTS, cmCBC, cmCFB, cmOFB, cmECB, cmCTSMAC, cmCBCMAC, cmCFBMAC);
{ the Cipher Modes:
  cmCTS     Cipher Text Stealing, a Variant from cmCBC, but relaxes
            the restriction that the DataSize must be a mulitply from BufSize,
            this is the Defaultmode, fast and Bytewise
  cmCBC     Cipher Block Chaining
  cmCFB     K-bit Cipher Feedback, here is K = 8 -> 1 Byte
  cmOFB     K-bit Output Feedback, here is K = 8 -> 1 Byte
  cmECB *   Electronic Codebook, DataSize must be a multiply from BufSize
  cmCTSMAC  Build a Message Authentication Code in cmCTS Mode
  cmCBCMAC  Build a CBC-MAC
  cmCFBMAC  Build a CFB-MAC
}

  TPaddingMode = (pmNone, pmPKCS7, pmZeros);

  TTransformBlockMethod = procedure(Source: TValueArr; SrcOffset: Integer; Dest: TValueArr; DstOffset: Integer; DataSize: Integer) of object;

  TSymmetricAlgorithmClass = class of TSymmetricAlgorithm;

  TSymmetricAlgorithm = class(TInterfacedObject, ICryptoTransform)
  private
    FTransformBlockMethod: TTransformBlockMethod;
    FMode: TCipherMode;
    FPadding: TPaddingMode;
    FLegalKeySizes: TKeySizes;

    FIntSize: Integer;
    FBuffer: TCardinalArray;
    FFeedback: TCardinalArray;
    FVector: TCardinalArray;
    FInitialized: Boolean;
  protected
    FUser: TCardinalArray;
    FUserSize: Integer;
    FKeySize: Integer;
    FBufSize: Integer;
    procedure SetKey(const Value: TBytes);
    procedure Set_IV(const Value: TBytes);

    procedure IncVector; {$IFDEF USE_INLINE}inline;{$ENDIF}

    {used in method Init()}
    procedure Done; virtual;
    procedure InitBegin(KeySize: Integer);
    procedure InitEnd(const IVector: TCardinalArray);
    {must override}
    class procedure GetContext(var BufSize, UserSize: Integer; KeySizes: TKeySizes); virtual;

    {the en(de)code function, must override}
    procedure Encode(Data: TCardinalArray; Offset: Integer; DataSize: Integer = 0); virtual;
    procedure Decode(Data: TCardinalArray; Offset: Integer; DataSize: Integer = 0); virtual;

    procedure InternalEncodeBuffer(Data: TCardinalArray; DataSize: Integer);
    procedure InternalDecodeBuffer(Data: TCardinalArray; DataSize: Integer);

    procedure Init(const Key: TBytes; const IVector: TCardinalArray); virtual;
    procedure Protect; virtual;

    function Get_OutputBlockSize: Integer; virtual;

    {the individual Userdata and Buffer}
    property User: TCardinalArray read FUser;
    property UserSize: Integer read FUserSize;

  public
    constructor Create; virtual;
    destructor Destroy; override;
    function CreateEncryptor: ICryptoTransform;
    function CreateDecryptor: ICryptoTransform;

    procedure CodeBuffer(const Buffer: TValueArr; BufferSize: Integer);

    procedure GenerateIV; virtual;
    procedure GenerateKey; virtual;
    procedure ClearIV;
    procedure SetIV(const Value: TValueArr; Offset, Count: integer);

    procedure EncodeBuffer(Source, Dest: IntPtr; DataSize: Integer); overload;
    procedure EncodeBuffer(Source: TValueArr; SrcOffset: Integer; Dest: TValueArr; DstOffset: Integer; DataSize: Integer); overload;
    procedure DecodeBuffer(Source, Dest: IntPtr; DataSize: Integer); overload;
    procedure DecodeBuffer(Source: TValueArr; SrcOffset: Integer; Dest: TValueArr; DstOffset: Integer; DataSize: Integer); overload;
    function ValidKeySize(BitLength: Integer): Boolean;

    procedure TransformBlock(const Data: TBytes; Offset, Count: Integer); overload;
    procedure TransformFinalBlock(const InputBuffer: TBytes; InputOffset, InputCount: Integer);
    function TransformBlock(const InputBuffer: TValueArr; InputOffset, InputCount: Integer; const OutputBuffer: TValueArr; OutputOffset: Integer): Integer; overload;

    property Initialized: Boolean read FInitialized;
    property Mode: TCipherMode read FMode write FMode;
    property Padding: TPaddingMode read FPadding write FPadding;
    property KeySize: Integer read FKeySize;
    property LegalKeySizes: TKeySizes read FLegalKeySizes;
    property BlockSize: Integer read FBufSize;
    property Key: TBytes write SetKey;
    property IV: TBytes write Set_IV;
  end;

implementation

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
  DAConsts, CRFunctions;

constructor TSymmetricAlgorithm.Create;
begin
  inherited Create;

  FLegalKeySizes := TKeySizes.Create;
  GetContext(FBufSize, FUserSize, FLegalKeySizes);
  FKeySize := FLegalKeySizes.MaxSize div 8; // bits to bytes
  FIntSize := FBufSize div SizeOf(Cardinal);

  GetMem(FVector, FBufSize);
  GetMem(FFeedback, FBufSize);
  GetMem(FBuffer, FBufSize);
  GetMem(FUser, FUserSize);

  Protect;
  FMode := cmCBC;
  FPadding := pmNone;
end;

destructor TSymmetricAlgorithm.Destroy;
begin
  Protect;

  FreeMem(FVector);
  FreeMem(FFeedback);
  FreeMem(FBuffer);
  FreeMem(FUser);
  FLegalKeySizes.Free;

  inherited;
end;

procedure TSymmetricAlgorithm.InitBegin(KeySize: Integer);
begin
  FInitialized := False;
  Protect;
  if not ValidKeySize(KeySize * 8) then
    raise Exception.CreateFmt(SInvalidKeySize, [ClassName, FLegalKeySizes.MinSize, FLegalKeySizes.MaxSize]);
end;

procedure TSymmetricAlgorithm.InitEnd(const IVector: TCardinalArray);
begin
  if IVector = nil then Encode(FVector, 0)
  else if IVector <> FVector then
    Move(IVector^, FVector^, FBufSize);

  Move(FVector^, FFeedback^, FBufSize);
  FInitialized := True;
end;

class procedure TSymmetricAlgorithm.GetContext(var BufSize, UserSize: Integer; KeySizes: TKeySizes);
begin
  BufSize := 0;
  KeySizes.MinSize := 0;
  KeySizes.MaxSize := 0;
  KeySizes.SkipSize := 0;
  UserSize := 0;
end;

procedure TSymmetricAlgorithm.Encode(Data: TCardinalArray; Offset: Integer; DataSize: Integer = 0);
begin
end;

procedure TSymmetricAlgorithm.Decode(Data: TCardinalArray; Offset: Integer; DataSize: Integer = 0);
begin
end;

function TSymmetricAlgorithm.ValidKeySize(BitLength: Integer): Boolean;
var
  Size: Integer;
begin
  Result := False;
  Size := LegalKeySizes.MinSize;
  repeat
    if BitLength < Size then
      Exit;
    if BitLength = Size then begin
      Result := True;
      Exit;
    end;
    Size := Size + LegalKeySizes.SkipSize;
  until Size >= LegalKeySizes.MaxSize + LegalKeySizes.SkipSize;
end;

procedure TSymmetricAlgorithm.SetKey(const Value: TBytes);
begin
  FKeySize := Length(Value);
  Init(Value, FVector);
end;

procedure TSymmetricAlgorithm.Set_IV(const Value: TBytes);
begin
  if (Get_OutputBlockSize = 1) and (Length(Value) = 0) then  // is stream cipher
    Exit;

  if (Length(Value) = 0) or (Length(Value) > BlockSize) then
    raise Exception.Create(SInvalidIV);

  Move(Value[0], FVector[0], Length(Value));
  Move(FVector^, FFeedback^, FBufSize);
end;

procedure TSymmetricAlgorithm.SetIV(const Value: TValueArr; Offset, Count: integer);
begin
  if (Count = 0) or (Count > BlockSize) then
    raise Exception.Create(SInvalidIV);

  Move(Value[Offset], FVector[0], Count);
  Move(FVector^, FFeedback^, FBufSize);
end;

procedure TSymmetricAlgorithm.GenerateIV;
var
  tmp: TBytes;
  i: Integer;
begin
  Randomize;
  SetLength(tmp, BlockSize);
  for i := 0 to BlockSize - 1 do
    tmp[i] := Random(256);

  Set_IV(tmp);
end;

procedure TSymmetricAlgorithm.GenerateKey;
var
  tmp: TBytes;
  i: Integer;
begin
  Randomize;
  SetLength(tmp, KeySize);
  for i := 0 to KeySize - 1 do
    tmp[i] := Random(256);

  SetKey(tmp);
end;

procedure TSymmetricAlgorithm.Init(const Key: TBytes; const IVector: TCardinalArray);
begin
end;

procedure TSymmetricAlgorithm.Done;
begin
  if MemCompare(PByteArray(FVector), PByteArray(FFeedback), FBufSize) = 0 then
    Exit;

  Move(FFeedback^, FBuffer^, FBufSize);
  Move(FVector^, FFeedback^, FBufSize);
end;

procedure TSymmetricAlgorithm.Protect;
begin
  FInitialized := False;

  FillChar(FVector^, FBufSize, $AA);
  FillChar(FFeedback^, FBufSize, $AA);
  FillChar(FBuffer^, FBufSize, $AA);
  FillChar(FUser^, FUserSize, $AA);

  FillChar(FVector^, FBufSize, $55);
  FillChar(FFeedback^, FBufSize, $55);
  FillChar(FBuffer^, FBufSize, $55);
  FillChar(FUser^, FUserSize, $55);

  FillChar(FVector^, FBufSize, $00);
  FillChar(FFeedback^, FBufSize, $00);
  FillChar(FBuffer^, FBufSize, $00);
  FillChar(FUser^, FUserSize, $00);
end;

procedure TSymmetricAlgorithm.ClearIV;
begin
  FillChar(FVector^, FBufSize, $00);
  FillChar(FFeedback^, FBufSize, $00);
end;

procedure TSymmetricAlgorithm.CodeBuffer(const Buffer: TValueArr; BufferSize: Integer);
begin
  EncodeBuffer(Buffer, Buffer, BufferSize);
  Done;
end;

procedure TSymmetricAlgorithm.EncodeBuffer(Source, Dest: IntPtr; DataSize: Integer);
var
  D: TCardinalArray;
begin
  D := TCardinalArray(Dest);
  if Source <> Dest then
    Move(Source^, Dest^, DataSize);

  InternalEncodeBuffer(D, DataSize);
end;

procedure TSymmetricAlgorithm.EncodeBuffer(Source: TValueArr; SrcOffset: Integer; Dest: TValueArr; DstOffset: Integer; DataSize: Integer);
var
  D: TCardinalArray;
begin
  D := TCardinalArray(Dest + DstOffset);
  if (Source <> Dest) or (SrcOffset <> DstOffset) then
    Move(Source[SrcOffset], Dest[DstOffset], DataSize);

  InternalEncodeBuffer(D, DataSize);
end;

procedure TSymmetricAlgorithm.IncVector;
var
  i: integer;
begin
  Inc(PByteArray(FVector)[FBufSize - 1]);
  for i := FBufSize - 1 downto 1 do
    if PByteArray(FVector)[i] = 0 then
      Inc(PByteArray(FVector)[i - 1])
    else
      break;
end;

procedure TSymmetricAlgorithm.InternalEncodeBuffer(Data: TCardinalArray; DataSize: Integer);
var
  F: TCardinalArray;
  Pos: Integer;
begin
  if not Initialized then
    raise Exception.CreateFmt(SNotInitialized, [ClassName]);

  Pos := 0;
  case FMode of
    cmECB: begin
      while DataSize >= FBufSize do begin
        Encode(Data, Pos);
        Inc(Pos, FIntSize);
        Dec(DataSize, FBufSize);
      end;
      if DataSize > 0 then begin
        Move(Data[Pos], FBuffer^, DataSize);
        Encode(FBuffer, 0, DataSize);
        Move(FBuffer^, Data[Pos], DataSize);
      end;
    end;

    cmCBC: begin
      F := FFeedback;
      while DataSize >= FBufSize do begin
        XORBuffers(Data, Pos, F, FBufSize);
        Encode(Data, Pos);
        F := @Data[Pos];

        Inc(Pos, FIntSize);
        Dec(DataSize, FBufSize);
      end;

      if F <> FFeedback then
        Move(F^, FFeedback^, FBufSize);

      if DataSize > 0 then begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer, 0, DataSize);
        XORBuffers(Data, Pos, FBuffer, DataSize);
        XORBuffers(FFeedback, 0, FBuffer, FBufSize);
      end;
    end;

    cmCTR: begin
      while DataSize >= FBufSize do begin
        Move(FVector^, FBuffer^, FBufSize);
        Encode(FBuffer, 0);
        XORBuffers(Data, Pos, FBuffer, FBufSize);
        Inc(Pos, FIntSize);
        Dec(DataSize, FBufSize);
        IncVector;
      end;
      if DataSize > 0 then begin
        Move(FVector^, FBuffer^, FBufSize);
        Encode(FBuffer, 0);
        XORBuffers(Data, Pos, FBuffer, DataSize);
        IncVector;
      end;
    end;
{
    cmCTS: begin
      while DataSize >= FBufSize do begin
        XORBuffers(S, FFeedback, FBufSize, D);
        Encode(D);
        XORBuffers(D, FFeedback, FBufSize, FFeedback);
        Inc(S, FBufSize);
        Inc(D, FBufSize);
        Dec(DataSize, FBufSize);
      end;
      if DataSize > 0 then begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        XORBuffers(S, FBuffer, DataSize, D);
        XORBuffers(FBuffer, FFeedback, FBufSize, FFeedback);
      end;
    end;
    cmCFB: begin
      while DataSize > 0 do begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        D^ := S^ xor PByte(FBuffer)^;
        Move(PByteArray(FFeedback)[1], FFeedback^, FBufSize-1);
        PByteArray(FFeedback)[FBufSize-1] := D^;
        Inc(D);
        Inc(S);
        Dec(DataSize);
      end;
    end;
    cmOFB: begin
      while DataSize > 0 do begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        D^ := S^ xor PByte(FBuffer)^;
        Move(PByteArray(FFeedback)[1], FFeedback^, FBufSize-1);
        PByteArray(FFeedback)[FBufSize-1] := PByte(FBuffer)^;
        Inc(D);
        Inc(S);
        Dec(DataSize);
      end;
    end;
    cmCTSMAC: begin
      while DataSize >= FBufSize do begin
        XORBuffers(S, FFeedback, FBufSize, FBuffer);
        Encode(FBuffer);
        XORBuffers(FBuffer, FFeedback, FBufSize, FFeedback);
        Inc(S, FBufSize);
        Dec(DataSize, FBufSize);
      end;
      if DataSize > 0 then begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        XORBuffers(FBuffer, FFeedback, FBufSize, FFeedback);
      end;
    end;
    cmCBCMAC: begin
      while DataSize >= FBufSize do begin
        XORBuffers(S, FFeedback, FBufSize, FBuffer);
        Encode(FBuffer);
        Move(FBuffer^, FFeedback^, FBufSize);
        Inc(S, FBufSize);
        Dec(DataSize, FBufSize);
      end;
      if DataSize > 0 then begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        XORBuffers(FBuffer, FFeedback, FBufSize, FFeedback);
      end;
    end;
    cmCFBMAC: begin
      while DataSize > 0 do begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        Move(PByteArray(FFeedback)[1], FFeedback^, FBufSize-1);
        PByteArray(FFeedback)[FBufSize-1] := S^ xor PByte(FBuffer)^;
        Inc(S);
        Dec(DataSize);
      end;
    end;
}
  end;
end;

procedure TSymmetricAlgorithm.DecodeBuffer(Source, Dest: IntPtr; DataSize: Integer);
var
  D: TCardinalArray;
begin
  D := TCardinalArray(Dest);
  if Source <> Dest then
    Move(Source^, Dest^, DataSize);

  InternalDecodeBuffer(D, DataSize);
end;

procedure TSymmetricAlgorithm.DecodeBuffer(Source: TValueArr; SrcOffset: Integer; Dest: TValueArr; DstOffset: Integer; DataSize: Integer);
var
  D: TCardinalArray;
begin
  D := TCardinalArray(Dest + DstOffset);
  if (Source <> Dest) or (SrcOffset <> DstOffset) then
    Move(Source[SrcOffset], Dest[DstOffset], DataSize);

  InternalDecodeBuffer(D, DataSize);
end;

procedure TSymmetricAlgorithm.InternalDecodeBuffer(Data: TCardinalArray; DataSize: Integer);
var
  S, F, B: TCardinalArray;
  Pos: Integer;
begin
  if not Initialized then
    raise Exception.CreateFmt(SNotInitialized, [ClassName]);

  Pos := 0;
  case FMode of
    cmECB: begin
      while DataSize >= FBufSize do begin
        Decode(Data, Pos);
        Inc(Pos, FIntSize);
        Dec(DataSize, FBufSize);
      end;
      if DataSize > 0 then begin
        Move(Data[Pos], FBuffer^, DataSize);
        Encode(FBuffer, 0, DataSize);
        Move(FBuffer^, Data[Pos], DataSize);
      end;
    end;

    cmCBC: begin
      F := FFeedback;
      B := FBuffer;
      while DataSize >= FBufSize do begin
        Move(Data[Pos], B^, FBufSize);
        Decode(Data, Pos);
        XORBuffers(Data, Pos, F, FBufSize);
        S := B;
        B := F;
        F := S;
        Inc(Pos, FIntSize);
        Dec(DataSize, FBufSize);
      end;

      if F <> FFeedback then
        Move(F^, FFeedback^, FBufSize);

      if DataSize > 0 then begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer, 0, DataSize);
        XORBuffers(Data, Pos, FBuffer, DataSize);
        XORBuffers(FFeedback, 0, FBuffer, FBufSize);
      end;
    end;

    cmCTR:
      InternalEncodeBuffer(Data, DataSize);
{
    cmCTS: begin
      if S <> D then
        Move(S^, D^, DataSize);
      F := FFeedback;
      B := FBuffer;
      while DataSize >= FBufSize do begin
        XORBuffers(D, F, FBufSize, B);
        Decode(D);
        XORBuffers(D, F, FBufSize, D);
        S := B;
        B := F;
        F := S;
        Inc(D, FBufSize);
        Dec(DataSize, FBufSize);
      end;
      if F <> FFeedback then
        Move(F^, FFeedback^, FBufSize);
      if DataSize > 0 then begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        XORBuffers(FBuffer, D, DataSize, D);
        XORBuffers(FBuffer, FFeedback, FBufSize, FFeedback);
      end;
    end;
    cmCFB: begin
      while DataSize > 0 do begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        Move(PByteArray(FFeedback)[1], FFeedback^, FBufSize-1);
        PByteArray(FFeedback)[FBufSize-1] := S^;
        D^ := S^ xor PByte(FBuffer)^;
        Inc(D);
        Inc(S);
        Dec(DataSize);
      end;
    end;
    cmOFB: begin
      while DataSize > 0 do begin
        Move(FFeedback^, FBuffer^, FBufSize);
        Encode(FBuffer);
        D^ := S^ xor PByte(FBuffer)^;
        Move(PByteArray(FFeedback)[1], FFeedback^, FBufSize-1);
        PByteArray(FFeedback)[FBufSize-1] := PByte(FBuffer)^;
        Inc(D);
        Inc(S);
        Dec(DataSize);
      end;
    end;
    cmCTSMAC, cmCBCMAC, cmCFBMAC:
      EncodeBuffer(Source, Dest, DataSize);
}
  end;
end;

procedure TSymmetricAlgorithm.TransformBlock(const Data: TBytes; Offset, Count: Integer);
begin
  FTransformBlockMethod(TValueArr(Data), Offset, TValueArr(Data), Offset, Count);
end;

procedure TSymmetricAlgorithm.TransformFinalBlock(const InputBuffer: TBytes; InputOffset, InputCount: Integer);
begin
  FTransformBlockMethod(TValueArr(InputBuffer), InputOffset, TValueArr(InputBuffer), InputOffset, InputCount);
end;

function TSymmetricAlgorithm.TransformBlock(const InputBuffer: TValueArr; InputOffset, InputCount: Integer; const OutputBuffer: TValueArr; OutputOffset: Integer): Integer;
begin
  FTransformBlockMethod(InputBuffer, InputOffset, OutputBuffer, OutputOffset, InputCount);
  Result := InputCount;
end;

function TSymmetricAlgorithm.CreateEncryptor: ICryptoTransform;
begin
  FTransformBlockMethod := EncodeBuffer;
  Result := Self;
end;

function TSymmetricAlgorithm.CreateDecryptor: ICryptoTransform;
begin
  FTransformBlockMethod := DecodeBuffer;
  Result := Self;
end;

function TSymmetricAlgorithm.Get_OutputBlockSize: Integer;
begin
  Result := BlockSize;
end;

end.
