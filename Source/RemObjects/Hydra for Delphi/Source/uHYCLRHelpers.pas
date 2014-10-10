unit uHYCLRHelpers;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  Windows, Classes, uHYCLRmscoree_TLB;

const
  CLR_BUILD_FLAVOR_WORKSTATION  = 'wks';
  CLR_BUILD_FLAVOR_SERVER       = 'svr';

  CLR_VERSION_V10 : WideString = 'v1.1.3705';
  CLR_VERSION_V11 : WideString = 'v1.1.4322';
  CLR_VERSION_V20 : WideString = 'v2.0.50727';

  CLR_Hydra_Core_Assembly   = 'RemObjects.Hydra';
  //CLR_Hydra_Core_Assembly = 'RemObjects.Hydra, Version=3.0.0.1, Culture=neutral, PublicKeyToken=3df3cad1b7aa5098';

var
  HYDRA_CLR_VERSION : WideString = 'v2.0.50727';  // same as CLR_VERSION_V20 above.
  HYDRA_8087_CONTROL_WORD: word = $037f;          // .NET 1.1 needs this setting of the control word, by default.

function InitializeCLR(const aVersion:WideString; const aFlavor:WideString=CLR_BUILD_FLAVOR_SERVER):ICorRuntimeHost; overload;
function InitializeCLR():ICorRuntimeHost; overload;

function CorBindToRuntimeEx(pwszVersion: WideString; //pwszVersion: PWideChar;
                            pwszBuildFlavor: WideString; //pwszBuildFlavor: PWideChar;
                            startupFlags: LongInt;
                            const rclsid: TGUID;
                            const riid: TGUID;
                            var ppv: ICorRuntimeHost):HResult; stdcall;
function CorBindToRuntimeEx2(pwszVersion: pointer; //pwszVersion: PWideChar;
                            pwszBuildFlavor: WideString; //pwszBuildFlavor: PWideChar;
                            startupFlags: LongInt;
                            const rclsid: TGUID;
                            const riid: TGUID;
                            var ppv: ICorRuntimeHost):HResult; stdcall;

type
  TExecutableType = (etError, etWin32, etWin64, etCLR, etCLR64);


function GetExecutableType(Stream: TStream): TExecutableType; overload;
function GetExecutableType(const fn: string): TExecutableType; overload;

const STARTUP_CONCURRENT_GC	                         =   $1;
	    STARTUP_LOADER_OPTIMIZATION_MASK	             =   $3 shl 1;
	    STARTUP_LOADER_OPTIMIZATION_SINGLE_DOMAIN	     =   $1 shl 1;
	    STARTUP_LOADER_OPTIMIZATION_MULTI_DOMAIN	     =   $2 shl 1;
	    STARTUP_LOADER_OPTIMIZATION_MULTI_DOMAIN_HOST	 =   $3 shl 1;
	    STARTUP_LOADER_SAFEMODE	                       =  $10;
	    STARTUP_LOADER_SETPREFERENCE	                 = $100;


implementation

uses
  SysUtils, ActiveX, ComObj;

function InitializeCLR(const aVersion:WideString; const aFlavor:WideString=CLR_BUILD_FLAVOR_SERVER):ICorRuntimeHost;
begin
  result := nil;
  OleCheck(CorBindToRuntimeEx(aVersion,aFlavor, 0, CLASS_CorRuntimeHost,
                              IID_ICorRuntimeHost, result));
end;

function InitializeCLR():ICorRuntimeHost;
begin
  result := nil;
  OleCheck(CorBindToRuntimeEx2(nil, CLR_BUILD_FLAVOR_SERVER, 0,
                                CLASS_CorRuntimeHost, IID_ICorRuntimeHost,
                                result));
end;

type
  TCorBindToRuntimeEx = function (pwszVersion: WideString;
                            pwszBuildFlavor: WideString;
                            startupFlags: LongInt;
                            const rclsid: TGUID;
                            const riid: TGUID;
                            var ppv: ICorRuntimeHost):HResult; stdcall;
  TCorBindToRuntimeEx2 = function (pwszVersion: pointer;
                            pwszBuildFlavor: WideString;
                            startupFlags: LongInt;
                            const rclsid: TGUID;
                            const riid: TGUID;
                            var ppv: ICorRuntimeHost):HResult; stdcall;

var
  CorBind: TCorBindToRuntimeEx = nil;
  CorBindEx: TCorBindToRuntimeEx2 = nil;
  mscoreehandle: THandle = 0;

procedure LoadMSCorEE;
const
  MSCorEE = 'MSCorEE.dll';
begin
  if mscoreehandle <> 0 then exit;
  mscoreehandle := LoadLibrary(MSCorEE);
  if mscoreehandle = 0 then
    RaiseLastOSError;
  CorBind := TCorBindToRuntimeEx(GetProcAddress(mscoreehandle, 'CorBindToRuntimeEx'));
  CorBindEx := TCorBindToRuntimeEx2(GetProcAddress(mscoreehandle, 'CorBindToRuntimeEx'));
  if (@CorBind = nil) or (@CorBindEx = nil) then
    RaiseLastOSError;
end;

function CorBindToRuntimeEx(pwszVersion: WideString;
                            pwszBuildFlavor: WideString;
                            startupFlags: LongInt;
                            const rclsid: TGUID;
                            const riid: TGUID;
                            var ppv: ICorRuntimeHost):HResult;
begin
  LoadMSCorEE;
  Result := CorBind(pwszVersion, pwszBuildFlavor, startupFlags, rclsid, riid, ppv);
end;

function CorBindToRuntimeEx2(pwszVersion: pointer;
                            pwszBuildFlavor: WideString;
                            startupFlags: LongInt;
                            const rclsid: TGUID;
                            const riid: TGUID;
                            var ppv: ICorRuntimeHost):HResult;
begin
  LoadMSCorEE;
  Result := CorBindEx(pwszVersion, pwszBuildFlavor, startupFlags, rclsid, riid, ppv);
end;

function ReadByte(Str: TStream): Byte;
begin
  str.Read(Result, 1);
end;

function GetExecutableType(const fn: string): TExecutableType;
var
  fs: TFileStream;
begin
  fs := TFileStream.Create(fn, fmOpenRead or fmShareDenyNone);
  try
    result := GetExecutableType(fs)
  finally
    fs.Free;
  end;
end;

function GetExecutableType(Stream: TStream): TExecutableType;
var
  i: Integer;
  w: word;
  x64: Boolean;
begin
  result := etError;
  Stream.Seek(0, soFromBeginning);
  if (ReadByte(Stream) <> ord('M')) or (ReadByte(Stream) <> Ord('Z')) then exit;
  if Stream.Seek($3C, soFromBeginning) <> $3c then exit;
  if Stream.Read(i, 4) <> 4 then exit;
  if Stream.Seek(i, soFromBeginning) <> i then exit;
  if (ReadByte(Stream) <> ord('P')) or (ReadByte(Stream) <> Ord('E')) then exit;
  Stream.Seek(22, soFromCurrent);
  Stream.Read(w, 2);
  if w = $10b then x64 := false else
  if w = $20b then x64 := true else exit;
  if x64 then
    stream.Seek(106, soFromCurrent)
  else
    Stream.Seek(90, soFromCurrent);
  stream.Read(i, 4); // numdict
  if x64 then
    result := etWin64
  else
    result := etwin32;
  if i <> 16 then exit;

  Stream.Seek(14 * 8, soFromCurrent); // dictionary tables
  Stream.Read(i, 4);
  if i = 0 then exit;
  if x64 then
    result := etClr64
  else
    result := etClr
end;

end.

