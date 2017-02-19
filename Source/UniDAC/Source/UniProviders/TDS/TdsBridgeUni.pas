{$I Tds.inc}
unit TdsBridgeUni;
interface
uses
{$IFDEF MSWINDOWS}
{$IFNDEF FPC}
{$IFNDEF BCB}
{$NOINCLUDE winsock}
{$HPPEMIT'#include <winsock2.h>'}
{$ENDIF}
{$ENDIF}
WinSock,
Windows,Registry,
{$ENDIF}
{$IFDEF VER6P}
{$IFDEF VER16P}System.Types,{$ELSE}Types,{$ENDIF}
{$ENDIF}
{$IFDEF POSIX}
Posix.SysSocket,Posix.Unistd,Posix.Stdio,
{$ENDIF}
{$IFDEF UNIX}
Sockets,
{$ENDIF}
{$IFDEF NEXTGEN}Generics.Collections,{$ELSE}Contnrs,{$ENDIF}
Classes,SysUtils,
CLRClasses,CRTypes,CRFunctions,
CRHashAlgorithm,CRSymmetricAlgorithm,CRRNG,CRBigInteger,
{$IFNDEF UNIDACPRO}
TdsUtils,TdsReaderWriter,TdsASN1,TdsOids,TdsCertificateConsts;
{$ELSE}
TdsUtilsUni,TdsReaderWriterUni,TdsASN1Uni,TdsOidsUni,TdsCertificateConstsUni;
{$ENDIF}
{$IFDEF FPC}
{$IFDEF MSWINDOWS}
const
HKEY_CURRENT_USER=NativeUint($80000001);
{$ENDIF}
{$ENDIF}
type
OCQ0O0QOQ0=record
O0C0O0QOQ0:TBytes;
OOC0O0QOQ0:TBytes;
OQC0O0QOQ0:TBytes;
end;
OCC0O0QOQ0=record
O00OO0QOQ0:TBigInteger;
OO0OO0QOQ0:TBigInteger;
OQ0OO0QOQ0:TBigInteger;
OC0OO0QOQ0:TBigInteger;
O0OOO0QOQ0:TBigInteger;
end;
OOOOO0QOQ0=record
OQOOO0QOQ0:TBigInteger;
OCOOO0QOQ0:TBigInteger;
O0QOO0QOQ0:TBigInteger;
OOQOO0QOQ0:TBigInteger;
OQQOO0QOQ0:TBigInteger;
OCQOO0QOQ0:TBigInteger;
O0COO0QOQ0:TBigInteger;
OOCOO0QOQ0:TBigInteger;
end;
OQCOO0QOQ0=record
OCCOO0QOQ0:cardinal;
O00Q00QOQ0:cardinal;
OO0Q00QOQ0:cardinal;
OQ0Q00QOQ0:cardinal;
OC0Q00QOQ0:cardinal;
O0OQ00QOQ0:cardinal;
OOOQ00QOQ0:cardinal;
OQOQ00QOQ0:cardinal;
OCOQ00QOQ0:cardinal;
O0QQ00QOQ0:cardinal;
OOQQ00QOQ0:cardinal;
OQQQ00QOQ0:cardinal;
OCQQ00QOQ0:cardinal;
O0CQ00QOQ0:cardinal;
OOCQ00QOQ0:cardinal;
OQCQ00QOQ0:cardinal;
OCCQ00QOQ0:cardinal;
O00C00QOQ0:cardinal;
end;
OO0C00QOQ0=record
OQ0C00QOQ0:cardinal;
OC0C00QOQ0:cardinal;
O0OC00QOQ0:cardinal;
OOOC00QOQ0:cardinal;
OQOC00QOQ0:cardinal;
OCOC00QOQ0:cardinal;
O0QC00QOQ0:cardinal;
OOQC00QOQ0:cardinal;
OQQC00QOQ0:cardinal;
OCQC00QOQ0:cardinal;
O0CC00QOQ0:cardinal;
OOCC00QOQ0:cardinal;
OQCC00QOQ0:cardinal;
OCCC00QOQ0:cardinal;
O00000QOQ0:cardinal;
OO0000QOQ0:cardinal;
OQ0000QOQ0:cardinal;
end;
O0Q000QOQ0=(OC0000QOQ0,O0O000QOQ0,OOO000QOQ0,OQO000QOQ0,OCO000QOQ0);
OCC000QOQ0=(OOQ000QOQ0,OQQ000QOQ0,OCQ000QOQ0,O0C000QOQ0,OOC000QOQ0,OQC000QOQ0);
OQ0O00QOQ0=(O00O00QOQ0,OO0O00QOQ0);
const
OC0O00QOQ0=11;
O0OO00QOQ0=12;
type
OOOO00QOQ0=class;
OC0QQ0QOQ0=class of OOOO00QOQ0;
OQO0COOOQ0=class;
OQ00Q0QOQ0=class;
OCCOQ0QOQ0=class;
OQQCOCOOQ0=class;
O0O0CCOOQ0=class;
OQ0OCCOOQ0=class;
OOQOCCOOQ0=class;
OCQQQCOOQ0=class;
OOOCQCOOQ0=class(TPersistent)
private
OQOCQCOOQ0:TList;
OCOCQCOOQ0:OQO0COOOQ0;
O0QCQCOOQ0:OOCOOQQOQ0;
OOQCQCOOQ0:string;
OQQCQCOOQ0:boolean;
OCQCQCOOQ0:boolean;
O0CCQCOOQ0:TBytes;
OOCCQCOOQ0:OOQOCCOOQ0;
OQCCQCOOQ0:OCQQQCOOQ0;
procedure OCCCQCOOQ0;
procedure O000QCOOQ0;
class procedure OO00QCOOQ0(OQ00QCOOQ0,OC00QCOOQ0:integer;
O0O0QCOOQ0:TScRandom;var OOO0QCOOQ0,OQO0QCOOQ0:TBigInteger);
class function O0QOQCOOQ0(OOQOQCOOQ0,OQQOQCOOQ0:TBigInteger;
OCQOQCOOQ0:TScRandom):TBigInteger;
procedure OQ0QOQOOQ0(const OC0QOQOOQ0:integer;O0OQOQOOQ0:TScRandom);
procedure OQQQOQOOQ0(const OCQQOQOOQ0:integer;O0CQOQOOQ0:TScRandom);
procedure OQOCOQOOQ0;
procedure OCOCOQOOQ0;
function OCQCOQOOQ0(const O0CCOQOOQ0:TBytes):TBytes;
function OC00OQOOQ0(const O0O0OQOOQ0:TBytes):TBytes;
procedure OCO0OQOOQ0(const O0Q0OQOOQ0:O00OOQQOQ0;out OOQ0OQOOQ0:PByteArray;out OQQ0OQOOQ0:integer);
function OCQ0OQOOQ0(O0C0OQOOQ0:TStream;const OOC0OQOOQ0:string):TBytes;
function O00OOQOOQ0(OO0OOQOOQ0:TStream;const OQ0OOQOOQ0:string;const OC0OOQOOQ0:string):TBytes;
function OQCOOQOOQ0(const OCCOOQOOQ0:string;out O00Q0QOOQ0:string):TBytes;
function OC0Q0QOOQ0(O0OQ0QOOQ0:TStream;out OOOQ0QOOQ0:string;const OQOQ0QOOQ0:string):TBytes;
procedure OOQQ0QOOQ0(OQQQ0QOOQ0:TStream;const OCQQ0QOOQ0:TBytes;const O0CQ0QOOQ0:string);
function OCCQ0QOOQ0(const O00C0QOOQ0:string;const OO0C0QOOQ0:TBytes;OQ0C0QOOQ0:integer;OC0C0QOOQ0:integer;O0OC0QOOQ0:boolean):TBytes;
function OQCC0QOOQ0(const OCCC0QOOQ0:string;const O0000QOOQ0:TBytes;OO000QOOQ0:integer;OQ000QOOQ0:integer):TBytes;
procedure O0C00QOOQ0(const OOC00QOOQ0:TBytes;OQC00QOOQ0:OOCOOQQOQ0;OCC00QOOQ0:boolean);
procedure OO0O0QOOQ0(const OQ0O0QOOQ0:TBytes);
procedure OOOO0QOOQ0(const OQOO0QOOQ0:TBytes);
procedure O0QO0QOOQ0(const OOQO0QOOQ0:TBytes;const OQQO0QOOQ0:string);
procedure OC0QCQOOQ0(const O0OQCQOOQ0:TBytes;const OOOQCQOOQ0:string);
procedure OCCQCQOOQ0(const O00CCQOOQ0:TBytes);
function OQ0CCQOOQ0(OC0CCQOOQ0:boolean):TBytes;
procedure OOOCCQOOQ0(OQOCCQOOQ0:O00COOQOQ0);
function OCOCCQOOQ0:TBytes;
function OOQCCQOOQ0(const OQQCCQOOQ0:string;OCQCCQOOQ0:OQO0OQQOQ0):TBytes;
procedure OCO0CQOOQ0(O0Q0CQOOQ0:O00COOQOQ0;const OOQ0CQOOQ0:string);
procedure O0OOCQOOQ0(OOOOCQOOQ0:O00COOQOQ0);
procedure OQOOCQOOQ0(const OCOOCQOOQ0:TBytes);
function OC0QQQOOQ0(O0OQQQOOQ0:cardinal):OQCOO0QOQ0;
function O0QQQQOOQ0(OOQQQQOOQ0:cardinal):OO0C00QOQ0;
{$IFDEF MSWINDOWS}
function OOCQQQOOQ0:TBytes;
function OC0CQQOOQ0:TBytes;
{$ELSE}
procedure OQCO00O0Q0(const OCCO00O0Q0:TBytes;O00QC0O0Q0:boolean);
{$ENDIF}
class function OOQCQQOOQ0(const OQQCQQOOQ0:TBytes;OCQCQQOOQ0:integer;O0CCQQOOQ0:O00OOQQOQ0):TBytes;
function O0O0QQOOQ0(const OOO0QQOOQ0:TBytes;OQO0QQOOQ0:O00OOQQOQ0;OCO0QQOOQ0:O0Q000QOQ0):TBytes;
function O0COQQOOQ0(const OOCOQQOOQ0,OQCOQQOOQ0:TBytes;OCCOQQOOQ0:O00OOQQOQ0;O00QOOOOQ0:O0Q000QOQ0):boolean;
function O00COOOOQ0(const OO0COOOOQ0:TBytes;OQ0COOOOQ0:O00OOQQOQ0;OC0COOOOQ0:O0Q000QOQ0):TBytes;
class function OCCCOOOOQ0(const O000OOOOQ0,OO00OOOOQ0:OCC0O0QOQ0;OQ00OOOOQ0:boolean=True):boolean;
class function OC00OOOOQ0(const O0O0OOOOQ0,OOO0OOOOQ0:OOOOO0QOQ0;OQO0OOOOQ0:boolean=True):boolean;
function OCO0OOOOQ0:OOCOOQQOQ0;
function O0Q0OOOOQ0:integer;
function OOQ0OOOOQ0:integer;
function OQQ0OOOOQ0:boolean;
procedure OCQ0OOOOQ0(const OOOOOCOOQ0:boolean);
procedure O0C0OOOOQ0(const OOC0OOOOQ0:string);
procedure OQC0OOOOQ0(OCC0OOOOQ0:OQO0COOOQ0);
function OQ0OOOOOQ0:TBytes;
procedure O0OOOOOOQ0(const OOOOOOOOQ0:TBytes);
procedure OQOOOOOOQ0(OCOOOOOOQ0:OOQOCCOOQ0);
procedure O0QOOOOOQ0(OOQOOOOOQ0:OCQQQCOOQ0);
protected
OQQOOOOOQ0:OCC0O0QOQ0;
OCQOOOOOQ0:OOOOO0QOQ0;
procedure O0COOOOOQ0;virtual;
procedure OOCOOOOOQ0(OQCOOOOOQ0:TObject);
procedure OCCOOOOOQ0(O00Q0OOOQ0:TObject);
procedure OO0Q0OOOQ0(OOCC0COOQ0:OOOCQCOOQ0);
function OQOQ0OOOQ0:OOOCQCOOQ0;
procedure OCOQ0OOOQ0(const O0QQ0OOOQ0:TBytes;
const OOQQ0OOOQ0:OCC000QOQ0;const OQQQ0OOOQ0:OOCOOQQOQ0;const OCQQ0OOOQ0:boolean);
function O0CQ0OOOQ0:TBytes;
procedure OOCQ0OOOQ0(const OQCQ0OOOQ0:TBytes);
procedure OCCQ0OOOQ0;
property OQ0C0OOOQ0:TBytes read OQ0OOOOOQ0 write O0OOOOOOQ0;
public
constructor Create(O0OC0OOOQ0:OQO0COOOQ0=nil);
destructor Destroy;override;
procedure Assign(OQ0O0COOQ0:TPersistent);override;
procedure OCOC0OOOQ0(const O0CO0COOQ0:string;const OOCO0COOQ0:string;out O0QC0OOOQ0:string);overload;
procedure OCOC0OOOQ0(const O0CO0COOQ0:string;const OOCO0COOQ0:string='');overload;
procedure OCOC0OOOQ0(OQCO0COOQ0:TStream;const OOCO0COOQ0:string;out O0QC0OOOQ0:string);overload;
procedure OCOC0OOOQ0(OQCO0COOQ0:TStream;const OOCO0COOQ0:string='');overload;
procedure O0CC0OOOQ0(const O0OQCCOOQ0:string;const OOCC0OOOQ0:boolean;const OQCC0OOOQ0:string;const OCCC0OOOQ0:OQO0OQQOQ0=OQQCOQQOQ0;const O0000OOOQ0:OCC000QOQ0=OOQ000QOQ0;const OO000OOOQ0:string='');overload;
procedure O0CC0OOOQ0(OQOQCCOOQ0:TStream;const OOCC0OOOQ0:boolean;const OQCC0OOOQ0:string;const OCCC0OOOQ0:OQO0OQQOQ0=OQQCOQQOQ0;const O0000OOOQ0:OCC000QOQ0=OOQ000QOQ0;const OO000OOOQ0:string='');overload;
procedure OQ0O0OOOQ0(const OC0O0OOOQ0:OOCOOQQOQ0;const O0OO0OOOQ0:integer;OOOO0OOOQ0:TScRandom=nil);
procedure OQOO0OOOQ0(const OCOO0COOQ0:O00OOQQOQ0;out O0QO0COOQ0:TBytes);overload;
procedure OQOO0OOOQ0(const OCOO0COOQ0:O00OOQQOQ0;out O0QO0COOQ0:string);overload;
function OOQO0OOOQ0(OQQO0OOOQ0:OOOCQCOOQ0):boolean;reintroduce;
function O0CO0OOOQ0(const O0QQCCOOQ0:TBytes;OOQQCCOOQ0:O00OOQQOQ0=O0Q0OQQOQ0;OQQQCCOOQ0:O0Q000QOQ0=OC0000QOQ0):TBytes;
function OOQQCOOOQ0(const O0CQCCOOQ0,OOCQCCOOQ0:TBytes;OQCQCCOOQ0:O00OOQQOQ0=O0Q0OQQOQ0;OCCQCCOOQ0:O0Q000QOQ0=OC0000QOQ0):boolean;
function O0QCCOOOQ0(const OO0CCCOOQ0:TBytes;OOQCCOOOQ0:O0Q000QOQ0=O0O000QOQ0):TBytes;
function OCQCCOOOQ0(const OC0CCCOOQ0:TBytes;O0CCCOOOQ0:O0Q000QOQ0=O0O000QOQ0):TBytes;
property OQCCCOOOQ0:boolean read OQQCQCOOQ0 write OCQ0OOOOQ0;
property OCCCCOOOQ0:OOCOOQQOQ0 read OCO0OOOOQ0;
property O000COOOQ0:integer read OOQ0OOOOQ0;
property OO00COOOQ0:boolean read OQQ0OOOOQ0;
property OQ00COOOQ0:string read OOQCQCOOQ0 write O0C0OOOOQ0;
property OC00COOOQ0:OQO0COOOQ0 read OCOCQCOOQ0 write OQC0OOOOQ0;
property O0O0COOOQ0:OOQOCCOOQ0 read OOCCQCOOQ0 write OQOOOOOOQ0;
property OOO0COOOQ0:OCQQQCOOQ0 read OQCCQCOOQ0 write O0QOOOOOQ0;
end;
O0OQQ0QOQ0=class
protected
OOOQQ0QOQ0:TStringList;
OQOQQ0QOQ0:OOOO00QOQ0;
function OCOQQ0QOQ0:integer;
procedure O0QQQ0QOQ0;
procedure OOQQQ0QOQ0(O0OCC0QOQ0:TStrings);
function OCQQQ0QOQ0:TClass;virtual;abstract;
procedure O0CQQ0QOQ0(OOCQQ0QOQ0:TObject);
procedure OQCQQ0QOQ0(OCCQQ0QOQ0:TObject);
procedure O00CQ0QOQ0(OO0CQ0QOQ0:TObject);
procedure OQ0CQ0QOQ0(OC0CQ0QOQ0:TObject;const O0OCQ0QOQ0:string);
procedure OOOCQ0QOQ0(OQOCQ0QOQ0:TObject;const OCOCQ0QOQ0:string);
public
constructor Create(OOQCQ0QOQ0:OOOO00QOQ0);virtual;
destructor Destroy;override;
procedure OCQCQ0QOQ0;virtual;
procedure O0CCQ0QOQ0;
procedure OCCCQ0QOQ0;virtual;
property O000Q0QOQ0:integer read OCOQQ0QOQ0;
property OO00Q0QOQ0:OOOO00QOQ0 read OQOQQ0QOQ0;
end;
OQO0COOOQ0=class(O0OQQ0QOQ0)
protected
function OCO0COOOQ0(O0Q0COOOQ0:integer):OOOCQCOOQ0;
procedure OOQ0COOOQ0(OQQ0COOOQ0:integer;OCQ0COOOQ0:OOOCQCOOQ0);
procedure O0C0COOOQ0(OOC0COOOQ0:OOOCQCOOQ0;const OQC0COOOQ0:string);
function OCQQQ0QOQ0:TClass;override;
public
procedure O00OCOOOQ0(OO0OCOOOQ0:OOOCQCOOQ0);
procedure OQ0OCOOOQ0(const OC0OCOOOQ0:string);
procedure OCQCQ0QOQ0;override;
function OOOOCOOOQ0(const OQOOCOOOQ0:string):OOOCQCOOQ0;
function O0QOCOOOQ0(const OOQOCOOOQ0:string):OOOCQCOOQ0;
procedure OQQOCOOOQ0(OCQOCOOOQ0:TStrings);
function O0COCOOOQ0(OOCOCOOOQ0:OOOCQCOOQ0):integer;
procedure OQCOCOOOQ0(OCCOCOOOQ0:OOOCQCOOQ0);
property O00QQOOOQ0[Index:integer]:OOOCQCOOQ0 read OCO0COOOQ0 write OOQ0COOOQ0;default;
end;
OOOO00QOQ0=class(TComponent)
private
OQOO00QOQ0:OQO0COOOQ0;
OCOO00QOQ0:OQ00Q0QOQ0;
O0QO00QOQ0:OCCOQ0QOQ0;
class function OOQO00QOQ0(const OQQO00QOQ0:OQO0OQQOQ0;const OCQO00QOQ0:string):TSymmetricAlgorithm;
protected
OCCO00QOQ0:boolean;
O00QC0QOQ0:boolean;
procedure OO0QC0QOQ0(const OQ0QC0QOQ0:Boolean);
function OC0QC0QOQ0:OQO0COOOQ0;virtual;
function O0OQC0QOQ0:OQ00Q0QOQ0;virtual;
function OOOQC0QOQ0:OCCOQ0QOQ0;virtual;
procedure OQOQC0QOQ0;virtual;
procedure OCOQC0QOQ0;
procedure O0QQC0QOQ0(OOQQC0QOQ0:TObject);virtual;abstract;
procedure OQQQC0QOQ0(OCQQC0QOQ0:TObject);virtual;abstract;
procedure O0CQC0QOQ0(OOCQC0QOQ0:TObject);virtual;abstract;
procedure OQCQC0QOQ0(OCCQC0QOQ0:TObject;const O00CC0QOQ0:string;OO0CC0QOQ0:boolean=True);virtual;abstract;
procedure OQ0CC0QOQ0(const OC0CC0QOQ0:TClass;O0OCC0QOQ0:TStrings);virtual;abstract;
procedure OOOCC0QOQ0;virtual;
class procedure OQOCC0QOQ0(OCOCC0QOQ0:TStream;O0QCC0QOQ0:TObject;const OOQCC0QOQ0:OQO0OQQOQ0;const OQQCC0QOQ0:string);
class procedure OQ00C0QOQ0(OC00C0QOQ0:TStream;O0O0C0QOQ0:TObject;const OOO0C0QOQ0:OQO0OQQOQ0;const OQO0C0QOQ0:string);
class function OQC0C0QOQ0(OCC0C0QOQ0:IntPtr):IntPtr;virtual;
class procedure O00OC0QOQ0(OO0OC0QOQ0:IntPtr);virtual;
class procedure OQ0OC0QOQ0(OC0OC0QOQ0:IntPtr;const O0OOC0QOQ0:TBytes);virtual;
class function OOOOC0QOQ0(OQOOC0QOQ0:IntPtr;
out OCOOC0QOQ0:OCC000QOQ0;out O0QOC0QOQ0:OOCOOQQOQ0;
out OOQOC0QOQ0:boolean):TBytes;virtual;
public
constructor Create(OCQOC0QOQ0:TComponent);override;
destructor Destroy;override;
procedure OOCOC0QOQ0;virtual;abstract;
property OQCOC0QOQ0:OQO0COOOQ0 read OC0QC0QOQ0;
property OCCOC0QOQ0:OQ00Q0QOQ0 read O0OQC0QOQ0;
property O00QQ0QOQ0:OCCOQ0QOQ0 read OOOQC0QOQ0;
published
property OO0QQ0QOQ0:boolean read OCCO00QOQ0 write OO0QC0QOQ0 default False;
property OQ0QQ0QOQ0:boolean read O00QC0QOQ0 write O00QC0QOQ0 default True;
end;
{$IFDEF VER16P}
[ComponentPlatformsAttribute(pidWin32 or pidWin64 or pidOSX32{$IFNDEF STD}{$IFDEF VER18P} or pidiOSSimulator{$IFNDEF VER22P} or pidiOSDevice{$ELSE} or pidiOSDevice32 or pidiOSDevice64{$ENDIF}{$IFDEF VER19P} or pidAndroid{$ENDIF}{$ENDIF}{$ENDIF})]
{$ENDIF}
OO0QQOOOQ0=class(OOOO00QOQ0)
protected
procedure O0QQC0QOQ0(OOQQC0QOQ0:TObject);override;
procedure OQQQC0QOQ0(OCQQC0QOQ0:TObject);override;
procedure O0CQC0QOQ0(OOCQC0QOQ0:TObject);override;
procedure OQCQC0QOQ0(OCCQC0QOQ0:TObject;const O00CC0QOQ0:string;OO0CC0QOQ0:boolean=True);override;
procedure OQ0CC0QOQ0(const OC0CC0QOQ0:TClass;O0OCC0QOQ0:TStrings);override;
public
procedure OOCOC0QOQ0;override;
end;
{$IFDEF VER16P}
[ComponentPlatformsAttribute(pidWin32 or pidWin64 or pidOSX32{$IFNDEF STD}{$IFDEF VER18P} or pidiOSSimulator{$IFNDEF VER22P} or pidiOSDevice{$ELSE} or pidiOSDevice32 or pidiOSDevice64{$ENDIF}{$IFDEF VER19P} or pidAndroid{$ENDIF}{$ENDIF}{$ENDIF})]
{$ENDIF}
OQ0QQOOOQ0=class(OOOO00QOQ0)
private
OC0QQOOOQ0:string;
O0OQQOOOQ0:string;
OOOQQOOOQ0:OQO0OQQOQ0;
procedure OQOQQOOOQ0(const OCOQQOOOQ0:string);
function O0QQQOOOQ0:string;
function OOQQQOOOQ0(OQQQQOOOQ0:TClass):string;
procedure OCQQQOOOQ0(O0CQQOOOQ0:TObject;out OOCQQOOOQ0,OQCQQOOOQ0:string);
function OCCQQOOOQ0(O00CQOOOQ0:TObject;OO0CQOOOQ0:boolean=False):string;
procedure OOOCQOOOQ0(OQOCQOOOQ0:TStrings;const OCOCQOOOQ0,O0QCQOOOQ0:string);
protected
procedure AssignTo(O000QOOOQ0:TPersistent);override;
procedure DefineProperties(OQ00QOOOQ0:TFiler);override;
procedure OC00QOOOQ0(O0O0QOOOQ0:TReader);
procedure OOO0QOOOQ0(OQO0QOOOQ0:TWriter);
procedure O0QQC0QOQ0(OOQQC0QOQ0:TObject);override;
procedure OQQQC0QOQ0(OCQQC0QOQ0:TObject);override;
procedure O0CQC0QOQ0(OOCQC0QOQ0:TObject);override;
procedure OQCQC0QOQ0(OCCQC0QOQ0:TObject;const O00CC0QOQ0:string;OO0CC0QOQ0:boolean=True);override;
procedure OQ0CC0QOQ0(const OC0CC0QOQ0:TClass;O0OCC0QOQ0:TStrings);override;
public
constructor Create(OCQOC0QOQ0:TComponent);override;
procedure OO0OQOOOQ0(const OQ0OQOOOQ0:string);
procedure OOCOC0QOQ0;override;
published
property OOQOQOOOQ0:OQO0OQQOQ0 read OOOQQOOOQ0 write OOOQQOOOQ0 default OQQCOQQOQ0;
property OQQOQOOOQ0:string read O0OQQOOOQ0 write O0OQQOOOQ0;
property OCQOQOOOQ0:string read OC0QQOOOQ0 write OQOQQOOOQ0 stored False;
end;
{$IFDEF MSWINDOWS}
{$IFDEF VER16P}
[ComponentPlatformsAttribute(pidWin32 or pidWin64)]
{$ENDIF}
O0COQOOOQ0=class(OOOO00QOQ0)
private
OOCOQOOOQ0:OQO0OQQOQ0;
OQCOQOOOQ0:string;
OCCOQOOOQ0:string;
O00QO0OOQ0:TRegistry;
procedure OO0QO0OOQ0(const OQ0QO0OOQ0:string);
procedure OC0QO0OOQ0(const O0OQO0OOQ0:NativeUint);
function OOOQO0OOQ0:NativeUint;
protected
procedure AssignTo(O000QOOOQ0:TPersistent);override;
procedure DefineProperties(OQ00QOOOQ0:TFiler);override;
procedure O0QQO0OOQ0(OOQQO0OOQ0:TReader);
procedure OQQQO0OOQ0(OCQQO0OOQ0:TWriter);
procedure O0CQO0OOQ0(OOCQO0OOQ0:TObject;out OQCQO0OOQ0,OCCQO0OOQ0:string);
procedure O0QQC0QOQ0(OOQQC0QOQ0:TObject);override;
procedure OQQQC0QOQ0(OCQQC0QOQ0:TObject);override;
procedure O0CQC0QOQ0(OOCQC0QOQ0:TObject);override;
procedure OQCQC0QOQ0(OCCQC0QOQ0:TObject;const O00CC0QOQ0:string;OO0CC0QOQ0:boolean=True);override;
procedure OQ0CC0QOQ0(const OC0CC0QOQ0:TClass;O0OCC0QOQ0:TStrings);override;
public
constructor Create(OCQOC0QOQ0:TComponent);override;
destructor Destroy;override;
procedure OQQCO0OOQ0(const OQ0OQOOOQ0:string);
procedure OOCOC0QOQ0;override;
published
property OCQCO0OOQ0:OQO0OQQOQ0 read OOCOQOOOQ0 write OOCOQOOOQ0 default OQQCOQQOQ0;
property O0CCO0OOQ0:string read OQCOQOOOQ0 write OQCOQOOOQ0;
{$HPPEMIT'#ifdef KeyPath'}
{$HPPEMIT'#undef KeyPath'}
{$HPPEMIT'#endif'}
property OOCCO0OOQ0:string read OCCOQOOOQ0 write OO0QO0OOQ0 stored False;
property OQCCO0OOQ0:NativeUint read OOOQO0OOQ0 write OC0QO0OOQ0 default HKEY_CURRENT_USER;
end;
{$ENDIF}
OQ00O0OOQ0=(OCCCO0OOQ0,O000O0OOQ0,OO00O0OOQ0);
TScUserAuthentications=set of OQ00O0OOQ0;
OC00O0OOQ0=class(TPersistent)
private
O0O0O0OOQ0:OQ00Q0QOQ0;
OOO0O0OOQ0:string;
OQO0O0OOQ0:string;
OCO0O0OOQ0:string;
O0Q0O0OOQ0:TScUserAuthentications;
OOQ0O0OOQ0:string;
OQQ0O0OOQ0:string;
OCQ0O0OOQ0:OOOCQCOOQ0;
O0C0O0OOQ0:integer;
procedure OOC0O0OOQ0(const OQC0O0OOQ0:string);
procedure OCC0O0OOQ0(const O00OO0OOQ0:string);
procedure OO0OO0OOQ0(const OQ0OO0OOQ0:string);
procedure OC0OO0OOQ0(const O0OOO0OOQ0:string);
procedure OOOOO0OOQ0(const OQOOO0OOQ0:TScUserAuthentications);
procedure OCOOO0OOQ0(OCQ0COOOQ0:OOOCQCOOQ0);
procedure O0QOO0OOQ0(OOQOO0OOQ0:OQ00Q0QOQ0);
protected
OCQOO0OOQ0:boolean;
procedure O0COO0OOQ0(OOCC0COOQ0:OC00O0OOQ0);
procedure AssignTo(O000QOOOQ0:TPersistent);override;
function OQCOO0OOQ0:OC00O0OOQ0;
procedure OCCOO0OOQ0;
procedure O00Q00OOQ0(const OO0Q00OOQ0:TBytes);
function OC0Q00OOQ0:TBytes;
procedure OOOQ00OOQ0(const OQOQ00OOQ0:TBytes);
function OQQQ00OOQ0:TBytes;
public
constructor Create(OOCQ00OOQ0:OQ00Q0QOQ0);
destructor Destroy;override;
procedure OCCQ00OOQ0;
procedure O00C00OOQ0;
property OO0C00OOQ0:string read OOO0O0OOQ0 write OOC0O0OOQ0;
property OQ0C00OOQ0:string read OQO0O0OOQ0 write OCC0O0OOQ0;
property OC0C00OOQ0:string read OCO0O0OOQ0 write OO0OO0OOQ0;
property O0OC00OOQ0:TScUserAuthentications read O0Q0O0OOQ0 write OOOOO0OOQ0;
property OOOC00OOQ0:string read OQQ0O0OOQ0;
property OQOC00OOQ0:string read OOQ0O0OOQ0 write OC0OO0OOQ0;
property OCOC00OOQ0:OOOCQCOOQ0 read OCQ0O0OOQ0 write OCOOO0OOQ0;
property O0QC00OOQ0:OQ00Q0QOQ0 read O0O0O0OOQ0 write O0QOO0OOQ0;
end;
OQ00Q0QOQ0=class(O0OQQ0QOQ0)
protected
function OC00Q0QOQ0(O0O0Q0QOQ0:integer):OC00O0OOQ0;
procedure OOO0Q0QOQ0(OQO0Q0QOQ0:integer;OCO0Q0QOQ0:OC00O0OOQ0);
procedure O0Q0Q0QOQ0(OOQ0Q0QOQ0:OC00O0OOQ0;const OQQ0Q0QOQ0:string);
function OCQQQ0QOQ0:TClass;override;
public
procedure O0C0Q0QOQ0(OOC0Q0QOQ0:OC00O0OOQ0);
procedure OCC0Q0QOQ0(const O00OQ0QOQ0:string);
procedure OCQCQ0QOQ0;override;
function OQ0OQ0QOQ0(const OC0OQ0QOQ0:string):OC00O0OOQ0;
function OOOOQ0QOQ0(const OQOOQ0QOQ0:string):OC00O0OOQ0;
procedure OCOOQ0QOQ0(O0QOQ0QOQ0:TStrings);
function OOQOQ0QOQ0(OQQOQ0QOQ0:OC00O0OOQ0):integer;
procedure OCQOQ0QOQ0(O0COQ0QOQ0:OC00O0OOQ0);
property OQCOQ0QOQ0[Index:integer]:OC00O0OOQ0 read OC00Q0QOQ0 write OOO0Q0QOQ0;default;
end;
OCQQQCOOQ0=class
private
O0CQQCOOQ0:O00OOQQOQ0;
OOCQQCOOQ0:string;
OQCQQCOOQ0:O00OOQQOQ0;
public
constructor Create;
procedure O00CQCOOQ0(OQ0O0COOQ0:OCQQQCOOQ0);
procedure OO0CQCOOQ0(const OQ0QQCOOQ0:TBytes);
function OQ0CQCOOQ0:TBytes;
property OC0CQCOOQ0:O00OOQQOQ0 read O0CQQCOOQ0 write O0CQQCOOQ0;
property O0OCQCOOQ0:O00OOQQOQ0 read OQCQQCOOQ0 write OQCQQCOOQ0;
end;
OOQOCCOOQ0=class
private
OQQOCCOOQ0:O00OOQQOQ0;
OCQOCCOOQ0:string;
O0COCCOOQ0:O00OOQQOQ0;
OOCOCCOOQ0:integer;
OQCOCCOOQ0:integer;
public
constructor Create;
procedure O00QQCOOQ0(OQ0O0COOQ0:OOQOCCOOQ0);
procedure OO0QQCOOQ0(const OQ0QQCOOQ0:TBytes);
function OQOQQCOOQ0:TBytes;
property O0QQQCOOQ0:O00OOQQOQ0 read OQQOCCOOQ0 write OQQOCCOOQ0;
property OOQQQCOOQ0:O00OOQQOQ0 read O0COCCOOQ0 write O0COCCOOQ0;
property OQQQQCOOQ0:integer read OOCOCCOOQ0 write OOCOCCOOQ0;
end;
OOQC00OOQ0=class
private
OQQC00OOQ0:string;
OCQC00OOQ0:string;
O0CC00OOQ0:TNotifyEvent;
procedure OOCC00OOQ0(const OQCC00OOQ0:string);
function O00000OOQ0:string;
procedure OO0000OOQ0(const OQ0000OOQ0:string);
public
constructor Create;overload;
constructor Create(const OOO000OOQ0:string);overload;
procedure OQO000OOQ0(OQ0O0COOQ0:OOQC00OOQ0);
property OCO000OOQ0:string read OQQC00OOQ0 write OOCC00OOQ0;
property O0Q000OOQ0:string read O00000OOQ0 write OO0000OOQ0;
end;
OOQ000OOQ0=class(TCRObjectList)
protected
function OQQ000OOQ0(OCQ000OOQ0:integer):OOQC00OOQ0;
procedure O0C000OOQ0(OOC000OOQ0:integer;OQC000OOQ0:OOQC00OOQ0);
public
property OCC000OOQ0[Index:integer]:OOQC00OOQ0 read OQQ000OOQ0 write O0C000OOQ0;default;
end;
O00O00OOQ0=class
private
OO0O00OOQ0:OOQC00OOQ0;
OQ0O00OOQ0:TBytes;
protected
procedure OC0O00OOQ0(O0OO00OOQ0:OQ0OOOQOQ0);
public
constructor Create;
destructor Destroy;override;
procedure O0QO00OOQ0(OQ0O0COOQ0:O00O00OOQ0);
procedure OOQO00OOQ0;
property OQQO00OOQ0:OOQC00OOQ0 read OO0O00OOQ0;
property OCQO00OOQ0:TBytes read OQ0O00OOQ0;
end;
O0CO00OOQ0=class(TCRObjectList)
protected
function OOCO00OOQ0(OQCO00OOQ0:integer):O00O00OOQ0;
procedure OCCO00OOQ0(O00QC0OOQ0:integer;OO0QC0OOQ0:O00O00OOQ0);
public
property OQ0QC0OOQ0[Index:integer]:O00O00OOQ0 read OOCO00OOQ0 write OCCO00OOQ0;default;
end;
OC0QC0OOQ0=class
private
O0OQC0OOQ0:OQQQCOQOQ0;
OOOQC0OOQ0:OCC0COQOQ0;
OQOQC0OOQ0:OO0OOOQOQ0;
OCOQC0OOQ0:TBytes;
function O0QQC0OOQ0:string;
procedure OOQQC0OOQ0(const OQQQC0OOQ0:string);
protected
procedure OCQQC0OOQ0(O000QOOOQ0:OC0QC0OOQ0);
public
destructor Destroy;override;
function OOCQC0OOQ0(OQCQC0OOQ0:OC0QC0OOQ0):boolean;reintroduce;
property OCCQC0OOQ0:OO0OOOQOQ0 read OQOQC0OOQ0 write OQOQC0OOQ0;
property O00CC0OOQ0:TBytes read OCOQC0OOQ0 write OCOQC0OOQ0;
property OO0CC0OOQ0:string read O0QQC0OOQ0 write OOQQC0OOQ0;
end;
OCOCC0OOQ0=(OQ0CC0OOQ0,OC0CC0OOQ0,O0OCC0OOQ0,OOOCC0OOQ0,OQOCC0OOQ0);
O0QCC0OOQ0=class(OC0QC0OOQ0)
private
function OOQCC0OOQ0:OCOCC0OOQ0;
procedure OQQCC0OOQ0(OCQCC0OOQ0:OCOCC0OOQ0);
public
property O0CCC0OOQ0:OCOCC0OOQ0 read OOQCC0OOQ0 write OQQCC0OOQ0;
end;
OOCCC0OOQ0=class(TCRObjectList)
private
function OQCCC0OOQ0(OCCCC0OOQ0:integer):OC0QC0OOQ0;
procedure O000C0OOQ0(OO00C0OOQ0:integer;OQ00C0OOQ0:OC0QC0OOQ0);
public
function OC00C0OOQ0(const O0O0C0OOQ0:TBytes;OOO0C0OOQ0:OO0OOOQOQ0):OC0QC0OOQ0;overload;
function OC00C0OOQ0(const O0O0C0OOQ0:string;OOO0C0OOQ0:OO0OOOQOQ0):OC0QC0OOQ0;overload;
property OQO0C0OOQ0[Index:integer]:OC0QC0OOQ0 read OQCCC0OOQ0 write O000C0OOQ0;default;
end;
OCO0C0OOQ0=class
private
O0Q0C0OOQ0:OOQC00OOQ0;
OOQ0C0OOQ0:OC0QC0OOQ0;
procedure OQQ0C0OOQ0(OCQ0C0OOQ0:OOQC00OOQ0);
procedure O0C0C0OOQ0(OQQQC0OOQ0:OC0QC0OOQ0);
public
constructor Create(const OQC0C0OOQ0:string;const OCC0C0OOQ0:TBytes;O00OC0OOQ0:OO0OOOQOQ0);
destructor Destroy;override;
function OQ0OC0OOQ0:TBytes;
property O0OOC0OOQ0:OOQC00OOQ0 read O0Q0C0OOQ0 write OQQ0C0OOQ0;
property OOOOC0OOQ0:OC0QC0OOQ0 read OOQ0C0OOQ0 write O0C0C0OOQ0;
end;
OQOOC0OOQ0=class(TCRObjectList)
private
function OCOOC0OOQ0(O0QOC0OOQ0:integer):OCO0C0OOQ0;
procedure OOQOC0OOQ0(OQQOC0OOQ0:integer;OCQOC0OOQ0:OCO0C0OOQ0);
public
property O0COC0OOQ0[Index:integer]:OCO0C0OOQ0 read OCOOC0OOQ0 write OOQOC0OOQ0;default;
end;
OOCOC0OOQ0=class
private
OQCOC0OOQ0:OOQC00OOQ0;
OCCOC0OOQ0:OOCCC0OOQ0;
procedure O00QQ0OOQ0(OO0QQ0OOQ0:OOQC00OOQ0);
procedure OQ0QQ0OOQ0(OC0QQ0OOQ0:OOCCC0OOQ0);
function OOOQQ0OOQ0:integer;
procedure OQOQQ0OOQ0(OCOQQ0OOQ0:integer);
function O0QQQ0OOQ0(OOQQQ0OOQ0:integer):OC0QC0OOQ0;
procedure OQQQQ0OOQ0(OCQQQ0OOQ0:integer;O0CQQ0OOQ0:OC0QC0OOQ0);
protected
procedure OOCQQ0OOQ0(O0OO00OOQ0:OQ0OOOQOQ0);
public
constructor Create;
destructor Destroy;override;
function OC0CQ0OOQ0:TBytes;
property OQOCQ0OOQ0:OOQC00OOQ0 read OQCOC0OOQ0 write O00QQ0OOQ0;
property OCOCQ0OOQ0:OOCCC0OOQ0 read OCCOC0OOQ0 write OQ0QQ0OOQ0;
property O0QCQ0OOQ0:integer read OOOQQ0OOQ0 write OQOQQ0OOQ0;
property OOQCQ0OOQ0[Index:integer]:OC0QC0OOQ0 read O0QQQ0OOQ0 write OQQQQ0OOQ0;default;
end;
OQQCQ0OOQ0=class(TCRObjectList)
private
function OCQCQ0OOQ0(O0QOC0OOQ0:integer):OOCOC0OOQ0;
procedure O0CCQ0OOQ0(OQQOC0OOQ0:integer;OCQOC0OOQ0:OOCOC0OOQ0);
function OOCCQ0OOQ0(OQCCQ0OOQ0:integer):OOQC00OOQ0;
procedure OCCCQ0OOQ0(O000Q0OOQ0:integer;OO00Q0OOQ0:OOQC00OOQ0);
function OQ00Q0OOQ0(OC00Q0OOQ0:integer):OOCCC0OOQ0;
procedure O0O0Q0OOQ0(OOO0Q0OOQ0:integer;OQO0Q0OOQ0:OOCCC0OOQ0);
protected
OCO0Q0OOQ0:boolean;
function O0Q0Q0OOQ0:string;virtual;
procedure OOQ0Q0OOQ0(O0OO00OOQ0:OQ0OOOQOQ0);
public
function OCQ0Q0OOQ0:TBytes;
property OOC0Q0OOQ0[Index:integer]:OOCOC0OOQ0 read OCQCQ0OOQ0 write O0CCQ0OOQ0;default;
property OQC0Q0OOQ0[Index:integer]:OOQC00OOQ0 read OOCCQ0OOQ0 write OCCCQ0OOQ0;
property OCC0Q0OOQ0[Index:integer]:OOCCC0OOQ0 read OQ00Q0OOQ0 write O0O0Q0OOQ0;
end;
O00OQ0OOQ0=class
private
OO0OQ0OOQ0:OQOOC0OOQ0;
function OQ0OQ0OOQ0(OC0OQ0OOQ0:integer):OCO0C0OOQ0;
function O0OOQ0OOQ0(OOOOQ0OOQ0:integer):string;
function OQOOQ0OOQ0(const OCOOQ0OOQ0:string):string;
function OOQOQ0OOQ0(OQQOQ0OOQ0:integer):string;
function OCQOQ0OOQ0:integer;
protected
function O0COQ0OOQ0(const OOCOQ0OOQ0:string):integer;
function OCCOQ0OOQ0(const O00QOC0OQ0:string):integer;
procedure OC0QOC0OQ0(const O0OQOC0OQ0:string);
procedure OOOQOC0OQ0(const OQOQOC0OQ0:integer);
procedure OCOQOC0OQ0(O0OO00OOQ0:OQ0OOOQOQ0);
public
constructor Create;
destructor Destroy;override;
procedure O0CQOC0OQ0(OQ0O0COOQ0:O00OQ0OOQ0);
function O00COC0OQ0:TBytes;
procedure OO0COC0OQ0;
function OQ0COC0OQ0(OC0COC0OQ0:O00OQ0OOQ0):boolean;reintroduce;
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property OQQCOC0OQ0:integer read OCQOQ0OOQ0;
property OCQCOC0OQ0[Index:integer]:OCO0C0OOQ0 read OQ0OQ0OOQ0;default;
property O0CCOC0OQ0[Index:integer]:string read O0OOQ0OOQ0;
property OOCCOC0OQ0[const Name:string]:string read OQOOQ0OOQ0;
property OQCCOC0OQ0[Index:integer]:string read OOQOQ0OOQ0;
end;
OCCCOC0OQ0=class
private
O000OC0OQ0:TCRObjectList;
function OO00OC0OQ0(OC0OQ0OOQ0:integer):O00OQ0OOQ0;
function OQ00OC0OQ0:integer;
function OC00OC0OQ0(OOOOQ0OOQ0:integer):string;
function OQO0OC0OQ0(const OCOOQ0OOQ0:string):string;
function OQQ0OC0OQ0(OQQOQ0OOQ0:integer):string;
function OOC0OC0OQ0:integer;
function O00OOC0OQ0(const OOCOQ0OOQ0:string):integer;
protected
procedure O0OOOC0OQ0(O0OO00OOQ0:OQ0OOOQOQ0);
public
constructor Create;
destructor Destroy;override;
procedure OOQOOC0OQ0(OQ0O0COOQ0:OCCCOC0OQ0);
function OCQOOC0OQ0:TBytes;
procedure O0COOC0OQ0;
function OOCOOC0OQ0(OC0COC0OQ0:OCCCOC0OQ0):boolean;reintroduce;
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property OO0Q0C0OQ0:integer read OQ00OC0OQ0;
property OQ0Q0C0OQ0[Index:integer]:O00OQ0OOQ0 read OO00OC0OQ0;default;
property OC0Q0C0OQ0[Index:integer]:string read OC00OC0OQ0;
property O0OQ0C0OQ0[const Name:string]:string read OQO0OC0OQ0;
property OOOQ0C0OQ0[Index:integer]:string read OQQ0OC0OQ0;
property OQOQ0C0OQ0:integer read OOC0OC0OQ0;
end;
OCOQ0C0OQ0=class(TCRObjectList)
private
function O0QQ0C0OQ0(OOOOQ0OOQ0:integer):OCCCOC0OQ0;
procedure OOQQ0C0OQ0(OQQQ0C0OQ0:integer;OCQQ0C0OQ0:OCCCOC0OQ0);
public
property O0CQ0C0OQ0[Index:integer]:OCCCOC0OQ0 read O0QQ0C0OQ0 write OOQQ0C0OQ0;default;
end;
OOCQ0C0OQ0=class
private
OQCQ0C0OQ0:string;
OCCQ0C0OQ0:string;
O00C0C0OQ0:OCCCOC0OQ0;
protected
procedure OO0C0C0OQ0(O0OO00OOQ0:OQ0OOOQOQ0);
public
destructor Destroy;override;
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property OC0C0C0OQ0:string read OQCQ0C0OQ0;
property O0OC0C0OQ0:string read OCCQ0C0OQ0;
property OOOC0C0OQ0:OCCCOC0OQ0 read O00C0C0OQ0;
end;
OQOC0C0OQ0=class(TCRObjectList)
private
function OCOC0C0OQ0(OOOOQ0OOQ0:integer):OOCQ0C0OQ0;
procedure O0QC0C0OQ0(OQQQ0C0OQ0:integer;OCQQ0C0OQ0:OOCQ0C0OQ0);
public
property OOQC0C0OQ0[Index:integer]:OOCQ0C0OQ0 read OCOC0C0OQ0 write O0QC0C0OQ0;default;
end;
O0O0CCOOQ0=class
protected
OOO0CCOOQ0:OOQC00OOQ0;
OQO0CCOOQ0:boolean;
OCO0CCOOQ0:TBytes;
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);virtual;
public
constructor Create(const OCQ0CCOOQ0:string;O0C0CCOOQ0:boolean;const OOC0CCOOQ0:TBytes);virtual;
destructor Destroy;override;
function ToString:string;{$IFDEF VER12P}override;{$ELSE}virtual;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property OCC0CCOOQ0:OOQC00OOQ0 read OOO0CCOOQ0;
property O00OCCOOQ0:boolean read OQO0CCOOQ0;
property OO0OCCOOQ0:TBytes read OCO0CCOOQ0;
end;
OQQC0C0OQ0=class(O0O0CCOOQ0)
private
OCQC0C0OQ0:boolean;
O0CC0C0OQ0:boolean;
OOCC0C0OQ0:integer;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
function ToString:string;override;
property OO000C0OQ0:boolean read OCQC0C0OQ0 write OCQC0C0OQ0;
property OQ000C0OQ0:boolean read O0CC0C0OQ0 write O0CC0C0OQ0;
property OC000C0OQ0:integer read OOCC0C0OQ0 write OOCC0C0OQ0;
end;
OOC00C0OQ0=(
O0O00C0OQ0,
OOO00C0OQ0,
OQO00C0OQ0,
OCO00C0OQ0,
O0Q00C0OQ0,
OOQ00C0OQ0,
OQQ00C0OQ0,
OCQ00C0OQ0,
O0C00C0OQ0
);
TScKeyUsageFlags=set of OOC00C0OQ0;
OQC00C0OQ0=class(O0O0CCOOQ0)
private
OCC00C0OQ0:TScKeyUsageFlags;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
function ToString:string;override;
property O0CO0C0OQ0:TScKeyUsageFlags read OCC00C0OQ0 write OCC00C0OQ0;
end;
OOCO0C0OQ0=class(O0O0CCOOQ0)
private
OQCO0C0OQ0:OOQ000OOQ0;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
destructor Destroy;override;
function ToString:string;override;
property O00QCC0OQ0:OOQ000OOQ0 read OQCO0C0OQ0;
end;
OO0QCC0OQ0=class(O0O0CCOOQ0)
private
OQ0QCC0OQ0:string;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
function ToString:string;override;
property OC0QCC0OQ0:string read OQ0QCC0OQ0 write OQ0QCC0OQ0;
end;
O0OQCC0OQ0=class(O0O0CCOOQ0)
private
OOOQCC0OQ0:string;
OQOQCC0OQ0:string;
OCOQCC0OQ0:OQOC0C0OQ0;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
destructor Destroy;override;
function ToString:string;override;
property O0CQCC0OQ0:string read OOOQCC0OQ0 write OOOQCC0OQ0;
property OOCQCC0OQ0:string read OQOQCC0OQ0 write OQOQCC0OQ0;
property OQCQCC0OQ0:OQOC0C0OQ0 read OCOQCC0OQ0;
end;
OCCQCC0OQ0=record
O00CCC0OQ0:string;
OO0CCC0OQ0:string;
end;
OQ0CCC0OQ0=class
OC0CCC0OQ0:string;
O0OCCC0OQ0:array of OCCQCC0OQ0;
end;
OOOCCC0OQ0=class(TCRObjectList)
private
function OQOCCC0OQ0(OCOCCC0OQ0:integer):OQ0CCC0OQ0;
procedure O0QCCC0OQ0(OOQCCC0OQ0:integer;OQQCCC0OQ0:OQ0CCC0OQ0);
public
property OCQCCC0OQ0[Index:integer]:OQ0CCC0OQ0 read OQOCCC0OQ0 write O0QCCC0OQ0;default;
end;
O0CCCC0OQ0=class(O0O0CCOOQ0)
private
OOCCCC0OQ0:OOOCCC0OQ0;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
destructor Destroy;override;
function ToString:string;override;
property OCO0CC0OQ0:OOOCCC0OQ0 read OOCCCC0OQ0;
end;
O0Q0CC0OQ0=class
private
OOQ0CC0OQ0:OOQC00OOQ0;
OQQ0CC0OQ0:OOQC00OOQ0;
public
constructor Create(O0C0CC0OQ0:OOQC00OOQ0;OOC0CC0OQ0:OOQC00OOQ0);
destructor Destroy;override;
property OCC0CC0OQ0:OOQC00OOQ0 read OOQ0CC0OQ0;
property O00OCC0OQ0:OOQC00OOQ0 read OQQ0CC0OQ0;
end;
OO0OCC0OQ0=class(TCRObjectList)
private
function OQ0OCC0OQ0(OC0OCC0OQ0:integer):O0Q0CC0OQ0;
procedure O0OOCC0OQ0(OOOOCC0OQ0:integer;OQOOCC0OQ0:O0Q0CC0OQ0);
public
property OCOOCC0OQ0[Index:integer]:O0Q0CC0OQ0 read OQ0OCC0OQ0 write O0OOCC0OQ0;default;
end;
O0QOCC0OQ0=class(O0O0CCOOQ0)
private
OOQOCC0OQ0:OO0OCC0OQ0;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
destructor Destroy;override;
function ToString:string;override;
property OCCOCC0OQ0:OO0OCC0OQ0 read OOQOCC0OQ0;
end;
O00QQC0OQ0=class(O0O0CCOOQ0)
private
OO0QQC0OQ0:OQOC0C0OQ0;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
destructor Destroy;override;
function ToString:string;override;
property OC0QQC0OQ0:OQOC0C0OQ0 read OO0QQC0OQ0;
end;
O0OQQC0OQ0=class(O0O0CCOOQ0)
private
OOOQQC0OQ0:OQQCQ0OOQ0;
protected
procedure O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);override;
public
destructor Destroy;override;
function ToString:string;override;
property O0QQQC0OQ0:OQQCQ0OOQ0 read OOOQQC0OQ0;
end;
OQ0OCCOOQ0=class(TCRObjectList)
protected
function OC0OCCOOQ0(O0OOCCOOQ0:integer):O0O0CCOOQ0;
procedure OOOOCCOOQ0(OQOOCCOOQ0:integer;OCOOCCOOQ0:O0O0CCOOQ0);
public
property O0QOCCOOQ0[Index:integer]:O0O0CCOOQ0 read OC0OCCOOQ0 write OOOOCCOOQ0;default;
end;
OQQCOCOOQ0=class(TPersistent)
private
OCQCOCOOQ0:OCCOQ0QOQ0;
O0CCOCOOQ0:string;
OOCCOCOOQ0:boolean;
OQCCOCOOQ0:boolean;
OCCCOCOOQ0:OCCCOC0OQ0;
O000OCOOQ0:OCCCOC0OQ0;
OO00OCOOQ0:OQ0OCCOOQ0;
OQ00OCOOQ0:OOOCQCOOQ0;
OC00OCOOQ0:OOOCQCOOQ0;
O0O0OCOOQ0:O00O00OOQ0;
OOO0OCOOQ0:OQ0CQOQOQ0;
OQO0OCOOQ0:TBytes;
OCO0OCOOQ0:IntPtr;
class function O0Q0OCOOQ0(const OOQ0OCOOQ0,OQQ0OCOOQ0:string):string;
procedure OCC0OCOOQ0(const O00OOCOOQ0:string);
procedure OO0OOCOOQ0(OQ0OOCOOQ0:OCCOQ0QOQ0);
procedure O0OOOCOOQ0(const OOOOOCOOQ0:boolean);
function OQOOOCOOQ0:string;
function OCOOOCOOQ0:string;
procedure O0QOOCOOQ0;
procedure OOQOOCOOQ0;
function OQQOOCOOQ0(OCQOOCOOQ0:OCCCOC0OQ0):string;
function OOCOOCOOQ0:OCCCOC0OQ0;
function OQCOOCOOQ0:OCCCOC0OQ0;
function OCCOOCOOQ0:TDateTime;
function O00Q0COOQ0:TDateTime;
function OO0Q0COOQ0:string;
function OQ0Q0COOQ0:O00O00OOQ0;
function OC0Q0COOQ0:integer;
procedure O0OQ0COOQ0;
function O0CQ0COOQ0:OQ0OCCOOQ0;
function OOCQ0COOQ0:string;
function O00C0COOQ0:OOOCQCOOQ0;
procedure OQOC0COOQ0;
protected
procedure OCOC0COOQ0(O0QC0COOQ0:IntPtr;const OOQC0COOQ0:TBytes);
procedure OQQC0COOQ0(OCQC0COOQ0:IntPtr);
procedure O0CC0COOQ0(OOCC0COOQ0:OQQCOCOOQ0);
function OCCC0COOQ0:OQQCOCOOQ0;
procedure O0000COOQ0;
procedure OO000COOQ0;
procedure OQ000COOQ0(OC000COOQ0:OQQCOCOOQ0);
procedure O0Q00COOQ0(OOQ00COOQ0:OQQCOCOOQ0);
public
constructor Create(OCC00COOQ0:OCCOQ0QOQ0);
destructor Destroy;override;
procedure Assign(OQ0O0COOQ0:TPersistent);override;
function OC0O0COOQ0:TBytes;
function O0OO0COOQ0(OOOO0COOQ0:OQQCOCOOQ0):boolean;reintroduce;
procedure OQOO0COOQ0(const OCOO0COOQ0:O00OOQQOQ0;out O0QO0COOQ0:TBytes);overload;
procedure OQOO0COOQ0(const OCOO0COOQ0:O00OOQQOQ0;out O0QO0COOQ0:string);overload;
procedure OCQO0COOQ0(const O0CO0COOQ0:string;const OOCO0COOQ0:string='');overload;
procedure OCQO0COOQ0(OQCO0COOQ0:TStream;const OOCO0COOQ0:string='');overload;
procedure OC0QCCOOQ0(const O0OQCCOOQ0:string;const OOOQCCOOQ0:OQ0O00QOQ0);overload;
procedure OC0QCCOOQ0(OQOQCCOOQ0:TStream;const OOOQCCOOQ0:OQ0O00QOQ0);overload;
function OCOQCCOOQ0(const O0QQCCOOQ0:TBytes;OOQQCCOOQ0:O00OOQQOQ0=O0Q0OQQOQ0;OQQQCCOOQ0:O0Q000QOQ0=OC0000QOQ0):TBytes;
function OCQQCCOOQ0(const O0CQCCOOQ0,OOCQCCOOQ0:TBytes;OQCQCCOOQ0:O00OOQQOQ0=O0Q0OQQOQ0;OCCQCCOOQ0:O0Q000QOQ0=OC0000QOQ0):boolean;
function O00CCCOOQ0(const OO0CCCOOQ0:TBytes):TBytes;
function OQ0CCCOOQ0(const OC0CCCOOQ0:TBytes):TBytes;
property O0OCCCOOQ0:string read OQOOOCOOQ0;
property OOOCCCOOQ0:OCCCOC0OQ0 read OOCOOCOOQ0;
property OQOCCCOOQ0:string read OCOOOCOOQ0;
property OCOCCCOOQ0:OCCCOC0OQ0 read OQCOOCOOQ0;
property O0QCCCOOQ0:TDateTime read OCCOOCOOQ0;
property OOQCCCOOQ0:TDateTime read O00Q0COOQ0;
property OQQCCCOOQ0:string read OO0Q0COOQ0;
property OCQCCCOOQ0:O00O00OOQ0 read OQ0Q0COOQ0;
property O0CCCCOOQ0:integer read OC0Q0COOQ0;
property OOCCCCOOQ0:OQ0OCCOOQ0 read O0CQ0COOQ0;
property OQCCCCOOQ0:string read OOCQ0COOQ0;
property OCCCCCOOQ0:IntPtr read OCO0OCOOQ0;
property O000CCOOQ0:OOOCQCOOQ0 read O00C0COOQ0;
property OO00CCOOQ0:boolean read OOCCOCOOQ0 write O0OOOCOOQ0;
property OQ00CCOOQ0:string read O0CCOCOOQ0 write OCC0OCOOQ0;
property OC00CCOOQ0:OCCOQ0QOQ0 read OCQCOCOOQ0 write OO0OOCOOQ0;
end;
OCCOQ0QOQ0=class(O0OQQ0QOQ0)
protected
function O00QOCOOQ0(OO0QOCOOQ0:integer):OQQCOCOOQ0;
procedure OQ0QOCOOQ0(OC0QOCOOQ0:integer;O0OQOCOOQ0:OQQCOCOOQ0);
procedure OOOQOCOOQ0(OQOQOCOOQ0:OQQCOCOOQ0;const OCOQOCOOQ0:string);
function OCQQQ0QOQ0:TClass;override;
public
procedure OOQQOCOOQ0(OQQQOCOOQ0:OQQCOCOOQ0);
procedure OCQQOCOOQ0(const O0CQOCOOQ0:string);
procedure OCQCQ0QOQ0;override;
function OQCQOCOOQ0(const OCCQOCOOQ0:string):OQQCOCOOQ0;
function OO0COCOOQ0(const OQ0COCOOQ0:string):OQQCOCOOQ0;
procedure OC0COCOOQ0(O0OCOCOOQ0:TStrings);
function OOOCOCOOQ0(OQOCOCOOQ0:OQQCOCOOQ0):integer;
procedure OCOCOCOOQ0(O0QCOCOOQ0:OQQCOCOOQ0);
property OOQCOCOOQ0[Index:integer]:OQQCOCOOQ0 read O00QOCOOQ0 write OQ0QOCOOQ0;default;
end;
OOQQQC0OQ0=class
public
class procedure OQQQQC0OQ0(OCQQQC0OQ0:TCRList);
end;
OOCQQC0OQ0=class
public
class procedure OQCQQC0OQ0(OCCQQC0OQ0:OOOCQCOOQ0;const O00CQC0OQ0:TBytes);
class function OO0CQC0OQ0(OQ0CQC0OQ0:OOOCQCOOQ0):TBytes;
class procedure OC0CQC0OQ0(O0OCQC0OQ0:OOOCQCOOQ0;const OOOCQC0OQ0:OOOOO0QOQ0);
class procedure OQOCQC0OQ0(OCOCQC0OQ0:OOOCQCOOQ0;const O0QQ0OOOQ0:TBytes;
const OOQQ0OOOQ0:OCC000QOQ0;const OQQQ0OOOQ0:OOCOOQQOQ0;const OCQQ0OOOQ0:boolean);
class function O0QCQC0OQ0(OOQCQC0OQ0:OOOCQCOOQ0):TBytes;
class procedure OQQCQC0OQ0(OCQCQC0OQ0:OOOCQCOOQ0;const OQCQ0OOOQ0:TBytes);
end;
O0CCQC0OQ0=class
public
class procedure OOCCQC0OQ0(OQCCQC0OQ0:OQQCOCOOQ0;O0QC0COOQ0:IntPtr;const OOQC0COOQ0:TBytes);
class procedure OCCCQC0OQ0(O000QC0OQ0:OQQCOCOOQ0;OCQC0COOQ0:IntPtr);
end;
OO00QC0OQ0=class
public
class procedure OQ00QC0OQ0(OC00QC0OQ0:O00O00OOQ0;O0OO00OOQ0:OQ0OOOQOQ0);overload;
class procedure OQ00QC0OQ0(OC00QC0OQ0:OCCCOC0OQ0;O0OO00OOQ0:OQ0OOOQOQ0);overload;
class procedure OQ00QC0OQ0(OC00QC0OQ0:OQQCQ0OOQ0;O0OO00OOQ0:OQ0OOOQOQ0);overload;
class procedure O0O0QC0OQ0(OOO0QC0OQ0:OOQC00OOQ0;OQO0QC0OQ0:TNotifyEvent);
end;
OCO0QC0OQ0=procedure(O0Q0QC0OQ0:TObject;
OOQ0QC0OQ0:OOOCQCOOQ0;
var OQQ0QC0OQ0:boolean
)of object;
OCQ0QC0OQ0=procedure(O0C0QC0OQ0:TObject;
OOC0QC0OQ0:OQQCOCOOQ0;var OQC0QC0OQ0:boolean)of object;
var
OCC0QC0OQ0:string;
O00OQC0OQ0:TScRandom;
implementation
uses
{$IFDEF VER6P}StrUtils,{$ELSE}FileCtrl,{$ENDIF}
Math,
CRBase64,CRHash,CRDECUtil,CRCryptoTransformIntf,
{$IFNDEF UNIDACPRO}
TdsSSLConsts,TdsAlgorithmSupport;
{$ELSE}
TdsSSLConstsUni,TdsAlgorithmSupportUni;
{$ENDIF}
var
OO0OQC0OQ0:THash_SHA1;
const
OQ0OQC0OQ0=1;
OC0OQC0OQ0=1;
O0OOQC0OQ0=2;
OOOOQC0OQ0=3;
OQOOQC0OQ0='1';
OCOOQC0OQ0='2';
O0QOQC0OQ0='\SOFTWARE\Devart\SecureBridge\';
type
OOQOQC0OQ0=class
private
OQQOQC0OQ0:array of cardinal;
public
constructor Create(O0COQC0OQ0:integer);
function OC0QOQ0OQ0:cardinal;
function O0QQOQ0OQ0(OOQQOQ0OQ0:integer):integer;
end;
const
OCQQOQ0OQ0:array[0..255]of integer=(
0,1,1,2,1,2,2,3,1,2,2,3,2,3,3,4,1,2,2,3,2,3,3,4,2,3,3,4,3,4,4,5,1,
2,2,3,2,3,3,4,2,3,3,4,3,4,4,5,2,3,3,4,3,4,4,5,3,4,4,5,4,5,5,6,1,2,
2,3,2,3,3,4,2,3,3,4,3,4,4,5,2,3,3,4,3,4,4,5,3,4,4,5,4,5,5,6,2,3,3,
4,3,4,4,5,3,4,4,5,4,5,5,6,3,4,4,5,4,5,5,6,4,5,5,6,5,6,6,7,1,2,2,3,
2,3,3,4,2,3,3,4,3,4,4,5,2,3,3,4,3,4,4,5,3,4,4,5,4,5,5,6,2,3,3,4,3,
4,4,5,3,4,4,5,4,5,5,6,3,4,4,5,4,5,5,6,4,5,5,6,5,6,6,7,2,3,3,4,3,4,
4,5,3,4,4,5,4,5,5,6,3,4,4,5,4,5,5,6,4,5,5,6,5,6,6,7,3,4,4,5,4,5,5,
6,4,5,5,6,5,6,6,7,4,5,5,6,5,6,6,7,5,6,6,7,6,7,7,8
);
constructor OOQOQC0OQ0.Create(O0COQC0OQ0:integer);
var
OOCOQC0OQ0,OQCOQC0OQ0,OCCOQC0OQ0:integer;
O00QOQ0OQ0,OO0QOQ0OQ0,OQ0QOQ0OQ0:integer;
begin
inherited Create;
if O0COQC0OQ0<4 then
O0COQC0OQ0:=4;
OOCOQC0OQ0:=(O0COQC0OQ0-3)div(32*2);
SetLength(OQQOQC0OQ0,OOCOQC0OQ0);
OQCOQC0OQ0:=OOCOQC0OQ0*32;
OCCOQC0OQ0:=Round(sqrt(OQCOQC0OQ0))+1;
for O00QOQ0OQ0:=0 to OCCOQC0OQ0-1 do begin
if(OQQOQC0OQ0[O00QOQ0OQ0 div 32]and(1 shl(O00QOQ0OQ0 and(32-1))))=0 then begin
OQ0QOQ0OQ0:=3+O00QOQ0OQ0*2;
OO0QOQ0OQ0:=O00QOQ0OQ0+OQ0QOQ0OQ0;
while OO0QOQ0OQ0<OQCOQC0OQ0 do begin
OQQOQC0OQ0[OO0QOQ0OQ0 div 32]:=OQQOQC0OQ0[OO0QOQ0OQ0 div 32]or(cardinal(1)shl(OO0QOQ0OQ0 and(32-1)));
OO0QOQ0OQ0:=OO0QOQ0OQ0+OQ0QOQ0OQ0;
end;
end;
end;
end;
function OOQOQC0OQ0.OC0QOQ0OQ0:cardinal;
var
O0OQOQ0OQ0,OOOQOQ0OQ0,OQOQOQ0OQ0:cardinal;
OCOQOQ0OQ0:integer;
begin
OQOQOQ0OQ0:=2;
for OCOQOQ0OQ0:=0 to Length(OQQOQC0OQ0)-1 do begin
OOOQOQ0OQ0:=OQQOQC0OQ0[OCOQOQ0OQ0];
O0OQOQ0OQ0:=0;
while OOOQOQ0OQ0<>0 do begin
O0OQOQ0OQ0:=O0OQOQ0OQ0+cardinal(OCQQOQ0OQ0[OOOQOQ0OQ0 and$FF]);
OOOQOQ0OQ0:=OOOQOQ0OQ0 shr 8;
end;
OQOQOQ0OQ0:=OQOQOQ0OQ0+(32-O0OQOQ0OQ0);
end;
Result:=OQOQOQ0OQ0;
end;
function OOQOQC0OQ0.O0QQOQ0OQ0(OOQQOQ0OQ0:integer):integer;
var
OQQQOQ0OQ0:integer;
begin
OQQQOQ0OQ0:=((OOQQOQ0OQ0-3)div 2)+1;
case OOQQOQ0OQ0 of
0:Result:=2;
1:Result:=2;
2:Result:=3;
else
while True do begin
if(OQQQOQ0OQ0 div 32)>=Length(OQQOQC0OQ0)then begin
Result:=0;
Exit;
end;
if(OQQOQC0OQ0[OQQQOQ0OQ0 div 32]and(1 shl(OQQQOQ0OQ0 and(32-1))))=0 then begin
Result:=OQQQOQ0OQ0*2+3;
Exit;
end;
Inc(OQQQOQ0OQ0);
end;
end;
end;
procedure O0CQOQ0OQ0(OOCQOQ0OQ0:TStream;const OQCQOQ0OQ0:TBytes;OCCQOQ0OQ0:integer;O00COQ0OQ0:Boolean);
procedure OO0COQ0OQ0(const OQ0COQ0OQ0:TBytes;OC0COQ0OQ0,O0OCOQ0OQ0:integer);
begin
if(O0OCOQ0OQ0<>0)and(OOCQOQ0OQ0.Write(OQ0COQ0OQ0[OC0COQ0OQ0],O0OCOQ0OQ0)<>O0OCOQ0OQ0)then
raise EWriteError.Create('Stream write error');
end;
const
OOOCOQ0OQ0:byte=10;
OQOCOQ0OQ0:byte=92;
var
OCOCOQ0OQ0:integer;
begin
OCOCOQ0OQ0:=0;
while OCOCOQ0OQ0<Length(OQCQOQ0OQ0)do begin
if OCCQOQ0OQ0>=(Length(OQCQOQ0OQ0)-OCOCOQ0OQ0)then begin
OO0COQ0OQ0(OQCQOQ0OQ0,OCOCOQ0OQ0,Length(OQCQOQ0OQ0)-OCOCOQ0OQ0);
end
else
if O00COQ0OQ0 then begin
OO0COQ0OQ0(OQCQOQ0OQ0,OCOCOQ0OQ0,OCCQOQ0OQ0-1);
OOCQOQ0OQ0.WriteBuffer(OQOCOQ0OQ0,1);
Dec(OCOCOQ0OQ0);
end
else begin
OO0COQ0OQ0(OQCQOQ0OQ0,OCOCOQ0OQ0,OCCQOQ0OQ0);
end;
OOCQOQ0OQ0.WriteBuffer(OOOCOQ0OQ0,1);
OCOCOQ0OQ0:=OCOCOQ0OQ0+OCCQOQ0OQ0;
end;
end;
class function OOOCQCOOQ0.OCCCOOOOQ0(const O000OOOOQ0,OO00OOOOQ0:OCC0O0QOQ0;OQ00OOOOQ0:boolean=True):boolean;
begin
Result:=O000OOOOQ0.OO0OO0QOQ0.Equal(OO00OOOOQ0.OO0OO0QOQ0)and O000OOOOQ0.OQ0OO0QOQ0.Equal(OO00OOOOQ0.OQ0OO0QOQ0)and O000OOOOQ0.OC0OO0QOQ0.Equal(OO00OOOOQ0.OC0OO0QOQ0)and O000OOOOQ0.O0OOO0QOQ0.Equal(OO00OOOOQ0.O0OOO0QOQ0);
if not OQ00OOOOQ0 then
Result:=Result and O000OOOOQ0.O00OO0QOQ0.Equal(OO00OOOOQ0.O00OO0QOQ0);
end;
class function OOOCQCOOQ0.OC00OOOOQ0(const O0O0OOOOQ0,OOO0OOOOQ0:OOOOO0QOQ0;OQO0OOOOQ0:boolean=True):boolean;
begin
Result:=O0O0OOOOQ0.O0COO0QOQ0.Equal(OOO0OOOOQ0.O0COO0QOQ0)and O0O0OOOOQ0.OOCOO0QOQ0.Equal(OOO0OOOOQ0.OOCOO0QOQ0);
if not OQO0OOOOQ0 then
Result:=Result and
O0O0OOOOQ0.OQOOO0QOQ0.Equal(OOO0OOOOQ0.OQOOO0QOQ0)and O0O0OOOOQ0.OCOOO0QOQ0.Equal(OOO0OOOOQ0.OCOOO0QOQ0)and O0O0OOOOQ0.O0QOO0QOQ0.Equal(OOO0OOOOQ0.O0QOO0QOQ0)and O0O0OOOOQ0.OOQOO0QOQ0.Equal(OOO0OOOOQ0.OOQOO0QOQ0);
end;
constructor OOOCQCOOQ0.Create(O0OC0OOOQ0:OQO0COOOQ0=nil);
begin
inherited Create;
OOCCQCOOQ0:=OOQOCCOOQ0.Create;
OQCCQCOOQ0:=OCQQQCOOQ0.Create;
O0QCQCOOQ0:=O0COOQQOQ0;
OQQCQCOOQ0:=False;
OQOCQCOOQ0:=TList.Create;
OCOCQCOOQ0:=O0OC0OOOQ0;
if OCOCQCOOQ0<>nil then
OCOCQCOOQ0.OOOQQ0QOQ0.AddObject('',Self);
end;
destructor OOOCQCOOQ0.Destroy;
begin
OCCCQCOOQ0;
OOCCQCOOQ0.Free;
OQCCQCOOQ0.Free;
OC00COOOQ0:=nil;
OQOCQCOOQ0.Free;
inherited;
end;
procedure OOOCQCOOQ0.O000QCOOQ0;
begin
raise EScError.Create(seBrokenKey);
end;
procedure OOOCQCOOQ0.OOCOOOOOQ0(OQCOOOOOQ0:TObject);
begin
if(OQCOOOOOQ0 is OC00O0OOQ0)or(OQCOOOOOQ0 is OQQCOCOOQ0)then
OQOCQCOOQ0.Add(OQCOOOOOQ0);
end;
procedure OOOCQCOOQ0.OCCOOOOOQ0(O00Q0OOOQ0:TObject);
begin
OQOCQCOOQ0.Remove(O00Q0OOOQ0);
end;
procedure OOOCQCOOQ0.OCCQ0OOOQ0;
var
O00C0OOOQ0:TObject;
OO0C0OOOQ0:integer;
begin
if OQCCCOOOQ0 and(OC00COOOQ0<>nil)and(OQ00COOOQ0<>'')then
OC00COOOQ0.O0CQQ0QOQ0(Self);
for OO0C0OOOQ0:=0 to OQOCQCOOQ0.Count-1 do begin
O00C0OOOQ0:=OQOCQCOOQ0[OO0C0OOOQ0];
if IsClass(O00C0OOOQ0,OC00O0OOQ0)then
OC00O0OOQ0(O00C0OOOQ0).OCCOO0OOQ0
else
if IsClass(O00C0OOOQ0,OQQCOCOOQ0)then
OQQCOCOOQ0(O00C0OOOQ0).OO000COOQ0;
end;
end;
procedure OOOCQCOOQ0.OCCCQCOOQ0;
begin
FreeAndNil(OQQOOOOOQ0.O00OO0QOQ0);
FreeAndNil(OQQOOOOOQ0.OO0OO0QOQ0);
FreeAndNil(OQQOOOOOQ0.OQ0OO0QOQ0);
FreeAndNil(OQQOOOOOQ0.OC0OO0QOQ0);
FreeAndNil(OQQOOOOOQ0.O0OOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OQOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OCOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.O0QOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OOQOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OQQOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OCQOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.O0COO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OOCOO0QOQ0);
end;
procedure OOOCQCOOQ0.OO0Q0OOOQ0(OOCC0COOQ0:OOOCQCOOQ0);
procedure OQ0Q0OOOQ0(const OC0Q0OOOQ0:OCC0O0QOQ0);
begin
if OC0Q0OOOQ0.OO0OO0QOQ0<>nil then
OQQOOOOOQ0.OO0OO0QOQ0:=TBigInteger.Create(OC0Q0OOOQ0.OO0OO0QOQ0);
if OC0Q0OOOQ0.OQ0OO0QOQ0<>nil then
OQQOOOOOQ0.OQ0OO0QOQ0:=TBigInteger.Create(OC0Q0OOOQ0.OQ0OO0QOQ0);
if OC0Q0OOOQ0.OC0OO0QOQ0<>nil then
OQQOOOOOQ0.OC0OO0QOQ0:=TBigInteger.Create(OC0Q0OOOQ0.OC0OO0QOQ0);
if OC0Q0OOOQ0.O0OOO0QOQ0<>nil then
OQQOOOOOQ0.O0OOO0QOQ0:=TBigInteger.Create(OC0Q0OOOQ0.O0OOO0QOQ0);
if OC0Q0OOOQ0.O00OO0QOQ0<>nil then
OQQOOOOOQ0.O00OO0QOQ0:=TBigInteger.Create(OC0Q0OOOQ0.O00OO0QOQ0);
end;
procedure O0OQ0OOOQ0(const OOOQ0OOOQ0:OOOOO0QOQ0);
begin
if OOOQ0OOOQ0.O0COO0QOQ0<>nil then
OCQOOOOOQ0.O0COO0QOQ0:=TBigInteger.Create(OOOQ0OOOQ0.O0COO0QOQ0);
if OOOQ0OOOQ0.OOCOO0QOQ0<>nil then
OCQOOOOOQ0.OOCOO0QOQ0:=TBigInteger.Create(OOOQ0OOOQ0.OOCOO0QOQ0);
if OOOQ0OOOQ0.OQOOO0QOQ0<>nil then
OCQOOOOOQ0.OQOOO0QOQ0:=TBigInteger.Create(OOOQ0OOOQ0.OQOOO0QOQ0);
if OOOQ0OOOQ0.OCOOO0QOQ0<>nil then
OCQOOOOOQ0.OCOOO0QOQ0:=TBigInteger.Create(OOOQ0OOOQ0.OCOOO0QOQ0);
if OOOQ0OOOQ0.O0QOO0QOQ0<>nil then
OCQOOOOOQ0.O0QOO0QOQ0:=TBigInteger.Create(OOOQ0OOOQ0.O0QOO0QOQ0);
if OOOQ0OOOQ0.OOQOO0QOQ0<>nil then
OCQOOOOOQ0.OOQOO0QOQ0:=TBigInteger.Create(OOOQ0OOOQ0.OOQOO0QOQ0);
if OOOQ0OOOQ0.OQQOO0QOQ0<>nil then
OCQOOOOOQ0.OQQOO0QOQ0:=TBigInteger.Create(OOOQ0OOOQ0.OQQOO0QOQ0);
if OOOQ0OOOQ0.OCQOO0QOQ0<>nil then
OCQOOOOOQ0.OCQOO0QOQ0:=TBigInteger.Create(OOOQ0OOOQ0.OCQOO0QOQ0);
end;
begin
OCCCQCOOQ0;
O0QCQCOOQ0:=OOCC0COOQ0.O0QCQCOOQ0;
if O0QCQCOOQ0=OCQOOQQOQ0 then
OQ0Q0OOOQ0(OOCC0COOQ0.OQQOOOOOQ0)
else
O0OQ0OOOQ0(OOCC0COOQ0.OCQOOOOOQ0);
OQQCQCOOQ0:=OOCC0COOQ0.OQQCQCOOQ0;
end;
procedure OOOCQCOOQ0.Assign(OQ0O0COOQ0:TPersistent);
begin
if IsClass(OQ0O0COOQ0,OOOCQCOOQ0)then begin
OQCCCOOOQ0:=False;
OO0Q0OOOQ0(OOOCQCOOQ0(OQ0O0COOQ0));
OCCQ0OOOQ0;
end
else
inherited Assign(OQ0O0COOQ0);
end;
function OOOCQCOOQ0.OQOQ0OOOQ0:OOOCQCOOQ0;
begin
Result:=OOOCQCOOQ0.Create(nil);
Result.OCOCQCOOQ0:=OCOCQCOOQ0;
Result.OOQCQCOOQ0:=OOQCQCOOQ0;
Result.OO0Q0OOOQ0(Self);
end;
procedure OOOCQCOOQ0.O0COOOOOQ0;
begin
OQCCCOOOQ0:=True;
if not OQCCCOOOQ0 then
raise EScError.Create(seKeyNotReady);
end;
procedure OOOCQCOOQ0.OQQQOQOOQ0(const OCQQOQOOQ0:integer;O0CQOQOOQ0:TScRandom);
var
OOCQOQOOQ0,OQCQOQOOQ0:TBigInteger;
OCCQOQOOQ0,O00COQOOQ0,OO0COQOOQ0,OQ0COQOOQ0,OC0COQOOQ0,O0OCOQOOQ0:TBigInteger;
OOOCOQOOQ0:TScRandom;
begin
if O0CQOQOOQ0=nil then
OOOCOQOOQ0:=O00OQC0OQ0
else
OOOCOQOOQ0:=O0CQOQOOQ0;
Assert(OOOCOQOOQ0<>nil);
O00COQOOQ0:=nil;
OO0COQOOQ0:=nil;
OQCQOQOOQ0:=nil;
OQ0COQOOQ0:=nil;
OC0COQOOQ0:=nil;
O0OCOQOOQ0:=nil;
OOCQOQOOQ0:=TBigInteger.Create(1);
OCCQOQOOQ0:=TBigInteger.Create(65537);
try
while True do begin
while True do begin
FreeAndNil(O00COQOOQ0);
FreeAndNil(OO0COQOOQ0);
O00COQOOQ0:=TBigInteger.GenPseudoPrime(OCQQOQOOQ0 shr 1,64,OOOCOQOOQ0);
OO0COQOOQ0:=TBigInteger.GenPseudoPrime(OCQQOQOOQ0 shr 1,64,OOOCOQOOQ0);
FreeAndNil(OQCQOQOOQ0);
OQCQOQOOQ0:=O00COQOOQ0.gcd(OO0COQOOQ0);
if OQCQOQOOQ0.Equal(OOCQOQOOQ0)then
Break;
end;
FreeAndNil(OQ0COQOOQ0);
FreeAndNil(OC0COQOOQ0);
FreeAndNil(O0OCOQOOQ0);
OQ0COQOOQ0:=O00COQOOQ0.Minus(OOCQOQOOQ0);
OC0COQOOQ0:=OO0COQOOQ0.Minus(OOCQOQOOQ0);
O0OCOQOOQ0:=OQ0COQOOQ0.Mul(OC0COQOOQ0);
FreeAndNil(OQCQOQOOQ0);
OQCQOQOOQ0:=OCCQOQOOQ0.gcd(O0OCOQOOQ0);
if OQCQOQOOQ0.Equal(OOCQOQOOQ0)then
break;
end;
OCQOOOOOQ0.O0COO0QOQ0:=TBigInteger.Create(OCCQOQOOQ0);
OCQOOOOOQ0.OOCOO0QOQ0:=O00COQOOQ0.Mul(OO0COQOOQ0);
OCQOOOOOQ0.OQOOO0QOQ0:=OCCQOQOOQ0.ModInverse(O0OCOQOOQ0);
OCQOOOOOQ0.OOQOO0QOQ0:=OO0COQOOQ0.ModInverse(O00COQOOQ0);
OCQOOOOOQ0.OQQOO0QOQ0:=OCQOOOOOQ0.OQOOO0QOQ0.Mod_(OQ0COQOOQ0);
OCQOOOOOQ0.OCQOO0QOQ0:=OCQOOOOOQ0.OQOOO0QOQ0.Mod_(OC0COQOOQ0);
OCQOOOOOQ0.OCOOO0QOQ0:=O00COQOOQ0;
O00COQOOQ0:=nil;
OCQOOOOOQ0.O0QOO0QOQ0:=OO0COQOOQ0;
OO0COQOOQ0:=nil;
O0QCQCOOQ0:=O0COOQQOQ0;
finally
OOCQOQOOQ0.Free;
O00COQOOQ0.Free;
OO0COQOOQ0.Free;
OQCQOQOOQ0.Free;
OQ0COQOOQ0.Free;
OC0COQOOQ0.Free;
O0OCOQOOQ0.Free;
OCCQOQOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OCOCOQOOQ0;
var
O0QCOQOOQ0,OOQCOQOOQ0,OQQCOQOOQ0:TBigInteger;
begin
OOQCOQOOQ0:=nil;
OQQCOQOOQ0:=nil;
O0QCOQOOQ0:=TBigInteger.Create(1);
try
OOQCOQOOQ0:=OCQOOOOOQ0.OCOOO0QOQ0.Minus(O0QCOQOOQ0);
OQQCOQOOQ0:=OCQOOOOOQ0.O0QOO0QOQ0.Minus(O0QCOQOOQ0);
OCQOOOOOQ0.OQQOO0QOQ0:=OCQOOOOOQ0.OQOOO0QOQ0.Mod_(OOQCOQOOQ0);
OCQOOOOOQ0.OCQOO0QOQ0:=OCQOOOOOQ0.OQOOO0QOQ0.Mod_(OQQCOQOOQ0);
finally
O0QCOQOOQ0.Free;
OOQCOQOOQ0.Free;
OQQCOQOOQ0.Free;
end;
end;
class procedure OOOCQCOOQ0.OO00QCOOQ0(OQ00QCOOQ0,OC00QCOOQ0:integer;
O0O0QCOOQ0:TScRandom;var OOO0QCOOQ0,OQO0QCOOQ0:TBigInteger);
var
OCO0QCOOQ0,O0Q0QCOOQ0,OOQ0QCOOQ0,OQQ0QCOOQ0,OCQ0QCOOQ0,O0C0QCOOQ0:TBigInteger;
OOC0QCOOQ0:OOQOQC0OQ0;
OQC0QCOOQ0,OCC0QCOOQ0,O00OQCOOQ0:array of Int64;
OO0OQCOOQ0,OQ0OQCOOQ0:Int64;
OC0OQCOOQ0:cardinal;
O0OOQCOOQ0:boolean;
OOOOQCOOQ0,OQOOQCOOQ0,OCOOQCOOQ0:integer;
begin
OOC0QCOOQ0:=OOQOQC0OQ0.Create(16000);
try
OC0OQCOOQ0:=OOC0QCOOQ0.OC0QOQ0OQ0-1;
SetLength(O00OQCOOQ0,OC0OQCOOQ0);
SetLength(OQC0QCOOQ0,OC0OQCOOQ0);
SetLength(OCC0QCOOQ0,OC0OQCOOQ0);
OOOOQCOOQ0:=0;
OCOOQCOOQ0:=2;
while OCOOQCOOQ0<>0 do begin
O00OQCOOQ0[OOOOQCOOQ0]:=OCOOQCOOQ0;
OCOOQCOOQ0:=OOC0QCOOQ0.O0QQOQ0OQ0(OCOOQCOOQ0);
Inc(OOOOQCOOQ0);
end;
finally
OOC0QCOOQ0.Free;
end;
O0Q0QCOOQ0:=nil;
OOQ0QCOOQ0:=nil;
OQQ0QCOOQ0:=nil;
OCO0QCOOQ0:=TBigInteger.Create(1);
try
OQO0QCOOQ0:=TBigInteger.GenPseudoPrime(OC00QCOOQ0,50,O0O0QCOOQ0);
for OOOOQCOOQ0:=0 to OC0OQCOOQ0-1 do begin
OCQ0QCOOQ0:=OQO0QCOOQ0.Mod_(O00OQCOOQ0[OOOOQCOOQ0]);
try
OQC0QCOOQ0[OOOOQCOOQ0]:=(OCQ0QCOOQ0.LongValue*2)mod O00OQCOOQ0[OOOOQCOOQ0];
finally
OCQ0QCOOQ0.Free;
end;
end;
while True do begin
O0Q0QCOOQ0:=TBigInteger.Create;
O0Q0QCOOQ0.GenRandomBits(OQ00QCOOQ0,O0O0QCOOQ0);
O0Q0QCOOQ0.SetBit(OQ00QCOOQ0-1);
OOQ0QCOOQ0:=OQO0QCOOQ0.Shl_(1);
OQQ0QCOOQ0:=O0Q0QCOOQ0.Mod_(OOQ0QCOOQ0);
if not O0Q0QCOOQ0.Equal(OQQ0QCOOQ0)then begin
O0C0QCOOQ0:=O0Q0QCOOQ0;
O0Q0QCOOQ0:=O0Q0QCOOQ0.Minus(OQQ0QCOOQ0);
O0C0QCOOQ0.Free;
end;
O0C0QCOOQ0:=O0Q0QCOOQ0;
O0Q0QCOOQ0:=O0Q0QCOOQ0.Add(OCO0QCOOQ0);
O0C0QCOOQ0.Free;
FreeAndNil(OOQ0QCOOQ0);
FreeAndNil(OQQ0QCOOQ0);
if O0Q0QCOOQ0.BitCount<=(OQ00QCOOQ0-1)then
continue;
for OQOOQCOOQ0:=0 to OC0OQCOOQ0-1 do begin
OCQ0QCOOQ0:=O0Q0QCOOQ0.Mod_(O00OQCOOQ0[OQOOQCOOQ0]);
try
OCC0QCOOQ0[OQOOQCOOQ0]:=OCQ0QCOOQ0.LongValue;
finally
OCQ0QCOOQ0.Free;
end;
end;
OQQ0QCOOQ0:=OQO0QCOOQ0.Shl_(1);
OOOOQCOOQ0:=0;
while OOOOQCOOQ0<(1 shl 24)do begin
O0OOQCOOQ0:=True;
for OQOOQCOOQ0:=1 to OC0OQCOOQ0-1 do begin
OO0OQCOOQ0:=O00OQCOOQ0[OQOOQCOOQ0];
OQ0OQCOOQ0:=OCC0QCOOQ0[OQOOQCOOQ0];
if OQ0OQCOOQ0>=OO0OQCOOQ0 then
OQ0OQCOOQ0:=OQ0OQCOOQ0-OO0OQCOOQ0;
if OQ0OQCOOQ0=0 then
O0OOQCOOQ0:=False;
OCC0QCOOQ0[OQOOQCOOQ0]:=OQ0OQCOOQ0+OQC0QCOOQ0[OQOOQCOOQ0];
end;
if not O0OOQCOOQ0 then begin
Inc(OOOOQCOOQ0);
continue;
end;
OOQ0QCOOQ0:=OQQ0QCOOQ0.Mul(OOOOQCOOQ0);
FreeAndNil(OOO0QCOOQ0);
OOO0QCOOQ0:=O0Q0QCOOQ0.Add(OOQ0QCOOQ0);
FreeAndNil(OOQ0QCOOQ0);
if OOO0QCOOQ0.BitCount>OQ00QCOOQ0 then begin
Inc(OOOOQCOOQ0);
continue;
end;
if OOO0QCOOQ0.IsProbablePrime(50)then
break;
Inc(OOOOQCOOQ0);
end;
FreeAndNil(OQQ0QCOOQ0);
FreeAndNil(O0Q0QCOOQ0);
if OOOOQCOOQ0<(1 shl 24)then
break;
end;
finally
OCO0QCOOQ0.Free;
O0Q0QCOOQ0.Free;
OOQ0QCOOQ0.Free;
OQQ0QCOOQ0.Free;
end;
end;
class function OOOCQCOOQ0.O0QOQCOOQ0(OOQOQCOOQ0,OQQOQCOOQ0:TBigInteger;
OCQOQCOOQ0:TScRandom):TBigInteger;
var
O0COQCOOQ0,OOCOQCOOQ0,OQCOQCOOQ0,OCCOQCOOQ0,O00QOQOOQ0:TBigInteger;
OO0QOQOOQ0:TBigInteger;
begin
OOCOQCOOQ0:=nil;
OQCOQCOOQ0:=nil;
OO0QOQOOQ0:=nil;
O0COQCOOQ0:=TBigInteger.Create(1);
try
OOCOQCOOQ0:=OQQOQCOOQ0.Minus(O0COQCOOQ0);
OQCOQCOOQ0:=OOCOQCOOQ0.Mod_(OOQOQCOOQ0);
if OQCOQCOOQ0.LongValue<>0 then begin
Result:=TBigInteger.Create(0);
Exit;
end;
FreeAndNil(OQCOQCOOQ0);
OQCOQCOOQ0:=OOCOQCOOQ0.Div_(OOQOQCOOQ0);
while True do begin
O00QOQOOQ0:=nil;
OCCOQCOOQ0:=TBigInteger.Create;
try
OCCOQCOOQ0.GenRandomBits(OQQOQCOOQ0.BitCount,OCQOQCOOQ0);
O00QOQOOQ0:=OCCOQCOOQ0.Mod_(OQQOQCOOQ0);
FreeAndNil(OO0QOQOOQ0);
OO0QOQOOQ0:=O00QOQOOQ0.ModPow(OQCOQCOOQ0,OQQOQCOOQ0);
finally
OCCOQCOOQ0.Free;
O00QOQOOQ0.Free;
end;
if OO0QOQOOQ0.Greater(O0COQCOOQ0)then
break;
end;
FreeAndNil(OOCOQCOOQ0);
OOCOQCOOQ0:=OO0QOQOOQ0.ModPow(OOQOQCOOQ0,OQQOQCOOQ0);
if OOCOQCOOQ0.NotEqual(O0COQCOOQ0)then begin
Result:=TBigInteger.Create(0);
Exit;
end;
Result:=OO0QOQOOQ0;
OO0QOQOOQ0:=nil;
finally
O0COQCOOQ0.Free;
OOCOQCOOQ0.Free;
OQCOQCOOQ0.Free;
OO0QOQOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OQ0QOQOOQ0(const OC0QOQOOQ0:integer;O0OQOQOOQ0:TScRandom);
var
OOOQOQOOQ0,OQOQOQOOQ0,OCOQOQOOQ0,O0QQOQOOQ0:TBigInteger;
OOQQOQOOQ0:TScRandom;
begin
if O0OQOQOOQ0=nil then
OOQQOQOOQ0:=O00OQC0OQ0
else
OOQQOQOOQ0:=O0OQOQOOQ0;
Assert(OOQQOQOOQ0<>nil);
OQOQOQOOQ0:=nil;
OCOQOQOOQ0:=nil;
O0QQOQOOQ0:=nil;
OOOQOQOOQ0:=TBigInteger.Create(1);
try
OO00QCOOQ0(OC0QOQOOQ0,160,OOQQOQOOQ0,OQOQOQOOQ0,OCOQOQOOQ0);
OQQOOOOOQ0.OO0OO0QOQ0:=O0QOQCOOQ0(OCOQOQOOQ0,OQOQOQOOQ0,OOQQOQOOQ0);
O0QQOQOOQ0:=OCOQOQOOQ0.Minus(OOOQOQOOQ0);
OQQOOOOOQ0.O00OO0QOQ0:=TBigInteger.Create;
repeat
OQQOOOOOQ0.O00OO0QOQ0.GenRandomBits(OCOQOQOOQ0.BitCount,OOQQOQOOQ0);
until OQQOOOOOQ0.O00OO0QOQ0.Greater(OOOQOQOOQ0)and OQQOOOOOQ0.O00OO0QOQ0.Less(O0QQOQOOQ0);
OQQOOOOOQ0.O0OOO0QOQ0:=OQQOOOOOQ0.OO0OO0QOQ0.ModPow(OQQOOOOOQ0.O00OO0QOQ0,OQOQOQOOQ0);
OQQOOOOOQ0.OQ0OO0QOQ0:=OQOQOQOOQ0;
OQOQOQOOQ0:=nil;
OQQOOOOOQ0.OC0OO0QOQ0:=OCOQOQOOQ0;
OCOQOQOOQ0:=nil;
O0QCQCOOQ0:=OCQOOQQOQ0;
finally
OOOQOQOOQ0.Free;
OQOQOQOOQ0.Free;
OCOQOQOOQ0.Free;
O0QQOQOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OQOCOQOOQ0;
begin
OQQOOOOOQ0.O0OOO0QOQ0:=OQQOOOOOQ0.OO0OO0QOQ0.ModPow(OQQOOOOOQ0.O00OO0QOQ0,OQQOOOOOQ0.OQ0OO0QOQ0);
end;
procedure OOOCQCOOQ0.OQ0O0OOOQ0(const OC0O0OOOQ0:OOCOOQQOQ0;const O0OO0OOOQ0:integer;OOOO0OOOQ0:TScRandom=nil);
begin
if(O0OO0OOOQ0<=0)or((O0OO0OOOQ0 mod 128)<>0)then
raise EScError.Create(seBitCountMultiple);
OQCCCOOOQ0:=False;
if OC0O0OOOQ0=O0COOQQOQ0 then
OQQQOQOOQ0(O0OO0OOOQ0,OOOO0OOOQ0)
else
OQ0QOQOOQ0(O0OO0OOOQ0,OOOO0OOOQ0);
OQQCQCOOQ0:=True;
OCCQ0OOOQ0;
end;
function OOOCQCOOQ0.OOQO0OOOQ0(OQQO0OOOQ0:OOOCQCOOQ0):boolean;
var
OCQO0OOOQ0:boolean;
begin
O0COOOOOQ0;
OQQO0OOOQ0.O0COOOOOQ0;
OCQO0OOOQ0:=OO00COOOQ0 and OQQO0OOOQ0.OO00COOOQ0;
Result:=OCCCCOOOQ0=OQQO0OOOQ0.OCCCCOOOQ0;
if Result then
if OCCCCOOOQ0=O0COOQQOQ0 then
Result:=OC00OOOOQ0(OCQOOOOOQ0,OQQO0OOOQ0.OCQOOOOOQ0,not OCQO0OOOQ0)
else
Result:=OCCCOOOOQ0(OQQOOOOOQ0,OQQO0OOOQ0.OQQOOOOOQ0,not OCQO0OOOQ0);
end;
procedure OOOCQCOOQ0.OQOO0OOOQ0(const OCOO0COOQ0:O00OOQQOQ0;out O0QO0COOQ0:TBytes);
var
OCOO0OOOQ0:THashAlgorithm;
O0QO0OOOQ0:O00COOQOQ0;
begin
O0COOOOOQ0;
OCOO0OOOQ0:=nil;
O0QO0OOOQ0:=O00COOQOQ0.Create;
try
if O0QCQCOOQ0=O0COOQQOQ0 then begin
O0QO0OOOQ0.OQC0QQQOQ0(Encoding.ASCII.GetBytes(RSA_TYPE_HEADER));
O0QO0OOOQ0.OQOCOOQOQ0(OCQOOOOOQ0.O0COO0QOQ0.GetBytes);
O0QO0OOOQ0.OQOCOOQOQ0(OCQOOOOOQ0.OOCOO0QOQ0.GetBytes);
end
else begin
O0QO0OOOQ0.OQC0QQQOQ0(Encoding.ASCII.GetBytes(DSA_TYPE_HEADER));
O0QO0OOOQ0.OQOCOOQOQ0(OQQOOOOOQ0.OQ0OO0QOQ0.GetBytes);
O0QO0OOOQ0.OQOCOOQOQ0(OQQOOOOOQ0.OC0OO0QOQ0.GetBytes);
O0QO0OOOQ0.OQOCOOQOQ0(OQQOOOOOQ0.OO0OO0QOQ0.GetBytes);
O0QO0OOOQ0.OQOCOOQOQ0(OQQOOOOOQ0.O0OOO0QOQ0.GetBytes);
end;
OCOO0OOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OCOO0COOQ0);
OCOO0OOOQ0.ComputeHash(O0QO0OOOQ0.O0QCQQQOQ0);
SetLength(O0QO0COOQ0,Length(OCOO0OOOQ0.Hash));
Buffer.BlockCopy(OCOO0OOOQ0.Hash,0,O0QO0COOQ0,0,Length(OCOO0OOOQ0.Hash));
finally
O0QO0OOOQ0.Free;
OCOO0OOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OQOO0OOOQ0(const OCOO0COOQ0:O00OOQQOQ0;out O0QO0COOQ0:string);
var
OQQO0COOQ0:TBytes;
begin
OQOO0OOOQ0(OCOO0COOQ0,OQQO0COOQ0);
O0QO0COOQ0:=OQ00CQQOQ0(OQQO0COOQ0,':');
end;
function OOOCQCOOQ0.OCQ0OQOOQ0(O0C0OQOOQ0:TStream;const OOC0OQOOQ0:string):TBytes;
var
OQC0OQOOQ0:string;
OCC0OQOOQ0:StringBuilder;
begin
OCC0OQOOQ0:=StringBuilder.Create;
try
OQC0OQOOQ0:=OCC00QQOQ0.O00O0QQOQ0(O0C0OQOOQ0);
while LeftStr(OQC0OQOOQ0,Length(OOC0OQOOQ0))<>OOC0OQOOQ0 do begin
if Pos(':',OQC0OQOOQ0)=0 then
OCC0OQOOQ0.Append(OQC0OQOOQ0)
else begin
while RightStr(Trim(OQC0OQOOQ0),1)='\'do
OQC0OQOOQ0:=OCC00QQOQ0.O00O0QQOQ0(O0C0OQOOQ0);
end;
OQC0OQOOQ0:=OCC00QQOQ0.O00O0QQOQ0(O0C0OQOOQ0);
if OQC0OQOOQ0=''then
O000QCOOQ0;
end;
Result:=TBase64.Decode(Encoding.ASCII.GetBytes(OCC0OQOOQ0.ToString));
finally
OCC0OQOOQ0.Free;
end;
end;
function OOOCQCOOQ0.O00OOQOOQ0(OO0OOQOOQ0:TStream;const OQ0OOQOOQ0:string;const OC0OOQOOQ0:string):TBytes;
var
O0OOOQOOQ0,OOOOOQOOQ0,OQOOOQOOQ0:string;
OCOOOQOOQ0,O0QOOQOOQ0:TBytes;
OOQOOQOOQ0:TSymmetricAlgorithm;
OQQOOQOOQ0:OQO0OQQOQ0;
OCQOOQOOQ0,O0COOQOOQ0,OOCOOQOOQ0:integer;
begin
O0COOQOOQ0:=OO0OOQOOQ0.Position;
O0OOOQOOQ0:=OCC00QQOQ0.O00O0QQOQ0(OO0OOQOOQ0);
if LeftStr(O0OOOQOOQ0,Length(PEM_PROC_TYPE_LINE))=PEM_PROC_TYPE_LINE then begin
O0OOOQOOQ0:=OCC00QQOQ0.O00O0QQOQ0(OO0OOQOOQ0);
SetLength(OCOOOQOOQ0,0);
SetLength(O0QOOQOOQ0,0);
if LeftStr(O0OOOQOOQ0,Length(PEM_INFO_LINE))=PEM_INFO_LINE then begin
OOCOOQOOQ0:=Pos(',',O0OOOQOOQ0);
if OOCOOQOOQ0=0 then
O000QCOOQ0;
OOOOOQOOQ0:=Copy(O0OOOQOOQ0,Length(PEM_INFO_LINE)+1,OOCOOQOOQ0-Length(PEM_INFO_LINE)-1);
OQOOOQOOQ0:=Trim(Copy(O0OOOQOOQ0,OOCOOQOOQ0+1,Length(O0OOOQOOQ0)));
SetLength(O0QOOQOOQ0,Length(OQOOOQOOQ0)div 2);
for OCQOOQOOQ0:=0 to Length(O0QOOQOOQ0)-1 do
O0QOOQOOQ0[OCQOOQOOQ0]:=StrToInt('$'+OQOOOQOOQ0[OCQOOQOOQ0*2+1]+OQOOOQOOQ0[OCQOOQOOQ0*2+2]);
OCC00QQOQ0.O00O0QQOQ0(OO0OOQOOQ0);
end;
if OOOOOQOOQ0=PEM_3DESCBC_ALG then
OQQOOQOOQ0:=OQQCOQQOQ0
else
if OOOOOQOOQ0=PEM_AES128CBC_ALG then
OQQOOQOOQ0:=O0CCOQQOQ0
else
if OOOOOQOOQ0=PEM_AES192CBC_ALG then
OQQOOQOOQ0:=OOCCOQQOQ0
else
if OOOOOQOOQ0=PEM_AES256CBC_ALG then
OQQOOQOOQ0:=OQCCOQQOQ0
else
if OOOOOQOOQ0=PEM_AES128CTR_ALG then
OQQOOQOOQ0:=OQ00OQQOQ0
else
if OOOOOQOOQ0=PEM_AES192CTR_ALG then
OQQOOQOOQ0:=OC00OQQOQ0
else
if OOOOOQOOQ0=PEM_AES256CTR_ALG then
OQQOOQOOQ0:=O0O0OQQOQ0
else
raise EScError.Create(seCipherNotSupported);
OCOOOQOOQ0:=OCCQ0QOOQ0(OQ0OOQOOQ0,O0QOOQOOQ0,OOO0O0O0Q0.OQ0OO0O0Q0(OQQOOQOOQ0),1,False);
OOQOOQOOQ0:=OOO0O0O0Q0.OQO0O0O0Q0(OQQOOQOOQ0,OCOOOQOOQ0,O0QOOQOOQ0);
Result:=OCQ0OQOOQ0(OO0OOQOOQ0,OC0OOQOOQ0);
OOQOOQOOQ0.CreateDecryptor.TransformBlock(Result,0,Length(Result));
end
else begin
OO0OOQOOQ0.Position:=O0COOQOOQ0;
Result:=OCQ0OQOOQ0(OO0OOQOOQ0,OC0OOQOOQ0);
end;
end;
function OOOCQCOOQ0.OQCOOQOOQ0(const OCCOOQOOQ0:string;out O00Q0QOOQ0:string):TBytes;
var
OO0Q0QOOQ0,OQ0Q0QOOQ0:integer;
begin
OO0Q0QOOQ0:=Pos(' ',OCCOOQOOQ0);
OQ0Q0QOOQ0:=PosEx(' ',OCCOOQOOQ0,OO0Q0QOOQ0+1);
if OQ0Q0QOOQ0=0 then begin
O00Q0QOOQ0:='';
OQ0Q0QOOQ0:=Length(OCCOOQOOQ0)+1;
end
else
O00Q0QOOQ0:=Copy(OCCOOQOOQ0,OQ0Q0QOOQ0+1,Length(OCCOOQOOQ0));
Result:=TBase64.Decode(Encoding.ASCII.GetBytes(Copy(OCCOOQOOQ0,OO0Q0QOOQ0+1,OQ0Q0QOOQ0-OO0Q0QOOQ0-1)));
end;
function OOOCQCOOQ0.OC0Q0QOOQ0(O0OQ0QOOQ0:TStream;out OOOQ0QOOQ0:string;const OQOQ0QOOQ0:string):TBytes;
var
OCOQ0QOOQ0:string;
O0QQ0QOOQ0:integer;
begin
O0QQ0QOOQ0:=O0OQ0QOOQ0.Position;
OCOQ0QOOQ0:=OCC00QQOQ0.O00O0QQOQ0(O0OQ0QOOQ0);
if LeftStr(OCOQ0QOOQ0,Length(COMMENT_LINE))=COMMENT_LINE then
OOOQ0QOOQ0:=Trim(Copy(OCOQ0QOOQ0,Length(COMMENT_LINE)+1,Length(OCOQ0QOOQ0)))
else
O0OQ0QOOQ0.Position:=O0QQ0QOOQ0;
Result:=OCQ0OQOOQ0(O0OQ0QOOQ0,OQOQ0QOOQ0);
end;
procedure OOOCQCOOQ0.OCOC0OOOQ0(OQCO0COOQ0:TStream;const OOCO0COOQ0:string;out O0QC0OOOQ0:string);
var
OOQC0OOOQ0:string;
OQQC0OOOQ0:integer;
OCQC0OOOQ0:TBytes;
begin
OQCCCOOOQ0:=False;
O0QC0OOOQ0:='';
if OQCO0COOQ0.Position=OQCO0COOQ0.Size then
raise EScError.CreateFmt(SBrokenKey+': Stream.Position = Stream.Size',[],seBrokenKey);
OQQC0OOOQ0:=OQCO0COOQ0.Position;
OOQC0OOOQ0:=Trim(OCC00QQOQ0.O00O0QQOQ0(OQCO0COOQ0));
if(LeftStr(OOQC0OOOQ0,Length(RSA_TYPE_HEADER))=RSA_TYPE_HEADER)or(LeftStr(OOQC0OOOQ0,Length(DSA_TYPE_HEADER))=DSA_TYPE_HEADER)then begin
OCQC0OOOQ0:=OQCOOQOOQ0(OOQC0OOOQ0,O0QC0OOOQ0);
OO0O0QOOQ0(OCQC0OOOQ0);
end else
if OOQC0OOOQ0=PKCS1_RSA_PRIV_HEADER then begin
OCQC0OOOQ0:=O00OOQOOQ0(OQCO0COOQ0,OOCO0COOQ0,PKCS1_RSA_PRIV_FOOTER);
O0C00QOOQ0(OCQC0OOOQ0,O0COOQQOQ0,False);
end else
if OOQC0OOOQ0=PKCS1_RSA_PUB_HEADER then begin
OCQC0OOOQ0:=O00OOQOOQ0(OQCO0COOQ0,OOCO0COOQ0,PKCS1_RSA_PUB_FOOTER);
O0C00QOOQ0(OCQC0OOOQ0,O0COOQQOQ0,True);
end else
if OOQC0OOOQ0=PKCS1_DSA_PRIV_HEADER then begin
OCQC0OOOQ0:=O00OOQOOQ0(OQCO0COOQ0,OOCO0COOQ0,PKCS1_DSA_PRIV_FOOTER);
O0C00QOOQ0(OCQC0OOOQ0,OCQOOQQOQ0,False);
end else
if OOQC0OOOQ0=PKCS1_DSA_PUB_HEADER then begin
OCQC0OOOQ0:=O00OOQOOQ0(OQCO0COOQ0,OOCO0COOQ0,PKCS1_DSA_PUB_FOOTER);
O0C00QOOQ0(OCQC0OOOQ0,OCQOOQQOQ0,True);
end else
if OOQC0OOOQ0=PKCS1_PUB_HEADER then begin
OCQC0OOOQ0:=O00OOQOOQ0(OQCO0COOQ0,OOCO0COOQ0,PKCS1_PUB_FOOTER);
O0C00QOOQ0(OCQC0OOOQ0,OCQOOQQOQ0,True);
end else
if OOQC0OOOQ0=PKCS8_HEADER then begin
OCQC0OOOQ0:=OCQ0OQOOQ0(OQCO0COOQ0,PKCS8_FOOTER);
OOOO0QOOQ0(OCQC0OOOQ0);
end
else
if OOQC0OOOQ0=PKCS8_ENC_HEADER then begin
OCQC0OOOQ0:=OCQ0OQOOQ0(OQCO0COOQ0,PKCS8_ENC_FOOTER);
O0QO0QOOQ0(OCQC0OOOQ0,OOCO0COOQ0);
end
else
if OOQC0OOOQ0=IETF_PRIV_HEADER then begin
OCQC0OOOQ0:=OC0Q0QOOQ0(OQCO0COOQ0,O0QC0OOOQ0,IETF_PRIV_FOOTER);
OC0QCQOOQ0(OCQC0OOOQ0,OOCO0COOQ0);
end
else
if OOQC0OOOQ0=IETF_PUB_HEADER then begin
OCQC0OOOQ0:=OC0Q0QOOQ0(OQCO0COOQ0,O0QC0OOOQ0,IETF_PUB_FOOTER);
OCCQCQOOQ0(OCQC0OOOQ0);
end
else begin
OQCO0COOQ0.Position:=OQQC0OOOQ0;
SetLength(OCQC0OOOQ0,OQCO0COOQ0.Size-OQCO0COOQ0.Position);
if Length(OCQC0OOOQ0)>0 then
OQCO0COOQ0.Read(OCQC0OOOQ0[0],Length(OCQC0OOOQ0));
try
O0C00QOOQ0(OCQC0OOOQ0,O0COOQQOQ0,False);
except
end;
if not OQQCQCOOQ0 then begin
try
OOOO0QOOQ0(OCQC0OOOQ0);
except
end;
if not OQQCQCOOQ0 and not OCQCQCOOQ0 then begin
OQCO0COOQ0.Position:=OQQC0OOOQ0;
OOOO00QOQ0.OQOCC0QOQ0(OQCO0COOQ0,Self,OQQCOQQOQ0,'');
end;
end;
end;
if not OQQCQCOOQ0 then
O000QCOOQ0;
if not OCQCQCOOQ0 then
OCCQ0OOOQ0;
end;
procedure OOOCQCOOQ0.OCOC0OOOQ0(OQCO0COOQ0:TStream;const OOCO0COOQ0:string='');
var
O0QC0OOOQ0:string;
begin
OCOC0OOOQ0(OQCO0COOQ0,OOCO0COOQ0,O0QC0OOOQ0);
end;
procedure OOOCQCOOQ0.OCOC0OOOQ0(const O0CO0COOQ0:string;const OOCO0COOQ0:string;out O0QC0OOOQ0:string);
var
OQCO0COOQ0:TFileStream;
begin
OQCO0COOQ0:=TFileStream.Create(O0CO0COOQ0,fmOpenRead);
try
OCOC0OOOQ0(OQCO0COOQ0,OOCO0COOQ0,O0QC0OOOQ0);
finally
OQCO0COOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OCOC0OOOQ0(const O0CO0COOQ0:string;const OOCO0COOQ0:string='');
var
O0QC0OOOQ0:string;
begin
OCOC0OOOQ0(O0CO0COOQ0,OOCO0COOQ0,O0QC0OOOQ0);
end;
function OOOCQCOOQ0.OCCQ0QOOQ0(const O00C0QOOQ0:string;const OO0C0QOOQ0:TBytes;OQ0C0QOOQ0:integer;OC0C0QOOQ0:integer;O0OC0QOOQ0:boolean):TBytes;
var
OOOC0QOOQ0:THash_MD5;
OQOC0QOOQ0,OCOC0QOOQ0,O0QC0QOOQ0,OOQC0QOOQ0:TBytes;
OQQC0QOOQ0,OCQC0QOOQ0,O0CC0QOOQ0:integer;
OOCC0QOOQ0:integer;
begin
OOOC0QOOQ0:=THash_MD5.Create;
try
OQOC0QOOQ0:=Encoding.UTF8.GetBytes(O00C0QOOQ0);
OQQC0QOOQ0:=Min(Length(OO0C0QOOQ0),8);
SetLength(OCOC0QOOQ0,Length(OQOC0QOOQ0)+OQQC0QOOQ0);
Move(OQOC0QOOQ0[0],OCOC0QOOQ0[0],Length(OQOC0QOOQ0));
if OQQC0QOOQ0>0 then
Move(OO0C0QOOQ0[0],OCOC0QOOQ0[Length(OQOC0QOOQ0)],OQQC0QOOQ0);
OCQC0QOOQ0:=OOOC0QOOQ0.HashSize;
SetLength(Result,OQ0C0QOOQ0);
O0QC0QOOQ0:=OCOC0QOOQ0;
for OOCC0QOOQ0:=0 to OC0C0QOOQ0-1 do
O0QC0QOOQ0:=OOOC0QOOQ0.ComputeHash(O0QC0QOOQ0);
Move(O0QC0QOOQ0[0],Result[0],Min(OQ0C0QOOQ0,OCQC0QOOQ0));
if OCQC0QOOQ0<OQ0C0QOOQ0 then begin
SetLength(OOQC0QOOQ0,Length(OCOC0QOOQ0)+OCQC0QOOQ0);
if O0OC0QOOQ0 then
Move(OCOC0QOOQ0[0],OOQC0QOOQ0[0],Length(OCOC0QOOQ0))
else
Move(OCOC0QOOQ0[0],OOQC0QOOQ0[OCQC0QOOQ0],Length(OCOC0QOOQ0));
O0CC0QOOQ0:=OCQC0QOOQ0;
while O0CC0QOOQ0<OQ0C0QOOQ0 do begin
if O0OC0QOOQ0 then
Move(O0QC0QOOQ0[0],OOQC0QOOQ0[Length(OCOC0QOOQ0)],OCQC0QOOQ0)
else
Move(O0QC0QOOQ0[0],OOQC0QOOQ0[0],OCQC0QOOQ0);
O0QC0QOOQ0:=OOQC0QOOQ0;
for OOCC0QOOQ0:=0 to OC0C0QOOQ0-1 do
O0QC0QOOQ0:=OOOC0QOOQ0.ComputeHash(O0QC0QOOQ0);
Move(O0QC0QOOQ0[0],Result[O0CC0QOOQ0],Min(OQ0C0QOOQ0-O0CC0QOOQ0,OCQC0QOOQ0));
O0CC0QOOQ0:=O0CC0QOOQ0+OCQC0QOOQ0;
end;
end;
finally
OOOC0QOOQ0.Free;
end;
FillChar(OCOC0QOOQ0[0],Length(OCOC0QOOQ0),0);
FillChar(OQOC0QOOQ0[0],Length(OQOC0QOOQ0),0);
end;
function OOOCQCOOQ0.OQCC0QOOQ0(const OCCC0QOOQ0:string;const O0000QOOQ0:TBytes;OO000QOOQ0:integer;OQ000QOOQ0:integer):TBytes;
var
OC000QOOQ0:IHashTransform;
O0O00QOOQ0,OOO00QOOQ0:TBytes;
OQO00QOOQ0,OCO00QOOQ0,O0Q00QOOQ0:integer;
OOQ00QOOQ0:cardinal;
OQQ00QOOQ0,OCQ00QOOQ0:integer;
begin
OQO00QOOQ0:=Length(O0000QOOQ0);
SetLength(O0O00QOOQ0,OQO00QOOQ0+4);
Buffer.BlockCopy(O0000QOOQ0,0,O0O00QOOQ0,0,OQO00QOOQ0);
SetLength(Result,OO000QOOQ0);
SetLength(OOO00QOOQ0,0);
O0Q00QOOQ0:=0;
OC000QOOQ0:=OOO0O0O0Q0.O0C0O0O0Q0(OO0OOQQOQ0,Encoding.UTF8.GetBytes(OCCC0QOOQ0));
OOQ00QOOQ0:=1;
while OO000QOOQ0>0 do begin
if OO000QOOQ0>OC000QOOQ0.HashSize then
OCO00QOOQ0:=OC000QOOQ0.HashSize
else
OCO00QOOQ0:=OO000QOOQ0;
O0O00QOOQ0[OQO00QOOQ0]:=byte(OOQ00QOOQ0 shr 24);
O0O00QOOQ0[OQO00QOOQ0+1]:=byte(OOQ00QOOQ0 shr 16);
O0O00QOOQ0[OQO00QOOQ0+2]:=byte(OOQ00QOOQ0 shr 8);
O0O00QOOQ0[OQO00QOOQ0+3]:=byte(OOQ00QOOQ0);
OOO00QOOQ0:=OC000QOOQ0.ComputeHash(O0O00QOOQ0);
Buffer.BlockCopy(OOO00QOOQ0,0,Result,O0Q00QOOQ0,OCO00QOOQ0);
for OQQ00QOOQ0:=1 to OQ000QOOQ0-1 do begin
OOO00QOOQ0:=OC000QOOQ0.ComputeHash(OOO00QOOQ0);
for OCQ00QOOQ0:=0 to OCO00QOOQ0-1 do
Result[O0Q00QOOQ0+OCQ00QOOQ0]:=Result[O0Q00QOOQ0+OCQ00QOOQ0]xor OOO00QOOQ0[OCQ00QOOQ0];
end;
OO000QOOQ0:=OO000QOOQ0-OCO00QOOQ0;
O0Q00QOOQ0:=O0Q00QOOQ0+OCO00QOOQ0;
Inc(OOQ00QOOQ0);
end;
end;
procedure OOOCQCOOQ0.O0C00QOOQ0(const OOC00QOOQ0:TBytes;OQC00QOOQ0:OOCOOQQOQ0;OCC00QOOQ0:boolean);
var
O00O0QOOQ0:OQ0CQOQOQ0;
begin
O00O0QOOQ0:=OQ0CQOQOQ0.Create;
try
O0QCQCOOQ0:=OQC00QOOQ0;
if O0QCQCOOQ0=O0COOQQOQ0 then begin
if OCC00QOOQ0 then begin
if not O00O0QOOQ0.OCOCO0QOQ0(RSA_PUBLIC_KEY_PKCS1_DESC,OOC00QOOQ0)then
Exit;
FreeAndNil(OCQOOOOOQ0.OQOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OCOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.O0QOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OOQOO0QOQ0);
end
else begin
if not O00O0QOOQ0.OCOCO0QOQ0(RSA_PRIVATE_KEY_PKCS1_DESC,OOC00QOOQ0)then
Exit;
OCQOOOOOQ0.OQOOO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['D'].OQ0QCOQOQ0);
OCQOOOOOQ0.OCOOO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['P'].OQ0QCOQOQ0);
OCQOOOOOQ0.O0QOO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['Q'].OQ0QCOQOQ0);
OCQOOOOOQ0.OOQOO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['U'].OQ0QCOQOQ0);
OCOCOQOOQ0;
end;
OCQOOOOOQ0.OOCOO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['PubMod'].OQ0QCOQOQ0);
OCQOOOOOQ0.O0COO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['PubExp'].OQ0QCOQOQ0);
end
else begin
if OCC00QOOQ0 then begin
if not O00O0QOOQ0.OCOCO0QOQ0(DSA_PUBLIC_KEY_PKCS1_DESC,OOC00QOOQ0)then
Exit;
FreeAndNil(OQQOOOOOQ0.O00OO0QOQ0);
end
else begin
if not O00O0QOOQ0.OCOCO0QOQ0(DSA_PRIVATE_KEY_PKCS1_DESC,OOC00QOOQ0)then
Exit;
OQQOOOOOQ0.O00OO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['X'].OQ0QCOQOQ0);
end;
OQQOOOOOQ0.OQ0OO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['P'].OQ0QCOQOQ0);
OQQOOOOOQ0.OC0OO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['Q'].OQ0QCOQOQ0);
OQQOOOOOQ0.OO0OO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['G'].OQ0QCOQOQ0);
OQQOOOOOQ0.O0OOO0QOQ0:=TBigInteger.Create(O00O0QOOQ0['Y'].OQ0QCOQOQ0);
end;
OQQCQCOOQ0:=True;
finally
O00O0QOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OO0O0QOOQ0(const OQ0O0QOOQ0:TBytes);
var
OC0O0QOOQ0:OQQQOOQOQ0;
O0OO0QOOQ0:string;
begin
OC0O0QOOQ0:=OQQQOOQOQ0.Create(OQ0O0QOOQ0);
try
O0OO0QOOQ0:=Encoding.ASCII.GetString(OC0O0QOOQ0.OQ0QQQQOQ0);
O0QCQCOOQ0:=OOO0O0O0Q0.O0COO0O0Q0(O0OO0QOOQ0);
if O0QCQCOOQ0=O0COOQQOQ0 then begin
OCQOOOOOQ0.O0COO0QOQ0:=TBigInteger.Create(OC0O0QOOQ0.OOCQOOQOQ0);
OCQOOOOOQ0.OOCOO0QOQ0:=TBigInteger.Create(OC0O0QOOQ0.OOCQOOQOQ0);
FreeAndNil(OCQOOOOOQ0.OQOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OCOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.O0QOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OOQOO0QOQ0);
end
else begin
OQQOOOOOQ0.OQ0OO0QOQ0:=TBigInteger.Create(OC0O0QOOQ0.OOCQOOQOQ0);
OQQOOOOOQ0.OC0OO0QOQ0:=TBigInteger.Create(OC0O0QOOQ0.OOCQOOQOQ0);
OQQOOOOOQ0.OO0OO0QOQ0:=TBigInteger.Create(OC0O0QOOQ0.OOCQOOQOQ0);
OQQOOOOOQ0.O0OOO0QOQ0:=TBigInteger.Create(OC0O0QOOQ0.OOCQOOQOQ0);
FreeAndNil(OQQOOOOOQ0.O00OO0QOQ0);
end;
if OC0O0QOOQ0.OOCQQQQOQ0<>0 then
O000QCOOQ0;
OQQCQCOOQ0:=True;
finally
OC0O0QOOQ0.Free;
end;
end;
{$IFNDEF MSWINDOWS}
procedure OOOCQCOOQ0.OQCO00O0Q0(const OCCO00O0Q0:TBytes;O00QC0O0Q0:boolean);
var
OO0QC0O0Q0:OQ0CQOQOQ0;
begin
OO0QC0O0Q0:=OQ0CQOQOQ0.Create;
try
if O00QC0O0Q0 then begin
if OO0QC0O0Q0.OCOCO0QOQ0(RSA_PUBLIC_KEY_OPENSSL_DESC,OCCO00O0Q0)then
O0QCQCOOQ0:=O0COOQQOQ0
else
if OO0QC0O0Q0.OCOCO0QOQ0(DSA_PUBLIC_KEY_OPENSSL_DESC,OCCO00O0Q0)then
O0QCQCOOQ0:=OCQOOQQOQ0
else
Exit;
end
else begin
if OO0QC0O0Q0.OCOCO0QOQ0(RSA_PRIVATE_KEY_OPENSSL_DESC,OCCO00O0Q0)then
O0QCQCOOQ0:=O0COOQQOQ0
else
if OO0QC0O0Q0.OCOCO0QOQ0(DSA_PRIVATE_KEY_OPENSSL_DESC,OCCO00O0Q0)then
O0QCQCOOQ0:=OCQOOQQOQ0
else
Exit;
end;
if O0QCQCOOQ0=O0COOQQOQ0 then begin
if O00QC0O0Q0 then begin
FreeAndNil(OCQOOOOOQ0.OQOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OCOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.O0QOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OOQOO0QOQ0);
end
else begin
OCQOOOOOQ0.OQOOO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['D'].OQ0QCOQOQ0);
OCQOOOOOQ0.OCOOO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['P'].OQ0QCOQOQ0);
OCQOOOOOQ0.O0QOO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['Q'].OQ0QCOQOQ0);
OCQOOOOOQ0.OOQOO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['U'].OQ0QCOQOQ0);
OCOCOQOOQ0;
end;
OCQOOOOOQ0.OOCOO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['PubMod'].OQ0QCOQOQ0);
OCQOOOOOQ0.O0COO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['PubExp'].OQ0QCOQOQ0);
end
else begin
if O00QC0O0Q0 then
FreeAndNil(OQQOOOOOQ0.O00OO0QOQ0)
else
OQQOOOOOQ0.O00OO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['X'].OQ0QCOQOQ0);
OQQOOOOOQ0.OQ0OO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['P'].OQ0QCOQOQ0);
OQQOOOOOQ0.OC0OO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['Q'].OQ0QCOQOQ0);
OQQOOOOOQ0.OO0OO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['G'].OQ0QCOQOQ0);
OQQOOOOOQ0.O0OOO0QOQ0:=TBigInteger.Create(OO0QC0O0Q0['Y'].OQ0QCOQOQ0);
end;
OQQCQCOOQ0:=True;
finally
OO0QC0O0Q0.Free;
end;
end;
{$ENDIF}
procedure OOOCQCOOQ0.OOOO0QOOQ0(const OQOO0QOOQ0:TBytes);
var
OCOO0QOOQ0:OQ0CQOQOQ0;
begin
OCOO0QOOQ0:=OQ0CQOQOQ0.Create;
try
if OCOO0QOOQ0.OCOCO0QOQ0(RSA_PRIVATE_KEY_PKCS8_DESC,OQOO0QOOQ0)then
O0QCQCOOQ0:=O0COOQQOQ0
else
if OCOO0QOOQ0.OCOCO0QOQ0(DSA_PRIVATE_KEY_PKCS8_DESC,OQOO0QOOQ0)then
O0QCQCOOQ0:=OCQOOQQOQ0
else
Exit;
if O0QCQCOOQ0=O0COOQQOQ0 then begin
OCQOOOOOQ0.OOCOO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['PubMod'].OQ0QCOQOQ0);
OCQOOOOOQ0.O0COO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['PubExp'].OQ0QCOQOQ0);
OCQOOOOOQ0.OQOOO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['D'].OQ0QCOQOQ0);
OCQOOOOOQ0.OCOOO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['P'].OQ0QCOQOQ0);
OCQOOOOOQ0.O0QOO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['Q'].OQ0QCOQOQ0);
OCQOOOOOQ0.OOQOO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['U'].OQ0QCOQOQ0);
OCOCOQOOQ0;
end
else begin
OQQOOOOOQ0.OQ0OO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['P'].OQ0QCOQOQ0);
OQQOOOOOQ0.OC0OO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['Q'].OQ0QCOQOQ0);
OQQOOOOOQ0.OO0OO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['G'].OQ0QCOQOQ0);
OQQOOOOOQ0.O00OO0QOQ0:=TBigInteger.Create(OCOO0QOOQ0['X'].OQ0QCOQOQ0);
OQOCOQOOQ0;
end;
OQQCQCOOQ0:=True;
finally
OCOO0QOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.O0QO0QOOQ0(const OOQO0QOOQ0:TBytes;const OQQO0QOOQ0:string);
var
OCQO0QOOQ0:OQ0CQOQOQ0;
O0CO0QOOQ0,OOCO0QOOQ0,OQCO0QOOQ0:TBytes;
OCCO0QOOQ0:integer;
O00QCQOOQ0:TBytes;
OO0QCQOOQ0:TSymmetricAlgorithm;
OQ0QCQOOQ0:OQO0OQQOQ0;
begin
SetLength(OQCO0QOOQ0,0);
SetLength(O0CO0QOOQ0,0);
SetLength(OOCO0QOOQ0,0);
SetLength(O00QCQOOQ0,0);
OCQO0QOOQ0:=OQ0CQOQOQ0.Create;
try
if not OCQO0QOOQ0.OCOCO0QOQ0(PRIVATE_KEY_PKCS8ENC_DESC,OOQO0QOOQ0)then
Exit;
O0CO0QOOQ0:=OCQO0QOOQ0['Salt'].OQCO0OQOQ0;
OCCO0QOOQ0:=OCQO0QOOQ0['Iters'].OO0QCOQOQ0;
OOCO0QOOQ0:=OCQO0QOOQ0['IV'].OQCO0OQOQ0;
OQCO0QOOQ0:=OCQO0QOOQ0['PKCS8Data'].OQCO0OQOQ0;
OQ0QCQOOQ0:=OOO0O0O0Q0.OQOC00O0Q0(OCQO0QOOQ0['Algo'].OC0QCOQOQ0);
O00QCQOOQ0:=OQCC0QOOQ0(OQQO0QOOQ0,O0CO0QOOQ0,OOO0O0O0Q0.OQ0OO0O0Q0(OQ0QCQOOQ0),OCCO0QOOQ0);
OO0QCQOOQ0:=OOO0O0O0Q0.OQO0O0O0Q0(OQ0QCQOOQ0,O00QCQOOQ0,OOCO0QOOQ0);
OO0QCQOOQ0.CreateDecryptor.TransformBlock(OQCO0QOOQ0,0,Length(OQCO0QOOQ0));
OOOO0QOOQ0(OQCO0QOOQ0);
finally
OCQO0QOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OC0QCQOOQ0(const O0OQCQOOQ0:TBytes;const OOOQCQOOQ0:string);
var
OQOQCQOOQ0:OQQQOOQOQ0;
OCOQCQOOQ0,O0QQCQOOQ0:TBytes;
OOQQCQOOQ0:string;
OQQQCQOOQ0:integer;
OCQQCQOOQ0:TSymmetricAlgorithm;
O0CQCQOOQ0:OQO0OQQOQ0;
OOCQCQOOQ0,OQCQCQOOQ0:TBytes;
begin
OQOQCQOOQ0:=OQQQOOQOQ0.Create(O0OQCQOOQ0);
try
OQQQCQOOQ0:=OQOQCQOOQ0.OCQOCQQOQ0;
if OQQQCQOOQ0<>IETF_MAGIC_VAL then
Exit;
OQOQCQOOQ0.OCQOCQQOQ0;
SetLength(O0QQCQOOQ0,0);
SetLength(OCOQCQOOQ0,0);
OCOQCQOOQ0:=OQOQCQOOQ0.OQ0QQQQOQ0;
OOQQCQOOQ0:=Encoding.ASCII.GetString(OCOQCQOOQ0);
if OOQQCQOOQ0=IETF_RSA then
O0QCQCOOQ0:=O0COOQQOQ0
else
if OOQQCQOOQ0=IETF_DSA then
O0QCQCOOQ0:=OCQOOQQOQ0
else
Exit;
OCOQCQOOQ0:=OQOQCQOOQ0.OQ0QQQQOQ0;
OOQQCQOOQ0:=Encoding.ASCII.GetString(OCOQCQOOQ0);
O0CQCQOOQ0:=OOO0O0O0Q0.O0QOO0O0Q0(STripleDES_cbc);
if OOQQCQOOQ0=STripleDES_cbc then begin
SetLength(OQCQCQOOQ0,OOO0O0O0Q0.O0OOO0O0Q0(O0CQCQOOQ0));
FillChar(OQCQCQOOQ0[0],Length(OQCQCQOOQ0),0);
SetLength(OOCQCQOOQ0,0);
OOCQCQOOQ0:=OCCQ0QOOQ0(OOOQCQOOQ0,nil,OOO0O0O0Q0.OQ0OO0O0Q0(O0CQCQOOQ0),1,True);
OCQQCQOOQ0:=OOO0O0O0Q0.OQO0O0O0Q0(O0CQCQOOQ0,OOCQCQOOQ0,OQCQCQOOQ0);
O0QQCQOOQ0:=OQOQCQOOQ0.OQ0QQQQOQ0;
OCQQCQOOQ0.CreateDecryptor.TransformBlock(O0QQCQOOQ0,0,Length(O0QQCQOOQ0));
end
else
if OOQQCQOOQ0=SNone then
O0QQCQOOQ0:=OQOQCQOOQ0.OQ0QQQQOQ0
else
Exit;
finally
OQOQCQOOQ0.Free;
end;
OQOQCQOOQ0:=OQQQOOQOQ0.Create(O0QQCQOOQ0);
try
OQOQCQOOQ0.OCQOCQQOQ0;
if O0QCQCOOQ0=O0COOQQOQ0 then begin
OCQOOOOOQ0.O0COO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OCQOOOOOQ0.OQOOO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OCQOOOOOQ0.OOCOO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OCQOOOOOQ0.OOQOO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OCQOOOOOQ0.O0QOO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OCQOOOOOQ0.OCOOO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OCOCOQOOQ0;
end
else begin
OQOQCQOOQ0.OCQOCQQOQ0;
OQQOOOOOQ0.OQ0OO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OQQOOOOOQ0.OO0OO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OQQOOOOOQ0.OC0OO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OQQOOOOOQ0.O0OOO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
OQQOOOOOQ0.O00OO0QOQ0:=OQOQCQOOQ0.OCQQOOQOQ0;
end;
finally
OQOQCQOOQ0.Free;
end;
OQQCQCOOQ0:=True;
end;
procedure OOOCQCOOQ0.OCCQCQOOQ0(const O00CCQOOQ0:TBytes);
var
OO0CCQOOQ0:OQQQOOQOQ0;
begin
OO0CCQOOQ0:=OQQQOOQOQ0.Create(O00CCQOOQ0);
try
O0QCQCOOQ0:=OOO0O0O0Q0.O0COO0O0Q0(string(Encoding.ASCII.GetString(OO0CCQOOQ0.OQ0QQQQOQ0)));
if O0QCQCOOQ0=O0COOQQOQ0 then begin
OCQOOOOOQ0.O0COO0QOQ0:=OO0CCQOOQ0.OO0QQQQOQ0;
OCQOOOOOQ0.OOCOO0QOQ0:=OO0CCQOOQ0.OO0QQQQOQ0;
FreeAndNil(OCQOOOOOQ0.OQOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OCOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.O0QOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OOQOO0QOQ0);
end
else begin
OQQOOOOOQ0.OQ0OO0QOQ0:=OO0CCQOOQ0.OO0QQQQOQ0;
OQQOOOOOQ0.OC0OO0QOQ0:=OO0CCQOOQ0.OO0QQQQOQ0;
OQQOOOOOQ0.OO0OO0QOQ0:=OO0CCQOOQ0.OO0QQQQOQ0;
OQQOOOOOQ0.O0OOO0QOQ0:=OO0CCQOOQ0.OO0QQQQOQ0;
FreeAndNil(OQQOOOOOQ0.O00OO0QOQ0);
end;
OQQCQCOOQ0:=True;
finally
OO0CCQOOQ0.Free;
end;
end;
function OOOCQCOOQ0.OQ0CCQOOQ0(OC0CCQOOQ0:boolean):TBytes;
var
O0OCCQOOQ0:OQ0CQOQOQ0;
begin
Assert(OQQCQCOOQ0=True);
O0OCCQOOQ0:=OQ0CQOQOQ0.Create;
try
if O0QCQCOOQ0=O0COOQQOQ0 then begin
if not OO00COOOQ0 or OC0CCQOOQ0 then begin
if not O0OCCQOOQ0.OCOCO0QOQ0(RSA_PUBLIC_KEY_PKCS1_DESC)then
raise EScError.Create(seWrongDataFormat);
end
else begin
if not O0OCCQOOQ0.OCOCO0QOQ0(RSA_PRIVATE_KEY_PKCS1_DESC)then
raise EScError.Create(seWrongDataFormat);
O0OCCQOOQ0['Vers'].OO0QCOQOQ0:=0;
O0OCCQOOQ0['D'].OQ0QCOQOQ0:=OCQOOOOOQ0.OQOOO0QOQ0.GetBytes;
O0OCCQOOQ0['P'].OQ0QCOQOQ0:=OCQOOOOOQ0.OCOOO0QOQ0.GetBytes;
O0OCCQOOQ0['Q'].OQ0QCOQOQ0:=OCQOOOOOQ0.O0QOO0QOQ0.GetBytes;
O0OCCQOOQ0['U'].OQ0QCOQOQ0:=OCQOOOOOQ0.OOQOO0QOQ0.GetBytes;
O0OCCQOOQ0['DP'].OQ0QCOQOQ0:=OCQOOOOOQ0.OQQOO0QOQ0.GetBytes;
O0OCCQOOQ0['DQ'].OQ0QCOQOQ0:=OCQOOOOOQ0.OCQOO0QOQ0.GetBytes;
end;
O0OCCQOOQ0['PubMod'].OQ0QCOQOQ0:=OCQOOOOOQ0.OOCOO0QOQ0.GetBytes;
O0OCCQOOQ0['PubExp'].OQ0QCOQOQ0:=OCQOOOOOQ0.O0COO0QOQ0.GetBytes;
end
else begin
if not OO00COOOQ0 or OC0CCQOOQ0 then begin
if not O0OCCQOOQ0.OCOCO0QOQ0(DSA_PUBLIC_KEY_PKCS1_DESC)then
raise EScError.Create(seWrongDataFormat);
end
else begin
if not O0OCCQOOQ0.OCOCO0QOQ0(DSA_PRIVATE_KEY_PKCS1_DESC)then
raise EScError.Create(seWrongDataFormat);
O0OCCQOOQ0['Vers'].OO0QCOQOQ0:=0;
O0OCCQOOQ0['X'].OQ0QCOQOQ0:=OQQOOOOOQ0.O00OO0QOQ0.GetBytes;
end;
O0OCCQOOQ0['P'].OQ0QCOQOQ0:=OQQOOOOOQ0.OQ0OO0QOQ0.GetBytes;
O0OCCQOOQ0['Q'].OQ0QCOQOQ0:=OQQOOOOOQ0.OC0OO0QOQ0.GetBytes;
O0OCCQOOQ0['G'].OQ0QCOQOQ0:=OQQOOOOOQ0.OO0OO0QOQ0.GetBytes;
O0OCCQOOQ0['Y'].OQ0QCOQOQ0:=OQQOOOOOQ0.O0OOO0QOQ0.GetBytes;
end;
Result:=O0OCCQOOQ0.OQOCO0QOQ0;
finally
O0OCCQOOQ0.Free;
end;
end;
function OOOCQCOOQ0.OCOCCQOOQ0:TBytes;
var
O0QCCQOOQ0:OQ0CQOQOQ0;
begin
Assert(OQQCQCOOQ0=True);
O0QCCQOOQ0:=OQ0CQOQOQ0.Create;
try
if O0QCQCOOQ0=O0COOQQOQ0 then begin
if not O0QCCQOOQ0.OCOCO0QOQ0(RSA_PRIVATE_KEY_PKCS8_DESC)then
raise EScError.Create(seWrongDataFormat);
O0QCCQOOQ0['Vers'].OO0QCOQOQ0:=0;
O0QCCQOOQ0['Vers1'].OO0QCOQOQ0:=0;
O0QCCQOOQ0['PubMod'].OQ0QCOQOQ0:=OCQOOOOOQ0.OOCOO0QOQ0.GetBytes;
O0QCCQOOQ0['PubExp'].OQ0QCOQOQ0:=OCQOOOOOQ0.O0COO0QOQ0.GetBytes;
O0QCCQOOQ0['D'].OQ0QCOQOQ0:=OCQOOOOOQ0.OQOOO0QOQ0.GetBytes;
O0QCCQOOQ0['P'].OQ0QCOQOQ0:=OCQOOOOOQ0.OCOOO0QOQ0.GetBytes;
O0QCCQOOQ0['Q'].OQ0QCOQOQ0:=OCQOOOOOQ0.O0QOO0QOQ0.GetBytes;
O0QCCQOOQ0['U'].OQ0QCOQOQ0:=OCQOOOOOQ0.OOQOO0QOQ0.GetBytes;
O0QCCQOOQ0['DP'].OQ0QCOQOQ0:=OCQOOOOOQ0.OQQOO0QOQ0.GetBytes;
O0QCCQOOQ0['DQ'].OQ0QCOQOQ0:=OCQOOOOOQ0.OCQOO0QOQ0.GetBytes;
end
else begin
if not O0QCCQOOQ0.OCOCO0QOQ0(DSA_PRIVATE_KEY_PKCS8_DESC)then
raise EScError.Create(seWrongDataFormat);
O0QCCQOOQ0['Vers'].OO0QCOQOQ0:=0;
O0QCCQOOQ0['P'].OQ0QCOQOQ0:=OQQOOOOOQ0.OQ0OO0QOQ0.GetBytes;
O0QCCQOOQ0['Q'].OQ0QCOQOQ0:=OQQOOOOOQ0.OC0OO0QOQ0.GetBytes;
O0QCCQOOQ0['G'].OQ0QCOQOQ0:=OQQOOOOOQ0.OO0OO0QOQ0.GetBytes;
O0QCCQOOQ0['X'].OQ0QCOQOQ0:=OQQOOOOOQ0.O00OO0QOQ0.GetBytes;
end;
Result:=O0QCCQOOQ0.OQOCO0QOQ0;
finally
O0QCCQOOQ0.Free;
end;
end;
function OOOCQCOOQ0.OOQCCQOOQ0(const OQQCCQOOQ0:string;OCQCCQOOQ0:OQO0OQQOQ0):TBytes;
var
O0CCCQOOQ0:OQ0CQOQOQ0;
OOCCCQOOQ0:TBytes;
OQCCCQOOQ0:TBytes;
OCCCCQOOQ0,O000CQOOQ0,OO00CQOOQ0:integer;
OQ00CQOOQ0,OC00CQOOQ0:TBytes;
O0O0CQOOQ0:Word;
OOO0CQOOQ0:string;
OQO0CQOOQ0:TSymmetricAlgorithm;
begin
OOCCCQOOQ0:=OCOCCQOOQ0;
OOO0CQOOQ0:=OOO0O0O0Q0.O0QC00O0Q0(OCQCCQOOQ0);
OCCCCQOOQ0:=Length(OOCCCQOOQ0);
OO00CQOOQ0:=OOO0O0O0Q0.O0OOO0O0Q0(OCQCCQOOQ0);
O000CQOOQ0:=OCCCCQOOQ0 mod OO00CQOOQ0;
if O000CQOOQ0>0 then begin
O000CQOOQ0:=OO00CQOOQ0-O000CQOOQ0;
if O000CQOOQ0>0 then begin
SetLength(OOCCCQOOQ0,OCCCCQOOQ0+O000CQOOQ0);
System.FillChar(OOCCCQOOQ0[OCCCCQOOQ0],O000CQOOQ0,O000CQOOQ0);
end;
end;
O0O0CQOOQ0:=2048;
SetLength(OQ00CQOOQ0,OO00CQOOQ0);
O00OQC0OQ0.Random(OQ00CQOOQ0,0,Length(OQ00CQOOQ0));
SetLength(OC00CQOOQ0,OO00CQOOQ0);
O00OQC0OQ0.Random(OC00CQOOQ0,0,Length(OC00CQOOQ0));
OQCCCQOOQ0:=OQCC0QOOQ0(OQQCCQOOQ0,OQ00CQOOQ0,OOO0O0O0Q0.OQ0OO0O0Q0(OCQCCQOOQ0),O0O0CQOOQ0);
OQO0CQOOQ0:=OOO0O0O0Q0.OQO0O0O0Q0(OCQCCQOOQ0,OQCCCQOOQ0,OC00CQOOQ0);
OQO0CQOOQ0.CreateEncryptor.TransformBlock(OOCCCQOOQ0,0,Length(OOCCCQOOQ0));
O0CCCQOOQ0:=OQ0CQOQOQ0.Create;
try
if not O0CCCQOOQ0.OCOCO0QOQ0(PRIVATE_KEY_PKCS8ENC_DESC)then
raise EScError.Create(seWrongDataFormat);
O0CCCQOOQ0['Algo'].OC0QCOQOQ0:=OOO0CQOOQ0;
O0CCCQOOQ0['Iters'].OO0QCOQOQ0:=O0O0CQOOQ0;
O0CCCQOOQ0['Salt'].OQCO0OQOQ0:=OQ00CQOOQ0;
O0CCCQOOQ0['IV'].OQCO0OQOQ0:=OC00CQOOQ0;
O0CCCQOOQ0['PKCS8Data'].OQCO0OQOQ0:=OOCCCQOOQ0;
Result:=O0CCCQOOQ0.OQOCO0QOQ0;
finally
O0CCCQOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OCO0CQOOQ0(O0Q0CQOOQ0:O00COOQOQ0;const OOQ0CQOOQ0:string);
var
OQQ0CQOOQ0:integer;
OCQ0CQOOQ0:TBytes;
O0C0CQOOQ0:TSymmetricAlgorithm;
OOC0CQOOQ0:OQO0OQQOQ0;
OQC0CQOOQ0,OCC0CQOOQ0,O00OCQOOQ0:TBytes;
OO0OCQOOQ0:TBytes;
OQ0OCQOOQ0:string;
OC0OCQOOQ0:O00COOQOQ0;
begin
OC0OCQOOQ0:=O00COOQOQ0.Create;
try
OC0OCQOOQ0.OOO0QQQOQ0(0);
if O0QCQCOOQ0=O0COOQQOQ0 then begin
OC0OCQOOQ0.OQ0COOQOQ0(OCQOOOOOQ0.O0COO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OCQOOOOOQ0.OQOOO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OCQOOOOOQ0.OOCOO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OCQOOOOOQ0.OOQOO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OCQOOOOOQ0.O0QOO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OCQOOOOOQ0.OCOOO0QOQ0);
end
else begin
OC0OCQOOQ0.OOO0QQQOQ0(0);
OC0OCQOOQ0.OQ0COOQOQ0(OQQOOOOOQ0.OQ0OO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OQQOOOOOQ0.OO0OO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OQQOOOOOQ0.OC0OO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OQQOOOOOQ0.O0OOO0QOQ0);
OC0OCQOOQ0.OQ0COOQOQ0(OQQOOOOOQ0.O00OO0QOQ0);
end;
OOC0CQOOQ0:=OQQCOQQOQ0;
OQQ0CQOOQ0:=0;
if OOQ0CQOOQ0<>''then begin
OQQ0CQOOQ0:=OC0OCQOOQ0.OC0OQQQOQ0 mod OOO0O0O0Q0.O0OOO0O0Q0(OOC0CQOOQ0);
if OQQ0CQOOQ0>0 then begin
OQQ0CQOOQ0:=OOO0O0O0Q0.O0OOO0O0Q0(OOC0CQOOQ0)-OQQ0CQOOQ0;
if OQQ0CQOOQ0>0 then begin
SetLength(OCQ0CQOOQ0,OQQ0CQOOQ0);
System.FillChar(OCQ0CQOOQ0[0],OQQ0CQOOQ0,OQQ0CQOOQ0);
OC0OCQOOQ0.OQQCQQQOQ0(OCQ0CQOOQ0);
end;
end;
end;
O00OCQOOQ0:=OC0OCQOOQ0.O0QCQQQOQ0;
O0QO0QQOQ0.OCOQCQQOQ0(O00OCQOOQ0,0,Length(O00OCQOOQ0)-OQQ0CQOOQ0-4);
if OOQ0CQOOQ0<>''then begin
SetLength(OCC0CQOOQ0,OOO0O0O0Q0.O0OOO0O0Q0(OOC0CQOOQ0));
FillChar(OCC0CQOOQ0[0],Length(OCC0CQOOQ0),0);
SetLength(OQC0CQOOQ0,0);
OQC0CQOOQ0:=OCCQ0QOOQ0(OOQ0CQOOQ0,nil,OOO0O0O0Q0.OQ0OO0O0Q0(OOC0CQOOQ0),1,True);
O0C0CQOOQ0:=OOO0O0O0Q0.OQO0O0O0Q0(OOC0CQOOQ0,OQC0CQOOQ0,OCC0CQOOQ0);
O0C0CQOOQ0.CreateEncryptor.TransformBlock(O00OCQOOQ0,0,Length(O00OCQOOQ0));
end;
OC0OCQOOQ0.OCOCQQQOQ0;
OC0OCQOOQ0.OOO0QQQOQ0(integer(IETF_MAGIC_VAL));
OC0OCQOOQ0.OOO0QQQOQ0(0);
if O0QCQCOOQ0=O0COOQQOQ0 then
OQ0OCQOOQ0:=IETF_RSA
else
OQ0OCQOOQ0:=IETF_DSA;
OC0OCQOOQ0.OOQ0QQQOQ0(OQ0OCQOOQ0);
if OOQ0CQOOQ0=''then
OQ0OCQOOQ0:=SNone
else
OQ0OCQOOQ0:=STripleDES_cbc;
OC0OCQOOQ0.OOQ0QQQOQ0(OQ0OCQOOQ0);
OC0OCQOOQ0.OQC0QQQOQ0(O00OCQOOQ0);
OO0OCQOOQ0:=OC0OCQOOQ0.O0QCQQQOQ0;
O0QO0QQOQ0.OCOQCQQOQ0(OO0OCQOOQ0,4,Length(OO0OCQOOQ0));
O0Q0CQOOQ0.OQQCQQQOQ0(OO0OCQOOQ0);
finally
OC0OCQOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.O0OOCQOOQ0(OOOOCQOOQ0:O00COOQOQ0);
begin
OOOOCQOOQ0.OOQ0QQQOQ0(OOO0O0O0Q0.OQQOO0O0Q0(O0QCQCOOQ0));
if O0QCQCOOQ0=O0COOQQOQ0 then begin
OOOOCQOOQ0.O00OCQQOQ0(OCQOOOOOQ0.O0COO0QOQ0);
OOOOCQOOQ0.O00OCQQOQ0(OCQOOOOOQ0.OOCOO0QOQ0);
end
else begin
OOOOCQOOQ0.O00OCQQOQ0(OQQOOOOOQ0.OQ0OO0QOQ0);
OOOOCQOOQ0.O00OCQQOQ0(OQQOOOOOQ0.OC0OO0QOQ0);
OOOOCQOOQ0.O00OCQQOQ0(OQQOOOOOQ0.OO0OO0QOQ0);
OOOOCQOOQ0.O00OCQQOQ0(OQQOOOOOQ0.O0OOO0QOQ0);
end;
end;
procedure OOOCQCOOQ0.OOOCCQOOQ0(OQOCCQOOQ0:O00COOQOQ0);
begin
OQOCCQOOQ0.OOQ0QQQOQ0(OOO0O0O0Q0.OQQOO0O0Q0(O0QCQCOOQ0));
if O0QCQCOOQ0=O0COOQQOQ0 then begin
OQOCCQOOQ0.OQOCOOQOQ0(OCQOOOOOQ0.O0COO0QOQ0.GetBytes);
OQOCCQOOQ0.OQOCOOQOQ0(OCQOOOOOQ0.OOCOO0QOQ0.GetBytes);
end
else begin
OQOCCQOOQ0.OQOCOOQOQ0(OQQOOOOOQ0.OQ0OO0QOQ0.GetBytes);
OQOCCQOOQ0.OQOCOOQOQ0(OQQOOOOOQ0.OC0OO0QOQ0.GetBytes);
OQOCCQOOQ0.OQOCOOQOQ0(OQQOOOOOQ0.OO0OO0QOQ0.GetBytes);
OQOCCQOOQ0.OQOCOOQOQ0(OQQOOOOOQ0.O0OOO0QOQ0.GetBytes);
end;
end;
procedure OOOCQCOOQ0.OOQQ0QOOQ0(OQQQ0QOOQ0:TStream;const OCQQ0QOOQ0:TBytes;const O0CQ0QOOQ0:string);
var
OOCQ0QOOQ0:string;
OQCQ0QOOQ0:TBytes;
begin
OOCQ0QOOQ0:=OOO0O0O0Q0.OQQOO0O0Q0(OCCCCOOOQ0)+' ';
OQQQ0QOOQ0.WriteBuffer(Encoding.ASCII.GetBytes(OOCQ0QOOQ0)[0],Length(OOCQ0QOOQ0));
Assert(Length(OCQQ0QOOQ0)>0);
OQCQ0QOOQ0:=TBase64.Encode(OCQQ0QOOQ0);
OQQQ0QOOQ0.WriteBuffer(OQCQ0QOOQ0[0],Length(OQCQ0QOOQ0));
OOCQ0QOOQ0:=' '+O0CQ0QOOQ0+#10;
OQQQ0QOOQ0.WriteBuffer(Encoding.ASCII.GetBytes(OOCQ0QOOQ0)[0],Length(OOCQ0QOOQ0));
end;
const
O0QCOQ0OQ0=$6;
OOQCOQ0OQ0=$7;
OQQCOQ0OQ0=(1 shl 13);
OCQCOQ0OQ0=(5 shl 13);
O0CCOQ0OQ0=0;
OOCCOQ0OQ0=0;
OQCCOQ0OQ0=(1 shl 9);
OCCCOQ0OQ0=(2 shl 9);
O000OQ0OQ0=(OQQCOQ0OQ0 or OCCCOQ0OQ0 or O0CCOQ0OQ0);
OO00OQ0OQ0=(OQQCOQ0OQ0 or OQCCOQ0OQ0 or OOCCOQ0OQ0);
OQ00OQ0OQ0=(OCQCOQ0OQ0 or OCCCOQ0OQ0 or O0CCOQ0OQ0);
type
OC00OQ0OQ0=record
O0O0OQ0OQ0:Byte;
OOO0OQ0OQ0:Byte;
OQO0OQ0OQ0:Word;
OCO0OQ0OQ0:cardinal;
end;
function OOOCQCOOQ0.OC0QQQOOQ0(O0OQQQOOQ0:cardinal):OQCOO0QOQ0;
var
OOOQQQOOQ0,OQOQQQOOQ0,OCOQQQOOQ0:cardinal;
begin
OOOQQQOOQ0:=8;
OQOQQQOOQ0:=12;
with Result do begin
OCCOO0QOQ0:=4;
O00Q00QOQ0:=O0OQQQOOQ0 shr 3;
OO0Q00QOQ0:=O0OQQQOOQ0 shr 4;
OQ0Q00QOQ0:=O0OQQQOOQ0 shr 4;
OC0Q00QOQ0:=O0OQQQOOQ0 shr 4;
O0OQ00QOQ0:=O0OQQQOOQ0 shr 4;
OOOQ00QOQ0:=O0OQQQOOQ0 shr 4;
OQOQ00QOQ0:=O0OQQQOOQ0 shr 3;
OCCQ00QOQ0:=OOOQQQOOQ0+OQOQQQOOQ0+O00Q00QOQ0+OO0Q00QOQ0+OQ0Q00QOQ0+OC0Q00QOQ0+O0OQ00QOQ0+OOOQ00QOQ0+OQOQ00QOQ0;
O00C00QOQ0:=OOOQQQOOQ0+OQOQQQOOQ0+O00Q00QOQ0;
OCOQQQOOQ0:=OOOQQQOOQ0;
OCOQ00QOQ0:=OCOQQQOOQ0+8;
O0QQ00QOQ0:=OCOQQQOOQ0+OQOQQQOOQ0;
OOQQ00QOQ0:=O0QQ00QOQ0+O00Q00QOQ0;
OQQQ00QOQ0:=OOQQ00QOQ0+OO0Q00QOQ0;
OCQQ00QOQ0:=OQQQ00QOQ0+OQ0Q00QOQ0;
O0CQ00QOQ0:=OCQQ00QOQ0+OC0Q00QOQ0;
OOCQ00QOQ0:=O0CQ00QOQ0+O0OQ00QOQ0;
OQCQ00QOQ0:=OOCQ00QOQ0+OOOQ00QOQ0;
end;
end;
function OOOCQCOOQ0.O0QQQQOOQ0(OOQQQQOOQ0:cardinal):OO0C00QOQ0;
var
OQQQQQOOQ0,OCQQQQOOQ0,O0CQQQOOQ0:cardinal;
begin
OQQQQQOOQ0:=8;
OCQQQQOOQ0:=8;
with Result do begin
OQ0C00QOQ0:=OOQQQQOOQ0 shr 3;
OC0C00QOQ0:=20;
O0OC00QOQ0:=OOQQQQOOQ0 shr 3;
OOOC00QOQ0:=20;
OQOC00QOQ0:=OOQQQQOOQ0 shr 3;
OCOC00QOQ0:=4;
O0QC00QOQ0:=20;
OO0000QOQ0:=OQQQQQOOQ0+OCQQQQOOQ0+OQ0C00QOQ0+OC0C00QOQ0+O0OC00QOQ0+OOOC00QOQ0+OCOC00QOQ0+O0QC00QOQ0;
OQ0000QOQ0:=OQQQQQOOQ0+OCQQQQOOQ0+OQ0C00QOQ0+OC0C00QOQ0+O0OC00QOQ0+OQOC00QOQ0+OCOC00QOQ0+O0QC00QOQ0;
O0CQQQOOQ0:=OQQQQQOOQ0;
OOQC00QOQ0:=O0CQQQOOQ0+OCQQQQOOQ0;
OQQC00QOQ0:=OOQC00QOQ0+OQ0C00QOQ0;
OCQC00QOQ0:=OQQC00QOQ0+OC0C00QOQ0;
O0CC00QOQ0:=OCQC00QOQ0+O0OC00QOQ0;
OOCC00QOQ0:=O0CC00QOQ0+OOOC00QOQ0;
OQCC00QOQ0:=O0CC00QOQ0+OQOC00QOQ0;
OCCC00QOQ0:=OOCC00QOQ0+OCOC00QOQ0;
O00000QOQ0:=OQCC00QOQ0+OCOC00QOQ0;
end;
end;
procedure OOOCQCOOQ0.OQOOCQOOQ0(const OCOOCQOOQ0:TBytes);
procedure O0QOCQOOQ0(OOQOCQOOQ0:integer;OQQOCQOOQ0:Boolean);
var
OCQOCQOOQ0:OQCOO0QOQ0;
begin
OCQOCQOOQ0:=OC0QQQOOQ0(OOQOCQOOQ0);
OCQOOOOOQ0.OOCOO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCQOCQOOQ0.O0QQ00QOQ0,OCQOCQOOQ0.O00Q00QOQ0));
OCQOOOOOQ0.O0COO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCQOCQOOQ0.OCOQ00QOQ0,OCQOCQOOQ0.OCCOO0QOQ0));
if OQQOCQOOQ0 then begin
OCQOOOOOQ0.OCOOO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCQOCQOOQ0.OOQQ00QOQ0,OCQOCQOOQ0.OO0Q00QOQ0));
OCQOOOOOQ0.O0QOO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCQOCQOOQ0.OQQQ00QOQ0,OCQOCQOOQ0.OQ0Q00QOQ0));
OCQOOOOOQ0.OOQOO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCQOCQOOQ0.OOCQ00QOQ0,OCQOCQOOQ0.OOOQ00QOQ0));
OCQOOOOOQ0.OQOOO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCQOCQOOQ0.OQCQ00QOQ0,OCQOCQOOQ0.OQOQ00QOQ0));
OCOCOQOOQ0;
end
else begin
FreeAndNil(OCQOOOOOQ0.OQOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OCOOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.O0QOO0QOQ0);
FreeAndNil(OCQOOOOOQ0.OOQOO0QOQ0);
end;
end;
procedure O0COCQOOQ0(OOCOCQOOQ0:integer;OQCOCQOOQ0:Boolean);
var
OCCOCQOOQ0:OO0C00QOQ0;
begin
OCCOCQOOQ0:=O0QQQQOOQ0(OOCOCQOOQ0);
OQQOOOOOQ0.OQ0OO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCCOCQOOQ0.OOQC00QOQ0,OCCOCQOOQ0.OQ0C00QOQ0));
OQQOOOOOQ0.OC0OO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCCOCQOOQ0.OQQC00QOQ0,OCCOCQOOQ0.OC0C00QOQ0));
OQQOOOOOQ0.OO0OO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCCOCQOOQ0.OCQC00QOQ0,OCCOCQOOQ0.O0OC00QOQ0));
if OQCOCQOOQ0 then begin
OQQOOOOOQ0.O00OO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCCOCQOOQ0.O0CC00QOQ0,OCCOCQOOQ0.OOOC00QOQ0));
OQOCOQOOQ0;
end
else begin
OQQOOOOOQ0.O0OOO0QOQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OCOOCQOOQ0,OCCOCQOOQ0.O0CC00QOQ0,OCCOCQOOQ0.OQOC00QOQ0));
FreeAndNil(OQQOOOOOQ0.O00OO0QOQ0);
end;
end;
var
O00QQQOOQ0:OC00OQ0OQ0;
OO0QQQOOQ0:cardinal;
OQ0QQQOOQ0:cardinal;
begin
if Length(OCOOCQOOQ0)<16 then
O000QCOOQ0;
O00QQQOOQ0.O0O0OQ0OQ0:=OCOOCQOOQ0[0];
O00QQQOOQ0.OOO0OQ0OQ0:=OCOOCQOOQ0[1];
O00QQQOOQ0.OQO0OQ0OQ0:=BitConverter.ToInt16(OCOOCQOOQ0,2);
O00QQQOOQ0.OCO0OQ0OQ0:=BitConverter.ToInt32(OCOOCQOOQ0,4);
if(O00QQQOOQ0.O0O0OQ0OQ0<>O0QCOQ0OQ0)and(O00QQQOOQ0.O0O0OQ0OQ0<>OOQCOQ0OQ0)then
raise EScError.Create(seWrongDataFormat);
OO0QQQOOQ0:=BitConverter.ToUInt32(OCOOCQOOQ0,8);
OQ0QQQOOQ0:=BitConverter.ToUInt32(OCOOCQOOQ0,12);
if(O00QQQOOQ0.OCO0OQ0OQ0=O000OQ0OQ0)or(O00QQQOOQ0.OCO0OQ0OQ0=OQ00OQ0OQ0)then begin
if((O00QQQOOQ0.O0O0OQ0OQ0=O0QCOQ0OQ0)and(OO0QQQOOQ0=$31415352))or
((O00QQQOOQ0.O0O0OQ0OQ0=OOQCOQ0OQ0)and(OO0QQQOOQ0=$32415352))then
O0QCQCOOQ0:=O0COOQQOQ0
else
O000QCOOQ0;
end
else
if O00QQQOOQ0.OCO0OQ0OQ0=OO00OQ0OQ0 then begin
if((O00QQQOOQ0.O0O0OQ0OQ0=O0QCOQ0OQ0)and(OO0QQQOOQ0=$31535344))or
((O00QQQOOQ0.O0O0OQ0OQ0=OOQCOQ0OQ0)and(OO0QQQOOQ0=$32535344))then
O0QCQCOOQ0:=OCQOOQQOQ0
else
O000QCOOQ0;
end
else
raise EScError.Create(seWrongDataFormat);
if O0QCQCOOQ0=O0COOQQOQ0 then
O0QOCQOOQ0(OQ0QQQOOQ0,O00QQQOOQ0.O0O0OQ0OQ0=OOQCOQ0OQ0)
else
O0COCQOOQ0(OQ0QQQOOQ0,O00QQQOOQ0.O0O0OQ0OQ0=OOQCOQ0OQ0);
OQQCQCOOQ0:=True;
end;
{$IFDEF MSWINDOWS}
procedure O0Q0OQ0OQ0(var OOQ0OQ0OQ0:TBytes;OQQ0OQ0OQ0,OCQ0OQ0OQ0:integer;const O0C0OQ0OQ0:TBytes);
begin
Buffer.BlockCopy(O0C0OQ0OQ0,0,OOQ0OQ0OQ0,OQQ0OQ0OQ0,Length(O0C0OQ0OQ0));
if OCQ0OQ0OQ0>Length(O0C0OQ0OQ0)then
FillChar(OOQ0OQ0OQ0[OQQ0OQ0OQ0+Length(O0C0OQ0OQ0)],OCQ0OQ0OQ0-Length(O0C0OQ0OQ0),0);
end;
function OOOCQCOOQ0.OOCQQQOOQ0:TBytes;
var
OQCQQQOOQ0:TBytes;
OCCQQQOOQ0:cardinal;
O00CQQOOQ0:integer;
OO0CQQOOQ0:Byte;
OQ0CQQOOQ0:OQCOO0QOQ0;
begin
if not OQCCCOOOQ0 then
raise EScError.Create(seKeyNotReady);
OCCQQQOOQ0:=OOQ0OOOOQ0;
OQ0CQQOOQ0:=OC0QQQOOQ0(OCCQQQOOQ0);
if OO00COOOQ0 then begin
OO0CQQOOQ0:=OOQCOQ0OQ0;
O00CQQOOQ0:=20+(9*(OCCQQQOOQ0 shr 4));
OQCQQQOOQ0:=Encoding.ASCII.GetBytes('RSA2');
end
else begin
OO0CQQOOQ0:=O0QCOQ0OQ0;
O00CQQOOQ0:=20+(OCCQQQOOQ0 shr 3);
OQCQQQOOQ0:=Encoding.ASCII.GetBytes('RSA1');
end;
SetLength(Result,O00CQQOOQ0);
Result[0]:=OO0CQQOOQ0;
Result[1]:=2;
Result[2]:=0;
Result[3]:=0;
O0QO0QQOQ0.O0CO0QQOQ0(OQ00OQ0OQ0,Result,4);
Buffer.BlockCopy(OQCQQQOOQ0,0,Result,8,4);
O0QO0QQOQ0.O0CO0QQOQ0(OCCQQQOOQ0,Result,12);
if Length(OCQOOOOOQ0.O0COO0QOQ0.GetBytes)>4 then
raise EScError.Create(SLargeExpLength);
O0Q0OQ0OQ0(Result,OQ0CQQOOQ0.O0QQ00QOQ0,OQ0CQQOOQ0.O00Q00QOQ0,OCQOOOOOQ0.OOCOO0QOQ0.GetBytesLE);
O0Q0OQ0OQ0(Result,OQ0CQQOOQ0.OCOQ00QOQ0,OQ0CQQOOQ0.OCCOO0QOQ0,OCQOOOOOQ0.O0COO0QOQ0.GetBytesLE);
if OO00COOOQ0 then begin
O0Q0OQ0OQ0(Result,OQ0CQQOOQ0.OOQQ00QOQ0,OQ0CQQOOQ0.OO0Q00QOQ0,OCQOOOOOQ0.OCOOO0QOQ0.GetBytesLE);
O0Q0OQ0OQ0(Result,OQ0CQQOOQ0.OQQQ00QOQ0,OQ0CQQOOQ0.OQ0Q00QOQ0,OCQOOOOOQ0.O0QOO0QOQ0.GetBytesLE);
O0Q0OQ0OQ0(Result,OQ0CQQOOQ0.OCQQ00QOQ0,OQ0CQQOOQ0.OC0Q00QOQ0,OCQOOOOOQ0.OQQOO0QOQ0.GetBytesLE);
O0Q0OQ0OQ0(Result,OQ0CQQOOQ0.O0CQ00QOQ0,OQ0CQQOOQ0.O0OQ00QOQ0,OCQOOOOOQ0.OCQOO0QOQ0.GetBytesLE);
O0Q0OQ0OQ0(Result,OQ0CQQOOQ0.OOCQ00QOQ0,OQ0CQQOOQ0.OOOQ00QOQ0,OCQOOOOOQ0.OOQOO0QOQ0.GetBytesLE);
O0Q0OQ0OQ0(Result,OQ0CQQOOQ0.OQCQ00QOQ0,OQ0CQQOOQ0.OQOQ00QOQ0,OCQOOOOOQ0.OQOOO0QOQ0.GetBytesLE);
end;
end;
function OOOCQCOOQ0.OC0CQQOOQ0:TBytes;
var
O0OCQQOOQ0:TBytes;
OOOCQQOOQ0:cardinal;
OQOCQQOOQ0:integer;
OCOCQQOOQ0:Byte;
O0QCQQOOQ0:OO0C00QOQ0;
begin
if not OQCCCOOOQ0 then
raise EScError.Create(seKeyNotReady);
OOOCQQOOQ0:=OOQ0OOOOQ0;
O0QCQQOOQ0:=O0QQQQOOQ0(OOOCQQOOQ0);
if OO00COOOQ0 then begin
OCOCQQOOQ0:=OOQCOQ0OQ0;
OQOCQQOOQ0:=O0QCQQOOQ0.OO0000QOQ0;
O0OCQQOOQ0:=Encoding.ASCII.GetBytes('DSS2');
end
else begin
OCOCQQOOQ0:=O0QCOQ0OQ0;
OQOCQQOOQ0:=O0QCQQOOQ0.OQ0000QOQ0;
O0OCQQOOQ0:=Encoding.ASCII.GetBytes('DSS1');
end;
SetLength(Result,OQOCQQOOQ0);
Result[0]:=OCOCQQOOQ0;
Result[1]:=2;
Result[2]:=0;
Result[3]:=0;
O0QO0QQOQ0.O0CO0QQOQ0(OO00OQ0OQ0,Result,4);
Buffer.BlockCopy(O0OCQQOOQ0,0,Result,8,4);
O0QO0QQOQ0.O0CO0QQOQ0(OOOCQQOOQ0,Result,12);
O0Q0OQ0OQ0(Result,O0QCQQOOQ0.OOQC00QOQ0,O0QCQQOOQ0.OQ0C00QOQ0,OQQOOOOOQ0.OQ0OO0QOQ0.GetBytesLE);
O0Q0OQ0OQ0(Result,O0QCQQOOQ0.OQQC00QOQ0,O0QCQQOOQ0.OC0C00QOQ0,OQQOOOOOQ0.OC0OO0QOQ0.GetBytesLE);
O0Q0OQ0OQ0(Result,O0QCQQOOQ0.OCQC00QOQ0,O0QCQQOOQ0.O0OC00QOQ0,OQQOOOOOQ0.OO0OO0QOQ0.GetBytesLE);
if OO00COOOQ0 then begin
O0Q0OQ0OQ0(Result,O0QCQQOOQ0.O0CC00QOQ0,O0QCQQOOQ0.OOOC00QOQ0,OQQOOOOOQ0.O00OO0QOQ0.GetBytesLE);
O0QO0QQOQ0.O0CO0QQOQ0($FFFFFFFF,Result,O0QCQQOOQ0.OOCC00QOQ0);
FillChar(Result[O0QCQQOOQ0.OCCC00QOQ0],O0QCQQOOQ0.O0QC00QOQ0,0);
end
else begin
O0Q0OQ0OQ0(Result,O0QCQQOOQ0.O0CC00QOQ0,O0QCQQOOQ0.OQOC00QOQ0,OQQOOOOOQ0.O0OOO0QOQ0.GetBytesLE);
O0QO0QQOQ0.O0CO0QQOQ0($FFFFFFFF,Result,O0QCQQOOQ0.OQCC00QOQ0);
FillChar(Result[O0QCQQOOQ0.O00000QOQ0],O0QCQQOOQ0.O0QC00QOQ0,0);
end;
end;
{$ENDIF MSWINDOWS}
procedure OOOCQCOOQ0.O0CC0OOOQ0(const O0OQCCOOQ0:string;const OOCC0OOOQ0:boolean;const OQCC0OOOQ0:string;const OCCC0OOOQ0:OQO0OQQOQ0=OQQCOQQOQ0;const O0000OOOQ0:OCC000QOQ0=OOQ000QOQ0;const OO000OOOQ0:string='');
var
OQOQCCOOQ0:TFileStream;
begin
OQOQCCOOQ0:=TFileStream.Create(O0OQCCOOQ0,fmCreate);
try
O0CC0OOOQ0(OQOQCCOOQ0,OOCC0OOOQ0,OQCC0OOOQ0,OCCC0OOOQ0,O0000OOOQ0,OO000OOOQ0);
finally
OQOQCCOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.O0CC0OOOQ0(OQOQCCOOQ0:TStream;const OOCC0OOOQ0:boolean;const OQCC0OOOQ0:string;const OCCC0OOOQ0:OQO0OQQOQ0=OQQCOQQOQ0;const O0000OOOQ0:OCC000QOQ0=OOQ000QOQ0;const OO000OOOQ0:string='');
procedure OQ000OOOQ0(var OC000OOOQ0:TBytes);
var
O0O00OOOQ0:TBytes;
OOO00OOOQ0:TSymmetricAlgorithm;
OQO00OOOQ0:TBytes;
OCO00OOOQ0,O0Q00OOOQ0,OOQ00OOOQ0:integer;
OQQ00OOOQ0,OCQ00OOOQ0:string;
begin
case OCCC0OOOQ0 of
OQQCOQQOQ0:
OQQ00OOOQ0:=PEM_3DESCBC_ALG;
O0CCOQQOQ0:
OQQ00OOOQ0:=PEM_AES128CBC_ALG;
OOCCOQQOQ0:
OQQ00OOOQ0:=PEM_AES192CBC_ALG;
OQCCOQQOQ0:
OQQ00OOOQ0:=PEM_AES256CBC_ALG;
OQ00OQQOQ0:
OQQ00OOOQ0:=PEM_AES128CTR_ALG;
OC00OQQOQ0:
OQQ00OOOQ0:=PEM_AES192CTR_ALG;
O0O0OQQOQ0:
OQQ00OOOQ0:=PEM_AES256CTR_ALG;
else
raise EScError.Create(seCipherNotSupported);
end;
OCQ00OOOQ0:=PEM_INFO_LINE+OQQ00OOOQ0+',';
OCC00QQOQ0.O0OO0QQOQ0(OQOQCCOOQ0,PEM_PROC_TYPE_LINE);
OQOQCCOOQ0.WriteBuffer(Encoding.ASCII.GetBytes(OCQ00OOOQ0)[0],Length(OCQ00OOOQ0));
OCO00OOOQ0:=Length(OC000OOOQ0);
OOQ00OOOQ0:=OOO0O0O0Q0.O0OOO0O0Q0(OCCC0OOOQ0);
O0Q00OOOQ0:=OCO00OOOQ0 mod OOQ00OOOQ0;
if O0Q00OOOQ0>0 then begin
O0Q00OOOQ0:=OOQ00OOOQ0-O0Q00OOOQ0;
if O0Q00OOOQ0>0 then begin
SetLength(OC000OOOQ0,OCO00OOOQ0+O0Q00OOOQ0);
System.FillChar(OC000OOOQ0[OCO00OOOQ0],O0Q00OOOQ0,O0Q00OOOQ0);
end;
end;
SetLength(OQO00OOOQ0,OOQ00OOOQ0);
O00OQC0OQ0.Random(OQO00OOOQ0,0,Length(OQO00OOOQ0));
OCC00QQOQ0.O0OO0QQOQ0(OQOQCCOOQ0,OQ00CQQOQ0(OQO00OOOQ0));
OCC00QQOQ0.O0OO0QQOQ0(OQOQCCOOQ0,'');
O0O00OOOQ0:=OCCQ0QOOQ0(OQCC0OOOQ0,OQO00OOOQ0,OOO0O0O0Q0.OQ0OO0O0Q0(OCCC0OOOQ0),1,False);
OOO00OOOQ0:=OOO0O0O0Q0.OQO0O0O0Q0(OCCC0OOOQ0,O0O00OOOQ0,OQO00OOOQ0);
OOO00OOOQ0.CreateEncryptor.TransformBlock(OC000OOOQ0,0,Length(OC000OOOQ0));
end;
var
O0C00OOOQ0,OOC00OOOQ0:string;
OQC00OOOQ0:O00COOQOQ0;
OCC00OOOQ0:TBytes;
O00O0OOOQ0:integer;
OO0O0OOOQ0:integer;
begin
if not OQCCCOOOQ0 then
raise EScError.Create(seKeyNotReady);
O00O0OOOQ0:=OQOQCCOOQ0.Position;
if OOCC0OOOQ0 then begin
if not(O0000OOOQ0 in[OOQ000QOQ0,OOC000QOQ0,OQC000QOQ0])then
raise EScError.Create(seNotCompatibleFormatWithPublicKeyOnly);
if OQCC0OOOQ0<>''then
raise EScError.Create(seNotCompatibleFormatWithPassphrase);
end
else
if not OO00COOOQ0 then
raise EScError.Create(seKeyNotPrivate);
if(OQCC0OOOQ0<>'')and(O0000OOOQ0 in[OQQ000QOQ0,OCQ000QOQ0])then
raise EScError.Create(seNotCompatibleFormatWithPassphrase);
if(OO000OOOQ0<>'')and(O0000OOOQ0<>OOC000QOQ0)and not OOCC0OOOQ0 then
raise EScError.Create(seNotCompatibleFormatWithComment);
SetLength(OCC00OOOQ0,0);
OQC00OOOQ0:=O00COOQOQ0.Create;
try
case O0000OOOQ0 of
OOQ000QOQ0,OQC000QOQ0:begin
if OOCC0OOOQ0 then begin
if O0000OOOQ0=OQC000QOQ0 then begin
if O0QCQCOOQ0=O0COOQQOQ0 then begin
O0C00OOOQ0:=PKCS1_RSA_PUB_HEADER;
OOC00OOOQ0:=PKCS1_RSA_PUB_FOOTER;
end
else begin
O0C00OOOQ0:=PKCS1_DSA_PUB_HEADER;
OOC00OOOQ0:=PKCS1_DSA_PUB_FOOTER;
end;
OCC00OOOQ0:=OQ0CCQOOQ0(True);
end
else begin
OOOCCQOOQ0(OQC00OOOQ0);
OOQQ0QOOQ0(OQOQCCOOQ0,OQC00OOOQ0.O0QCQQQOQ0,OO000OOOQ0);
Exit;
end;
end
else begin
if O0QCQCOOQ0=O0COOQQOQ0 then begin
O0C00OOOQ0:=PKCS1_RSA_PRIV_HEADER;
OOC00OOOQ0:=PKCS1_RSA_PRIV_FOOTER;
end
else begin
O0C00OOOQ0:=PKCS1_DSA_PRIV_HEADER;
OOC00OOOQ0:=PKCS1_DSA_PRIV_FOOTER;
end;
OCC00OOOQ0:=OQ0CCQOOQ0(False);
if OQCC0OOOQ0<>''then begin
OCC00QQOQ0.O0OO0QQOQ0(OQOQCCOOQ0,O0C00OOOQ0);
OQ000OOOQ0(OCC00OOOQ0);
end;
end;
end;
OQQ000QOQ0,OCQ000QOQ0:begin
O0C00OOOQ0:=PKCS8_HEADER;
OOC00OOOQ0:=PKCS8_FOOTER;
OCC00OOOQ0:=OCOCCQOOQ0;
end;
O0C000QOQ0:begin
O0C00OOOQ0:=PKCS8_ENC_HEADER;
OOC00OOOQ0:=PKCS8_ENC_FOOTER;
OCC00OOOQ0:=OOQCCQOOQ0(OQCC0OOOQ0,OCCC0OOOQ0);
end;
OOC000QOQ0:begin
if OOCC0OOOQ0 then begin
O0C00OOOQ0:=IETF_PUB_HEADER;
OOC00OOOQ0:=IETF_PUB_FOOTER;
end
else begin
O0C00OOOQ0:=IETF_PRIV_HEADER;
OOC00OOOQ0:=IETF_PRIV_FOOTER;
end;
if OOCC0OOOQ0 then
O0OOCQOOQ0(OQC00OOOQ0)
else begin
if(OQCC0OOOQ0<>'')and(OCCC0OOOQ0<>OQQCOQQOQ0)then
raise EScError.Create(seCipherNotSupported);
OCO0CQOOQ0(OQC00OOOQ0,OQCC0OOOQ0);
end;
OCC00OOOQ0:=OQC00OOOQ0.O0QCQQQOQ0;
end;
else
Assert(False);
end;
finally
OQC00OOOQ0.Free;
end;
Assert(Length(OCC00OOOQ0)>0);
if O0000OOOQ0=OQQ000QOQ0 then begin
OQOQCCOOQ0.WriteBuffer(OCC00OOOQ0[0],Length(OCC00OOOQ0));
end
else begin
if OQOQCCOOQ0.Position=O00O0OOOQ0 then
OCC00QQOQ0.O0OO0QQOQ0(OQOQCCOOQ0,O0C00OOOQ0);
if(O0000OOOQ0=OOC000QOQ0)and not OOCC0OOOQ0 then
OO0O0OOOQ0:=70
else
OO0O0OOOQ0:=64;
if OO000OOOQ0<>''then
O0CQOQ0OQ0(OQOQCCOOQ0,Encoding.ASCII.GetBytes('Comment: '+OO000OOOQ0),OO0O0OOOQ0,True);
O0CQOQ0OQ0(OQOQCCOOQ0,TBase64.Encode(OCC00OOOQ0),OO0O0OOOQ0,False);
OCC00QQOQ0.O0OO0QQOQ0(OQOQCCOOQ0,OOC00OOOQ0);
end;
end;
procedure OOOCQCOOQ0.OOCQ0OOOQ0(const OQCQ0OOOQ0:TBytes);
begin
OQCCCOOOQ0:=False;
OQOOCQOOQ0(OQCQ0OOOQ0);
end;
procedure OOOCQCOOQ0.OCOQ0OOOQ0(const O0QQ0OOOQ0:TBytes;
const OOQQ0OOOQ0:OCC000QOQ0;const OQQQ0OOOQ0:OOCOOQQOQ0;const OCQQ0OOOQ0:boolean);
begin
OQCCCOOOQ0:=False;
case integer(OOQQ0OOOQ0)of
integer(O0OO00QOQ0):
OQOOCQOOQ0(O0QQ0OOOQ0);
integer(OOQ000QOQ0):
O0C00QOOQ0(O0QQ0OOOQ0,OQQQ0OOOQ0,OCQQ0OOOQ0);
integer(OCQ000QOQ0):
OOOO0QOOQ0(O0QQ0OOOQ0);
{$IFNDEF MSWINDOWS}
integer(OC0O00QOQ0):
OQCO00O0Q0(O0QQ0OOOQ0,OCQQ0OOOQ0);
{$ENDIF}
else
raise EScError.Create(seWrongDataFormat);
end;
if not OQQCQCOOQ0 then
O000QCOOQ0;
OQQCQCOOQ0:=True;
end;
function OOOCQCOOQ0.O0CQ0OOOQ0:TBytes;
begin
if not OQCCCOOOQ0 then
raise EScError.Create(seKeyNotReady);
SetLength(Result,0);
{$IFDEF MSWINDOWS}
if O0QCQCOOQ0=O0COOQQOQ0 then
Result:=OOCQQQOOQ0
else
Result:=OC0CQQOOQ0;
{$ELSE}
Result:=OQ0CCQOOQ0(False);
{$ENDIF}
end;
class function OOOCQCOOQ0.OOQCQQOOQ0(const OQQCQQOOQ0:TBytes;OCQCQQOOQ0:integer;O0CCQQOOQ0:O00OOQQOQ0):TBytes;
var
OOCCQQOOQ0:THashAlgorithm;
OQCCQQOOQ0,OCCCQQOOQ0,O000QQOOQ0,OO00QQOOQ0:integer;
OQ00QQOOQ0,OC00QQOOQ0:TBytes;
begin
Result:=nil;
OOCCQQOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(O0CCQQOOQ0);
try
O000QQOOQ0:=Length(OQQCQQOOQ0);
SetLength(OQ00QQOOQ0,O000QQOOQ0+4);
Move(OQQCQQOOQ0[0],OQ00QQOOQ0[0],O000QQOOQ0);
SetLength(OC00QQOOQ0,0);
OCCCQQOOQ0:=OOCCQQOOQ0.HashSize;
OQCCQQOOQ0:=0;
OO00QQOOQ0:=0;
while OQCCQQOOQ0<OCQCQQOOQ0 do begin
O0QO0QQOQ0.OC0QCQQOQ0(OO00QQOOQ0,OQ00QQOOQ0,O000QQOOQ0);
OC00QQOOQ0:=OOCCQQOOQ0.ComputeHash(OQ00QQOOQ0);
if Result=nil then
Result:=OC00QQOOQ0
else begin
SetLength(Result,OQCCQQOOQ0+OCCCQQOOQ0);
Move(OC00QQOOQ0[0],Result[OQCCQQOOQ0],OCCCQQOOQ0);
end;
Inc(OQCCQQOOQ0,OCCCQQOOQ0);
Inc(OO00QQOOQ0);
end;
SetLength(Result,OCQCQQOOQ0);
finally
OOCCQQOOQ0.Free;
end;
end;
function OOOCQCOOQ0.O0O0QQOOQ0(const OOO0QQOOQ0:TBytes;OQO0QQOOQ0:O00OOQQOQ0;OCO0QQOOQ0:O0Q000QOQ0):TBytes;
const
O0Q0QQOOQ0:array[1..94]of byte=
(140,167,127,230,110,211,237,131,96,243,84,123,28,146,181,60,106,68,89,227,46,130,29,86,32,187,161,168,15,6,183,24,199,167,219,12,110,103,2,50,144,87,81,226,118,35,203,194,40,190,73,10,158,113,32,160,219,3,228,239,153,48,46,125,219,50,146,100,158,38,42,204,70,88,253,81,161,91,239,137,224,185,19,7,183,242,143,2,85,27,60,151,207,85);
var
OOQ0QQOOQ0,OQQ0QQOOQ0:integer;
OCQ0QQOOQ0,O0C0QQOOQ0,OOC0QQOOQ0:integer;
OQC0QQOOQ0:integer;
OCC0QQOOQ0:THashAlgorithm;
O00OQQOOQ0:integer;
OO0OQQOOQ0:PByteArray;
OQ0OQQOOQ0,OC0OQQOOQ0:TBytes;
O0OOQQOOQ0,OOOOQQOOQ0:TBytes;
OQOOQQOOQ0,OCOOQQOOQ0,O0QOQQOOQ0,OOQOQQOOQ0:TBytes;
OQQOQQOOQ0:byte;
OCQOQQOOQ0:integer;
begin
OCQ0QQOOQ0:=O0Q0OOOOQ0;
SetLength(OC0OQQOOQ0,0);
case OCO0QQOOQ0 of
OC0000QOQ0:begin
if OQO0QQOOQ0=OCO0OQQOQ0 then
OQ0OQQOOQ0:=OOO0QQOOQ0
else begin
OCC0QQOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OQO0QQOOQ0);
try
O0C0QQOOQ0:=OCC0QQOOQ0.HashSize;
OC0OQQOOQ0:=OCC0QQOOQ0.ComputeHash(OOO0QQOOQ0);
OCO0OQOOQ0(OQO0QQOOQ0,OO0OQQOOQ0,O00OQQOOQ0);
SetLength(OQ0OQQOOQ0,O00OQQOOQ0+O0C0QQOOQ0);
if OO0OQQOOQ0<>nil then
Move(OO0OQQOOQ0^,OQ0OQQOOQ0[0],O00OQQOOQ0);
Move(OC0OQQOOQ0[0],OQ0OQQOOQ0[O00OQQOOQ0],O0C0QQOOQ0);
finally
OCC0QQOOQ0.Free;
end;
end;
OOQ0QQOOQ0:=Length(OQ0OQQOOQ0);
OQQ0QQOOQ0:=OCQ0QQOOQ0-OOQ0QQOOQ0;
if OQQ0QQOOQ0<11 then
raise EScError.CreateFmt(SErrorEncryptingData,[SMessageTooLong],seErrorEncryptingData);
SetLength(Result,OCQ0QQOOQ0);
Result[0]:=0;
Result[1]:=1;
Result[OQQ0QQOOQ0-1]:=0;
Move(OQ0OQQOOQ0[0],Result[OQQ0QQOOQ0],OOQ0QQOOQ0);
FillChar(Result[2],OQQ0QQOOQ0-3,$FF);
end;
O0O000QOQ0:begin
OOQ0QQOOQ0:=Length(OOO0QQOOQ0);
OQQ0QQOOQ0:=OCQ0QQOOQ0-OOQ0QQOOQ0;
if OQQ0QQOOQ0<11 then
raise EScError.CreateFmt(SErrorEncryptingData,[SMessageTooLong],seErrorEncryptingData);
SetLength(Result,OCQ0QQOOQ0);
Result[0]:=0;
Result[1]:=2;
Result[OQQ0QQOOQ0-1]:=0;
Move(OOO0QQOOQ0[0],Result[OQQ0QQOOQ0],OOQ0QQOOQ0);
O00OQC0OQ0.Random(@Result[2],OQQ0QQOOQ0-3);
for OCQOQQOOQ0:=2 to OQQ0QQOOQ0-2 do
while Result[OCQOQQOOQ0]=0 do
O00OQC0OQ0.Random(@Result[OCQOQQOOQ0],1);
end;
OOO000QOQ0:begin
OOQ0QQOOQ0:=Length(OOO0QQOOQ0);
OQQ0QQOOQ0:=OCQ0QQOOQ0-OOQ0QQOOQ0;
if OQQ0QQOOQ0<42 then
raise EScError.CreateFmt(SErrorEncryptingData,[SMessageTooLong],seErrorEncryptingData);
if OQO0QQOOQ0=OCO0OQQOQ0 then
O0C0QQOOQ0:=0
else begin
OCC0QQOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OQO0QQOOQ0);
try
O0C0QQOOQ0:=OCC0QQOOQ0.HashSize;
if O0CCQCOOQ0=nil then
O0CCQCOOQ0:=OCC0QQOOQ0.ComputeHash(nil);
finally
OCC0QQOOQ0.Free;
end;
end;
OOC0QQOOQ0:=OCQ0QQOOQ0-O0C0QQOOQ0-1;
SetLength(OOQOQQOOQ0,OOC0QQOOQ0);
Move(O0CCQCOOQ0[0],OOQOQQOOQ0[0],O0C0QQOOQ0);
FillChar(OOQOQQOOQ0[O0C0QQOOQ0],Length(OOQOQQOOQ0)-OOQ0QQOOQ0-O0C0QQOOQ0-1,0);
OOQOQQOOQ0[Length(OOQOQQOOQ0)-OOQ0QQOOQ0-1]:=1;
Move(OOO0QQOOQ0[0],OOQOQQOOQ0[Length(OOQOQQOOQ0)-OOQ0QQOOQ0],OOQ0QQOOQ0);
SetLength(O0QOQQOOQ0,O0C0QQOOQ0);
O00OQC0OQ0.Random(@O0QOQQOOQ0[0],O0C0QQOOQ0);
SetLength(OCOOQQOOQ0,0);
OCOOQQOOQ0:=OOQCQQOOQ0(O0QOQQOOQ0,OOC0QQOOQ0,OQCCQCOOQ0.OQCQQCOOQ0);
SetLength(OOOOQQOOQ0,OOC0QQOOQ0);
for OCQOQQOOQ0:=0 to OOC0QQOOQ0-1 do
OOOOQQOOQ0[OCQOQQOOQ0]:=OOQOQQOOQ0[OCQOQQOOQ0]xor OCOOQQOOQ0[OCQOQQOOQ0];
SetLength(OQOOQQOOQ0,0);
OQOOQQOOQ0:=OOQCQQOOQ0(OOOOQQOOQ0,O0C0QQOOQ0,OQCCQCOOQ0.OQCQQCOOQ0);
SetLength(O0OOQQOOQ0,O0C0QQOOQ0);
for OCQOQQOOQ0:=0 to O0C0QQOOQ0-1 do
O0OOQQOOQ0[OCQOQQOOQ0]:=O0QOQQOOQ0[OCQOQQOOQ0]xor OQOOQQOOQ0[OCQOQQOOQ0];
SetLength(Result,OCQ0QQOOQ0);
Result[0]:=0;
Move(O0OOQQOOQ0[0],Result[1],O0C0QQOOQ0);
Move(OOOOQQOOQ0[0],Result[1+O0C0QQOOQ0],OOC0QQOOQ0);
end;
OQO000QOQ0:begin
OQC0QQOOQ0:=OCQOOOOOQ0.OOCOO0QOQ0.BitCount-1;
OCC0QQOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OQO0QQOOQ0);
try
O0C0QQOOQ0:=OCC0QQOOQ0.HashSize;
if OCQ0QQOOQ0<O0C0QQOOQ0+OOCCQCOOQ0.OOCOCCOOQ0+2 then
raise EScError.CreateFmt(SErrorEncryptingData,[SInvalidSaltLength],seErrorEncryptingData);
if OOCCQCOOQ0.OOCOCCOOQ0>0 then begin
SetLength(O0QOQQOOQ0,OOCCQCOOQ0.OOCOCCOOQ0);
O00OQC0OQ0.Random(@O0QOQQOOQ0[0],OOCCQCOOQ0.OOCOCCOOQ0);
Move(O0Q0QQOOQ0[1],O0QOQQOOQ0[0],OOCCQCOOQ0.OOCOCCOOQ0);
end;
OC0OQQOOQ0:=OCC0QQOOQ0.ComputeHash(OOO0QQOOQ0);
SetLength(OQ0OQQOOQ0,O0C0QQOOQ0+OOCCQCOOQ0.OOCOCCOOQ0+8);
FillChar(OQ0OQQOOQ0[0],8,0);
Move(OC0OQQOOQ0[0],OQ0OQQOOQ0[8],O0C0QQOOQ0);
if OOCCQCOOQ0.OOCOCCOOQ0>0 then
Move(O0QOQQOOQ0[0],OQ0OQQOOQ0[8+O0C0QQOOQ0],OOCCQCOOQ0.OOCOCCOOQ0);
OC0OQQOOQ0:=OCC0QQOOQ0.ComputeHash(OQ0OQQOOQ0);
OQQ0QQOOQ0:=OCQ0QQOOQ0-OOCCQCOOQ0.OOCOCCOOQ0-O0C0QQOOQ0-2;
OOC0QQOOQ0:=OQQ0QQOOQ0+OOCCQCOOQ0.OOCOCCOOQ0+1;
SetLength(OOQOQQOOQ0,OOC0QQOOQ0);
FillChar(OOQOQQOOQ0[0],OQQ0QQOOQ0,0);
OOQOQQOOQ0[OQQ0QQOOQ0]:=1;
if OOCCQCOOQ0.OOCOCCOOQ0>0 then
Move(O0QOQQOOQ0[0],OOQOQQOOQ0[OQQ0QQOOQ0+1],OOCCQCOOQ0.OOCOCCOOQ0);
OCOOQQOOQ0:=OOQCQQOOQ0(OC0OQQOOQ0,OOC0QQOOQ0,OOCCQCOOQ0.O0COCCOOQ0);
SetLength(OOOOQQOOQ0,OOC0QQOOQ0);
for OCQOQQOOQ0:=0 to OOC0QQOOQ0-1 do
OOOOQQOOQ0[OCQOQQOOQ0]:=OOQOQQOOQ0[OCQOQQOOQ0]xor OCOOQQOOQ0[OCQOQQOOQ0];
for OCQOQQOOQ0:=0 to(OCQ0QQOOQ0*8-OQC0QQOOQ0)-1 do begin
OQQOQQOOQ0:=$7F shr OCQOQQOOQ0;
OOOOQQOOQ0[0]:=OOOOQQOOQ0[0]and OQQOQQOOQ0;
end;
SetLength(Result,OCQ0QQOOQ0);
Move(OOOOQQOOQ0[0],Result[0],OOC0QQOOQ0);
Move(OC0OQQOOQ0[0],Result[OOC0QQOOQ0],O0C0QQOOQ0);
Result[OCQ0QQOOQ0-1]:=$bc;
finally
OCC0QQOOQ0.Free;
end;
end;
OCO000QOQ0:begin
OOQ0QQOOQ0:=Length(OOO0QQOOQ0);
if OOQ0QQOOQ0<>OCQ0QQOOQ0 then
raise EScError.CreateFmt(SErrorEncryptingData,[SInvalidLength],seErrorEncryptingData);
Result:=OOO0QQOOQ0;
end;
else
raise EScError.Create(seInvalidInputArgs);
end;
end;
function OOOCQCOOQ0.O0COQQOOQ0(const OOCOQQOOQ0,OQCOQQOOQ0:TBytes;OCCOQQOOQ0:O00OOQQOQ0;O00QOOOOQ0:O0Q000QOQ0):boolean;
var
OO0QOOOOQ0:integer;
OQ0QOOOOQ0:THashAlgorithm;
OC0QOOOOQ0:integer;
O0OQOOOOQ0:PByteArray;
OOOQOOOOQ0,OQOQOOOOQ0,OCOQOOOOQ0:TBytes;
O0QQOOOOQ0:TBytes;
OOQQOOOOQ0,OQQQOOOOQ0:TBytes;
OCQQOOOOQ0,O0CQOOOOQ0:integer;
OOCQOOOOQ0:integer;
OQCQOOOOQ0:byte;
OCCQOOOOQ0:integer;
begin
Result:=False;
SetLength(OCOQOOOOQ0,0);
OO0QOOOOQ0:=Length(OQCOQQOOQ0);
case O00QOOOOQ0 of
OC0000QOQ0:begin
if(OO0QOOOOQ0<=11)or(OQCOQQOOQ0[0]<>0)or(OQCOQQOOQ0[1]<>1)then
raise EScError.Create(seIPCorruptData);
OCCQOOOOQ0:=2;
while OCCQOOOOQ0<OO0QOOOOQ0 do begin
if OQCOQQOOQ0[OCCQOOOOQ0]=0 then
break;
if OQCOQQOOQ0[OCCQOOOOQ0]<>$FF then
raise EScError.Create(seIPCorruptData);
Inc(OCCQOOOOQ0);
end;
if OCCQOOOOQ0=OO0QOOOOQ0 then
raise EScError.Create(seIPCorruptData);
Inc(OCCQOOOOQ0);
SetLength(OQOQOOOOQ0,OO0QOOOOQ0-OCCQOOOOQ0);
Move(OQCOQQOOQ0[OCCQOOOOQ0],OQOQOOOOQ0[0],Length(OQOQOOOOQ0));
if OCCOQQOOQ0=OCO0OQQOQ0 then
OCOQOOOOQ0:=OOCOQQOOQ0
else begin
OQ0QOOOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OCCOQQOOQ0);
try
OCOQOOOOQ0:=OQ0QOOOOQ0.ComputeHash(OOCOQQOOQ0);
finally
OQ0QOOOOQ0.Free;
end;
end;
OCO0OQOOQ0(OCCOQQOOQ0,O0OQOOOOQ0,OC0QOOOOQ0);
if Length(OQOQOOOOQ0)<>(OC0QOOOOQ0+Length(OCOQOOOOQ0))then
Exit
else begin
if O0OQOOOOQ0<>nil then
if MemCompare(O0OQOOOOQ0,@OQOQOOOOQ0[0],OC0QOOOOQ0)<>0 then
Exit;
if MemCompare(@OCOQOOOOQ0[0],@OQOQOOOOQ0[OC0QOOOOQ0],Length(OCOQOOOOQ0))<>0 then
Exit;
end;
Result:=True;
end;
OQO000QOQ0:begin
OQ0QOOOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OCCOQQOOQ0);
try
OCQQOOOOQ0:=OQ0QOOOOQ0.HashSize;
OOCQOOOOQ0:=OCQOOOOOQ0.OOCOO0QOQ0.BitCount-1;
if OO0QOOOOQ0<OCQQOOOOQ0+OOCCQCOOQ0.OOCOCCOOQ0+2 then
raise EScError.Create(seIPCorruptData);
if OQCOQQOOQ0[OO0QOOOOQ0-1]<>$bc then
Exit;
O0CQOOOOQ0:=OO0QOOOOQ0-OCQQOOOOQ0-1;
SetLength(O0QQOOOOQ0,O0CQOOOOQ0);
Move(OQCOQQOOQ0[0],O0QQOOOOQ0[0],O0CQOOOOQ0);
SetLength(OQOQOOOOQ0,OCQQOOOOQ0);
Move(OQCOQQOOQ0[O0CQOOOOQ0],OQOQOOOOQ0[0],OCQQOOOOQ0);
for OCCQOOOOQ0:=0 to(OO0QOOOOQ0*8-OOCQOOOOQ0)-1 do begin
OQCQOOOOQ0:=128 shr OCCQOOOOQ0;
if(O0QQOOOOQ0[0]and OQCQOOOOQ0)<>0 then
Exit;
end;
SetLength(OOQQOOOOQ0,0);
OOQQOOOOQ0:=OOQCQQOOQ0(OQOQOOOOQ0,O0CQOOOOQ0,OOCCQCOOQ0.O0COCCOOQ0);
SetLength(OQQQOOOOQ0,O0CQOOOOQ0);
for OCCQOOOOQ0:=0 to O0CQOOOOQ0-1 do
OQQQOOOOQ0[OCCQOOOOQ0]:=O0QQOOOOQ0[OCCQOOOOQ0]xor OOQQOOOOQ0[OCCQOOOOQ0];
for OCCQOOOOQ0:=0 to(OO0QOOOOQ0*8-OOCQOOOOQ0)-1 do begin
OQCQOOOOQ0:=$7F shr OCCQOOOOQ0;
OQQQOOOOQ0[0]:=OQQQOOOOQ0[0]and OQCQOOOOQ0;
end;
for OCCQOOOOQ0:=0 to OO0QOOOOQ0-OCQQOOOOQ0-OOCCQCOOQ0.OOCOCCOOQ0-3 do begin
if OQQQOOOOQ0[OCCQOOOOQ0]<>0 then
Exit;
end;
if OQQQOOOOQ0[OO0QOOOOQ0-OCQQOOOOQ0-OOCCQCOOQ0.OOCOCCOOQ0-2]<>1 then
Exit;
OCOQOOOOQ0:=OQ0QOOOOQ0.ComputeHash(OOCOQQOOQ0);
SetLength(OOOQOOOOQ0,OCQQOOOOQ0+OOCCQCOOQ0.OOCOCCOOQ0+8);
FillChar(OOOQOOOOQ0[0],8,0);
Move(OCOQOOOOQ0[0],OOOQOOOOQ0[8],OCQQOOOOQ0);
if OOCCQCOOQ0.OOCOCCOOQ0>0 then
Move(OQQQOOOOQ0[1],OOOQOOOOQ0[8+OCQQOOOOQ0],OOCCQCOOQ0.OOCOCCOOQ0);
OCOQOOOOQ0:=OQ0QOOOOQ0.ComputeHash(OOOQOOOOQ0);
if MemCompare(@OQOQOOOOQ0[0],@OCOQOOOOQ0[0],OCQQOOOOQ0)<>0 then
Exit;
Result:=True;
finally
OQ0QOOOOQ0.Free;
end;
end;
OCO000QOQ0:begin
Result:=(Length(OOCOQQOOQ0)=OO0QOOOOQ0)and(MemCompare(@OOCOQQOOQ0[0],@OQCOQQOOQ0[0],OO0QOOOOQ0)=0);
end;
else
raise EScError.Create(seInvalidInputArgs);
end;
end;
function OOOCQCOOQ0.O00COOOOQ0(const OO0COOOOQ0:TBytes;OQ0COOOOQ0:O00OOQQOQ0;OC0COOOOQ0:O0Q000QOQ0):TBytes;
var
O0OCOOOOQ0:integer;
OOOCOOOOQ0:THashAlgorithm;
OQOCOOOOQ0,OCOCOOOOQ0:TBytes;
O0QCOOOOQ0,OOQCOOOOQ0,OQQCOOOOQ0,OCQCOOOOQ0:TBytes;
O0CCOOOOQ0,OOCCOOOOQ0:integer;
OQCCOOOOQ0:integer;
begin
O0OCOOOOQ0:=Length(OO0COOOOQ0);
case OC0COOOOQ0 of
O0O000QOQ0:begin
if(O0OCOOOOQ0<=11)or(OO0COOOOQ0[0]<>0)or(OO0COOOOQ0[1]<>2)then
raise EScError.Create(seIPCorruptData);
OQCCOOOOQ0:=2;
while OQCCOOOOQ0<O0OCOOOOQ0 do begin
if OO0COOOOQ0[OQCCOOOOQ0]=0 then
break;
Inc(OQCCOOOOQ0);
end;
if OQCCOOOOQ0=O0OCOOOOQ0 then
raise EScError.Create(seIPCorruptData);
Inc(OQCCOOOOQ0);
SetLength(Result,O0OCOOOOQ0-OQCCOOOOQ0);
Move(OO0COOOOQ0[OQCCOOOOQ0],Result[0],Length(Result));
end;
OOO000QOQ0:begin
if(O0OCOOOOQ0<=42)or(OO0COOOOQ0[0]<>0)then
raise EScError.Create(seIPCorruptData);
OOOCOOOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OQ0COOOOQ0);
try
if O0CCQCOOQ0=nil then
O0CCQCOOQ0:=OOOCOOOOQ0.ComputeHash(nil);
O0CCOOOOQ0:=OOOCOOOOQ0.HashSize;
OOCCOOOOQ0:=O0OCOOOOQ0-O0CCOOOOQ0-1;
SetLength(OQOCOOOOQ0,O0CCOOOOQ0);
Move(OO0COOOOQ0[1],OQOCOOOOQ0[0],O0CCOOOOQ0);
SetLength(OCOCOOOOQ0,OOCCOOOOQ0);
Move(OO0COOOOQ0[1+Length(OQOCOOOOQ0)],OCOCOOOOQ0[0],OOCCOOOOQ0);
SetLength(O0QCOOOOQ0,0);
O0QCOOOOQ0:=OOQCQQOOQ0(OCOCOOOOQ0,O0CCOOOOQ0,OQCCQCOOQ0.OQCQQCOOQ0);
SetLength(OQQCOOOOQ0,O0CCOOOOQ0);
for OQCCOOOOQ0:=0 to O0CCOOOOQ0-1 do
OQQCOOOOQ0[OQCCOOOOQ0]:=OQOCOOOOQ0[OQCCOOOOQ0]xor O0QCOOOOQ0[OQCCOOOOQ0];
SetLength(OOQCOOOOQ0,0);
OOQCOOOOQ0:=OOQCQQOOQ0(OQQCOOOOQ0,OOCCOOOOQ0,OQCCQCOOQ0.OQCQQCOOQ0);
SetLength(OCQCOOOOQ0,OOCCOOOOQ0);
for OQCCOOOOQ0:=0 to OOCCOOOOQ0-1 do
OCQCOOOOQ0[OQCCOOOOQ0]:=OCOCOOOOQ0[OQCCOOOOQ0]xor OOQCOOOOQ0[OQCCOOOOQ0];
if(O0CCOOOOQ0>=OOCCOOOOQ0)or(MemCompare(@O0CCQCOOQ0[0],@OCQCOOOOQ0[0],O0CCOOOOQ0)<>0)then
raise EScError.Create(seIPCorruptData);
OQCCOOOOQ0:=O0CCOOOOQ0;
while OQCCOOOOQ0<OOCCOOOOQ0 do begin
if OCQCOOOOQ0[OQCCOOOOQ0]=1 then
break;
if OCQCOOOOQ0[OQCCOOOOQ0]<>0 then
raise EScError.Create(seIPCorruptData);
Inc(OQCCOOOOQ0);
end;
if OQCCOOOOQ0=OOCCOOOOQ0 then
raise EScError.Create(seIPCorruptData);
Inc(OQCCOOOOQ0);
SetLength(Result,OOCCOOOOQ0-OQCCOOOOQ0);
Move(OCQCOOOOQ0[OQCCOOOOQ0],Result[0],Length(Result));
finally
OOOCOOOOQ0.Free;
end;
end;
OCO000QOQ0:begin
Result:=OO0COOOOQ0;
end;
else
raise EScError.Create(seInvalidInputArgs);
end;
end;
function OOOCQCOOQ0.OCQCOQOOQ0(const O0CCOQOOQ0:TBytes):TBytes;
var
OOCCOQOOQ0,OQCCOQOOQ0,OCCCOQOOQ0,O000OQOOQ0,OO00OQOOQ0,OQ00OQOOQ0:TBigInteger;
begin
OO00OQOOQ0:=nil;
OQCCOQOOQ0:=nil;
OCCCOQOOQ0:=nil;
O000OQOOQ0:=nil;
OOCCOQOOQ0:=TBigInteger.Create(O0CCOQOOQ0);
try
OQCCOQOOQ0:=OOCCOQOOQ0.ModPow(OCQOOOOOQ0.OQQOO0QOQ0,OCQOOOOOQ0.OCOOO0QOQ0);
OCCCOQOOQ0:=OOCCOQOOQ0.ModPow(OCQOOOOOQ0.OCQOO0QOQ0,OCQOOOOOQ0.O0QOO0QOQ0);
O000OQOOQ0:=OQCCOQOOQ0.Minus(OCCCOQOOQ0);
if O000OQOOQ0.IsNegative then begin
OQ00OQOOQ0:=O000OQOOQ0;
O000OQOOQ0:=O000OQOOQ0.Add(OCQOOOOOQ0.OCOOO0QOQ0);
OQ00OQOOQ0.Free;
end;
OO00OQOOQ0:=OCQOOOOOQ0.OOQOO0QOQ0.Mul(O000OQOOQ0);
OQ00OQOOQ0:=OO00OQOOQ0;
OO00OQOOQ0:=OO00OQOOQ0.Mod_(OCQOOOOOQ0.OCOOO0QOQ0);
OQ00OQOOQ0.Free;
OQ00OQOOQ0:=OO00OQOOQ0;
OO00OQOOQ0:=OO00OQOOQ0.Mul(OCQOOOOOQ0.O0QOO0QOQ0);
OQ00OQOOQ0.Free;
OQ00OQOOQ0:=OO00OQOOQ0;
OO00OQOOQ0:=OO00OQOOQ0.Add(OCCCOQOOQ0);
OQ00OQOOQ0.Free;
Result:=OO00OQOOQ0.GetBytes(O0Q0OOOOQ0);
finally
OOCCOQOOQ0.Free;
OO00OQOOQ0.Free;
OQCCOQOOQ0.Free;
OCCCOQOOQ0.Free;
O000OQOOQ0.Free;
end;
end;
function OOOCQCOOQ0.OC00OQOOQ0(const O0O0OQOOQ0:TBytes):TBytes;
var
OOO0OQOOQ0,OQO0OQOOQ0:TBigInteger;
begin
OQO0OQOOQ0:=nil;
OOO0OQOOQ0:=TBigInteger.Create(O0O0OQOOQ0);
try
OQO0OQOOQ0:=OOO0OQOOQ0.ModPow(OCQOOOOOQ0.O0COO0QOQ0,OCQOOOOOQ0.OOCOO0QOQ0);
Result:=OQO0OQOOQ0.GetBytes(O0Q0OOOOQ0);
finally
OOO0OQOOQ0.Free;
OQO0OQOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.OCO0OQOOQ0(const O0Q0OQOOQ0:O00OOQQOQ0;out OOQ0OQOOQ0:PByteArray;out OQQ0OQOOQ0:integer);
begin
case O0Q0OQOOQ0 of
OCO0OQQOQ0:begin
OQQ0OQOOQ0:=0;
OOQ0OQOOQ0:=nil;
end;
OCC0OQQOQ0:begin
OQQ0OQOOQ0:=Length(MD2_ASN_ID);
OOQ0OQOOQ0:=@MD2_ASN_ID;
end;
OQC0OQQOQ0:begin
OQQ0OQOOQ0:=Length(MD4_ASN_ID);
OOQ0OQOOQ0:=@MD4_ASN_ID;
end;
OOC0OQQOQ0:begin
OQQ0OQOOQ0:=Length(MD5_ASN_ID);
OOQ0OQOOQ0:=@MD5_ASN_ID;
end;
O0Q0OQQOQ0:begin
OQQ0OQOOQ0:=Length(SHA1_ASN_ID);
OOQ0OQOOQ0:=@SHA1_ASN_ID;
end;
OOQ0OQQOQ0:begin
OQQ0OQOOQ0:=Length(SHA256_ASN_ID);
OOQ0OQOOQ0:=@SHA256_ASN_ID;
end;
OQQ0OQQOQ0:begin
OQQ0OQOOQ0:=Length(SHA512_ASN_ID);
OOQ0OQOOQ0:=@SHA512_ASN_ID;
end;
OCQ0OQQOQ0:begin
OQQ0OQOOQ0:=Length(SHA224_ASN_ID);
OOQ0OQOOQ0:=@SHA224_ASN_ID;
end;
O0C0OQQOQ0:begin
OQQ0OQOOQ0:=Length(SHA384_ASN_ID);
OOQ0OQOOQ0:=@SHA384_ASN_ID;
end;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
function OOOCQCOOQ0.O0CO0OOOQ0(const O0QQCCOOQ0:TBytes;OOQQCCOOQ0:O00OOQQOQ0=O0Q0OQQOQ0;OQQQCCOOQ0:O0Q000QOQ0=OC0000QOQ0):TBytes;
function OOCO0OOOQ0:TBytes;
var
OQCO0OOOQ0:THashAlgorithm;
OCCO0OOOQ0:TBytes;
O00QCOOOQ0,OO0QCOOOQ0,OQ0QCOOOQ0,OC0QCOOOQ0,O0OQCOOOQ0:TBigInteger;
OOOQCOOOQ0,OQOQCOOOQ0:TBytes;
begin
if OOQQCCOOQ0=OCO0OQQOQ0 then
OCCO0OOOQ0:=O0QQCCOOQ0
else begin
OQCO0OOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OOQQCCOOQ0);
try
OCCO0OOOQ0:=OQCO0OOOQ0.ComputeHash(O0QQCCOOQ0);
finally
OQCO0OOOQ0.Free;
end;
end;
O00QCOOOQ0:=nil;
OO0QCOOOQ0:=nil;
OQ0QCOOOQ0:=nil;
OC0QCOOOQ0:=nil;
try
O00QCOOOQ0:=OQQOOOOOQ0.O0OOO0QOQ0.Mod_(OQQOOOOOQ0.OC0OO0QOQ0);
OC0QCOOOQ0:=TBigInteger.Create(OCCO0OOOQ0);
OQ0QCOOOQ0:=OQQOOOOOQ0.O00OO0QOQ0.Mul(O00QCOOOQ0);
O0OQCOOOQ0:=OQ0QCOOOQ0;
OQ0QCOOOQ0:=OC0QCOOOQ0.Add(OQ0QCOOOQ0);
O0OQCOOOQ0.Free;
OO0QCOOOQ0:=OQQOOOOOQ0.O00OO0QOQ0.ModInverse(OQQOOOOOQ0.OC0OO0QOQ0);
O0OQCOOOQ0:=OO0QCOOOQ0;
OO0QCOOOQ0:=OO0QCOOOQ0.Mul(OQ0QCOOOQ0);
O0OQCOOOQ0.Free;
O0OQCOOOQ0:=OO0QCOOOQ0;
OO0QCOOOQ0:=OO0QCOOOQ0.Mod_(OQQOOOOOQ0.OC0OO0QOQ0);
O0OQCOOOQ0.Free;
OOOQCOOOQ0:=O00QCOOOQ0.GetBytes;
OQOQCOOOQ0:=OO0QCOOOQ0.GetBytes;
SetLength(Result,Length(OCCO0OOOQ0)*2);
Move(OOOQCOOOQ0[0],Result[Length(OCCO0OOOQ0)-Length(OOOQCOOOQ0)],Length(OOOQCOOOQ0));
Move(OQOQCOOOQ0[0],Result[Length(OCCO0OOOQ0)*2-Length(OQOQCOOOQ0)],Length(OQOQCOOOQ0));
finally
O00QCOOOQ0.Free;
OO0QCOOOQ0.Free;
OQ0QCOOOQ0.Free;
OC0QCOOOQ0.Free;
end;
end;
function OCOQCOOOQ0:TBytes;
var
O0QQCOOOQ0:TBytes;
begin
if not(OQQQCCOOQ0 in[OC0000QOQ0,OQO000QOQ0])then
raise EScError.Create(seImproperPaddingMode);
O0QQCOOOQ0:=O0O0QQOOQ0(O0QQCCOOQ0,OOQQCCOOQ0,OQQQCCOOQ0);
Result:=OCQCOQOOQ0(O0QQCOOOQ0);
end;
begin
O0COOOOOQ0;
if not OO00COOOQ0 then
raise EScError.Create(seCannotSignData);
if O0QCQCOOQ0=O0COOQQOQ0 then
Result:=OCOQCOOOQ0
else
Result:=OOCO0OOOQ0;
end;
function OOOCQCOOQ0.OOQQCOOOQ0(const O0CQCCOOQ0,OOCQCCOOQ0:TBytes;OQCQCCOOQ0:O00OOQQOQ0=O0Q0OQQOQ0;OCCQCCOOQ0:O0Q000QOQ0=OC0000QOQ0):boolean;
procedure OQQQCOOOQ0;
var
OCQQCOOOQ0:THashAlgorithm;
O0CQCOOOQ0:TBytes;
OOCQCOOOQ0,OQCQCOOOQ0,OCCQCOOOQ0,O00CCOOOQ0,OO0CCOOOQ0,OQ0CCOOOQ0,OC0CCOOOQ0:TBigInteger;
O0OCCOOOQ0,OOOCCOOOQ0:TBytes;
begin
if OQCQCCOOQ0=OCO0OQQOQ0 then
O0CQCOOOQ0:=O0CQCCOOQ0
else begin
OCQQCOOOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OQCQCCOOQ0);
try
O0CQCOOOQ0:=OCQQCOOOQ0.ComputeHash(O0CQCCOOQ0);
finally
OCQQCOOOQ0.Free;
end;
end;
OOCQCOOOQ0:=nil;
OQCQCOOOQ0:=nil;
OCCQCOOOQ0:=nil;
O00CCOOOQ0:=nil;
OO0CCOOOQ0:=nil;
OQ0CCOOOQ0:=nil;
try
SetLength(O0OCCOOOQ0,Length(OOCQCCOOQ0)div 2);
SetLength(OOOCCOOOQ0,Length(OOCQCCOOQ0)div 2);
Move(OOCQCCOOQ0[0],O0OCCOOOQ0[0],Length(O0OCCOOOQ0));
Move(OOCQCCOOQ0[Length(O0OCCOOOQ0)],OOOCCOOOQ0[0],Length(OOOCCOOOQ0));
OOCQCOOOQ0:=TBigInteger.Create(O0OCCOOOQ0);
OQCQCOOOQ0:=TBigInteger.Create(OOOCCOOOQ0);
OCCQCOOOQ0:=OQCQCOOOQ0.ModInverse(OQQOOOOOQ0.OC0OO0QOQ0);
O00CCOOOQ0:=TBigInteger.Create(O0CQCOOOQ0);
OC0CCOOOQ0:=O00CCOOOQ0;
O00CCOOOQ0:=O00CCOOOQ0.Mul(OCCQCOOOQ0);
OC0CCOOOQ0.Free;
OC0CCOOOQ0:=O00CCOOOQ0;
O00CCOOOQ0:=O00CCOOOQ0.Mod_(OQQOOOOOQ0.OC0OO0QOQ0);
OC0CCOOOQ0.Free;
OO0CCOOOQ0:=OOCQCOOOQ0.Mul(OCCQCOOOQ0);
OC0CCOOOQ0:=OO0CCOOOQ0;
OO0CCOOOQ0:=OO0CCOOOQ0.Mod_(OQQOOOOOQ0.OC0OO0QOQ0);
OC0CCOOOQ0.Free;
OC0CCOOOQ0:=O00CCOOOQ0;
O00CCOOOQ0:=OQQOOOOOQ0.OO0OO0QOQ0.modPow(O00CCOOOQ0,OQQOOOOOQ0.OQ0OO0QOQ0);
OC0CCOOOQ0.Free;
OC0CCOOOQ0:=OO0CCOOOQ0;
OO0CCOOOQ0:=OQQOOOOOQ0.O0OOO0QOQ0.modPow(OO0CCOOOQ0,OQQOOOOOQ0.OQ0OO0QOQ0);
OC0CCOOOQ0.Free;
OQ0CCOOOQ0:=O00CCOOOQ0.Mul(OO0CCOOOQ0);
OC0CCOOOQ0:=OQ0CCOOOQ0;
OQ0CCOOOQ0:=OQ0CCOOOQ0.Mod_(OQQOOOOOQ0.OQ0OO0QOQ0);
OC0CCOOOQ0.Free;
OC0CCOOOQ0:=OQ0CCOOOQ0;
OQ0CCOOOQ0:=OQ0CCOOOQ0.Mod_(OQQOOOOOQ0.OC0OO0QOQ0);
OC0CCOOOQ0.Free;
if OQ0CCOOOQ0.NotEqual(OOCQCOOOQ0)then
Result:=False;
finally
OOCQCOOOQ0.Free;
OQCQCOOOQ0.Free;
OCCQCOOOQ0.Free;
O00CCOOOQ0.Free;
OO0CCOOOQ0.Free;
OQ0CCOOOQ0.Free;
end;
end;
procedure OQOCCOOOQ0;
var
OCOCCOOOQ0:TBytes;
begin
if not(OCCQCCOOQ0 in[OC0000QOQ0,OQO000QOQ0])then
raise EScError.Create(seImproperPaddingMode);
OCOCCOOOQ0:=OC00OQOOQ0(OOCQCCOOQ0);
try
Result:=O0COQQOOQ0(O0CQCCOOQ0,OCOCCOOOQ0,OQCQCCOOQ0,OCCQCCOOQ0);
except
Result:=False;
Exit;
end;
end;
begin
O0COOOOOQ0;
Result:=True;
if O0QCQCOOQ0=O0COOQQOQ0 then
OQOCCOOOQ0
else
OQQQCOOOQ0;
end;
function OOOCQCOOQ0.O0QCCOOOQ0(const OO0CCCOOQ0:TBytes;OOQCCOOOQ0:O0Q000QOQ0=O0O000QOQ0):TBytes;
var
OQQCCOOOQ0:TBytes;
begin
O0COOOOOQ0;
if O0QCQCOOQ0=OCQOOQQOQ0 then
raise EScError.Create(seDSACannotEncrypt);
if not(OOQCCOOOQ0 in[OCO000QOQ0,O0O000QOQ0,OOO000QOQ0])then
raise EScError.Create(seImproperPaddingMode);
OQQCCOOOQ0:=O0O0QQOOQ0(OO0CCCOOQ0,O0Q0OQQOQ0,OOQCCOOOQ0);
Result:=OC00OQOOQ0(OQQCCOOOQ0);
end;
function OOOCQCOOQ0.OCQCCOOOQ0(const OC0CCCOOQ0:TBytes;O0CCCOOOQ0:O0Q000QOQ0=O0O000QOQ0):TBytes;
var
OOCCCOOOQ0:TBytes;
begin
O0COOOOOQ0;
if O0QCQCOOQ0=OCQOOQQOQ0 then
raise EScError.Create(seDSACannotEncrypt);
if not OO00COOOQ0 then
raise EScError.Create(seCannotDecryptData);
if not(O0CCCOOOQ0 in[OCO000QOQ0,O0O000QOQ0,OOO000QOQ0])then
raise EScError.Create(seImproperPaddingMode);
if Length(OC0CCCOOQ0)<>O0Q0OOOOQ0 then
raise EScError.CreateFmt(SErrorEncryptingData,[SInvalidLength],seErrorEncryptingData);
OOCCCOOOQ0:=OCQCOQOOQ0(OC0CCCOOQ0);
Result:=O00COOOOQ0(OOCCCOOOQ0,O0Q0OQQOQ0,O0CCCOOOQ0);
end;
function OOOCQCOOQ0.OQ0OOOOOQ0:TBytes;
var
OC0OOOOOQ0:O00COOQOQ0;
begin
O0COOOOOQ0;
OC0OOOOOQ0:=O00COOQOQ0.Create;
try
OOOCCQOOQ0(OC0OOOOOQ0);
Result:=OC0OOOOOQ0.O0QCQQQOQ0;
finally
OC0OOOOOQ0.Free;
end;
end;
procedure OOOCQCOOQ0.O0OOOOOOQ0(const OOOOOOOOQ0:TBytes);
begin
OQCCCOOOQ0:=False;
OO0O0QOOQ0(OOOOOOOOQ0);
OCCQ0OOOQ0;
end;
function OOOCQCOOQ0.OCO0OOOOQ0:OOCOOQQOQ0;
begin
Result:=O0QCQCOOQ0;
end;
function OOOCQCOOQ0.O0Q0OOOOQ0:integer;
begin
if not OQCCCOOOQ0 then
Result:=0
else
if O0QCQCOOQ0=OCQOOQQOQ0 then
Result:=((OQQOOOOOQ0.OQ0OO0QOQ0.BitCount+7)shr 3)
else
Result:=((OCQOOOOOQ0.OOCOO0QOQ0.BitCount+7)shr 3);
end;
function OOOCQCOOQ0.OOQ0OOOOQ0:integer;
begin
Result:=O0Q0OOOOQ0 shl 3;
end;
function OOOCQCOOQ0.OQQ0OOOOQ0:boolean;
begin
if not OQCCCOOOQ0 then
Result:=False
else
if O0QCQCOOQ0=OCQOOQQOQ0 then
Result:=OQQOOOOOQ0.O00OO0QOQ0<>nil
else
Result:=OCQOOOOOQ0.OQOOO0QOQ0<>nil;
end;
procedure OOOCQCOOQ0.OCQ0OOOOQ0(const OOOOOCOOQ0:boolean);
begin
if OQQCQCOOQ0<>OOOOOCOOQ0 then begin
if OOOOOCOOQ0 then begin
if OC00COOOQ0=nil then
raise EScError.Create(seStorageNoSet)
else begin
OC00COOOQ0.OQCQQ0QOQ0(Self);
if not OQQCQCOOQ0 then
raise EScError.Create(seStorageNoSet);
end;
end
else begin
OCCCQCOOQ0;
OQQCQCOOQ0:=False;
end;
end;
end;
procedure OOOCQCOOQ0.O0C0OOOOQ0(const OOC0OOOOQ0:string);
begin
if OOQCQCOOQ0<>OOC0OOOOQ0 then begin
if OC00COOOQ0<>nil then
OC00COOOQ0.O0C0COOOQ0(Self,OOC0OOOOQ0);
OOQCQCOOQ0:=OOC0OOOOQ0;
end;
end;
procedure OOOCQCOOQ0.OQC0OOOOQ0(OCC0OOOOQ0:OQO0COOOQ0);
var
O00OOOOOQ0:integer;
OO0OOOOOQ0:integer;
begin
if OCOCQCOOQ0<>OCC0OOOOQ0 then begin
for OO0OOOOOQ0:=0 to OQOCQCOOQ0.Count-1 do begin
if IsClass(TObject(OQOCQCOOQ0[OO0OOOOOQ0]),OQQCOCOOQ0)then
raise EScError.Create(seCertStorageCannotBeChanged);
end;
if OCOCQCOOQ0<>nil then begin
O00OOOOOQ0:=OCOCQCOOQ0.O0COCOOOQ0(Self);
if O00OOOOOQ0>-1 then begin
if OCC0OOOOQ0<>nil then
OCOCQCOOQ0.OOOQQ0QOQ0.Objects[O00OOOOOQ0]:=OQOQ0OOOQ0
else
OCOCQCOOQ0.OOOQQ0QOQ0.Objects[O00OOOOOQ0]:=nil;
end;
end;
OCOCQCOOQ0:=nil;
if OCC0OOOOQ0<>nil then
OCC0OOOOQ0.O00OCOOOQ0(Self);
end;
end;
procedure OOOCQCOOQ0.OQOOOOOOQ0(OCOOOOOOQ0:OOQOCCOOQ0);
begin
OOCCQCOOQ0.O00QQCOOQ0(OCOOOOOOQ0);
end;
procedure OOOCQCOOQ0.O0QOOOOOQ0(OOQOOOOOQ0:OCQQQCOOQ0);
begin
OQCCQCOOQ0.O00CQCOOQ0(OOQOOOOOQ0);
end;
constructor O0OQQ0QOQ0.Create(OOQCQ0QOQ0:OOOO00QOQ0);
begin
inherited Create;
OQOQQ0QOQ0:=OOQCQ0QOQ0;
OOOQQ0QOQ0:=TStringList.Create;
end;
destructor O0OQQ0QOQ0.Destroy;
begin
O0QQQ0QOQ0;
OOOQQ0QOQ0.Free;
inherited;
end;
procedure O0OQQ0QOQ0.O0QQQ0QOQ0;
begin
while OOOQQ0QOQ0.Count>0 do begin
{$IFNDEF AUTOREFCOUNT}
OOOQQ0QOQ0.Objects[OOOQQ0QOQ0.Count-1].Free;
{$ELSE}
OOOQQ0QOQ0.Objects[OOOQQ0QOQ0.Count-1]:=nil;
{$ENDIF}
OOOQQ0QOQ0.Delete(OOOQQ0QOQ0.Count-1);
end;
end;
procedure O0OQQ0QOQ0.OOQQQ0QOQ0(O0OCC0QOQ0:TStrings);
var
OQQQQ0QOQ0:integer;
begin
O0OCC0QOQ0.BeginUpdate;
try
O0OCC0QOQ0.Clear;
for OQQQQ0QOQ0:=0 to OOOQQ0QOQ0.Count-1 do
O0OCC0QOQ0.Add(OOOQQ0QOQ0[OQQQQ0QOQ0]);
finally
O0OCC0QOQ0.EndUpdate;
end;
end;
procedure O0OQQ0QOQ0.OCQCQ0QOQ0;
begin
end;
function O0OQQ0QOQ0.OCOQQ0QOQ0:integer;
begin
Result:=OOOQQ0QOQ0.Count;
end;
procedure O0OQQ0QOQ0.O0CCQ0QOQ0;
var
OOCCQ0QOQ0:TStringList;
OQCCQ0QOQ0:integer;
begin
if(OQOQQ0QOQ0=nil)or(OQOQQ0QOQ0 is OO0QQOOOQ0)then
Exit;
O0QQQ0QOQ0;
OOCCQ0QOQ0:=TStringList.Create;
try
OQOQQ0QOQ0.OQ0CC0QOQ0(OCQQQ0QOQ0,OOCCQ0QOQ0);
for OQCCQ0QOQ0:=0 to OOCCQ0QOQ0.Count-1 do
OOOQQ0QOQ0.AddObject(OOCCQ0QOQ0[OQCCQ0QOQ0],OOCCQ0QOQ0.Objects[OQCCQ0QOQ0]);
finally
OOCCQ0QOQ0.Free;
end;
end;
procedure O0OQQ0QOQ0.O0CQQ0QOQ0(OOCQQ0QOQ0:TObject);
begin
if OQOQQ0QOQ0<>nil then
OQOQQ0QOQ0.OQQQC0QOQ0(OOCQQ0QOQ0);
end;
procedure O0OQQ0QOQ0.OQCQQ0QOQ0(OCCQQ0QOQ0:TObject);
begin
if OQOQQ0QOQ0<>nil then
OQOQQ0QOQ0.O0QQC0QOQ0(OCCQQ0QOQ0);
end;
procedure O0OQQ0QOQ0.O00CQ0QOQ0(OO0CQ0QOQ0:TObject);
begin
if OQOQQ0QOQ0<>nil then
OQOQQ0QOQ0.O0CQC0QOQ0(OO0CQ0QOQ0);
end;
procedure O0OQQ0QOQ0.OQ0CQ0QOQ0(OC0CQ0QOQ0:TObject;const O0OCQ0QOQ0:string);
begin
if OQOQQ0QOQ0<>nil then
OQOQQ0QOQ0.OQCQC0QOQ0(OC0CQ0QOQ0,O0OCQ0QOQ0,False);
end;
procedure O0OQQ0QOQ0.OOOCQ0QOQ0(OQOCQ0QOQ0:TObject;const OCOCQ0QOQ0:string);
begin
if OQOQQ0QOQ0<>nil then
OQOQQ0QOQ0.OQCQC0QOQ0(OQOCQ0QOQ0,OCOCQ0QOQ0,True);
end;
procedure O0OQQ0QOQ0.OCCCQ0QOQ0;
begin
if OQOQQ0QOQ0<>nil then
OQOQQ0QOQ0.OOOCC0QOQ0;
end;
procedure OQO0COOOQ0.O00OCOOOQ0(OO0OCOOOQ0:OOOCQCOOQ0);
var
OQC0Q0QOQ0:integer;
begin
OQ0OCOOOQ0(OO0OCOOOQ0.OQ00COOOQ0);
OO0OCOOOQ0.OQCCCOOOQ0:=True;
O0CQQ0QOQ0(OO0OCOOOQ0);
if OO0OCOOOQ0.OCOCQCOOQ0<>nil then begin
OQC0Q0QOQ0:=OO0OCOOOQ0.OCOCQCOOQ0.O0COCOOOQ0(OO0OCOOOQ0);
if OQC0Q0QOQ0>-1 then
OO0OCOOOQ0.OCOCQCOOQ0.OOOQQ0QOQ0.Objects[OQC0Q0QOQ0]:=OO0OCOOOQ0.OQOQ0OOOQ0;
end;
OO0OCOOOQ0.OCOCQCOOQ0:=Self;
OOOQQ0QOQ0.AddObject(OO0OCOOOQ0.OQ00COOOQ0,OO0OCOOOQ0);
end;
procedure OQO0COOOQ0.OQ0OCOOOQ0(const OC0OCOOOQ0:string);
begin
if OC0OCOOOQ0=''then
raise EScError.Create(seKeyNameMissing);
if OOOOCOOOQ0(OC0OCOOOQ0)<>nil then
raise EScError.Create(seDuplicateKeyName);
end;
function OQO0COOOQ0.OCO0COOOQ0(O0Q0COOOQ0:integer):OOOCQCOOQ0;
begin
Result:=OOOCQCOOQ0(OOOQQ0QOQ0.Objects[O0Q0COOOQ0]);
if Result=nil then begin
Result:=OOOCQCOOQ0.Create(nil);
Result.OCOCQCOOQ0:=Self;
Result.OOQCQCOOQ0:=OOOQQ0QOQ0[O0Q0COOOQ0];
OOOQQ0QOQ0.Objects[O0Q0COOOQ0]:=Result;
end;
end;
procedure OQO0COOOQ0.OOQ0COOOQ0(OQQ0COOOQ0:integer;OCQ0COOOQ0:OOOCQCOOQ0);
begin
O00QQOOOQ0[OQQ0COOOQ0].Assign(OCQ0COOOQ0);
end;
procedure OQO0COOOQ0.O0C0COOOQ0(OOC0COOOQ0:OOOCQCOOQ0;const OQC0COOOQ0:string);
var
OCC0COOOQ0:integer;
begin
OQ0OCOOOQ0(OQC0COOOQ0);
OCC0COOOQ0:=OOOQQ0QOQ0.IndexOfObject(OOC0COOOQ0);
if OCC0COOOQ0<0 then begin
if OOC0COOOQ0.OQCCCOOOQ0 then begin
OOC0COOOQ0.OOQCQCOOQ0:=OQC0COOOQ0;
O0CQQ0QOQ0(OOC0COOOQ0);
end;
OOOQQ0QOQ0.AddObject(OQC0COOOQ0,OOC0COOOQ0);
end
else begin
if OOC0COOOQ0.OOQCQCOOQ0<>''then
if OOC0COOOQ0.OQCCCOOOQ0 then
OOOCQ0QOQ0(OOC0COOOQ0,OQC0COOOQ0)
else
OQ0CQ0QOQ0(OOC0COOOQ0,OQC0COOOQ0);
OOOQQ0QOQ0[OCC0COOOQ0]:=OQC0COOOQ0;
end;
end;
function OQO0COOOQ0.OOOOCOOOQ0(const OQOOCOOOQ0:string):OOOCQCOOQ0;
var
OCOOCOOOQ0:integer;
begin
OCOOCOOOQ0:=OOOQQ0QOQ0.IndexOf(OQOOCOOOQ0);
if OCOOCOOOQ0>=0 then
Result:=OCO0COOOQ0(OCOOCOOOQ0)
else
Result:=nil;
end;
function OQO0COOOQ0.O0QOCOOOQ0(const OOQOCOOOQ0:string):OOOCQCOOQ0;
begin
Result:=OOOOCOOOQ0(OOQOCOOOQ0);
if Result=nil then
raise EScError.CreateFmt(SKeyNotFound,[OOQOCOOOQ0],seObjectNotFound);
end;
procedure OQO0COOOQ0.OQQOCOOOQ0(OCQOCOOOQ0:TStrings);
begin
OOQQQ0QOQ0(OCQOCOOOQ0);
end;
function OQO0COOOQ0.O0COCOOOQ0(OOCOCOOOQ0:OOOCQCOOQ0):integer;
begin
Result:=OOOQQ0QOQ0.IndexOfObject(OOCOCOOOQ0);
end;
procedure OQO0COOOQ0.OQCOCOOOQ0(OCCOCOOOQ0:OOOCQCOOQ0);
var
OOCOQ0QOQ0:integer;
begin
OOCOQ0QOQ0:=OOOQQ0QOQ0.IndexOfObject(OCCOCOOOQ0);
if OOCOQ0QOQ0>-1 then begin
O00CQ0QOQ0(OCCOCOOOQ0);
OOOQQ0QOQ0.Delete(OOCOQ0QOQ0);
end;
OCCOCOOOQ0.OCOCQCOOQ0:=nil;
end;
procedure OQO0COOOQ0.OCQCQ0QOQ0;
var
O0OOCOOOQ0:OOOCQCOOQ0;
begin
while OOOQQ0QOQ0.Count>0 do begin
O0OOCOOOQ0:=OCO0COOOQ0(OOOQQ0QOQ0.Count-1);
OQCOCOOOQ0(O0OOCOOOQ0);
O0OOCOOOQ0.Free;
end;
end;
function OQO0COOOQ0.OCQQQ0QOQ0:TClass;
begin
Result:=OOOCQCOOQ0;
end;
constructor OOOO00QOQ0.Create(OCQOC0QOQ0:TComponent);
begin
inherited;
O00QC0QOQ0:=True;
end;
destructor OOOO00QOQ0.Destroy;
begin
OQOQC0QOQ0;
inherited;
end;
procedure OOOO00QOQ0.OQOQC0QOQ0;
begin
FreeAndNil(OQOO00QOQ0);
FreeAndNil(OCOO00QOQ0);
FreeAndNil(O0QO00QOQ0);
end;
function OOOO00QOQ0.OC0QC0QOQ0:OQO0COOOQ0;
begin
if OQOO00QOQ0=nil then begin
OQOO00QOQ0:=OQO0COOOQ0.Create(Self);
OQOO00QOQ0.O0CCQ0QOQ0;
end;
Result:=OQOO00QOQ0;
end;
function OOOO00QOQ0.O0OQC0QOQ0:OQ00Q0QOQ0;
begin
if OCOO00QOQ0=nil then begin
OCOO00QOQ0:=OQ00Q0QOQ0.Create(Self);
OCOO00QOQ0.O0CCQ0QOQ0;
end;
Result:=OCOO00QOQ0;
end;
function OOOO00QOQ0.OOOQC0QOQ0:OCCOQ0QOQ0;
begin
if O0QO00QOQ0=nil then begin
O0QO00QOQ0:=OCCOQ0QOQ0.Create(Self);
O0QO00QOQ0.O0CCQ0QOQ0;
end;
Result:=O0QO00QOQ0;
end;
procedure OOOO00QOQ0.OCOQC0QOQ0;
begin
if OCCO00QOQ0 then
raise EScError.Create(seChangingReadOnlyStorage);
end;
procedure OOOO00QOQ0.OOOCC0QOQ0;
begin
OCOQC0QOQ0;
end;
procedure OOOO00QOQ0.OO0QC0QOQ0(const OQ0QC0QOQ0:Boolean);
begin
if OQ0QC0QOQ0<>OCCO00QOQ0 then begin
OCCO00QOQ0:=OQ0QC0QOQ0;
OQOQC0QOQ0;
end;
end;
class function OOOO00QOQ0.OOQO00QOQ0(const OQQO00QOQ0:OQO0OQQOQ0;const OCQO00QOQ0:string):TSymmetricAlgorithm;
var
O0CO00QOQ0,OOCO00QOQ0,OQCO00QOQ0:TBytes;
begin
SetLength(OOCO00QOQ0,OOO0O0O0Q0.OQ0OO0O0Q0(OQQO00QOQ0));
SetLength(OQCO00QOQ0,OOO0O0O0Q0.O0OOO0O0Q0(OQQO00QOQ0));
FillChar(OOCO00QOQ0[0],Length(OOCO00QOQ0),0);
FillChar(OQCO00QOQ0[0],Length(OQCO00QOQ0),0);
O0CO00QOQ0:=OO0OQC0OQ0.ComputeHash(Encoding.ASCII.GetBytes(OCQO00QOQ0));
Buffer.BlockCopy(O0CO00QOQ0,0,OOCO00QOQ0,0,Min(Length(OOCO00QOQ0),Length(O0CO00QOQ0)));
Result:=OOO0O0O0Q0.OQO0O0O0Q0(OQQO00QOQ0,OOCO00QOQ0,OQCO00QOQ0);
end;
class procedure OOOO00QOQ0.OQOCC0QOQ0(OCOCC0QOQ0:TStream;O0QCC0QOQ0:TObject;const OOQCC0QOQ0:OQO0OQQOQ0;const OQQCC0QOQ0:string);
var
OCQCC0QOQ0,O0CCC0QOQ0:TBytes;
OOCCC0QOQ0:TSymmetricAlgorithm;
OQCCC0QOQ0:string;
OCCCC0QOQ0,O000C0QOQ0:integer;
OO00C0QOQ0:OQQQOOQOQ0;
begin
if OCOCC0QOQ0.Size<=4 then
raise EScError.Create(seWrongDataFormat);
if IsClass(O0QCC0QOQ0,OQQCOCOOQ0)then begin
OQQCOCOOQ0(O0QCC0QOQ0).OQCCOCOOQ0:=True;
try
OQQCOCOOQ0(O0QCC0QOQ0).OCQO0COOQ0(OCOCC0QOQ0,OQQCC0QOQ0);
finally
OQQCOCOOQ0(O0QCC0QOQ0).OQCCOCOOQ0:=False;
end;
Exit;
end;
SetLength(OCQCC0QOQ0,OCOCC0QOQ0.Size);
OCOCC0QOQ0.Read(OCQCC0QOQ0[0],OCOCC0QOQ0.Size);
OCCCC0QOQ0:=OO0OQC0OQ0.HashSize;
OQCCC0QOQ0:=Encoding.ASCII.GetString(OCQCC0QOQ0,0,4);
OCQCC0QOQ0:=TBase64.Decode(OCQCC0QOQ0,4,Length(OCQCC0QOQ0)-4);
if(Length(OCQCC0QOQ0)<=(4+OCCCC0QOQ0))or
((OQCCC0QOQ0<>('SBE'+OQOOQC0OQ0))and(OQCCC0QOQ0<>('SBP'+OQOOQC0OQ0))and
(OQCCC0QOQ0<>('SBE'+OCOOQC0OQ0))and(OQCCC0QOQ0<>('SBP'+OCOOQC0OQ0)))then begin
if IsClass(O0QCC0QOQ0,OOOCQCOOQ0)and not OOOCQCOOQ0(O0QCC0QOQ0).OCQCQCOOQ0 then begin
OCOCC0QOQ0.Position:=0;
OOOCQCOOQ0(O0QCC0QOQ0).OCQCQCOOQ0:=True;
try
OOOCQCOOQ0(O0QCC0QOQ0).OCOC0OOOQ0(OCOCC0QOQ0,OQQCC0QOQ0);
finally
OOOCQCOOQ0(O0QCC0QOQ0).OCQCQCOOQ0:=False;
end;
Exit;
end
else
raise EScError.Create(seWrongDataFormat);
end;
SetLength(O0CCC0QOQ0,0);
O000C0QOQ0:=Length(OCQCC0QOQ0)-OCCCC0QOQ0;
if OQCCC0QOQ0[4]=OQOOQC0OQ0 then begin
O0CCC0QOQ0:=OO0OQC0OQ0.ComputeHash(TValueArr(OCQCC0QOQ0),0,O000C0QOQ0);
if MemCompare(@OCQCC0QOQ0[O000C0QOQ0],@O0CCC0QOQ0[0],OCCCC0QOQ0)<>0 then
raise EScError.Create(seWrongDataFormat);
end;
if(Length(OQQCC0QOQ0)>0)and(OQCCC0QOQ0[3]='E')then begin
OOCCC0QOQ0:=OOQO00QOQ0(OOQCC0QOQ0,OQQCC0QOQ0);
OOCCC0QOQ0.CreateDecryptor.TransformBlock(OCQCC0QOQ0,0,O000C0QOQ0);
end;
if OQCCC0QOQ0[4]=OCOOQC0OQ0 then begin
O0CCC0QOQ0:=OO0OQC0OQ0.ComputeHash(TValueArr(OCQCC0QOQ0),0,O000C0QOQ0);
if MemCompare(@OCQCC0QOQ0[O000C0QOQ0],@O0CCC0QOQ0[0],OCCCC0QOQ0)<>0 then
raise EScError.Create(seWrongDataFormat);
end;
SetLength(OCQCC0QOQ0,O000C0QOQ0);
if IsClass(O0QCC0QOQ0,OOOCQCOOQ0)then begin
OOOCQCOOQ0(O0QCC0QOQ0).OQCCCOOOQ0:=False;
OO00C0QOQ0:=OQQQOOQOQ0.Create(OCQCC0QOQ0);
try
if OO00C0QOQ0.OQCOCQQOQ0<>OQ0OQC0OQ0 then
raise EScError.Create(seWrongDataFormat);
if OO00C0QOQ0.O00QQQQOQ0 then
OOOCQCOOQ0(O0QCC0QOQ0).OC0QCQOOQ0(OO00C0QOQ0.OOQQQQQOQ0,'')
else
OOOCQCOOQ0(O0QCC0QOQ0).OCCQCQOOQ0(OO00C0QOQ0.OOQQQQQOQ0);
if not OOOCQCOOQ0(O0QCC0QOQ0).OQCCCOOOQ0 then
OOOCQCOOQ0(O0QCC0QOQ0).O000QCOOQ0;
finally
OO00C0QOQ0.Free;
end;
end
else
if IsClass(O0QCC0QOQ0,OC00O0OOQ0)then
OC00O0OOQ0(O0QCC0QOQ0).OOOQ00OOQ0(OCQCC0QOQ0)
else
Assert(False);
end;
class procedure OOOO00QOQ0.OQ00C0QOQ0(OC00C0QOQ0:TStream;O0O0C0QOQ0:TObject;const OOO0C0QOQ0:OQO0OQQOQ0;const OQO0C0QOQ0:string);
var
OCO0C0QOQ0:TSymmetricAlgorithm;
O0Q0C0QOQ0,OOQ0C0QOQ0,OQQ0C0QOQ0:TBytes;
OCQ0C0QOQ0,O0C0C0QOQ0:integer;
OOC0C0QOQ0:TBytes;
begin
if IsClass(O0O0C0QOQ0,OOOCQCOOQ0)then begin
if not OOOCQCOOQ0(O0O0C0QOQ0).OQCCCOOOQ0 then
raise EScError.Create(seKeyNotReady);
if OOOCQCOOQ0(O0O0C0QOQ0).OO00COOOQ0 then
OOOCQCOOQ0(O0O0C0QOQ0).O0CC0OOOQ0(OC00C0QOQ0,False,OQO0C0QOQ0,OOO0C0QOQ0,O0C000QOQ0)
else
OOOCQCOOQ0(O0O0C0QOQ0).O0CC0OOOQ0(OC00C0QOQ0,True,'',OOO0C0QOQ0,OQC000QOQ0);
end
else
if IsClass(O0O0C0QOQ0,OQQCOCOOQ0)then begin
if not OQQCOCOOQ0(O0O0C0QOQ0).OO00CCOOQ0 then
raise EScError.Create(seCertificateNotReady);
OQQCOCOOQ0(O0O0C0QOQ0).OC0QCCOOQ0(OC00C0QOQ0,OO0O00QOQ0);
end
else
if IsClass(O0O0C0QOQ0,OC00O0OOQ0)then begin
SetLength(O0Q0C0QOQ0,0);
OOQ0C0QOQ0:=OC00O0OOQ0(O0O0C0QOQ0).OQQQ00OOQ0;
O0Q0C0QOQ0:=OO0OQC0OQ0.ComputeHash(OOQ0C0QOQ0);
OCQ0C0QOQ0:=Length(O0Q0C0QOQ0);
O0C0C0QOQ0:=Length(OOQ0C0QOQ0);
SetLength(OOC0C0QOQ0,0);
if Length(OQO0C0QOQ0)>0 then begin
OCO0C0QOQ0:=OOQO00QOQ0(OOO0C0QOQ0,OQO0C0QOQ0);
OCO0C0QOQ0.CreateEncryptor.TransformBlock(OOQ0C0QOQ0,0,O0C0C0QOQ0);
OOC0C0QOQ0:=Encoding.ASCII.GetBytes('SBE'+OCOOQC0OQ0);
end
else
OOC0C0QOQ0:=Encoding.ASCII.GetBytes('SBP'+OCOOQC0OQ0);
SetLength(OOQ0C0QOQ0,O0C0C0QOQ0+OCQ0C0QOQ0);
Buffer.BlockCopy(O0Q0C0QOQ0,0,OOQ0C0QOQ0,O0C0C0QOQ0,OCQ0C0QOQ0);
OOQ0C0QOQ0:=TBase64.Encode(OOQ0C0QOQ0);
SetLength(OQQ0C0QOQ0,Length(OOC0C0QOQ0)+Length(OOQ0C0QOQ0));
Buffer.BlockCopy(OOC0C0QOQ0,0,OQQ0C0QOQ0,0,Length(OOC0C0QOQ0));
Buffer.BlockCopy(OOQ0C0QOQ0,0,OQQ0C0QOQ0,Length(OOC0C0QOQ0),Length(OOQ0C0QOQ0));
O0CQOQ0OQ0(OC00C0QOQ0,OQQ0C0QOQ0,64,False);
end
else
Assert(False);
end;
class function OOOO00QOQ0.OQC0C0QOQ0(OCC0C0QOQ0:IntPtr):IntPtr;
begin
Result:=nil;
end;
class procedure OOOO00QOQ0.O00OC0QOQ0(OO0OC0QOQ0:IntPtr);
begin
end;
class procedure OOOO00QOQ0.OQ0OC0QOQ0(OC0OC0QOQ0:IntPtr;const O0OOC0QOQ0:TBytes);
begin
end;
class function OOOO00QOQ0.OOOOC0QOQ0(OQOOC0QOQ0:IntPtr;
out OCOOC0QOQ0:OCC000QOQ0;out O0QOC0QOQ0:OOCOOQQOQ0;out OOQOC0QOQ0:boolean):TBytes;
begin
Result:=nil;
end;
procedure OO0QQOOOQ0.O0QQC0QOQ0(OOQQC0QOQ0:TObject);
begin
raise EScError.Create(seObjectNotFound);
end;
procedure OO0QQOOOQ0.OQQQC0QOQ0(OCQQC0QOQ0:TObject);
begin
end;
procedure OO0QQOOOQ0.O0CQC0QOQ0(OOCQC0QOQ0:TObject);
begin
end;
procedure OO0QQOOOQ0.OQCQC0QOQ0(OCCQC0QOQ0:TObject;const O00CC0QOQ0:string;OO0CC0QOQ0:boolean=True);
begin
end;
procedure OO0QQOOOQ0.OQ0CC0QOQ0(const OC0CC0QOQ0:TClass;O0OCC0QOQ0:TStrings);
begin
end;
procedure OO0QQOOOQ0.OOCOC0QOQ0;
begin
OCOQC0QOQ0;
OQCOC0QOQ0.OCQCQ0QOQ0;
OCCOC0QOQ0.OCQCQ0QOQ0;
O00QQ0QOQ0.OCQCQ0QOQ0;
end;
constructor OQ0QQOOOQ0.Create(OCQOC0QOQ0:TComponent);
begin
inherited;
OC0QQOOOQ0:='.';
OOOQQOOOQ0:=OQQCOQQOQ0;
end;
procedure OQ0QQOOOQ0.AssignTo(O000QOOOQ0:TPersistent);
begin
if IsClass(O000QOOOQ0,OQ0QQOOOQ0)then begin
OQ0QQOOOQ0(O000QOOOQ0).OCCO00QOQ0:=OCCO00QOQ0;
OQ0QQOOOQ0(O000QOOOQ0).OOOQQOOOQ0:=OOOQQOOOQ0;
OQ0QQOOOQ0(O000QOOOQ0).O0OQQOOOQ0:=O0OQQOOOQ0;
OQ0QQOOOQ0(O000QOOOQ0).OCQOQOOOQ0:=OCQOQOOOQ0;
end
else
inherited;
end;
procedure OQ0QQOOOQ0.DefineProperties(OQ00QOOOQ0:TFiler);
begin
inherited DefineProperties(OQ00QOOOQ0);
OQ00QOOOQ0.DefineProperty('Path',OC00QOOOQ0,OOO0QOOOQ0,OC0QQOOOQ0<>'.');
end;
procedure OQ0QQOOOQ0.OC00QOOOQ0(O0O0QOOOQ0:TReader);
begin
OC0QQOOOQ0:=O0O0QOOOQ0.ReadString;
end;
procedure OQ0QQOOOQ0.OOO0QOOOQ0(OQO0QOOOQ0:TWriter);
begin
OQO0QOOOQ0.WriteString(OC0QQOOOQ0);
end;
function OQ0QQOOOQ0.OOQQQOOOQ0(OQQQQOOOQ0:TClass):string;
begin
if OQQQQOOOQ0=OOOCQCOOQ0 then
Result:='key'
else
if OQQQQOOOQ0=OC00O0OOQ0 then
Result:='usr'
else
if OQQQQOOOQ0=OQQCOCOOQ0 then
Result:='crt'
else
Assert(False);
end;
procedure OQ0QQOOOQ0.OCQQQOOOQ0(O0CQQOOOQ0:TObject;out OOCQQOOOQ0,OQCQQOOOQ0:string);
begin
if IsClass(O0CQQOOOQ0,OOOCQCOOQ0)then begin
OOCQQOOOQ0:=OOOCQCOOQ0(O0CQQOOOQ0).OQ00COOOQ0;
OQCQQOOOQ0:=OOQQQOOOQ0(OOOCQCOOQ0);
end
else
if IsClass(O0CQQOOOQ0,OC00O0OOQ0)then begin
OOCQQOOOQ0:=OC00O0OOQ0(O0CQQOOOQ0).OO0C00OOQ0;
OQCQQOOOQ0:=OOQQQOOOQ0(OC00O0OOQ0);
end
else
if IsClass(O0CQQOOOQ0,OQQCOCOOQ0)then begin
OOCQQOOOQ0:=OQQCOCOOQ0(O0CQQOOOQ0).OQ00CCOOQ0;
OQCQQOOOQ0:=OOQQQOOOQ0(OQQCOCOOQ0);
end
else
Assert(False);
end;
function OQ0QQOOOQ0.OCCQQOOOQ0(O00CQOOOQ0:TObject;OO0CQOOOQ0:boolean=False):string;
var
OQ0CQOOOQ0,OC0CQOOOQ0,O0OCQOOOQ0:string;
begin
OCQQQOOOQ0(O00CQOOOQ0,OC0CQOOOQ0,O0OCQOOOQ0);
if OC0CQOOOQ0=''then
raise EScError.Create(seNullName);
OQ0CQOOOQ0:=O0QQQOOOQ0;
if OO0CQOOOQ0 then
if not ForceDirectories(OQ0CQOOOQ0)then
RaiseLastOSError;
Assert(O0OCQOOOQ0<>'');
Result:=IncludeTrailingBackslash(OQ0CQOOOQ0)+OC0CQOOOQ0+'.'+O0OCQOOOQ0;
end;
procedure OQ0QQOOOQ0.O0QQC0QOQ0(OOQQC0QOQ0:TObject);
var
OCO0QOOOQ0:string;
O0Q0QOOOQ0:TFileStream;
begin
OCO0QOOOQ0:=OCCQQOOOQ0(OOQQC0QOQ0);
O0Q0QOOOQ0:=nil;
try
try
O0Q0QOOOQ0:=TFileStream.Create(OCO0QOOOQ0,fmOpenRead);
except
on e:EFOpenError do
raise EScError.Create(seObjectNotFound);
end;
if O0Q0QOOOQ0.Size=0 then
raise EScError.Create(seObjectNotFound);
OQOCC0QOQ0(O0Q0QOOOQ0,OOQQC0QOQ0,OOQOQOOOQ0,OQQOQOOOQ0);
finally
O0Q0QOOOQ0.Free;
end;
end;
procedure OQ0QQOOOQ0.OQQQC0QOQ0(OCQQC0QOQ0:TObject);
var
OOQ0QOOOQ0:string;
OQQ0QOOOQ0:TFileStream;
begin
OCOQC0QOQ0;
OOQ0QOOOQ0:=OCCQQOOOQ0(OCQQC0QOQ0,True);
OQQ0QOOOQ0:=TFileStream.Create(OOQ0QOOOQ0,fmCreate);
try
OQ00C0QOQ0(OQQ0QOOOQ0,OCQQC0QOQ0,OOQOQOOOQ0,OQQOQOOOQ0);
finally
OQQ0QOOOQ0.Free;
end;
end;
procedure OQ0QQOOOQ0.O0CQC0QOQ0(OOCQC0QOQ0:TObject);
var
OCQ0QOOOQ0:string;
begin
OCOQC0QOQ0;
OCQ0QOOOQ0:=OCCQQOOOQ0(OOCQC0QOQ0);
if FileExists(OCQ0QOOOQ0)then
if not DeleteFile(OCQ0QOOOQ0)then
RaiseLastOSError;
end;
procedure OQ0QQOOOQ0.OOOCQOOOQ0(OQOCQOOOQ0:TStrings;const OCOCQOOOQ0,O0QCQOOOQ0:string);
procedure OOQCQOOOQ0(OQQCQOOOQ0:string);
begin
OQQCQOOOQ0:=ChangeFileExt(OQQCQOOOQ0,'');
if OQOCQOOOQ0.IndexOf(OQQCQOOOQ0)<0 then
OQOCQOOOQ0.Add(OQQCQOOOQ0);
end;
var
OCQCQOOOQ0:TSearchRec;
O0CCQOOOQ0:boolean;
OOCCQOOOQ0,OQCCQOOOQ0:string;
begin
if(OCOCQOOOQ0<>'')and not DirectoryExists(OCOCQOOOQ0)then
Exit;
if O0QCQOOOQ0=''then
OOCCQOOOQ0:='*.*'
else
OOCCQOOOQ0:='*.'+O0QCQOOOQ0;
OQCCQOOOQ0:=LowerCase(ExtractFileExt(OOCCQOOOQ0));
O0CCQOOOQ0:=Pos('*',OQCCQOOOQ0)<>0;
try
if FindFirst(IncludeTrailingBackslash(ExpandFileName(IncludeTrailingBackslash(OCOCQOOOQ0)))+OOCCQOOOQ0,faAnyFile,OCQCQOOOQ0)=0 then
repeat
if(OCQCQOOOQ0.Name<>'.')and
(OCQCQOOOQ0.Attr and faVolumeID<>faVolumeID)and
(OCQCQOOOQ0.Attr and faDirectory<>faDirectory)then
if O0CCQOOOQ0 then
OOQCQOOOQ0(OCQCQOOOQ0.Name)
else
if LowerCase(ExtractFileExt(OCQCQOOOQ0.Name))=OQCCQOOOQ0 then
OOQCQOOOQ0(OCQCQOOOQ0.Name);
until FindNext(OCQCQOOOQ0)<>0;
finally
FindClose(OCQCQOOOQ0);
end;
end;
procedure OQ0QQOOOQ0.OQ0CC0QOQ0(const OC0CC0QOQ0:TClass;O0OCC0QOQ0:TStrings);
begin
O0OCC0QOQ0.BeginUpdate;
try
O0OCC0QOQ0.Clear;
OOOCQOOOQ0(O0OCC0QOQ0,O0QQQOOOQ0,OOQQQOOOQ0(OC0CC0QOQ0));
finally
O0OCC0QOQ0.EndUpdate;
end;
end;
procedure OQ0QQOOOQ0.OQOQQOOOQ0(const OCOQQOOOQ0:string);
begin
if OCOQQOOOQ0<>OC0QQOOOQ0 then begin
OC0QQOOOQ0:=Trim(OCOQQOOOQ0);
OQOQC0QOQ0;
end;
end;
function OQ0QQOOOQ0.O0QQQOOOQ0:string;
begin
Result:=OC0QQOOOQ0;
if
(Result<>'')and(Result[1]='.')and
(OCC0QC0OQ0<>'')
then
Result:=IncludeTrailingBackslash(OCC0QC0OQ0)+Result;
end;
procedure OQ0QQOOOQ0.OO0OQOOOQ0(const OQ0OQOOOQ0:string);
var
OC0OQOOOQ0:TStringList;
O0OOQOOOQ0:OOOCQCOOQ0;
OOOOQOOOQ0:OC00O0OOQ0;
OQOOQOOOQ0:string;
OCOOQOOOQ0:string;
O0QOQOOOQ0:integer;
begin
OCOQC0QOQ0;
if OQQOQOOOQ0=OQ0OQOOOQ0 then
Exit;
O0OOQOOOQ0:=nil;
OOOOQOOOQ0:=nil;
OC0OQOOOQ0:=TStringList.Create;
try
OCOOQOOOQ0:=OQQOQOOOQ0;
try
O0OOQOOOQ0:=OOOCQCOOQ0.Create(nil);
OQ0CC0QOQ0(OOOCQCOOQ0,OC0OQOOOQ0);
O0OOQOOOQ0.OQ00COOOQ0:='_tmp';
while OC0OQOOOQ0.Find(O0OOQOOOQ0.OQ00COOOQ0,O0QOQOOOQ0)do
O0OOQOOOQ0.OQ00COOOQ0:='_'+O0OOQOOOQ0.OQ00COOOQ0;
OQOOQOOOQ0:=O0OOQOOOQ0.OQ00COOOQ0;
for O0QOQOOOQ0:=0 to OC0OQOOOQ0.Count-1 do begin
OQQOQOOOQ0:=OCOOQOOOQ0;
O0OOQOOOQ0.OQ00COOOQ0:=OC0OQOOOQ0[O0QOQOOOQ0];
O0QQC0QOQ0(O0OOQOOOQ0);
OQQOQOOOQ0:=OQ0OQOOOQ0;
O0OOQOOOQ0.OQ00COOOQ0:=OQOOQOOOQ0;
O0OOQOOOQ0.OQQCQCOOQ0:=True;
OQQQC0QOQ0(O0OOQOOOQ0);
O0OOQOOOQ0.OQ00COOOQ0:=OC0OQOOOQ0[O0QOQOOOQ0];
O0CQC0QOQ0(O0OOQOOOQ0);
O0OOQOOOQ0.OQ00COOOQ0:=OQOOQOOOQ0;
OQCQC0QOQ0(O0OOQOOOQ0,OC0OQOOOQ0[O0QOQOOOQ0]);
end;
OOOOQOOOQ0:=OC00O0OOQ0.Create(nil);
OQ0CC0QOQ0(OC00O0OOQ0,OC0OQOOOQ0);
OOOOQOOOQ0.OO0C00OOQ0:='_tmp';
while OC0OQOOOQ0.Find(OOOOQOOOQ0.OO0C00OOQ0,O0QOQOOOQ0)do
OOOOQOOOQ0.OO0C00OOQ0:='_'+OOOOQOOOQ0.OO0C00OOQ0;
OQOOQOOOQ0:=OOOOQOOOQ0.OO0C00OOQ0;
for O0QOQOOOQ0:=0 to OC0OQOOOQ0.Count-1 do begin
OQQOQOOOQ0:=OCOOQOOOQ0;
OOOOQOOOQ0.OO0C00OOQ0:=OC0OQOOOQ0[O0QOQOOOQ0];
O0QQC0QOQ0(OOOOQOOOQ0);
OQQOQOOOQ0:=OQ0OQOOOQ0;
OOOOQOOOQ0.OO0C00OOQ0:=OQOOQOOOQ0;
OQQQC0QOQ0(OOOOQOOOQ0);
OOOOQOOOQ0.OO0C00OOQ0:=OC0OQOOOQ0[O0QOQOOOQ0];
O0CQC0QOQ0(OOOOQOOOQ0);
OOOOQOOOQ0.OO0C00OOQ0:=OQOOQOOOQ0;
OQCQC0QOQ0(OOOOQOOOQ0,OC0OQOOOQ0[O0QOQOOOQ0]);
end;
except
OQQOQOOOQ0:=OCOOQOOOQ0;
raise;
end;
OQQOQOOOQ0:=OQ0OQOOOQ0;
finally
OC0OQOOOQ0.Free;
O0OOQOOOQ0.Free;
OOOOQOOOQ0.Free;
end;
end;
procedure OQ0QQOOOQ0.OQCQC0QOQ0(OCCQC0QOQ0:TObject;const O00CC0QOQ0:string;OO0CC0QOQ0:boolean=True);
var
O0C0QOOOQ0:string;
OOC0QOOOQ0,OQC0QOOOQ0:string;
OCC0QOOOQ0,O00OQOOOQ0:string;
begin
OCOQC0QOQ0;
OCQQQOOOQ0(OCCQC0QOQ0,OOC0QOOOQ0,OQC0QOOOQ0);
if(OOC0QOOOQ0='')or(O00CC0QOQ0='')then
raise EScError.Create(seNullName);
Assert(OQC0QOOOQ0<>'');
O0C0QOOOQ0:=IncludeTrailingBackslash(O0QQQOOOQ0);
OCC0QOOOQ0:=O0C0QOOOQ0+OOC0QOOOQ0+'.'+OQC0QOOOQ0;
if not FileExists(OCC0QOOOQ0)then begin
if OO0CC0QOQ0 then
raise EScError.Create(seObjectNotFound)
else
Exit;
end;
O00OQOOOQ0:=O0C0QOOOQ0+O00CC0QOQ0+'.'+OQC0QOOOQ0;
if FileExists(O00OQOOOQ0)then
raise EScError.CreateFmt(SObjectAlreadyExists,[O00CC0QOQ0],seObjectAlreadyExists);
RenameFile(OCC0QOOOQ0,O00OQOOOQ0);
end;
procedure OQ0QQOOOQ0.OOCOC0QOQ0;
begin
OCOQC0QOQ0;
OQCOC0QOQ0.OCQCQ0QOQ0;
OCCOC0QOQ0.OCQCQ0QOQ0;
O00QQ0QOQ0.OCQCQ0QOQ0;
RemoveDir(O0QQQOOOQ0);
end;
{$IFDEF MSWINDOWS}
constructor O0COQOOOQ0.Create(OCQOC0QOQ0:TComponent);
begin
inherited;
OCCOQOOOQ0:=O0QOQC0OQ0;
OOCOQOOOQ0:=OQQCOQQOQ0;
O00QO0OOQ0:=TRegistry.Create;
end;
destructor O0COQOOOQ0.Destroy;
begin
O00QO0OOQ0.Free;
inherited;
end;
procedure O0COQOOOQ0.AssignTo(O000QOOOQ0:TPersistent);
begin
if IsClass(O000QOOOQ0,O0COQOOOQ0)then begin
O0COQOOOQ0(O000QOOOQ0).OCCO00QOQ0:=OCCO00QOQ0;
O0COQOOOQ0(O000QOOOQ0).OOCOQOOOQ0:=OOCOQOOOQ0;
O0COQOOOQ0(O000QOOOQ0).OQCOQOOOQ0:=OQCOQOOOQ0;
O0COQOOOQ0(O000QOOOQ0).OQCCO0OOQ0:=OQCCO0OOQ0;
O0COQOOOQ0(O000QOOOQ0).OOCCO0OOQ0:=OOCCO0OOQ0;
end
else
inherited;
end;
procedure O0COQOOOQ0.DefineProperties(OQ00QOOOQ0:TFiler);
begin
inherited DefineProperties(OQ00QOOOQ0);
OQ00QOOOQ0.DefineProperty('KeyPath',O0QQO0OOQ0,OQQQO0OOQ0,OOCCO0OOQ0<>O0QOQC0OQ0);
end;
procedure O0COQOOOQ0.O0QQO0OOQ0(OOQQO0OOQ0:TReader);
begin
OCCOQOOOQ0:=OOQQO0OOQ0.ReadString;
end;
procedure O0COQOOOQ0.OQQQO0OOQ0(OCQQO0OOQ0:TWriter);
begin
OCQQO0OOQ0.WriteString(OCCOQOOOQ0);
end;
procedure O0COQOOOQ0.O0CQO0OOQ0(OOCQO0OOQ0:TObject;out OQCQO0OOQ0,OCCQO0OOQ0:string);
begin
if IsClass(OOCQO0OOQ0,OOOCQCOOQ0)then begin
OCCQO0OOQ0:=OOOCQCOOQ0(OOCQO0OOQ0).OQ00COOOQ0;
OQCQO0OOQ0:=OCCOQOOOQ0+'\Keys';
end
else
if IsClass(OOCQO0OOQ0,OC00O0OOQ0)then begin
OCCQO0OOQ0:=OC00O0OOQ0(OOCQO0OOQ0).OO0C00OOQ0;
OQCQO0OOQ0:=OCCOQOOOQ0+'\Users';
end
else
if IsClass(OOCQO0OOQ0,OQQCOCOOQ0)then begin
OCCQO0OOQ0:=OQQCOCOOQ0(OOCQO0OOQ0).OQ00CCOOQ0;
OQCQO0OOQ0:=OCCOQOOOQ0+'\Certificates';
end
else
Assert(False);
end;
procedure O0COQOOOQ0.O0QQC0QOQ0(OOQQC0QOQ0:TObject);
var
O00CO0OOQ0,OO0CO0OOQ0:string;
OQ0CO0OOQ0:TBytes;
O0Q0QOOOQ0:TMemoryStream;
begin
O0CQO0OOQ0(OOQQC0QOQ0,O00CO0OOQ0,OO0CO0OOQ0);
if not O00QO0OOQ0.OpenKeyReadOnly(O00CO0OOQ0)then
raise EScError.Create(seKeyPathNotFound);
try
if O00QO0OOQ0.ValueExists(OO0CO0OOQ0)then begin
if O00QO0OOQ0.GetDataType(OO0CO0OOQ0)=rdString then
OQ0CO0OOQ0:=Encoding.ASCII.GetBytes(O00QO0OOQ0.ReadString(OO0CO0OOQ0))
else begin
SetLength(OQ0CO0OOQ0,O00QO0OOQ0.GetDataSize(OO0CO0OOQ0));
if Length(OQ0CO0OOQ0)>0 then
O00QO0OOQ0.ReadBinaryData(OO0CO0OOQ0,OQ0CO0OOQ0[0],Length(OQ0CO0OOQ0));
end;
O0Q0QOOOQ0:=TMemoryStream.Create;
try
O0Q0QOOOQ0.WriteBuffer(OQ0CO0OOQ0[0],Length(OQ0CO0OOQ0));
O0Q0QOOOQ0.Position:=0;
OQOCC0QOQ0(O0Q0QOOOQ0,OOQQC0QOQ0,OCQCO0OOQ0,O0CCO0OOQ0);
finally
O0Q0QOOOQ0.Free;
end;
end
else
raise EScError.Create(seObjectNotFound);
finally
O00QO0OOQ0.CloseKey;
end;
end;
procedure O0COQOOOQ0.OQQQC0QOQ0(OCQQC0QOQ0:TObject);
var
OC0CO0OOQ0,O0OCO0OOQ0:string;
OOOCO0OOQ0:TBytes;
OQQ0QOOOQ0:TMemoryStream;
begin
OCOQC0QOQ0;
O0CQO0OOQ0(OCQQC0QOQ0,OC0CO0OOQ0,O0OCO0OOQ0);
OQQ0QOOOQ0:=TMemoryStream.Create;
try
OQ00C0QOQ0(OQQ0QOOOQ0,OCQQC0QOQ0,OCQCO0OOQ0,O0CCO0OOQ0);
OQQ0QOOOQ0.Position:=0;
SetLength(OOOCO0OOQ0,OQQ0QOOOQ0.Size);
OQQ0QOOOQ0.ReadBuffer(OOOCO0OOQ0[0],Length(OOOCO0OOQ0));
finally
OQQ0QOOOQ0.Free;
end;
O00QO0OOQ0.Access:=KEY_ALL_ACCESS;
Win32Check(O00QO0OOQ0.OpenKey(OC0CO0OOQ0,True));
try
O00QO0OOQ0.WriteBinaryData(O0OCO0OOQ0,OOOCO0OOQ0[0],Length(OOOCO0OOQ0));
finally
O00QO0OOQ0.CloseKey;
end;
end;
procedure O0COQOOOQ0.O0CQC0QOQ0(OOCQC0QOQ0:TObject);
var
OQOCO0OOQ0,OCOCO0OOQ0:string;
begin
OCOQC0QOQ0;
O0CQO0OOQ0(OOCQC0QOQ0,OQOCO0OOQ0,OCOCO0OOQ0);
O00QO0OOQ0.Access:=KEY_ALL_ACCESS;
if O00QO0OOQ0.OpenKey(OQOCO0OOQ0,False)then begin
O00QO0OOQ0.DeleteValue(OCOCO0OOQ0);
O00QO0OOQ0.CloseKey;
end;
end;
procedure O0COQOOOQ0.OQCQC0QOQ0(OCCQC0QOQ0:TObject;const O00CC0QOQ0:string;OO0CC0QOQ0:boolean=True);
var
OOC0QOOOQ0,O0QCO0OOQ0:string;
begin
OCOQC0QOQ0;
O0CQO0OOQ0(OCCQC0QOQ0,O0QCO0OOQ0,OOC0QOOOQ0);
if(OOC0QOOOQ0='')or(O00CC0QOQ0='')then
raise EScError.Create(seNullName);
O00QO0OOQ0.Access:=KEY_ALL_ACCESS;
if not O00QO0OOQ0.OpenKey(O0QCO0OOQ0,False)then begin
if OO0CC0QOQ0 then
raise EScError.Create(seKeyPathNotFound)
else
Exit;
end;
try
if not O00QO0OOQ0.ValueExists(OOC0QOOOQ0)then begin
if OO0CC0QOQ0 then
raise EScError.Create(seObjectNotFound)
else
Exit;
end;
if O00QO0OOQ0.ValueExists(O00CC0QOQ0)then
raise EScError.CreateFmt(SObjectAlreadyExists,[O00CC0QOQ0],seObjectAlreadyExists);
O00QO0OOQ0.RenameValue(OOC0QOOOQ0,O00CC0QOQ0);
finally
O00QO0OOQ0.CloseKey;
end;
end;
procedure O0COQOOOQ0.OQQCO0OOQ0(const OQ0OQOOOQ0:string);
var
OC0OQOOOQ0:TStringList;
O0OOQOOOQ0:OOOCQCOOQ0;
OOOOQOOOQ0:OC00O0OOQ0;
OQOOQOOOQ0:string;
OCOOQOOOQ0:string;
O0QOQOOOQ0:integer;
begin
OCOQC0QOQ0;
if O0CCO0OOQ0=OQ0OQOOOQ0 then
Exit;
O0OOQOOOQ0:=nil;
OOOOQOOOQ0:=nil;
OC0OQOOOQ0:=TStringList.Create;
try
OCOOQOOOQ0:=O0CCO0OOQ0;
try
O0OOQOOOQ0:=OOOCQCOOQ0.Create(nil);
OQ0CC0QOQ0(OOOCQCOOQ0,OC0OQOOOQ0);
O0OOQOOOQ0.OQ00COOOQ0:='_tmp';
while OC0OQOOOQ0.Find(O0OOQOOOQ0.OQ00COOOQ0,O0QOQOOOQ0)do
O0OOQOOOQ0.OQ00COOOQ0:='_'+O0OOQOOOQ0.OQ00COOOQ0;
OQOOQOOOQ0:=O0OOQOOOQ0.OQ00COOOQ0;
for O0QOQOOOQ0:=0 to OC0OQOOOQ0.Count-1 do begin
O0CCO0OOQ0:=OCOOQOOOQ0;
O0OOQOOOQ0.OQ00COOOQ0:=OC0OQOOOQ0[O0QOQOOOQ0];
O0QQC0QOQ0(O0OOQOOOQ0);
O0CCO0OOQ0:=OQ0OQOOOQ0;
O0OOQOOOQ0.OQ00COOOQ0:=OQOOQOOOQ0;
O0OOQOOOQ0.OQQCQCOOQ0:=True;
OQQQC0QOQ0(O0OOQOOOQ0);
O0OOQOOOQ0.OQ00COOOQ0:=OC0OQOOOQ0[O0QOQOOOQ0];
O0CQC0QOQ0(O0OOQOOOQ0);
O0OOQOOOQ0.OQ00COOOQ0:=OQOOQOOOQ0;
OQCQC0QOQ0(O0OOQOOOQ0,OC0OQOOOQ0[O0QOQOOOQ0]);
end;
OOOOQOOOQ0:=OC00O0OOQ0.Create(nil);
OQ0CC0QOQ0(OC00O0OOQ0,OC0OQOOOQ0);
OOOOQOOOQ0.OO0C00OOQ0:='_tmp';
while OC0OQOOOQ0.Find(OOOOQOOOQ0.OO0C00OOQ0,O0QOQOOOQ0)do
OOOOQOOOQ0.OO0C00OOQ0:='_'+OOOOQOOOQ0.OO0C00OOQ0;
OQOOQOOOQ0:=OOOOQOOOQ0.OO0C00OOQ0;
for O0QOQOOOQ0:=0 to OC0OQOOOQ0.Count-1 do begin
O0CCO0OOQ0:=OCOOQOOOQ0;
OOOOQOOOQ0.OO0C00OOQ0:=OC0OQOOOQ0[O0QOQOOOQ0];
O0QQC0QOQ0(OOOOQOOOQ0);
O0CCO0OOQ0:=OQ0OQOOOQ0;
OOOOQOOOQ0.OO0C00OOQ0:=OQOOQOOOQ0;
OQQQC0QOQ0(OOOOQOOOQ0);
OOOOQOOOQ0.OO0C00OOQ0:=OC0OQOOOQ0[O0QOQOOOQ0];
O0CQC0QOQ0(OOOOQOOOQ0);
OOOOQOOOQ0.OO0C00OOQ0:=OQOOQOOOQ0;
OQCQC0QOQ0(OOOOQOOOQ0,OC0OQOOOQ0[O0QOQOOOQ0]);
end;
except
O0CCO0OOQ0:=OCOOQOOOQ0;
raise;
end;
O0CCO0OOQ0:=OQ0OQOOOQ0;
finally
OC0OQOOOQ0.Free;
O0OOQOOOQ0.Free;
OOOOQOOOQ0.Free;
end;
end;
procedure O0COQOOOQ0.OQ0CC0QOQ0(const OC0CC0QOQ0:TClass;O0OCC0QOQ0:TStrings);
var
OOQCO0OOQ0:string;
begin
if OC0CC0QOQ0=OOOCQCOOQ0 then
OOQCO0OOQ0:=OCCOQOOOQ0+'\Keys'
else
if OC0CC0QOQ0=OC00O0OOQ0 then
OOQCO0OOQ0:=OCCOQOOOQ0+'\Users'
else
if OC0CC0QOQ0=OQQCOCOOQ0 then
OOQCO0OOQ0:=OCCOQOOOQ0+'\Certificates'
else
Assert(False);
O0OCC0QOQ0.BeginUpdate;
try
if O00QO0OOQ0.OpenKeyReadOnly(OOQCO0OOQ0)then
O00QO0OOQ0.GetValueNames(O0OCC0QOQ0)
else
O0OCC0QOQ0.Clear;
finally
O00QO0OOQ0.CloseKey;
O0OCC0QOQ0.EndUpdate;
end;
end;
procedure O0COQOOOQ0.OO0QO0OOQ0(const OQ0QO0OOQ0:string);
begin
if OQ0QO0OOQ0<>OCCOQOOOQ0 then begin
OCCOQOOOQ0:=Trim(OQ0QO0OOQ0);
OQOQC0QOQ0;
end;
end;
procedure O0COQOOOQ0.OC0QO0OOQ0(const O0OQO0OOQ0:NativeUint);
begin
if O0OQO0OOQ0<>O00QO0OOQ0.RootKey then begin
O00QO0OOQ0.RootKey:=O0OQO0OOQ0;
OQOQC0QOQ0;
end;
end;
function O0COQOOOQ0.OOOQO0OOQ0:NativeUint;
begin
Result:=O00QO0OOQ0.RootKey;
end;
procedure O0COQOOOQ0.OOCOC0QOQ0;
begin
OCOQC0QOQ0;
O00QO0OOQ0.DeleteKey(OCCOQOOOQ0+'\Keys');
O00QO0OOQ0.DeleteKey(OCCOQOOOQ0+'\Users');
O00QO0OOQ0.DeleteKey(OCCOQOOOQ0+'\Certificates');
OQOQC0QOQ0;
end;
{$ENDIF}
constructor OC00O0OOQ0.Create(OOCQ00OOQ0:OQ00Q0QOQ0);
begin
inherited Create;
O0Q0O0OOQ0:=[];
O0O0O0OOQ0:=OOCQ00OOQ0;
if O0O0O0OOQ0<>nil then
O0O0O0OOQ0.OOOQQ0QOQ0.AddObject('',Self);
end;
destructor OC00O0OOQ0.Destroy;
begin
O0QC00OOQ0:=nil;
OQOC00OOQ0:='';
OCQ0O0OOQ0.Free;
inherited;
end;
procedure OC00O0OOQ0.O0COO0OOQ0(OOCC0COOQ0:OC00O0OOQ0);
begin
OOO0O0OOQ0:=OOCC0COOQ0.OOO0O0OOQ0;
O0Q0O0OOQ0:=OOCC0COOQ0.O0Q0O0OOQ0;
OQO0O0OOQ0:=OOCC0COOQ0.OQO0O0OOQ0;
OCO0O0OOQ0:=OOCC0COOQ0.OCO0O0OOQ0;
OOQ0O0OOQ0:=OOCC0COOQ0.OOQ0O0OOQ0;
OQQ0O0OOQ0:=OOCC0COOQ0.OQQ0O0OOQ0;
end;
procedure OC00O0OOQ0.AssignTo(O000QOOOQ0:TPersistent);
begin
if IsClass(O000QOOOQ0,OC00O0OOQ0)then begin
OCCQ00OOQ0;
try
OC00O0OOQ0(O000QOOOQ0).OO0C00OOQ0:=OO0C00OOQ0;
OC00O0OOQ0(O000QOOOQ0).O0OC00OOQ0:=O0OC00OOQ0;
OC00O0OOQ0(O000QOOOQ0).OQO0O0OOQ0:=OQO0O0OOQ0;
OC00O0OOQ0(O000QOOOQ0).OCO0O0OOQ0:=OCO0O0OOQ0;
OC00O0OOQ0(O000QOOOQ0).OOQ0O0OOQ0:=OOQ0O0OOQ0;
OC00O0OOQ0(O000QOOOQ0).OQQ0O0OOQ0:=OQQ0O0OOQ0;
if OC00O0OOQ0(O000QOOOQ0).OCOC00OOQ0<>nil then
OC00O0OOQ0(O000QOOOQ0).OCOC00OOQ0.Assign(OCOC00OOQ0);
finally
O00C00OOQ0;
end;
end
else
inherited;
end;
function OC00O0OOQ0.OQCOO0OOQ0:OC00O0OOQ0;
begin
Result:=OC00O0OOQ0.Create(nil);
Result.O0O0O0OOQ0:=O0O0O0OOQ0;
Result.O0COO0OOQ0(Self);
end;
procedure OC00O0OOQ0.OCCOO0OOQ0;
begin
if O0C0O0OOQ0=0 then
if(O0QC00OOQ0<>nil)and not OCQOO0OOQ0 then
O0QC00OOQ0.O0CQQ0QOQ0(Self);
end;
procedure OC00O0OOQ0.OCCQ00OOQ0;
begin
Inc(O0C0O0OOQ0);
end;
procedure OC00O0OOQ0.O00C00OOQ0;
begin
Dec(O0C0O0OOQ0);
OCCOO0OOQ0;
end;
procedure OC00O0OOQ0.OOC0O0OOQ0(const OQC0O0OOQ0:string);
begin
if OOO0O0OOQ0<>OQC0O0OOQ0 then begin
if O0QC00OOQ0<>nil then
O0QC00OOQ0.O0Q0Q0QOQ0(Self,OQC0O0OOQ0);
OOO0O0OOQ0:=OQC0O0OOQ0;
OCCOO0OOQ0;
end;
end;
procedure OC00O0OOQ0.OCC0O0OOQ0(const O00OO0OOQ0:string);
begin
if OQO0O0OOQ0<>O00OO0OOQ0 then begin
OQO0O0OOQ0:=O00OO0OOQ0;
OCCOO0OOQ0;
end;
end;
procedure OC00O0OOQ0.OO0OO0OOQ0(const OQ0OO0OOQ0:string);
begin
if OCO0O0OOQ0<>OQ0OO0OOQ0 then begin
OCO0O0OOQ0:=OQ0OO0OOQ0;
OCCOO0OOQ0;
end;
end;
procedure OC00O0OOQ0.OC0OO0OOQ0(const O0OOO0OOQ0:string);
begin
if OOQ0O0OOQ0<>O0OOO0OOQ0 then begin
if Length(OOQ0O0OOQ0)>0 then
FillChar(OOQ0O0OOQ0[1],Length(OOQ0O0OOQ0)*sizeof(Char),0);
if Length(OQQ0O0OOQ0)>0 then
FillChar(OQQ0O0OOQ0[1],Length(OQQ0O0OOQ0)*sizeof(Char),0);
OOQ0O0OOQ0:=O0OOO0OOQ0;
if O0OOO0OOQ0<>''then
OQQ0O0OOQ0:=OQ00CQQOQ0(OO0OQC0OQ0.ComputeHash(Encoding.UTF8.GetBytes(O0OOO0OOQ0)))
else
OQQ0O0OOQ0:='';
OCCOO0OOQ0;
end;
end;
procedure OC00O0OOQ0.OOOOO0OOQ0(const OQOOO0OOQ0:TScUserAuthentications);
begin
if O0Q0O0OOQ0<>OQOOO0OOQ0 then begin
O0Q0O0OOQ0:=OQOOO0OOQ0;
if(OCCCO0OOQ0 in O0Q0O0OOQ0)and(OCQ0O0OOQ0=nil)then begin
OCQ0O0OOQ0:=OOOCQCOOQ0.Create(nil);
OCQ0O0OOQ0.OOCOOOOOQ0(Self);
end;
if not(OCCCO0OOQ0 in O0Q0O0OOQ0)and(OCQ0O0OOQ0<>nil)then
FreeAndNil(OCQ0O0OOQ0);
OCCOO0OOQ0;
end;
end;
procedure OC00O0OOQ0.OCOOO0OOQ0(OCQ0COOOQ0:OOOCQCOOQ0);
begin
if OCQ0O0OOQ0<>OCQ0COOOQ0 then begin
if OCQ0O0OOQ0=nil then
raise EScError.Create(seKeyAuthNotSupported);
OCQ0O0OOQ0.Assign(OCQ0COOOQ0);
OCCOO0OOQ0;
end;
end;
procedure OC00O0OOQ0.O0QOO0OOQ0(OOQOO0OOQ0:OQ00Q0QOQ0);
var
OQQOO0OOQ0:integer;
begin
if O0O0O0OOQ0<>OOQOO0OOQ0 then begin
if O0O0O0OOQ0<>nil then begin
OQQOO0OOQ0:=O0O0O0OOQ0.OOQOQ0QOQ0(Self);
if OQQOO0OOQ0>-1 then begin
if OOQOO0OOQ0<>nil then
O0O0O0OOQ0.OOOQQ0QOQ0.Objects[OQQOO0OOQ0]:=OQCOO0OOQ0
else
O0O0O0OOQ0.OOOQQ0QOQ0.Objects[OQQOO0OOQ0]:=nil;
end;
end;
O0O0O0OOQ0:=nil;
if OOQOO0OOQ0<>nil then
OOQOO0OOQ0.O0C0Q0QOQ0(Self);
end;
end;
procedure OC00O0OOQ0.O00Q00OOQ0(const OO0Q00OOQ0:TBytes);
var
OQ0Q00OOQ0:OQQQOOQOQ0;
begin
OCOC00OOQ0.OQCCCOOOQ0:=False;
OQ0Q00OOQ0:=OQQQOOQOQ0.Create(OO0Q00OOQ0);
try
if OQ0Q00OOQ0.OQCOCQQOQ0<>OQ0OQC0OQ0 then
raise EScError.Create(seWrongDataFormat);
if OQ0Q00OOQ0.O00QQQQOQ0 then
OCOC00OOQ0.OC0QCQOOQ0(OQ0Q00OOQ0.OOQQQQQOQ0,'')
else
OCOC00OOQ0.OCCQCQOOQ0(OQ0Q00OOQ0.OOQQQQQOQ0);
finally
OQ0Q00OOQ0.Free;
end;
if not OCOC00OOQ0.OQCCCOOOQ0 then
OCOC00OOQ0.O000QCOOQ0;
end;
function OC00O0OOQ0.OC0Q00OOQ0:TBytes;
var
O0OQ00OOQ0:O00COOQOQ0;
begin
if not OCOC00OOQ0.OQCCCOOOQ0 then
raise EScError.Create(seKeyNotReady);
O0OQ00OOQ0:=O00COOQOQ0.Create;
try
O0OQ00OOQ0.OO00QQQOQ0(OQ0OQC0OQ0);
O0OQ00OOQ0.OCCCQQQOQ0(OCOC00OOQ0.OO00COOOQ0);
if OCOC00OOQ0.OO00COOOQ0 then
OCOC00OOQ0.OCO0CQOOQ0(O0OQ00OOQ0,'')
else
OCOC00OOQ0.O0OOCQOOQ0(O0OQ00OOQ0);
Result:=O0OQ00OOQ0.O0QCQQQOQ0;
finally
O0OQ00OOQ0.Free;
end;
end;
procedure OC00O0OOQ0.OOOQ00OOQ0(const OQOQ00OOQ0:TBytes);
var
OCOQ00OOQ0:OQQQOOQOQ0;
O0QQ00OOQ0:TScUserAuthentications;
OOQQ00OOQ0:Byte;
begin
OCCQ00OOQ0;
OCQOO0OOQ0:=True;
try
OCOQ00OOQ0:=OQQQOOQOQ0.Create(OQOQ00OOQ0);
try
OOQQ00OOQ0:=OCOQ00OOQ0.OQCOCQQOQ0;
if not(OOQQ00OOQ0 in[OC0OQC0OQ0,O0OOQC0OQ0,OOOOQC0OQ0])then
raise EScError.Create(seWrongDataFormat);
if OO0C00OOQ0<>string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OCOQ00OOQ0.OQ0QQQQOQ0))then
raise EScError.Create(seWrongDataFormat);
O0QQ00OOQ0:=[];
if OCOQ00OOQ0.O00QQQQOQ0 then
O0QQ00OOQ0:=O0QQ00OOQ0+[OCCCO0OOQ0];
if OCOQ00OOQ0.O00QQQQOQ0 then
O0QQ00OOQ0:=O0QQ00OOQ0+[O000O0OOQ0];
if OCOQ00OOQ0.O00QQQQOQ0 then
O0QQ00OOQ0:=O0QQ00OOQ0+[OO00O0OOQ0];
O0OC00OOQ0:=O0QQ00OOQ0;
if OOQQ00OOQ0>=O0OOQC0OQ0 then
OQ0C00OOQ0:=string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OCOQ00OOQ0.OQ0QQQQOQ0));
if OOQQ00OOQ0>=OOOOQC0OQ0 then
OC0C00OOQ0:=string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OCOQ00OOQ0.OQ0QQQQOQ0));
OQOC00OOQ0:=string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OCOQ00OOQ0.OQ0QQQQOQ0));
if OOQQ00OOQ0>=O0OOQC0OQ0 then
OQQ0O0OOQ0:=string(Encoding.ASCII.GetString(OCOQ00OOQ0.OQ0QQQQOQ0));
if(OCCCO0OOQ0 in O0OC00OOQ0)and OCOQ00OOQ0.O00QQQQOQ0 then
O00Q00OOQ0(OCOQ00OOQ0.OQ0QQQQOQ0);
finally
OCOQ00OOQ0.Free;
end;
finally
O00C00OOQ0;
OCQOO0OOQ0:=False;
end;
end;
function OC00O0OOQ0.OQQQ00OOQ0:TBytes;
var
OCQQ00OOQ0:O00COOQOQ0;
begin
SetLength(Result,0);
OCQQ00OOQ0:=O00COOQOQ0.Create;
try
OCQQ00OOQ0.OO00QQQOQ0(OOOOQC0OQ0);
OCQQ00OOQ0.OCQ0QQQOQ0(WideString(OO0C00OOQ0));
OCQQ00OOQ0.OCCCQQQOQ0(OCCCO0OOQ0 in O0OC00OOQ0);
OCQQ00OOQ0.OCCCQQQOQ0(O000O0OOQ0 in O0OC00OOQ0);
OCQQ00OOQ0.OCCCQQQOQ0(OO00O0OOQ0 in O0OC00OOQ0);
OCQQ00OOQ0.OCQ0QQQOQ0(WideString(OQ0C00OOQ0));
OCQQ00OOQ0.OCQ0QQQOQ0(WideString(OC0C00OOQ0));
if(O0QC00OOQ0<>nil)and(O0QC00OOQ0.OO00Q0QOQ0<>nil)and not O0QC00OOQ0.OO00Q0QOQ0.OQ0QQ0QOQ0 then
OCQQ00OOQ0.OOQ0QQQOQ0('')
else
OCQQ00OOQ0.OCQ0QQQOQ0(WideString(OQOC00OOQ0));
OCQQ00OOQ0.OOQ0QQQOQ0(OOOC00OOQ0);
if(OCCCO0OOQ0 in O0OC00OOQ0)and OCOC00OOQ0.OQCCCOOOQ0 then begin
OCQQ00OOQ0.OCCCQQQOQ0(True);
OCQQ00OOQ0.OQC0QQQOQ0(OC0Q00OOQ0);
end
else
OCQQ00OOQ0.OCCCQQQOQ0(False);
Result:=OCQQ00OOQ0.O0QCQQQOQ0;
finally
OCQQ00OOQ0.Free;
end;
end;
procedure OQ00Q0QOQ0.O0C0Q0QOQ0(OOC0Q0QOQ0:OC00O0OOQ0);
var
OQC0Q0QOQ0:integer;
begin
OCC0Q0QOQ0(OOC0Q0QOQ0.OO0C00OOQ0);
O0CQQ0QOQ0(OOC0Q0QOQ0);
if OOC0Q0QOQ0.O0O0O0OOQ0<>nil then begin
OQC0Q0QOQ0:=OOC0Q0QOQ0.O0O0O0OOQ0.OOQOQ0QOQ0(OOC0Q0QOQ0);
if OQC0Q0QOQ0>-1 then
OOC0Q0QOQ0.O0O0O0OOQ0.OOOQQ0QOQ0.Objects[OQC0Q0QOQ0]:=OOC0Q0QOQ0.OQCOO0OOQ0;
end;
OOC0Q0QOQ0.O0O0O0OOQ0:=Self;
OOOQQ0QOQ0.AddObject(OOC0Q0QOQ0.OO0C00OOQ0,OOC0Q0QOQ0);
end;
procedure OQ00Q0QOQ0.OCC0Q0QOQ0(const O00OQ0QOQ0:string);
begin
if O00OQ0QOQ0=''then
raise EScError.Create(seUserNameMissing);
if OQ0OQ0QOQ0(O00OQ0QOQ0)<>nil then
raise EScError.Create(seDuplicateUserName);
end;
function OQ00Q0QOQ0.OC00Q0QOQ0(O0O0Q0QOQ0:integer):OC00O0OOQ0;
begin
Result:=OC00O0OOQ0(OOOQQ0QOQ0.Objects[O0O0Q0QOQ0]);
if Result=nil then begin
Result:=OC00O0OOQ0.Create(nil);
Result.O0O0O0OOQ0:=Self;
Result.OOO0O0OOQ0:=OOOQQ0QOQ0[O0O0Q0QOQ0];
OOOQQ0QOQ0.Objects[O0O0Q0QOQ0]:=Result;
OQCQQ0QOQ0(Result);
end;
end;
procedure OQ00Q0QOQ0.OOO0Q0QOQ0(OQO0Q0QOQ0:integer;OCO0Q0QOQ0:OC00O0OOQ0);
begin
OQCOQ0QOQ0[OQO0Q0QOQ0].Assign(OCO0Q0QOQ0);
end;
procedure OQ00Q0QOQ0.O0Q0Q0QOQ0(OOQ0Q0QOQ0:OC00O0OOQ0;const OQQ0Q0QOQ0:string);
var
OCQ0Q0QOQ0:integer;
begin
OCC0Q0QOQ0(OQQ0Q0QOQ0);
OCQ0Q0QOQ0:=OOOQQ0QOQ0.IndexOfObject(OOQ0Q0QOQ0);
if OCQ0Q0QOQ0<0 then begin
OOOQQ0QOQ0.AddObject(OQQ0Q0QOQ0,OOQ0Q0QOQ0);
end
else begin
if OOQ0Q0QOQ0.OOO0O0OOQ0<>''then
OOOCQ0QOQ0(OOQ0Q0QOQ0,OQQ0Q0QOQ0);
OOOQQ0QOQ0[OCQ0Q0QOQ0]:=OQQ0Q0QOQ0;
end;
end;
function OQ00Q0QOQ0.OQ0OQ0QOQ0(const OC0OQ0QOQ0:string):OC00O0OOQ0;
var
O0OOQ0QOQ0:integer;
begin
O0OOQ0QOQ0:=OOOQQ0QOQ0.IndexOf(OC0OQ0QOQ0);
if O0OOQ0QOQ0>=0 then
Result:=OC00Q0QOQ0(O0OOQ0QOQ0)
else
Result:=nil;
end;
function OQ00Q0QOQ0.OOOOQ0QOQ0(const OQOOQ0QOQ0:string):OC00O0OOQ0;
begin
Result:=OQ0OQ0QOQ0(OQOOQ0QOQ0);
if Result=nil then
raise EScError.CreateFmt(SUserNotFound,[OQOOQ0QOQ0],seObjectNotFound);
end;
procedure OQ00Q0QOQ0.OCOOQ0QOQ0(O0QOQ0QOQ0:TStrings);
begin
OOQQQ0QOQ0(O0QOQ0QOQ0);
end;
function OQ00Q0QOQ0.OOQOQ0QOQ0(OQQOQ0QOQ0:OC00O0OOQ0):integer;
begin
Result:=OOOQQ0QOQ0.IndexOfObject(OQQOQ0QOQ0);
end;
procedure OQ00Q0QOQ0.OCQOQ0QOQ0(O0COQ0QOQ0:OC00O0OOQ0);
var
OOCOQ0QOQ0:integer;
begin
OOCOQ0QOQ0:=OOOQQ0QOQ0.IndexOfObject(O0COQ0QOQ0);
if OOCOQ0QOQ0>-1 then begin
O00CQ0QOQ0(O0COQ0QOQ0);
OOOQQ0QOQ0.Delete(OOCOQ0QOQ0);
end;
O0COQ0QOQ0.O0O0O0OOQ0:=nil;
end;
procedure OQ00Q0QOQ0.OCQCQ0QOQ0;
var
OO0OQ0QOQ0:OC00O0OOQ0;
begin
while OOOQQ0QOQ0.Count>0 do begin
OO0OQ0QOQ0:=OC00Q0QOQ0(OOOQQ0QOQ0.Count-1);
OCQOQ0QOQ0(OO0OQ0QOQ0);
OO0OQ0QOQ0.Free;
end;
end;
function OQ00Q0QOQ0.OCQQQ0QOQ0:TClass;
begin
Result:=OC00O0OOQ0;
end;
constructor OCQQQCOOQ0.Create;
begin
inherited;
O0CQQCOOQ0:=O0Q0OQQOQ0;
OOCQQCOOQ0:=OID_RSA_MGF1;
OQCQQCOOQ0:=O0Q0OQQOQ0;
end;
procedure OCQQQCOOQ0.O00CQCOOQ0(OQ0O0COOQ0:OCQQQCOOQ0);
begin
if Self<>OQ0O0COOQ0 then begin
O0CQQCOOQ0:=OQ0O0COOQ0.O0CQQCOOQ0;
OOCQQCOOQ0:=OQ0O0COOQ0.OOCQQCOOQ0;
OQCQQCOOQ0:=OQ0O0COOQ0.OQCQQCOOQ0;
end;
end;
procedure OCQQQCOOQ0.OO0CQCOOQ0(const OQ0QQCOOQ0:TBytes);
var
OC0QQCOOQ0:OQ0CQOQOQ0;
O0OQQCOOQ0:OQ0OOOQOQ0;
OOOQQCOOQ0:string;
begin
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(RSAES_OAEP_PARAMS_DESC,OQ0QQCOOQ0)then
raise EScError.Create(seWrongDataFormat);
OOOQQCOOQ0:=string(OC0QQCOOQ0['HashAlgorithm']['Algorithm'].OCCO0OQOQ0);
if OOOQQCOOQ0<>''then
O0CQQCOOQ0:=OOO0O0O0Q0.OQCQ00O0Q0(OOOQQCOOQ0)
else
O0CQQCOOQ0:=O0Q0OQQOQ0;
O0OQQCOOQ0:=OC0QQCOOQ0['MaskGenAlgorithm']['Algorithm'];
if not O0OQQCOOQ0.OOCO0OQOQ0 and(O0OQQCOOQ0.OCCO0OQOQ0<>OID_RSA_MGF1)then
raise EScError.Create(seUnknownMGFId);
OOOQQCOOQ0:=string(OC0QQCOOQ0['MaskGenAlgorithm']['Parameters']['Algorithm'].OCCO0OQOQ0);
if OOOQQCOOQ0<>''then
OQCQQCOOQ0:=OOO0O0O0Q0.OQCQ00O0Q0(OOOQQCOOQ0)
else
OQCQQCOOQ0:=O0Q0OQQOQ0;
finally
OC0QQCOOQ0.Free;
end;
end;
function OCQQQCOOQ0.OQ0CQCOOQ0:TBytes;
var
OCOQQCOOQ0:OQ0CQOQOQ0;
begin
OCOQQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OCOQQCOOQ0.OCOCO0QOQ0(RSAES_OAEP_PARAMS_DESC)then
raise EScError.Create(seWrongDataFormat);
if O0CQQCOOQ0<>O0Q0OQQOQ0 then
OCOQQCOOQ0['HashAlgorithm']['Algorithm'].OCCO0OQOQ0:=WideString(OOO0O0O0Q0.O00C00O0Q0(O0CQQCOOQ0));
if OQCQQCOOQ0<>O0Q0OQQOQ0 then begin
OCOQQCOOQ0['MaskGenAlgorithm']['Algorithm'].OCCO0OQOQ0:=WideString(OOCQQCOOQ0);
OCOQQCOOQ0['MaskGenAlgorithm']['Parameters']['Algorithm'].OCCO0OQOQ0:=WideString(OOO0O0O0Q0.O00C00O0Q0(OQCQQCOOQ0));
end;
Result:=OCOQQCOOQ0.OQOCO0QOQ0;
finally
OCOQQCOOQ0.Free;
end;
end;
constructor OOQOCCOOQ0.Create;
begin
inherited;
OQQOCCOOQ0:=O0Q0OQQOQ0;
OCQOCCOOQ0:=OID_RSA_MGF1;
O0COCCOOQ0:=O0Q0OQQOQ0;
OOCOCCOOQ0:=20;
end;
procedure OOQOCCOOQ0.O00QQCOOQ0(OQ0O0COOQ0:OOQOCCOOQ0);
begin
if Self<>OQ0O0COOQ0 then begin
OQQOCCOOQ0:=OQ0O0COOQ0.OQQOCCOOQ0;
OCQOCCOOQ0:=OQ0O0COOQ0.OCQOCCOOQ0;
O0COCCOOQ0:=OQ0O0COOQ0.O0COCCOOQ0;
OOCOCCOOQ0:=OQ0O0COOQ0.OOCOCCOOQ0;
OQCOCCOOQ0:=OQ0O0COOQ0.OQCOCCOOQ0;
end;
end;
procedure OOQOCCOOQ0.OO0QQCOOQ0(const OQ0QQCOOQ0:TBytes);
var
OC0QQCOOQ0:OQ0CQOQOQ0;
O0OQQCOOQ0:OQ0OOOQOQ0;
OOOQQCOOQ0:string;
begin
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(RSASSA_PSS_PARAMS_DESC,OQ0QQCOOQ0)then
raise EScError.Create(seWrongDataFormat);
OOOQQCOOQ0:=string(OC0QQCOOQ0['HashAlgorithm']['Algorithm'].OCCO0OQOQ0);
if OOOQQCOOQ0<>''then
OQQOCCOOQ0:=OOO0O0O0Q0.OQCQ00O0Q0(OOOQQCOOQ0)
else
OQQOCCOOQ0:=O0Q0OQQOQ0;
O0OQQCOOQ0:=OC0QQCOOQ0['MaskGenAlgorithm']['Algorithm'];
if not O0OQQCOOQ0.OOCO0OQOQ0 and(O0OQQCOOQ0.OCCO0OQOQ0<>OID_RSA_MGF1)then
raise EScError.Create(seUnknownMGFId);
OOOQQCOOQ0:=string(OC0QQCOOQ0['MaskGenAlgorithm']['Parameters']['Algorithm'].OCCO0OQOQ0);
if OOOQQCOOQ0<>''then
O0COCCOOQ0:=OOO0O0O0Q0.OQCQ00O0Q0(OOOQQCOOQ0)
else
O0COCCOOQ0:=O0Q0OQQOQ0;
if not OC0QQCOOQ0['SaltLength'].OOCO0OQOQ0 then
OOCOCCOOQ0:=OC0QQCOOQ0['SaltLength'].OO0QCOQOQ0
else
OOCOCCOOQ0:=20;
OQCOCCOOQ0:=OC0QQCOOQ0['TrailerField'].OO0QCOQOQ0;
finally
OC0QQCOOQ0.Free;
end;
end;
function OOQOCCOOQ0.OQOQQCOOQ0:TBytes;
var
OCOQQCOOQ0:OQ0CQOQOQ0;
begin
OCOQQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OCOQQCOOQ0.OCOCO0QOQ0(RSASSA_PSS_PARAMS_DESC)then
raise EScError.Create(seWrongDataFormat);
if OQQOCCOOQ0<>O0Q0OQQOQ0 then
OCOQQCOOQ0['HashAlgorithm']['Algorithm'].OCCO0OQOQ0:=WideString(OOO0O0O0Q0.O00C00O0Q0(OQQOCCOOQ0));
if O0COCCOOQ0<>O0Q0OQQOQ0 then begin
OCOQQCOOQ0['MaskGenAlgorithm']['Algorithm'].OCCO0OQOQ0:=WideString(OCQOCCOOQ0);
OCOQQCOOQ0['MaskGenAlgorithm']['Parameters']['Algorithm'].OCCO0OQOQ0:=WideString(OOO0O0O0Q0.O00C00O0Q0(O0COCCOOQ0));
end;
if OOCOCCOOQ0<>20 then
OCOQQCOOQ0['SaltLength'].OO0QCOQOQ0:=OOCOCCOOQ0;
if OQCOCCOOQ0<>0 then
OCOQQCOOQ0['TrailerField'].OO0QCOQOQ0:=OQCOCCOOQ0;
Result:=OCOQQCOOQ0.OQOCO0QOQ0;
finally
OCOQQCOOQ0.Free;
end;
end;
constructor OOQC00OOQ0.Create;
begin
inherited;
end;
constructor OOQC00OOQ0.Create(const OOO000OOQ0:string);
begin
inherited Create;
OOCC00OOQ0(OOO000OOQ0);
end;
procedure OOQC00OOQ0.OQO000OOQ0(OQ0O0COOQ0:OOQC00OOQ0);
begin
if Self<>OQ0O0COOQ0 then begin
OQQC00OOQ0:=OQ0O0COOQ0.OQQC00OOQ0;
OCQC00OOQ0:=OQ0O0COOQ0.OCQC00OOQ0;
if Assigned(O0CC00OOQ0)then
O0CC00OOQ0(Self);
end;
end;
procedure OOQC00OOQ0.OOCC00OOQ0(const OQCC00OOQ0:string);
var
OCCC00OOQ0:string;
begin
if OQQC00OOQ0<>OQCC00OOQ0 then begin
OQQC00OOQ0:=OQCC00OOQ0;
if OQCC00OOQ0=''then
OCQC00OOQ0:=''
else begin
OCCC00OOQ0:=OO00O0QOQ0(OQCC00OOQ0);
if OCCC00OOQ0<>''then
OCQC00OOQ0:=OCCC00OOQ0;
end;
if Assigned(O0CC00OOQ0)then
O0CC00OOQ0(Self);
end;
end;
function OOQC00OOQ0.O00000OOQ0:string;
begin
if OCQC00OOQ0<>''then
Result:=OCQC00OOQ0
else
Result:=OQQC00OOQ0;
end;
procedure OOQC00OOQ0.OO0000OOQ0(const OQ0000OOQ0:string);
var
OC0000OOQ0:string;
begin
if OCQC00OOQ0<>OQ0000OOQ0 then begin
OCQC00OOQ0:=OQ0000OOQ0;
OC0000OOQ0:=O0O0O0QOQ0(OQ0000OOQ0);
if OC0000OOQ0<>''then
OQQC00OOQ0:=OC0000OOQ0;
if Assigned(O0CC00OOQ0)then
O0CC00OOQ0(Self);
end;
end;
function OOQ000OOQ0.OQQ000OOQ0(OCQ000OOQ0:integer):OOQC00OOQ0;
begin
Result:=OOQC00OOQ0(Items[OCQ000OOQ0]);
end;
procedure OOQ000OOQ0.O0C000OOQ0(OOC000OOQ0:integer;OQC000OOQ0:OOQC00OOQ0);
begin
Items[OOC000OOQ0]:=OQC000OOQ0;
end;
constructor O00O00OOQ0.Create;
begin
inherited Create;
OO0O00OOQ0:=OOQC00OOQ0.Create;
end;
destructor O00O00OOQ0.Destroy;
begin
OO0O00OOQ0.Free;
inherited;
end;
procedure O00O00OOQ0.O0QO00OOQ0(OQ0O0COOQ0:O00O00OOQ0);
begin
OO0O00OOQ0.OQO000OOQ0(OQ0O0COOQ0.OO0O00OOQ0);
OQ0O00OOQ0:=OQ0O0COOQ0.OQ0O00OOQ0;
end;
procedure O00O00OOQ0.OOQO00OOQ0;
begin
OO0O00OOQ0.OCO000OOQ0:='';
SetLength(OQ0O00OOQ0,0);
end;
procedure O00O00OOQ0.OC0O00OOQ0(O0OO00OOQ0:OQ0OOOQOQ0);
var
OOOO00OOQ0:OQ0OOOQOQ0;
begin
OO0O00OOQ0.OCO000OOQ0:=O0OO00OOQ0['Algorithm'].OC0QCOQOQ0;
OOOO00OOQ0:=O0OO00OOQ0['Parameters'];
if OOOO00OOQ0.OOCO0OQOQ0 then
SetLength(OQ0O00OOQ0,0)
else
OQ0O00OOQ0:=O0OO00OOQ0['Parameters'].O0CO0OQOQ0;
end;
function O0CO00OOQ0.OOCO00OOQ0(OQCO00OOQ0:integer):O00O00OOQ0;
begin
Result:=O00O00OOQ0(Items[OQCO00OOQ0]);
end;
procedure O0CO00OOQ0.OCCO00OOQ0(O00QC0OOQ0:integer;OO0QC0OOQ0:O00O00OOQ0);
begin
Items[O00QC0OOQ0]:=OO0QC0OOQ0;
end;
destructor OC0QC0OOQ0.Destroy;
begin
O0OQC0OOQ0.Free;
OOOQC0OOQ0.Free;
inherited;
end;
procedure OC0QC0OOQ0.OCQQC0OOQ0(O000QOOOQ0:OC0QC0OOQ0);
begin
O000QOOOQ0.OQOQC0OOQ0:=OQOQC0OOQ0;
O000QOOOQ0.OCOQC0OOQ0:=OCOQC0OOQ0;
end;
function OC0QC0OOQ0.OOCQC0OOQ0(OQCQC0OOQ0:OC0QC0OOQ0):boolean;
begin
Result:=(OQOQC0OOQ0=OQCQC0OOQ0.OQOQC0OOQ0)and
(Length(OCOQC0OOQ0)=Length(OQCQC0OOQ0.OCOQC0OOQ0))and
(MemCompare(@OCOQC0OOQ0[0],@OQCQC0OOQ0.OCOQC0OOQ0[0],Length(OCOQC0OOQ0))=0);
end;
function OC0QC0OOQ0.O0QQC0OOQ0:string;
begin
if O0OQC0OOQ0=nil then
O0OQC0OOQ0:=OQQQCOQOQ0.Create(@OCOQC0OOQ0[0],0,Length(OCOQC0OOQ0),OQOQC0OOQ0)
else
O0OQC0OOQ0.OC0CCOQOQ0(@OCOQC0OOQ0[0],0,Length(OCOQC0OOQ0),OQOQC0OOQ0);
Result:=string(O0OQC0OOQ0.OOQCCOQOQ0);
end;
procedure OC0QC0OOQ0.OOQQC0OOQ0(const OQQQC0OOQ0:string);
begin
if OOOQC0OOQ0=nil then
OOOQC0OOQ0:=OCC0COQOQ0.Create(OQOQC0OOQ0)
else
OOOQC0OOQ0.O0OOCOQOQ0(OQOQC0OOQ0);
OOOQC0OOQ0.OCOOCOQOQ0(WideString(OQQQC0OOQ0));
OCOQC0OOQ0:=OOOQC0OOQ0.OOOOCOQOQ0;
end;
function O0QCC0OOQ0.OOQCC0OOQ0:OCOCC0OOQ0;
begin
case OQOQC0OOQ0 of
OOQ0OOQOQ0:
Result:=OQ0CC0OOQ0;
O0Q0OOQOQ0:
Result:=OC0CC0OOQ0;
OCQ0OOQOQ0:
Result:=O0OCC0OOQ0;
OCO0OOQOQ0:
Result:=OOOCC0OOQ0;
O0C0OOQOQ0:
Result:=OQOCC0OOQ0;
else
Result:=OC0CC0OOQ0;
end;
end;
procedure O0QCC0OOQ0.OQQCC0OOQ0(OCQCC0OOQ0:OCOCC0OOQ0);
begin
case OCQCC0OOQ0 of
OQ0CC0OOQ0:
OQOQC0OOQ0:=OOQ0OOQOQ0;
OC0CC0OOQ0:
OQOQC0OOQ0:=O0Q0OOQOQ0;
O0OCC0OOQ0:
OQOQC0OOQ0:=OCQ0OOQOQ0;
OOOCC0OOQ0:
OQOQC0OOQ0:=OCO0OOQOQ0;
OQOCC0OOQ0:
OQOQC0OOQ0:=O0C0OOQOQ0;
else
OQOQC0OOQ0:=O0Q0OOQOQ0;
end;
end;
function OOCCC0OOQ0.OQCCC0OOQ0(OCCCC0OOQ0:integer):OC0QC0OOQ0;
begin
Result:=OC0QC0OOQ0(Items[OCCCC0OOQ0]);
end;
procedure OOCCC0OOQ0.O000C0OOQ0(OO00C0OOQ0:integer;OQ00C0OOQ0:OC0QC0OOQ0);
begin
if OQ00C0OOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
Items[OO00C0OOQ0]:=OQ00C0OOQ0;
end;
function OOCCC0OOQ0.OC00C0OOQ0(const O0O0C0OOQ0:TBytes;OOO0C0OOQ0:OO0OOOQOQ0):OC0QC0OOQ0;
begin
Result:=OC0QC0OOQ0.Create;
inherited Add(Result);
Result.OCCQC0OOQ0:=OOO0C0OOQ0;
Result.O00CC0OOQ0:=O0O0C0OOQ0;
end;
function OOCCC0OOQ0.OC00C0OOQ0(const O0O0C0OOQ0:string;OOO0C0OOQ0:OO0OOOQOQ0):OC0QC0OOQ0;
begin
Result:=OC0QC0OOQ0.Create;
inherited Add(Result);
Result.OCCQC0OOQ0:=OOO0C0OOQ0;
Result.OO0CC0OOQ0:=O0O0C0OOQ0;
end;
constructor OCO0C0OOQ0.Create(const OQC0C0OOQ0:string;const OCC0C0OOQ0:TBytes;O00OC0OOQ0:OO0OOOQOQ0);
begin
inherited Create;
O0Q0C0OOQ0:=OOQC00OOQ0.Create(OQC0C0OOQ0);
if O00OC0OOQ0 in[OOQ0OOQOQ0,O0Q0OOQOQ0,OCQ0OOQOQ0,OCO0OOQOQ0,O0C0OOQOQ0]then
OOQ0C0OOQ0:=O0QCC0OOQ0.Create
else
OOQ0C0OOQ0:=OC0QC0OOQ0.Create;
OOQ0C0OOQ0.OCCQC0OOQ0:=O00OC0OOQ0;
OOQ0C0OOQ0.O00CC0OOQ0:=OCC0C0OOQ0;
end;
destructor OCO0C0OOQ0.Destroy;
begin
O0Q0C0OOQ0.Free;
OOQ0C0OOQ0.Free;
inherited;
end;
function OCO0C0OOQ0.OQ0OC0OOQ0:TBytes;
var
OCOQQCOOQ0:OQ0CQOQOQ0;
OC0OC0OOQ0:OQ0OOOQOQ0;
begin
OCOQQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OCOQQCOOQ0.OCOCO0QOQ0(ATTR_AND_VALUE_DESC)then
raise EScError.Create(seWrongDataFormat);
OCOQQCOOQ0['AttrType'].OC0QCOQOQ0:=O0Q0C0OOQ0.OCO000OOQ0;
OC0OC0OOQ0:=OCOQQCOOQ0['AttrValue'];
OC0OC0OOQ0.OOOQCOQOQ0:=OOQ0C0OOQ0.OCCQC0OOQ0;
OC0OC0OOQ0.OQCO0OQOQ0:=OOQ0C0OOQ0.O00CC0OOQ0;
Result:=OCOQQCOOQ0.OQOCO0QOQ0;
finally
OCOQQCOOQ0.Free;
end;
end;
procedure OCO0C0OOQ0.OQQ0C0OOQ0(OCQ0C0OOQ0:OOQC00OOQ0);
begin
O0Q0C0OOQ0.OQO000OOQ0(OCQ0C0OOQ0);
end;
procedure OCO0C0OOQ0.O0C0C0OOQ0(OQQQC0OOQ0:OC0QC0OOQ0);
begin
OQQQC0OOQ0.OCQQC0OOQ0(OOQ0C0OOQ0);
end;
function OQOOC0OOQ0.OCOOC0OOQ0(O0QOC0OOQ0:integer):OCO0C0OOQ0;
begin
Result:=OCO0C0OOQ0(Items[O0QOC0OOQ0]);
end;
procedure OQOOC0OOQ0.OOQOC0OOQ0(OQQOC0OOQ0:integer;OCQOC0OOQ0:OCO0C0OOQ0);
begin
if OCQOC0OOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
Items[OQQOC0OOQ0]:=OCQOC0OOQ0;
end;
constructor OOCOC0OOQ0.Create;
begin
inherited Create;
OQCOC0OOQ0:=OOQC00OOQ0.Create;
OCCOC0OOQ0:=OOCCC0OOQ0.Create;
end;
destructor OOCOC0OOQ0.Destroy;
begin
OQCOC0OOQ0.Free;
OCCOC0OOQ0.Free;
inherited;
end;
procedure OOCOC0OOQ0.OOCQQ0OOQ0(O0OO00OOQ0:OQ0OOOQOQ0);
var
OQCQQ0OOQ0,OCCQQ0OOQ0:OQ0OOOQOQ0;
O00CQ0OOQ0:integer;
begin
OQCOC0OOQ0.OCO000OOQ0:=O0OO00OOQ0['Type'].OC0QCOQOQ0;
OCCOC0OOQ0.Clear;
OQCQQ0OOQ0:=O0OO00OOQ0['Values'];
for O00CQ0OOQ0:=0 to OQCQQ0OOQ0.O0QQCOQOQ0-1 do begin
OCCQQ0OOQ0:=OQCQQ0OOQ0.OCOQCOQOQ0[O00CQ0OOQ0]['Value'];
OCCOC0OOQ0.OC00C0OOQ0(OCCQQ0OOQ0.OQCO0OQOQ0,OCCQQ0OOQ0.OOOQCOQOQ0);
end;
end;
function OOCOC0OOQ0.OC0CQ0OOQ0:TBytes;
var
OCOQQCOOQ0:OQ0CQOQOQ0;
O0OCQ0OOQ0,OC0OC0OOQ0:OQ0OOOQOQ0;
OOOCQ0OOQ0:integer;
begin
OCOQQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OCOQQCOOQ0.OCOCO0QOQ0(ATTRIBUTE_DESC)then
raise EScError.Create(seWrongDataFormat);
OCOQQCOOQ0['Type'].OC0QCOQOQ0:=OQCOC0OOQ0.OCO000OOQ0;
O0OCQ0OOQ0:=OCOQQCOOQ0['Values'];
O0OCQ0OOQ0.O0QQCOQOQ0:=OCCOC0OOQ0.Count;
for OOOCQ0OOQ0:=0 to OCCOC0OOQ0.Count-1 do begin
OC0OC0OOQ0:=O0OCQ0OOQ0.OCOQCOQOQ0[OOOCQ0OOQ0]['Value'];
OC0OC0OOQ0.OOOQCOQOQ0:=OCCOC0OOQ0[OOOCQ0OOQ0].OCCQC0OOQ0;
OC0OC0OOQ0.OQCO0OQOQ0:=OCCOC0OOQ0[OOOCQ0OOQ0].O00CC0OOQ0;
end;
Result:=OCOQQCOOQ0.OQOCO0QOQ0;
finally
OCOQQCOOQ0.Free;
end;
end;
procedure OOCOC0OOQ0.O00QQ0OOQ0(OO0QQ0OOQ0:OOQC00OOQ0);
begin
OQCOC0OOQ0.OQO000OOQ0(OO0QQ0OOQ0);
end;
procedure OOCOC0OOQ0.OQ0QQ0OOQ0(OC0QQ0OOQ0:OOCCC0OOQ0);
var
O0OQQ0OOQ0:integer;
begin
OCCOC0OOQ0.Clear;
for O0OQQ0OOQ0:=0 to OC0QQ0OOQ0.Count-1 do
OCCOC0OOQ0.OC00C0OOQ0(OC0QQ0OOQ0[O0OQQ0OOQ0].O00CC0OOQ0,OC0QQ0OOQ0[O0OQQ0OOQ0].OCCQC0OOQ0);
end;
function OOCOC0OOQ0.OOOQQ0OOQ0:integer;
begin
Result:=OCCOC0OOQ0.Count;
end;
procedure OOCOC0OOQ0.OQOQQ0OOQ0(OCOQQ0OOQ0:integer);
begin
OCCOC0OOQ0.Count:=OCOQQ0OOQ0;
end;
function OOCOC0OOQ0.O0QQQ0OOQ0(OOQQQ0OOQ0:integer):OC0QC0OOQ0;
begin
Result:=OCCOC0OOQ0.OQCCC0OOQ0(OOQQQ0OOQ0);
end;
procedure OOCOC0OOQ0.OQQQQ0OOQ0(OCQQQ0OOQ0:integer;O0CQQ0OOQ0:OC0QC0OOQ0);
begin
OCCOC0OOQ0.O000C0OOQ0(OCQQQ0OOQ0,O0CQQ0OOQ0);
end;
function OQQCQ0OOQ0.O0Q0Q0OOQ0:string;
begin
Result:=ATTRIBUTES_DESC;
end;
procedure OQQCQ0OOQ0.OOQ0Q0OOQ0(O0OO00OOQ0:OQ0OOOQOQ0);
var
OQQ0Q0OOQ0:OOCOC0OOQ0;
O00CQ0OOQ0:integer;
begin
Clear;
OCO0Q0OOQ0:=O0OO00OOQ0.OOCO0OQOQ0;
for O00CQ0OOQ0:=0 to O0OO00OOQ0.O0QQCOQOQ0-1 do begin
OQQ0Q0OOQ0:=OOCOC0OOQ0.Create;
Add(OQQ0Q0OOQ0);
OQQ0Q0OOQ0.OOCQQ0OOQ0(O0OO00OOQ0.OCOQCOQOQ0[O00CQ0OOQ0]);
end;
end;
function OQQCQ0OOQ0.OCQ0Q0OOQ0:TBytes;
var
OCOQQCOOQ0:OQ0CQOQOQ0;
O0C0Q0OOQ0:OQ0OOOQOQ0;
OOOCQ0OOQ0:integer;
begin
OCOQQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OCOQQCOOQ0.OCOCO0QOQ0(O0Q0Q0OOQ0)then
raise EScError.Create(seWrongDataFormat);
O0C0Q0OOQ0:=OCOQQCOOQ0.OQQCO0QOQ0;
O0C0Q0OOQ0.O0QQCOQOQ0:=Count;
for OOOCQ0OOQ0:=0 to Count-1 do
O0C0Q0OOQ0.OCOQCOQOQ0[OOOCQ0OOQ0].OQCO0OQOQ0:=OOC0Q0OOQ0[OOOCQ0OOQ0].OC0CQ0OOQ0;
Result:=OCOQQCOOQ0.OQOCO0QOQ0;
finally
OCOQQCOOQ0.Free;
end;
end;
function OQQCQ0OOQ0.OCQCQ0OOQ0(O0QOC0OOQ0:integer):OOCOC0OOQ0;
begin
Result:=OOCOC0OOQ0(Items[O0QOC0OOQ0]);
end;
procedure OQQCQ0OOQ0.O0CCQ0OOQ0(OQQOC0OOQ0:integer;OCQOC0OOQ0:OOCOC0OOQ0);
begin
if OCQOC0OOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
Items[OQQOC0OOQ0]:=OCQOC0OOQ0;
end;
function OQQCQ0OOQ0.OOCCQ0OOQ0(OQCCQ0OOQ0:integer):OOQC00OOQ0;
begin
Result:=OOCOC0OOQ0(Items[OQCCQ0OOQ0]).OQOCQ0OOQ0;
end;
procedure OQQCQ0OOQ0.OCCCQ0OOQ0(O000Q0OOQ0:integer;OO00Q0OOQ0:OOQC00OOQ0);
begin
OOCOC0OOQ0(Items[O000Q0OOQ0]).OQOCQ0OOQ0:=OO00Q0OOQ0;
end;
function OQQCQ0OOQ0.OQ00Q0OOQ0(OC00Q0OOQ0:integer):OOCCC0OOQ0;
begin
Result:=OOCOC0OOQ0(Items[OC00Q0OOQ0]).OCOCQ0OOQ0;
end;
procedure OQQCQ0OOQ0.O0O0Q0OOQ0(OOO0Q0OOQ0:integer;OQO0Q0OOQ0:OOCCC0OOQ0);
begin
OOCOC0OOQ0(Items[OOO0Q0OOQ0]).OCOCQ0OOQ0:=OQO0Q0OOQ0;
end;
constructor O00OQ0OOQ0.Create;
begin
inherited;
OO0OQ0OOQ0:=OQOOC0OOQ0.Create;
end;
destructor O00OQ0OOQ0.Destroy;
begin
OO0OQ0OOQ0.Free;
inherited;
end;
procedure O00OQ0OOQ0.O0CQOC0OQ0(OQ0O0COOQ0:O00OQ0OOQ0);
var
OOCQOC0OQ0,OQCQOC0OQ0:OCO0C0OOQ0;
OCCQOC0OQ0:integer;
begin
OO0OQ0OOQ0.Clear;
for OCCQOC0OQ0:=0 to OQ0O0COOQ0.OO0OQ0OOQ0.Count-1 do begin
OQCQOC0OQ0:=OQ0O0COOQ0.OO0OQ0OOQ0[OCCQOC0OQ0];
OOCQOC0OQ0:=OCO0C0OOQ0.Create(OQCQOC0OQ0.O0OOC0OOQ0.OCO000OOQ0,OQCQOC0OQ0.OOOOC0OOQ0.O00CC0OOQ0,OQCQOC0OQ0.OOOOC0OOQ0.OCCQC0OOQ0);
OO0OQ0OOQ0.Add(OOCQOC0OQ0);
end;
end;
procedure O00OQ0OOQ0.OCOQOC0OQ0(O0OO00OOQ0:OQ0OOOQOQ0);
var
O0QQOC0OQ0:OQ0OOOQOQ0;
OOQQOC0OQ0:OCO0C0OOQ0;
OOOQQCOOQ0:string;
O00CQ0OOQ0:integer;
begin
OO0OQ0OOQ0.Clear;
for O00CQ0OOQ0:=0 to O0OO00OOQ0.O0QQCOQOQ0-1 do begin
OOOQQCOOQ0:=O0OO00OOQ0.OCOQCOQOQ0[O00CQ0OOQ0]['AttrType'].OC0QCOQOQ0;
O0QQOC0OQ0:=O0OO00OOQ0.OCOQCOQOQ0[O00CQ0OOQ0]['AttrValue'];
OOQQOC0OQ0:=OCO0C0OOQ0.Create(OOOQQCOOQ0,O0QQOC0OQ0.OQCO0OQOQ0,O0QQOC0OQ0.OOOQCOQOQ0);
OO0OQ0OOQ0.Add(OOQQOC0OQ0);
end;
end;
function O00OQ0OOQ0.O00COC0OQ0:TBytes;
var
OCOQQCOOQ0:OQ0CQOQOQ0;
OOOCQ0OOQ0:integer;
begin
OCOQQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OCOQQCOOQ0.OCOCO0QOQ0(RDN_FORMAT)then
raise EScError.Create(seWrongDataFormat);
OCOQQCOOQ0.OQQCO0QOQ0.O0QQCOQOQ0:=OO0OQ0OOQ0.Count;
for OOOCQ0OOQ0:=0 to OO0OQ0OOQ0.Count-1 do
OCOQQCOOQ0.OQQCO0QOQ0.OCOQCOQOQ0[OOOCQ0OOQ0]['Attr'].OQCO0OQOQ0:=OO0OQ0OOQ0[OOOCQ0OOQ0].OQ0OC0OOQ0;
Result:=OCOQQCOOQ0.OQOCO0QOQ0;
finally
OCOQQCOOQ0.Free;
end;
end;
procedure O00OQ0OOQ0.OO0COC0OQ0;
begin
OO0OQ0OOQ0.Clear;
end;
function O00OQ0OOQ0.O0COQ0OOQ0(const OOCOQ0OOQ0:string):integer;
var
OQCOQ0OOQ0:integer;
begin
for OQCOQ0OOQ0:=0 to OO0OQ0OOQ0.Count-1 do begin
if CompareText(OO0OQ0OOQ0.O0COC0OOQ0[OQCOQ0OOQ0].O0OOC0OOQ0.OCO000OOQ0,OOCOQ0OOQ0)=0 then begin
Result:=OQCOQ0OOQ0;
Exit;
end;
end;
Result:=-1;
end;
function O00OQ0OOQ0.OCCOQ0OOQ0(const O00QOC0OQ0:string):integer;
var
OO0QOC0OQ0:OCO0C0OOQ0;
OQ0QOC0OQ0:integer;
begin
for OQ0QOC0OQ0:=0 to OO0OQ0OOQ0.Count-1 do begin
OO0QOC0OQ0:=OO0OQ0OOQ0.O0COC0OOQ0[OQ0QOC0OQ0];
if(CompareText(OO0QOC0OQ0.O0OOC0OOQ0.OCO000OOQ0,O00QOC0OQ0)=0)or(CompareText(OO0QOC0OQ0.O0OOC0OOQ0.O0Q000OOQ0,O00QOC0OQ0)=0)then begin
Result:=OQ0QOC0OQ0;
Exit;
end;
end;
Result:=-1;
end;
procedure O00OQ0OOQ0.OC0QOC0OQ0(const O0OQOC0OQ0:string);
var
OOCOQ0QOQ0:integer;
begin
OOCOQ0QOQ0:=OCCOQ0OOQ0(O0OQOC0OQ0);
if OOCOQ0QOQ0>=0 then
OO0OQ0OOQ0.Delete(OOCOQ0QOQ0);
end;
procedure O00OQ0OOQ0.OOOQOC0OQ0(const OQOQOC0OQ0:integer);
begin
OO0OQ0OOQ0.Delete(OQOQOC0OQ0);
end;
function O00OQ0OOQ0.OQ0OQ0OOQ0(OC0OQ0OOQ0:integer):OCO0C0OOQ0;
begin
Result:=OO0OQ0OOQ0.O0COC0OOQ0[OC0OQ0OOQ0];
end;
function O00OQ0OOQ0.O0OOQ0OOQ0(OOOOQ0OOQ0:integer):string;
begin
Result:=OO0OQ0OOQ0.O0COC0OOQ0[OOOOQ0OOQ0].O0OOC0OOQ0.O0Q000OOQ0;
end;
function O00OQ0OOQ0.OOQOQ0OOQ0(OQQOQ0OOQ0:integer):string;
begin
Result:=OO0OQ0OOQ0.O0COC0OOQ0[OQQOQ0OOQ0].OOOOC0OOQ0.OO0CC0OOQ0;
end;
function O00OQ0OOQ0.OQOOQ0OOQ0(const OCOOQ0OOQ0:string):string;
var
O0QOQ0OOQ0:integer;
begin
O0QOQ0OOQ0:=OCCOQ0OOQ0(OCOOQ0OOQ0);
if O0QOQ0OOQ0>=0 then
Result:=OO0OQ0OOQ0.O0COC0OOQ0[O0QOQ0OOQ0].OOOOC0OOQ0.OO0CC0OOQ0
else
raise EScError.CreateFmt(SDistinguishedNameNotFound,[OCOOQ0OOQ0],seDistinguishedNameNotFound);
end;
function O00OQ0OOQ0.OCQOQ0OOQ0:integer;
begin
Result:=OO0OQ0OOQ0.Count;
end;
function O00OQ0OOQ0.OQ0COC0OQ0(OC0COC0OQ0:O00OQ0OOQ0):boolean;
var
O0OCOC0OQ0,OOOCOC0OQ0:OCO0C0OOQ0;
OQOCOC0OQ0,OCOCOC0OQ0:integer;
begin
Result:=(OC0COC0OQ0<>nil)and(OO0OQ0OOQ0.Count=OC0COC0OQ0.OO0OQ0OOQ0.Count);
if not Result then
Exit;
for OQOCOC0OQ0:=0 to OO0OQ0OOQ0.Count-1 do begin
O0OCOC0OQ0:=OO0OQ0OOQ0.O0COC0OOQ0[OQOCOC0OQ0];
for OCOCOC0OQ0:=0 to OC0COC0OQ0.OO0OQ0OOQ0.Count-1 do begin
OOOCOC0OQ0:=OC0COC0OQ0.OO0OQ0OOQ0.O0COC0OOQ0[OCOCOC0OQ0];
if O0OCOC0OQ0.O0OOC0OOQ0.OCO000OOQ0=OOOCOC0OQ0.O0OOC0OOQ0.OCO000OOQ0 then begin
if not O0OCOC0OQ0.OOOOC0OOQ0.OOCQC0OOQ0(OOOCOC0OQ0.OOOOC0OOQ0)then begin
Result:=False;
Exit;
end;
break;
end;
end;
if OCOCOC0OQ0=OC0COC0OQ0.OO0OQ0OOQ0.Count then begin
Result:=False;
Exit;
end;
end;
end;
function O00OQ0OOQ0.ToString:string;
var
O0QCOC0OQ0:OCO0C0OOQ0;
OOQCOC0OQ0:integer;
begin
Result:='';
for OOQCOC0OQ0:=0 to OO0OQ0OOQ0.Count-1 do begin
if OOQCOC0OQ0>0 then
Result:=Result+', ';
O0QCOC0OQ0:=OO0OQ0OOQ0.O0COC0OOQ0[OOQCOC0OQ0];
Result:=Result+O0QCOC0OQ0.O0OOC0OOQ0.O0Q000OOQ0+'='+O0QCOC0OQ0.OOOOC0OOQ0.OO0CC0OOQ0;
end;
end;
constructor OCCCOC0OQ0.Create;
begin
inherited;
O000OC0OQ0:=TCRObjectList.Create;
end;
destructor OCCCOC0OQ0.Destroy;
begin
O000OC0OQ0.Free;
inherited;
end;
procedure OCCCOC0OQ0.OOQOOC0OQ0(OQ0O0COOQ0:OCCCOC0OQ0);
var
OQQOOC0OQ0:O00OQ0OOQ0;
OCCQOC0OQ0:integer;
begin
O000OC0OQ0.Clear;
for OCCQOC0OQ0:=0 to OQ0O0COOQ0.O000OC0OQ0.Count-1 do begin
OQQOOC0OQ0:=O00OQ0OOQ0.Create;
O000OC0OQ0.Add(OQQOOC0OQ0);
OQQOOC0OQ0.O0CQOC0OQ0(O00OQ0OOQ0(OQ0O0COOQ0.O000OC0OQ0[OCCQOC0OQ0]));
end;
end;
procedure OCCCOC0OQ0.O0OOOC0OQ0(O0OO00OOQ0:OQ0OOOQOQ0);
var
OOOOOC0OQ0:OQ0OOOQOQ0;
OQOOOC0OQ0:O00OQ0OOQ0;
O00CQ0OOQ0:integer;
begin
O000OC0OQ0.Clear;
for O00CQ0OOQ0:=0 to O0OO00OOQ0.O0QQCOQOQ0-1 do begin
OOOOOC0OQ0:=O0OO00OOQ0.OCOQCOQOQ0[O00CQ0OOQ0]['Attrs'];
OQOOOC0OQ0:=O00OQ0OOQ0.Create;
O000OC0OQ0.Add(OQOOOC0OQ0);
OQOOOC0OQ0.OCOQOC0OQ0(OOOOOC0OQ0);
end;
end;
function OCCCOC0OQ0.OCQOOC0OQ0:TBytes;
var
OCOQQCOOQ0:OQ0CQOQOQ0;
OOOCQ0OOQ0:integer;
begin
OCOQQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OCOQQCOOQ0.OCOCO0QOQ0(DISTINGUISHED_NAME_FORMAT)then
raise EScError.Create(seWrongDataFormat);
OCOQQCOOQ0.OQQCO0QOQ0.O0QQCOQOQ0:=O000OC0OQ0.Count;
for OOOCQ0OOQ0:=0 to O000OC0OQ0.Count-1 do
OCOQQCOOQ0.OQQCO0QOQ0.OCOQCOQOQ0[OOOCQ0OOQ0].O0CO0OQOQ0:=O00OQ0OOQ0(O000OC0OQ0[OOOCQ0OOQ0]).O00COC0OQ0;
Result:=OCOQQCOOQ0.OQOCO0QOQ0;
finally
OCOQQCOOQ0.Free;
end;
end;
procedure OCCCOC0OQ0.O0COOC0OQ0;
begin
O000OC0OQ0.Clear;
end;
function OCCCOC0OQ0.O00OOC0OQ0(const OOCOQ0OOQ0:string):integer;
var
OO0OOC0OQ0:O00OQ0OOQ0;
OQ0OOC0OQ0,OC0OOC0OQ0:integer;
OQCOQ0OOQ0:integer;
begin
OQ0OOC0OQ0:=0;
for OQCOQ0OOQ0:=0 to O000OC0OQ0.Count-1 do begin
OO0OOC0OQ0:=O00OQ0OOQ0(O000OC0OQ0.Items[OQCOQ0OOQ0]);
OC0OOC0OQ0:=OO0OOC0OQ0.O0COQ0OOQ0(OOCOQ0OOQ0);
if OC0OOC0OQ0>=0 then begin
Result:=OQ0OOC0OQ0+OC0OOC0OQ0;
Exit;
end;
OQ0OOC0OQ0:=OQ0OOC0OQ0+OO0OOC0OQ0.OQQCOC0OQ0;
end;
Result:=-1;
end;
function OCCCOC0OQ0.OO00OC0OQ0(OC0OQ0OOQ0:integer):O00OQ0OOQ0;
begin
Result:=O00OQ0OOQ0(O000OC0OQ0.Items[OC0OQ0OOQ0]);
end;
function OCCCOC0OQ0.OQ00OC0OQ0:integer;
begin
Result:=O000OC0OQ0.Count;
end;
function OCCCOC0OQ0.OC00OC0OQ0(OOOOQ0OOQ0:integer):string;
var
O0O0OC0OQ0:O00OQ0OOQ0;
OOO0OC0OQ0:integer;
begin
for OOO0OC0OQ0:=0 to O000OC0OQ0.Count-1 do begin
O0O0OC0OQ0:=O00OQ0OOQ0(O000OC0OQ0.Items[OOO0OC0OQ0]);
if O0O0OC0OQ0.OQQCOC0OQ0>OOOOQ0OOQ0 then begin
Result:=O0O0OC0OQ0.O0CCOC0OQ0[OOOOQ0OOQ0];
Exit;
end;
OOOOQ0OOQ0:=OOOOQ0OOQ0-O0O0OC0OQ0.OQQCOC0OQ0;
end;
raise Exception.CreateFmt(SListIndexError,[OOOOQ0OOQ0]);
end;
function OCCCOC0OQ0.OQQ0OC0OQ0(OQQOQ0OOQ0:integer):string;
var
OCQ0OC0OQ0:O00OQ0OOQ0;
O0C0OC0OQ0:integer;
begin
for O0C0OC0OQ0:=0 to O000OC0OQ0.Count-1 do begin
OCQ0OC0OQ0:=O00OQ0OOQ0(O000OC0OQ0.Items[O0C0OC0OQ0]);
if OCQ0OC0OQ0.OQQCOC0OQ0>OQQOQ0OOQ0 then begin
Result:=OCQ0OC0OQ0.OQCCOC0OQ0[OQQOQ0OOQ0];
Exit;
end;
OQQOQ0OOQ0:=OQQOQ0OOQ0-OCQ0OC0OQ0.OQQCOC0OQ0;
end;
raise Exception.CreateFmt(SListIndexError,[OQQOQ0OOQ0]);
end;
function OCCCOC0OQ0.OQO0OC0OQ0(const OCOOQ0OOQ0:string):string;
var
OCO0OC0OQ0:O00OQ0OOQ0;
O0Q0OC0OQ0:integer;
OOQ0OC0OQ0:integer;
begin
for OOQ0OC0OQ0:=0 to O000OC0OQ0.Count-1 do begin
OCO0OC0OQ0:=O00OQ0OOQ0(O000OC0OQ0.Items[OOQ0OC0OQ0]);
O0Q0OC0OQ0:=OCO0OC0OQ0.OCCOQ0OOQ0(OCOOQ0OOQ0);
if O0Q0OC0OQ0>=0 then begin
Result:=OCO0OC0OQ0.OOQOQ0OOQ0(O0Q0OC0OQ0);
Exit;
end;
end;
raise EScError.CreateFmt(SDistinguishedNameNotFound,[OCOOQ0OOQ0],seDistinguishedNameNotFound);
end;
function OCCCOC0OQ0.OOC0OC0OQ0:integer;
var
OQC0OC0OQ0:O00OQ0OOQ0;
OCC0OC0OQ0:integer;
begin
Result:=0;
for OCC0OC0OQ0:=0 to O000OC0OQ0.Count-1 do begin
OQC0OC0OQ0:=O00OQ0OOQ0(O000OC0OQ0.Items[OCC0OC0OQ0]);
Result:=Result+OQC0OC0OQ0.OQQCOC0OQ0;
end;
end;
function OCCCOC0OQ0.OOCOOC0OQ0(OC0COC0OQ0:OCCCOC0OQ0):boolean;
var
OQCOOC0OQ0,OCCOOC0OQ0:O00OQ0OOQ0;
OQOCOC0OQ0:integer;
begin
Result:=(OC0COC0OQ0<>nil)and(O000OC0OQ0.Count=OC0COC0OQ0.O000OC0OQ0.Count);
if not Result then
Exit;
for OQOCOC0OQ0:=0 to O000OC0OQ0.Count-1 do begin
OQCOOC0OQ0:=O00OQ0OOQ0(O000OC0OQ0.Items[OQOCOC0OQ0]);
OCCOOC0OQ0:=O00OQ0OOQ0(OC0COC0OQ0.O000OC0OQ0.Items[OQOCOC0OQ0]);
if not OQCOOC0OQ0.OQ0COC0OQ0(OCCOOC0OQ0)then begin
Result:=False;
Exit;
end;
end;
end;
function OCCCOC0OQ0.ToString:string;
var
O00Q0C0OQ0:O00OQ0OOQ0;
OOQCOC0OQ0:integer;
begin
Result:='';
for OOQCOC0OQ0:=0 to O000OC0OQ0.Count-1 do begin
if OOQCOC0OQ0>0 then
Result:=Result+', ';
O00Q0C0OQ0:=O00OQ0OOQ0(O000OC0OQ0.Items[OOQCOC0OQ0]);
Result:=Result+O00Q0C0OQ0.ToString;
end;
end;
function OCOQ0C0OQ0.O0QQ0C0OQ0(OOOOQ0OOQ0:integer):OCCCOC0OQ0;
begin
Result:=OCCCOC0OQ0(Items[OOOOQ0OOQ0]);
end;
procedure OCOQ0C0OQ0.OOQQ0C0OQ0(OQQQ0C0OQ0:integer;OCQQ0C0OQ0:OCCCOC0OQ0);
begin
if OCQQ0C0OQ0=nil then
raise EScError.Create(seInvalidInputArgs);
Items[OQQQ0C0OQ0]:=OCQQ0C0OQ0;
end;
function OQOC0C0OQ0.OCOC0C0OQ0(OOOOQ0OOQ0:integer):OOCQ0C0OQ0;
begin
Result:=OOCQ0C0OQ0(Items[OOOOQ0OOQ0]);
end;
procedure OQOC0C0OQ0.O0QC0C0OQ0(OQQQ0C0OQ0:integer;OCQQ0C0OQ0:OOCQ0C0OQ0);
begin
if OCQQ0C0OQ0=nil then
raise EScError.Create(seInvalidInputArgs);
Items[OQQQ0C0OQ0]:=OCQQ0C0OQ0;
end;
function OOOCCC0OQ0.OQOCCC0OQ0(OCOCCC0OQ0:integer):OQ0CCC0OQ0;
begin
Result:=OQ0CCC0OQ0(Items[OCOCCC0OQ0]);
end;
procedure OOOCCC0OQ0.O0QCCC0OQ0(OOQCCC0OQ0:integer;OQQCCC0OQ0:OQ0CCC0OQ0);
begin
if OQQCCC0OQ0=nil then
raise EScError.Create(seInvalidInputArgs);
Items[OOQCCC0OQ0]:=OQQCCC0OQ0;
end;
function OO0OCC0OQ0.OQ0OCC0OQ0(OC0OCC0OQ0:integer):O0Q0CC0OQ0;
begin
Result:=O0Q0CC0OQ0(Items[OC0OCC0OQ0]);
end;
procedure OO0OCC0OQ0.O0OOCC0OQ0(OOOOCC0OQ0:integer;OQOOCC0OQ0:O0Q0CC0OQ0);
begin
if OQOOCC0OQ0=nil then
raise EScError.Create(seInvalidInputArgs);
Items[OOOOCC0OQ0]:=OQOOCC0OQ0;
end;
constructor O0O0CCOOQ0.Create(const OCQ0CCOOQ0:string;O0C0CCOOQ0:boolean;const OOC0CCOOQ0:TBytes);
begin
inherited Create;
OOO0CCOOQ0:=OOQC00OOQ0.Create(OCQ0CCOOQ0);
OQO0CCOOQ0:=O0C0CCOOQ0;
OCO0CCOOQ0:=OOC0CCOOQ0;
O0Q0CCOOQ0(OOC0CCOOQ0);
end;
destructor O0O0CCOOQ0.Destroy;
begin
OOO0CCOOQ0.Free;
inherited;
end;
procedure O0O0CCOOQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
begin
end;
function O0O0CCOOQ0.ToString:string;
begin
Result:=OQ00CQQOQ0(OCO0CCOOQ0,' ');
end;
procedure OQQC0C0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
const
OQCC0C0OQ0=$80;
var
OC0QQCOOQ0:OQ0CQOQOQ0;
OCCC0C0OQ0:OQ0OOOQOQ0;
O0000C0OQ0:TBytes;
begin
SetLength(O0000C0OQ0,0);
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if OOO0CCOOQ0.OCO000OOQ0=OID_BASIC_CONSTRAINTS then begin
if not OC0QQCOOQ0.OCOCO0QOQ0(BASIC_CONSTRAINTS_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OCCC0C0OQ0:=OC0QQCOOQ0['Info'];
O0000C0OQ0:=OCCC0C0OQ0['SubjectType'].OQCO0OQOQ0;
if Length(O0000C0OQ0)>0 then
OCQC0C0OQ0:=(O0000C0OQ0[0]and OQCC0C0OQ0)<>0
else
OCQC0C0OQ0:=False;
O0CC0C0OQ0:=not OCCC0C0OQ0['Len'].OOCO0OQOQ0;
OOCC0C0OQ0:=OCCC0C0OQ0['Len'].OO0QCOQOQ0;
end
else begin
if not OC0QQCOOQ0.OCOCO0QOQ0(BASIC_CONSTRAINTS2_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OCCC0C0OQ0:=OC0QQCOOQ0['Info'];
OCQC0C0OQ0:=OCCC0C0OQ0['CA'].O00QCOQOQ0;
O0CC0C0OQ0:=not OCCC0C0OQ0['Len'].OOCO0OQOQ0;
OOCC0C0OQ0:=OCCC0C0OQ0['Len'].OO0QCOQOQ0;
end;
finally
OC0QQCOOQ0.Free;
end;
end;
function OQQC0C0OQ0.ToString:string;
begin
Result:='Subject Type=';
if OCQC0C0OQ0 then
Result:=Result+'CA'
else
Result:=Result+'End Entity';
Result:=Result+'; Path Length Constraint=';
if not O0CC0C0OQ0 then
Result:=Result+'None'
else
Result:=Result+IntToStr(OOCC0C0OQ0)
end;
procedure OQC00C0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
const
O00O0C0OQ0=$80;
OO0O0C0OQ0=$40;
OQ0O0C0OQ0=$20;
OC0O0C0OQ0=$10;
O0OO0C0OQ0=$08;
OOOO0C0OQ0=$04;
OQOO0C0OQ0=$02;
OCOO0C0OQ0=$01;
O0QO0C0OQ0=$80;
var
OC0QQCOOQ0:OQ0CQOQOQ0;
OOQO0C0OQ0:TBytes;
begin
OCC00C0OQ0:=[];
SetLength(OOQO0C0OQ0,0);
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(KEY_USAGE_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OOQO0C0OQ0:=OC0QQCOOQ0['Data'].OQCO0OQOQ0;
if Length(OOQO0C0OQ0)>0 then begin
if(OOQO0C0OQ0[0]and O00O0C0OQ0)>0 then
OCC00C0OQ0:=OCC00C0OQ0+[O0O00C0OQ0];
if(OOQO0C0OQ0[0]and OO0O0C0OQ0)>0 then
OCC00C0OQ0:=OCC00C0OQ0+[OOO00C0OQ0];
if(OOQO0C0OQ0[0]and OQ0O0C0OQ0)>0 then
OCC00C0OQ0:=OCC00C0OQ0+[OQO00C0OQ0];
if(OOQO0C0OQ0[0]and OC0O0C0OQ0)>0 then
OCC00C0OQ0:=OCC00C0OQ0+[OCO00C0OQ0];
if(OOQO0C0OQ0[0]and O0OO0C0OQ0)>0 then
OCC00C0OQ0:=OCC00C0OQ0+[O0Q00C0OQ0];
if(OOQO0C0OQ0[0]and OOOO0C0OQ0)>0 then
OCC00C0OQ0:=OCC00C0OQ0+[OOQ00C0OQ0];
if(OOQO0C0OQ0[0]and OQOO0C0OQ0)>0 then
OCC00C0OQ0:=OCC00C0OQ0+[OQQ00C0OQ0];
if(OOQO0C0OQ0[0]and OCOO0C0OQ0)>0 then
OCC00C0OQ0:=OCC00C0OQ0+[OCQ00C0OQ0];
if(Length(OOQO0C0OQ0)>1)and((OOQO0C0OQ0[1]and O0QO0C0OQ0)>0)then
OCC00C0OQ0:=OCC00C0OQ0+[O0C00C0OQ0];
end;
finally
OC0QQCOOQ0.Free;
end;
end;
function OQC00C0OQ0.ToString:string;
const
OQQO0C0OQ0:array[OOC00C0OQ0]of string=(
'Digital Signature',
'Non-Repudiation',
'Key Encipherment',
'Data Encipherment',
'Key Agreement',
'Certificate Signing',
'CRL Signing',
'Encipher Only',
'Decipher Only'
);
var
OCQO0C0OQ0:OOC00C0OQ0;
begin
Result:='';
for OCQO0C0OQ0:=Low(OOC00C0OQ0)to High(OOC00C0OQ0)do begin
if OCQO0C0OQ0 in OCC00C0OQ0 then begin
if Result<>''then
Result:=Result+', ';
Result:=Result+OQQO0C0OQ0[OCQO0C0OQ0];
end;
end;
end;
destructor OOCO0C0OQ0.Destroy;
begin
OQCO0C0OQ0.Free;
inherited;
end;
procedure OOCO0C0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
var
OC0QQCOOQ0:OQ0CQOQOQ0;
OCCO0C0OQ0:OQ0OOOQOQ0;
OOOQQCOOQ0:OOQC00OOQ0;
O00CQ0OOQ0:integer;
begin
if OQCO0C0OQ0=nil then
OQCO0C0OQ0:=OOQ000OOQ0.Create
else
OQCO0C0OQ0.Clear;
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(ENHANCED_KEY_USAGE_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OCCO0C0OQ0:=OC0QQCOOQ0['Usage'];
for O00CQ0OOQ0:=0 to OCCO0C0OQ0.O0QQCOQOQ0-1 do begin
OOOQQCOOQ0:=OOQC00OOQ0.Create(OCCO0C0OQ0.OCOQCOQOQ0[O00CQ0OOQ0]['ID'].OC0QCOQOQ0);
OQCO0C0OQ0.Add(OOOQQCOOQ0);
end;
finally
OC0QQCOOQ0.Free;
end;
end;
function OOCO0C0OQ0.ToString:string;
var
OOQCOC0OQ0:integer;
begin
Assert(OQCO0C0OQ0<>nil);
Result:='';
for OOQCOC0OQ0:=0 to OQCO0C0OQ0.Count-1 do begin
if OOQCOC0OQ0>0 then
Result:=Result+', ';
Result:=Result+OQCO0C0OQ0.OCC000OOQ0[OOQCOC0OQ0].O0Q000OOQ0+' ('+OQCO0C0OQ0.OCC000OOQ0[OOQCOC0OQ0].OCO000OOQ0+')';
end;
end;
procedure OO0QCC0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
var
OC0QQCOOQ0:OQ0CQOQOQ0;
begin
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(SUBJECT_KEY_ID_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OQ0QCC0OQ0:=string(OC0QQCOOQ0['Data'].OCCO0OQOQ0);
finally
OC0QQCOOQ0.Free;
end;
end;
function OO0QCC0OQ0.ToString:string;
begin
Result:=OQ0QCC0OQ0;
end;
destructor OOCQ0C0OQ0.Destroy;
begin
O00C0C0OQ0.Free;
inherited;
end;
procedure OOCQ0C0OQ0.OO0C0C0OQ0(O0OO00OOQ0:OQ0OOOQOQ0);
begin
OQCQ0C0OQ0:=O0OO00OOQ0.OQOQCOQOQ0;
if O0OO00OOQ0.OQOQCOQOQ0='OtherName'then
OCCQ0C0OQ0:=string(O0OO00OOQ0['TypeId'].OCCO0OQOQ0)+'='+string(O0OO00OOQ0['Value'].OCCO0OQOQ0)
else
if O0OO00OOQ0.OQOQCOQOQ0='DirectoryName'then begin
if O00C0C0OQ0=nil then
O00C0C0OQ0:=OCCCOC0OQ0.Create;
O00C0C0OQ0.O0OOOC0OQ0(O0OO00OOQ0);
OCCQ0C0OQ0:=O00C0C0OQ0.ToString;
end
else
if O0OO00OOQ0.OQOQCOQOQ0='EdiPartyName'then
OCCQ0C0OQ0:=string(O0OO00OOQ0['NameAssigner'].OCCO0OQOQ0)+'='+string(O0OO00OOQ0['PartyName'].OCCO0OQOQ0)
else
OCCQ0C0OQ0:=string(O0OO00OOQ0.OCCO0OQOQ0);
end;
function OOCQ0C0OQ0.ToString:string;
begin
if(OC0C0C0OQ0='OtherName')or(OC0C0C0OQ0='DirectoryName')or(OC0C0C0OQ0='EdiPartyName')then
Result:=OQCQ0C0OQ0+': '+OCCQ0C0OQ0
else
Result:=OQCQ0C0OQ0+'='+OCCQ0C0OQ0;
end;
destructor O0OQCC0OQ0.Destroy;
begin
OCOQCC0OQ0.Free;
inherited;
end;
procedure O0OQCC0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
var
O0QQCC0OQ0:string;
OC0QQCOOQ0:OQ0CQOQOQ0;
OOQQCC0OQ0,OQQQCC0OQ0:OQ0OOOQOQ0;
OCQQCC0OQ0:OOCQ0C0OQ0;
O00CQ0OOQ0:integer;
begin
if OCOQCC0OQ0=nil then
OCOQCC0OQ0:=OQOC0C0OQ0.Create
else
OCOQCC0OQ0.Clear;
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if OOO0CCOOQ0.OQQC00OOQ0=OID_AUTHORITY_KEY_IDENTIFIER then
O0QQCC0OQ0:=AUTHORITY_KEY_ID_EXTENSION_DESC
else
O0QQCC0OQ0:=AUTHORITY_KEY_ID_EXTENSION_DESC2;
if not OC0QQCOOQ0.OCOCO0QOQ0(O0QQCC0OQ0,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OOOQCC0OQ0:=string(OC0QQCOOQ0['KeyID'].OCCO0OQOQ0);
OQOQCC0OQ0:=string(OC0QQCOOQ0['SerialNumber'].OCCO0OQOQ0);
OOQQCC0OQ0:=OC0QQCOOQ0['Issuer'];
for O00CQ0OOQ0:=0 to OOQQCC0OQ0.O0QQCOQOQ0-1 do begin
if OOO0CCOOQ0.OQQC00OOQ0=OID_AUTHORITY_KEY_IDENTIFIER then
OQQQCC0OQ0:=OOQQCC0OQ0.OCOQCOQOQ0[O00CQ0OOQ0]['Name']
else
OQQQCC0OQ0:=OOQQCC0OQ0.OCOQCOQOQ0[O00CQ0OOQ0]['DirectoryName'];
OCQQCC0OQ0:=OOCQ0C0OQ0.Create;
OCOQCC0OQ0.Add(OCQQCC0OQ0);
OCQQCC0OQ0.OO0C0C0OQ0(OQQQCC0OQ0);
end;
finally
OC0QQCOOQ0.Free;
end;
end;
function O0OQCC0OQ0.ToString:string;
var
OOQCOC0OQ0:integer;
begin
Assert(OCOQCC0OQ0<>nil);
Result:='KeyID='+OOOQCC0OQ0;
if OCOQCC0OQ0.Count>0 then
Result:=Result+'; '#13#10'Certificate Issuer: '#13#10;
for OOQCOC0OQ0:=0 to OCOQCC0OQ0.Count-1 do begin
if OOQCOC0OQ0>0 then
Result:=Result+'; ';
Result:=Result+OCOQCC0OQ0.OOQC0C0OQ0[OOQCOC0OQ0].ToString;
end;
if OQOQCC0OQ0<>''then
Result:=Result+'; '#13#10'Certificate SerialNumber='+OQOQCC0OQ0;
end;
destructor O0CCCC0OQ0.Destroy;
begin
OOCCCC0OQ0.Free;
inherited;
end;
procedure O0CCCC0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
var
OC0QQCOOQ0:OQ0CQOQOQ0;
OQCCCC0OQ0,OCCCCC0OQ0,O000CC0OQ0,OO00CC0OQ0:OQ0OOOQOQ0;
OQ00CC0OQ0:OQ0CCC0OQ0;
O00CQ0OOQ0,OC00CC0OQ0:integer;
begin
if OOCCCC0OQ0=nil then
OOCCCC0OQ0:=OOOCCC0OQ0.Create
else
OOCCCC0OQ0.Clear;
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(CERTIFICATE_POLICIES_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OQCCCC0OQ0:=OC0QQCOOQ0['Policies'];
for O00CQ0OOQ0:=0 to OQCCCC0OQ0.O0QQCOQOQ0-1 do begin
OQ00CC0OQ0:=OQ0CCC0OQ0.Create;
OOCCCC0OQ0.Add(OQ00CC0OQ0);
OCCCCC0OQ0:=OQCCCC0OQ0.OCOQCOQOQ0[O00CQ0OOQ0];
OQ00CC0OQ0.OC0CCC0OQ0:=OCCCCC0OQ0['Identifier'].OC0QCOQOQ0;
O000CC0OQ0:=OCCCCC0OQ0['Qualifiers'];
SetLength(OQ00CC0OQ0.O0OCCC0OQ0,O000CC0OQ0.O0QQCOQOQ0);
for OC00CC0OQ0:=0 to O000CC0OQ0.O0QQCOQOQ0-1 do begin
OO00CC0OQ0:=O000CC0OQ0.OCOQCOQOQ0[OC00CC0OQ0];
OQ00CC0OQ0.O0OCCC0OQ0[OC00CC0OQ0].O00CCC0OQ0:=OO00CC0OQ0['QualifierId'].OC0QCOQOQ0;
OQ00CC0OQ0.O0OCCC0OQ0[OC00CC0OQ0].OO0CCC0OQ0:=string(OO00CC0OQ0['Qualifier'].OCCO0OQOQ0);
end;
end;
finally
OC0QQCOOQ0.Free;
end;
end;
function O0CCCC0OQ0.ToString:string;
var
O0O0CC0OQ0:OQ0CCC0OQ0;
OOO0CC0OQ0:string;
OOQCOC0OQ0,OQO0CC0OQ0:integer;
begin
Assert(OOCCCC0OQ0<>nil);
Result:='';
for OOQCOC0OQ0:=0 to OOCCCC0OQ0.Count-1 do begin
if OOQCOC0OQ0>0 then
Result:=Result+'; '#13#10;
O0O0CC0OQ0:=OOCCCC0OQ0[OOQCOC0OQ0];
Result:=Result+'['+IntToStr(OOQCOC0OQ0+1)+']'+'Certificate Policy: '#13#10;
OOO0CC0OQ0:=OO00O0QOQ0(O0O0CC0OQ0.OC0CCC0OQ0);
if OOO0CC0OQ0=''then
OOO0CC0OQ0:=O0O0CC0OQ0.OC0CCC0OQ0;
Result:=Result+'Policy Identifier='+OOO0CC0OQ0+'; '#13#10;
for OQO0CC0OQ0:=0 to Length(O0O0CC0OQ0.O0OCCC0OQ0)-1 do begin
if OQO0CC0OQ0>0 then
Result:=Result+'; '#13#10;
Result:=Result+'['+IntToStr(OOQCOC0OQ0+1)+','+IntToStr(OQO0CC0OQ0+1)+']Policy Qualifier Info: '#13#10;
OOO0CC0OQ0:=OO00O0QOQ0(O0O0CC0OQ0.O0OCCC0OQ0[OQO0CC0OQ0].O00CCC0OQ0);
if OOO0CC0OQ0=''then
OOO0CC0OQ0:=O0O0CC0OQ0.O0OCCC0OQ0[OQO0CC0OQ0].O00CCC0OQ0;
Result:=Result+'Policy Qualifier Id='+OOO0CC0OQ0+', ';
Result:=Result+'Qualifier: '+O0O0CC0OQ0.O0OCCC0OQ0[OQO0CC0OQ0].OO0CCC0OQ0;
end;
end;
end;
constructor O0Q0CC0OQ0.Create(O0C0CC0OQ0:OOQC00OOQ0;OOC0CC0OQ0:OOQC00OOQ0);
begin
inherited Create;
OOQ0CC0OQ0:=O0C0CC0OQ0;
OQQ0CC0OQ0:=OOC0CC0OQ0;
end;
destructor O0Q0CC0OQ0.Destroy;
begin
OOQ0CC0OQ0.Free;
OQQ0CC0OQ0.Free;
inherited;
end;
destructor O0QOCC0OQ0.Destroy;
begin
OOQOCC0OQ0.Free;
inherited;
end;
procedure O0QOCC0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
var
OC0QQCOOQ0:OQ0CQOQOQ0;
OQQOCC0OQ0,OCCCCC0OQ0:OQ0OOOQOQ0;
OCQOCC0OQ0:O0Q0CC0OQ0;
O0COCC0OQ0,OOCOCC0OQ0:OOQC00OOQ0;
O00CQ0OOQ0:integer;
begin
if OOQOCC0OQ0=nil then
OOQOCC0OQ0:=OO0OCC0OQ0.Create
else
OOQOCC0OQ0.Clear;
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(POLICY_MAPPINGS_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OQQOCC0OQ0:=OC0QQCOOQ0['PolicyMappings'];
for O00CQ0OOQ0:=0 to OQQOCC0OQ0.O0QQCOQOQ0-1 do begin
OCCCCC0OQ0:=OQQOCC0OQ0.OCOQCOQOQ0[O00CQ0OOQ0];
O0COCC0OQ0:=OOQC00OOQ0.Create(OCCCCC0OQ0['IssuerDomainPolicy'].OC0QCOQOQ0);
OOCOCC0OQ0:=OOQC00OOQ0.Create(OCCCCC0OQ0['SubjectDomainPolicy'].OC0QCOQOQ0);
OCQOCC0OQ0:=O0Q0CC0OQ0.Create(O0COCC0OQ0,OOCOCC0OQ0);
OOQOCC0OQ0.Add(OCQOCC0OQ0);
end;
finally
OC0QQCOOQ0.Free;
end;
end;
function O0QOCC0OQ0.ToString:string;
var
OQCOCC0OQ0:O0Q0CC0OQ0;
OOQCOC0OQ0:integer;
begin
Assert(OOQOCC0OQ0<>nil);
Result:='';
for OOQCOC0OQ0:=0 to OOQOCC0OQ0.Count-1 do begin
if OOQCOC0OQ0>0 then
Result:=Result+'; '#13#10;
OQCOCC0OQ0:=OOQOCC0OQ0[OOQCOC0OQ0];
Result:=Result+'IssuerDomainPolicy='+OQCOCC0OQ0.OCC0CC0OQ0.O0Q000OOQ0;
Result:=Result+', SubjectDomainPolicy='+OQCOCC0OQ0.O00OCC0OQ0.O0Q000OOQ0;
end;
end;
destructor O00QQC0OQ0.Destroy;
begin
OO0QQC0OQ0.Free;
inherited;
end;
procedure O00QQC0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
var
OC0QQCOOQ0:OQ0CQOQOQ0;
OQ0QQC0OQ0:OQ0OOOQOQ0;
OCQQCC0OQ0:OOCQ0C0OQ0;
O00CQ0OOQ0:integer;
begin
if OO0QQC0OQ0=nil then
OO0QQC0OQ0:=OQOC0C0OQ0.Create
else
OO0QQC0OQ0.Clear;
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(ALTERNATIVE_NAME_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OQ0QQC0OQ0:=OC0QQCOOQ0['GeneralNames'];
for O00CQ0OOQ0:=0 to OQ0QQC0OQ0.O0QQCOQOQ0-1 do begin
OCQQCC0OQ0:=OOCQ0C0OQ0.Create;
OO0QQC0OQ0.Add(OCQQCC0OQ0);
OCQQCC0OQ0.OO0C0C0OQ0(OQ0QQC0OQ0.OCOQCOQOQ0[O00CQ0OOQ0]['Name']);
end;
finally
OC0QQCOOQ0.Free;
end;
end;
function O00QQC0OQ0.ToString:string;
var
OOQCOC0OQ0:integer;
begin
Assert(OO0QQC0OQ0<>nil);
Result:='';
for OOQCOC0OQ0:=0 to OO0QQC0OQ0.Count-1 do begin
if OOQCOC0OQ0>0 then
Result:=Result+'; ';
Result:=Result+OO0QQC0OQ0.OOQC0C0OQ0[OOQCOC0OQ0].ToString;
end;
end;
destructor O0OQQC0OQ0.Destroy;
begin
OOOQQC0OQ0.Free;
inherited;
end;
procedure O0OQQC0OQ0.O0Q0CCOOQ0(const OOQ0CCOOQ0:TBytes);
var
OC0QQCOOQ0:OQ0CQOQOQ0;
OQOQQC0OQ0:OQ0OOOQOQ0;
OQQ0Q0OOQ0:OOCOC0OOQ0;
O00CQ0OOQ0:integer;
begin
if OOOQQC0OQ0=nil then
OOOQQC0OQ0:=OQQCQ0OOQ0.Create
else
OOOQQC0OQ0.Clear;
OC0QQCOOQ0:=OQ0CQOQOQ0.Create;
try
if not OC0QQCOOQ0.OCOCO0QOQ0(SUBJECT_DIRECTORY_ATTRIBUTES_EXTENSION_DESC,OOQ0CCOOQ0)then
raise EScError.Create(seWrongCertContext);
OQOQQC0OQ0:=OC0QQCOOQ0['Attributes'];
for O00CQ0OOQ0:=0 to OQOQQC0OQ0.O0QQCOQOQ0-1 do begin
OQQ0Q0OOQ0:=OOCOC0OOQ0.Create;
OOOQQC0OQ0.Add(OQQ0Q0OOQ0);
OQQ0Q0OOQ0.OOCQQ0OOQ0(OQOQQC0OQ0.OCOQCOQOQ0[O00CQ0OOQ0]);
end;
finally
OC0QQCOOQ0.Free;
end;
end;
function O0OQQC0OQ0.ToString:string;
var
OCOQQC0OQ0:OOCOC0OOQ0;
OOQCOC0OQ0,OQO0CC0OQ0:integer;
begin
Assert(OOOQQC0OQ0<>nil);
Result:='';
for OOQCOC0OQ0:=0 to OOOQQC0OQ0.Count-1 do begin
if OOQCOC0OQ0>0 then
Result:=Result+'; '#13#10;
OCOQQC0OQ0:=OOOQQC0OQ0[OOQCOC0OQ0];
Result:=Result+OCOQQC0OQ0.OQOCQ0OOQ0.O0Q000OOQ0+': ';
for OQO0CC0OQ0:=0 to OCOQQC0OQ0.O0QCQ0OOQ0-1 do begin
if OQO0CC0OQ0>0 then
Result:=Result+', ';
Result:=Result+OCOQQC0OQ0.OOQCQ0OOQ0[OQO0CC0OQ0].OO0CC0OOQ0;
end;
end;
end;
function OQ0OCCOOQ0.OC0OCCOOQ0(O0OOCCOOQ0:integer):O0O0CCOOQ0;
begin
Result:=O0O0CCOOQ0(Items[O0OOCCOOQ0]);
end;
procedure OQ0OCCOOQ0.OOOOCCOOQ0(OQOOCCOOQ0:integer;OCOOCCOOQ0:O0O0CCOOQ0);
begin
Items[OQOOCCOOQ0]:=OCOOCCOOQ0;
end;
constructor OQQCOCOOQ0.Create(OCC00COOQ0:OCCOQ0QOQ0);
begin
inherited Create;
OOCCOCOOQ0:=False;
OCQCOCOOQ0:=OCC00COOQ0;
if OCQCOCOOQ0<>nil then
OCQCOCOOQ0.OOOQQ0QOQ0.AddObject('',Self);
end;
destructor OQQCOCOOQ0.Destroy;
begin
OQOC0COOQ0;
OC00CCOOQ0:=nil;
inherited;
end;
procedure OQQCOCOOQ0.OQOC0COOQ0;
begin
OQQC0COOQ0(nil);
FreeAndNil(OOO0OCOOQ0);
FreeAndNil(OCCCOCOOQ0);
FreeAndNil(O000OCOOQ0);
FreeAndNil(OO00OCOOQ0);
FreeAndNil(O0O0OCOOQ0);
FreeAndNil(OQ00OCOOQ0);
FreeAndNil(OC00OCOOQ0);
end;
function OQQCOCOOQ0.OC0O0COOQ0:TBytes;
begin
Result:=OQO0OCOOQ0;
end;
procedure OQQCOCOOQ0.O0CC0COOQ0(OOCC0COOQ0:OQQCOCOOQ0);
var
OQCC0COOQ0:IntPtr;
begin
if(OC00CCOOQ0<>nil)and(OC00CCOOQ0.OO00Q0QOQ0<>nil)then
OQCC0COOQ0:=OC00CCOOQ0.OO00Q0QOQ0.OQC0C0QOQ0(OOCC0COOQ0.OCO0OCOOQ0)
else
OQCC0COOQ0:=nil;
OCOC0COOQ0(OQCC0COOQ0,OOCC0COOQ0.OQO0OCOOQ0);
OOCCOCOOQ0:=OOCC0COOQ0.OOCCOCOOQ0;
end;
procedure OQQCOCOOQ0.Assign(OQ0O0COOQ0:TPersistent);
begin
if IsClass(OQ0O0COOQ0,OQQCOCOOQ0)then begin
O0CC0COOQ0(OQQCOCOOQ0(OQ0O0COOQ0));
if(OC00CCOOQ0<>nil)and(OQ00CCOOQ0<>'')then
OC00CCOOQ0.O0CQQ0QOQ0(Self);
end
else
inherited Assign(OQ0O0COOQ0);
end;
function OQQCOCOOQ0.OCCC0COOQ0:OQQCOCOOQ0;
begin
Result:=OQQCOCOOQ0.Create(nil);
Result.OCQCOCOOQ0:=OCQCOCOOQ0;
Result.O0CCOCOOQ0:=O0CCOCOOQ0;
Result.O0CC0COOQ0(Self);
end;
procedure OQQCOCOOQ0.OCC0OCOOQ0(const O00OOCOOQ0:string);
begin
if O0CCOCOOQ0<>O00OOCOOQ0 then begin
if OC00CCOOQ0<>nil then
OC00CCOOQ0.OOOQOCOOQ0(Self,O00OOCOOQ0);
O0CCOCOOQ0:=O00OOCOOQ0;
end;
end;
procedure OQQCOCOOQ0.OO0OOCOOQ0(OQ0OOCOOQ0:OCCOQ0QOQ0);
var
OC0OOCOOQ0:integer;
begin
if OCQCOCOOQ0<>OQ0OOCOOQ0 then begin
if OCQCOCOOQ0<>nil then begin
OC0OOCOOQ0:=OCQCOCOOQ0.OOOCOCOOQ0(Self);
if OC0OOCOOQ0>-1 then begin
if OQ0OOCOOQ0<>nil then
OCQCOCOOQ0.OOOQQ0QOQ0.Objects[OC0OOCOOQ0]:=OCCC0COOQ0
else
OCQCOCOOQ0.OOOQQ0QOQ0.Objects[OC0OOCOOQ0]:=nil;
end;
end;
OCQCOCOOQ0:=nil;
if OQ0OOCOOQ0<>nil then
OQ0OOCOOQ0.OOQQOCOOQ0(Self);
end;
end;
procedure OQQCOCOOQ0.O0OOOCOOQ0(const OOOOOCOOQ0:boolean);
begin
if OOCCOCOOQ0<>OOOOOCOOQ0 then begin
if OOOOOCOOQ0 then begin
if OC00CCOOQ0=nil then
raise EScError.Create(seStorageNoSet)
else begin
OC00CCOOQ0.OQCQQ0QOQ0(Self);
if not OOCCOCOOQ0 then
raise EScError.Create(seStorageNoSet);
end;
end
else
OOCCOCOOQ0:=False;
end;
end;
procedure OQQCOCOOQ0.O0000COOQ0;
begin
OO00CCOOQ0:=True;
if not OO00CCOOQ0 or(OOO0OCOOQ0=nil)then
raise EScError.Create(seCertificateNotReady);
end;
class function OQQCOCOOQ0.O0Q0OCOOQ0(const OOQ0OCOOQ0,OQQ0OCOOQ0:string):string;
var
OCQ0OCOOQ0,O0C0OCOOQ0:integer;
OOC0OCOOQ0,OQC0OCOOQ0:string;
begin
Result:='';
OOC0OCOOQ0:='-----BEGIN '+OQQ0OCOOQ0+'-----';
OCQ0OCOOQ0:=Pos(OOC0OCOOQ0,OOQ0OCOOQ0);
if OCQ0OCOOQ0=0 then
Exit;
OQC0OCOOQ0:='-----END '+OQQ0OCOOQ0+'-----';
O0C0OCOOQ0:=PosEx(OQC0OCOOQ0,OOQ0OCOOQ0,OCQ0OCOOQ0);
if O0C0OCOOQ0=0 then
Exit;
OCQ0OCOOQ0:=OCQ0OCOOQ0+Length(OOC0OCOOQ0);
Result:=Trim(Copy(OOQ0OCOOQ0,OCQ0OCOOQ0,O0C0OCOOQ0-OCQ0OCOOQ0));
end;
procedure OQQCOCOOQ0.OQQC0COOQ0(OCQC0COOQ0:IntPtr);
begin
if OCO0OCOOQ0<>nil then
if(OC00CCOOQ0<>nil)and(OC00CCOOQ0.OO00Q0QOQ0<>nil)then
OC00CCOOQ0.OO00Q0QOQ0.O00OC0QOQ0(OCO0OCOOQ0);
OCO0OCOOQ0:=OCQC0COOQ0;
end;
procedure OQQCOCOOQ0.OCOC0COOQ0(O0QC0COOQ0:IntPtr;const OOQC0COOQ0:TBytes);
begin
OO00CCOOQ0:=False;
OQOC0COOQ0;
OCO0OCOOQ0:=O0QC0COOQ0;
OQO0OCOOQ0:=OOQC0COOQ0;
Assert(OOO0OCOOQ0=nil);
OOO0OCOOQ0:=OQ0CQOQOQ0.Create;
if not OOO0OCOOQ0.OCOCO0QOQ0(CERTIFICATE_DESC,OQO0OCOOQ0)then
raise EScError.Create(seWrongCertContext);
OOCCOCOOQ0:=True;
end;
procedure OQQCOCOOQ0.OQ000COOQ0(OC000COOQ0:OQQCOCOOQ0);
var
O0O00COOQ0,OOO00COOQ0:TBytes;
OQO00COOQ0:O00OOQQOQ0;
OCO00COOQ0:string;
begin
O0O00COOQ0:=OOO0OCOOQ0['TBSCertificate'].O0CO0OQOQ0;
OOO00COOQ0:=OOO0OCOOQ0['SignatureValue'].OQCO0OQOQ0;
OCO00COOQ0:=OOO0OCOOQ0['SignatureAlgorithm']['Algorithm'].OC0QCOQOQ0;
if(OCO00COOQ0=OID_SHA1_WITH_RSA_ENCRYPTION)or(OCO00COOQ0=OID_DSA_WITH_SHA1)then
OQO00COOQ0:=O0Q0OQQOQ0
else
if(OCO00COOQ0=OID_SHA256_WITH_RSA_ENCRYPTION)or(OCO00COOQ0=OID_DSA_WITH_SHA256)then
OQO00COOQ0:=OOQ0OQQOQ0
else
if(OCO00COOQ0=OID_SHA224_WITH_RSA_ENCRYPTION)or(OCO00COOQ0=OID_DSA_WITH_SHA224)then
OQO00COOQ0:=OCQ0OQQOQ0
else
if OCO00COOQ0=OID_SHA512_WITH_RSA_ENCRYPTION then
OQO00COOQ0:=OQQ0OQQOQ0
else
if OCO00COOQ0=OID_SHA384_WITH_RSA_ENCRYPTION then
OQO00COOQ0:=O0C0OQQOQ0
else
if OCO00COOQ0=OID_MD5_WITH_RSA_ENCRYPTION then
OQO00COOQ0:=OOC0OQQOQ0
else
if OCO00COOQ0=OID_MD4_WITH_RSA_ENCRYPTION then
OQO00COOQ0:=OQC0OQQOQ0
else
if OCO00COOQ0=OID_MD2_WITH_RSA_ENCRYPTION then
OQO00COOQ0:=OCC0OQQOQ0
else
raise EScError.Create(seInvalidHashAlgorithm);
Assert(OC000COOQ0<>nil);
if not OC000COOQ0.O000CCOOQ0.OOQQCOOOQ0(O0O00COOQ0,OOO00COOQ0,OQO00COOQ0)then
raise EScError.Create(seCertSignatureNotValid);
end;
procedure OQQCOCOOQ0.O0Q00COOQ0(OOQ00COOQ0:OQQCOCOOQ0);
var
OQQ00COOQ0:TDateTime;
OCQ00COOQ0:O0O0CCOOQ0;
O0C00COOQ0:boolean;
OOC00COOQ0:integer;
begin
Exit;
OQQ00COOQ0:=Now;
if(OQQ00COOQ0<O00Q0COOQ0)or(OQQ00COOQ0>OCCOOCOOQ0)then
raise EScError.Create(seCertNotValidityPeriod);
if OOQ00COOQ0<>nil then begin
if not OOOCCCOOQ0.OOCOOC0OQ0(OOQ00COOQ0.OCOCCCOOQ0)then
raise EScError.Create(seCertificateNotVerified);
O0C00COOQ0:=False;
for OOC00COOQ0:=0 to OOQ00COOQ0.OOCCCCOOQ0.Count-1 do begin
OCQ00COOQ0:=OOQ00COOQ0.OOCCCCOOQ0[OOC00COOQ0];
if IsClass(OCQ00COOQ0,OQQC0C0OQ0)then begin
O0C00COOQ0:=True;
if not OQQC0C0OQ0(OCQ00COOQ0).OO000C0OQ0 then
raise EScError.Create(seCertCANotValid);
end
else
if IsClass(OCQ00COOQ0,OQC00C0OQ0)then begin
if not(OOQ00C0OQ0 in OQC00C0OQ0(OCQ00COOQ0).O0CO0C0OQ0)then
raise EScError.Create(seCertKeyUsageNotValid);
end;
end;
if not O0C00COOQ0 then
raise EScError.Create(seCertCANotValid);
OQ000COOQ0(OOQ00COOQ0);
end;
end;
procedure OQQCOCOOQ0.OCQO0COOQ0(const O0CO0COOQ0:string;const OOCO0COOQ0:string='');
var
OQCO0COOQ0:TFileStream;
begin
OQCO0COOQ0:=TFileStream.Create(O0CO0COOQ0,fmOpenRead);
try
OCQO0COOQ0(OQCO0COOQ0,OOCO0COOQ0);
finally
OQCO0COOQ0.Free;
end;
end;
procedure OQQCOCOOQ0.OCQO0COOQ0(OQCO0COOQ0:TStream;const OOCO0COOQ0:string='');
var
OCCO0COOQ0,O00QCCOOQ0:TBytes;
OO0QCCOOQ0,OQ0QCCOOQ0:string;
begin
OO00CCOOQ0:=False;
SetLength(OCCO0COOQ0,OQCO0COOQ0.Size);
if Length(OCCO0COOQ0)>0 then
OQCO0COOQ0.Read(OCCO0COOQ0[0],Length(OCCO0COOQ0));
OO0QCCOOQ0:=Encoding.ASCII.GetString(OCCO0COOQ0);
OQ0QCCOOQ0:=O0Q0OCOOQ0(OO0QCCOOQ0,'CERTIFICATE');
if OQ0QCCOOQ0=''then
OQ0QCCOOQ0:=O0Q0OCOOQ0(OO0QCCOOQ0,'X509 CERTIFICATE');
if OQ0QCCOOQ0<>''then
O00QCCOOQ0:=TBase64.Decode(Encoding.ASCII.GetBytes(OQ0QCCOOQ0))
else
O00QCCOOQ0:=OCCO0COOQ0;
OCOC0COOQ0(nil,O00QCCOOQ0);
if not OQCCOCOOQ0 and(OC00CCOOQ0<>nil)and(OQ00CCOOQ0<>'')then
OC00CCOOQ0.O0CQQ0QOQ0(Self);
end;
procedure OQQCOCOOQ0.OC0QCCOOQ0(const O0OQCCOOQ0:string;const OOOQCCOOQ0:OQ0O00QOQ0);
var
OQOQCCOOQ0:TFileStream;
begin
OQOQCCOOQ0:=TFileStream.Create(O0OQCCOOQ0,fmCreate);
try
OC0QCCOOQ0(OQOQCCOOQ0,OOOQCCOOQ0);
finally
OQOQCCOOQ0.Free;
end;
end;
procedure OQQCOCOOQ0.OC0QCCOOQ0(OQOQCCOOQ0:TStream;const OOOQCCOOQ0:OQ0O00QOQ0);
begin
if not OO00CCOOQ0 then
raise EScError.Create(seCertificateNotReady);
if OOOQCCOOQ0=OO0O00QOQ0 then begin
OCC00QQOQ0.O0OO0QQOQ0(OQOQCCOOQ0,CERT_HEADER);
O0CQOQ0OQ0(OQOQCCOOQ0,TBase64.Encode(OQO0OCOOQ0),64,False);
OCC00QQOQ0.O0OO0QQOQ0(OQOQCCOOQ0,CERT_FOOTER);
end
else begin
OQOQCCOOQ0.WriteBuffer(OQO0OCOOQ0[0],Length(OQO0OCOOQ0));
end;
end;
function OQQCOCOOQ0.O0OO0COOQ0(OOOO0COOQ0:OQQCOCOOQ0):boolean;
begin
O0000COOQ0;
OOOO0COOQ0.O0000COOQ0;
Result:=Length(OQO0OCOOQ0)=Length(OOOO0COOQ0.OQO0OCOOQ0);
if Result then
Result:=MemCompare(@OQO0OCOOQ0[0],@OOOO0COOQ0.OQO0OCOOQ0[0],Length(OQO0OCOOQ0))=0;
end;
function OQQCOCOOQ0.OCOQCCOOQ0(const O0QQCCOOQ0:TBytes;OOQQCCOOQ0:O00OOQQOQ0=O0Q0OQQOQ0;OQQQCCOOQ0:O0Q000QOQ0=OC0000QOQ0):TBytes;
begin
O0000COOQ0;
Result:=O000CCOOQ0.O0CO0OOOQ0(O0QQCCOOQ0,OOQQCCOOQ0,OQQQCCOOQ0);
end;
function OQQCOCOOQ0.OCQQCCOOQ0(const O0CQCCOOQ0,OOCQCCOOQ0:TBytes;OQCQCCOOQ0:O00OOQQOQ0=O0Q0OQQOQ0;OCCQCCOOQ0:O0Q000QOQ0=OC0000QOQ0):boolean;
begin
O0000COOQ0;
Result:=O000CCOOQ0.OOQQCOOOQ0(O0CQCCOOQ0,OOCQCCOOQ0,OQCQCCOOQ0,OCCQCCOOQ0);
end;
function OQQCOCOOQ0.O00CCCOOQ0(const OO0CCCOOQ0:TBytes):TBytes;
begin
O0000COOQ0;
Result:=O000CCOOQ0.O0QCCOOOQ0(OO0CCCOOQ0);
end;
function OQQCOCOOQ0.OQ0CCCOOQ0(const OC0CCCOOQ0:TBytes):TBytes;
begin
O0000COOQ0;
Result:=O000CCOOQ0.OCQCCOOOQ0(OC0CCCOOQ0);
end;
procedure OQQCOCOOQ0.OQOO0COOQ0(const OCOO0COOQ0:O00OOQQOQ0;out O0QO0COOQ0:TBytes);
var
OOQO0COOQ0:THashAlgorithm;
begin
O0000COOQ0;
OOQO0COOQ0:=OOO0O0O0Q0.OQQ0O0O0Q0(OCOO0COOQ0);
try
O0QO0COOQ0:=OOQO0COOQ0.ComputeHash(OQO0OCOOQ0);
finally
OOQO0COOQ0.Free;
end;
end;
procedure OQQCOCOOQ0.OQOO0COOQ0(const OCOO0COOQ0:O00OOQQOQ0;out O0QO0COOQ0:string);
var
OQQO0COOQ0:TBytes;
begin
OQOO0COOQ0(OCOO0COOQ0,OQQO0COOQ0);
O0QO0COOQ0:=OQ00CQQOQ0(OQQO0COOQ0,':');
end;
procedure OQQCOCOOQ0.O0QOOCOOQ0;
begin
O0000COOQ0;
if OCCCOCOOQ0=nil then begin
OCCCOCOOQ0:=OCCCOC0OQ0.Create;
OCCCOCOOQ0.O0OOOC0OQ0(OOO0OCOOQ0['Issuer']);
end;
end;
procedure OQQCOCOOQ0.OOQOOCOOQ0;
begin
O0000COOQ0;
if O000OCOOQ0=nil then begin
O000OCOOQ0:=OCCCOC0OQ0.Create;
O000OCOOQ0.O0OOOC0OQ0(OOO0OCOOQ0['Subject']);
end;
end;
function OQQCOCOOQ0.OOCOOCOOQ0:OCCCOC0OQ0;
begin
O0QOOCOOQ0;
Result:=OCCCOCOOQ0;
end;
function OQQCOCOOQ0.OQCOOCOOQ0:OCCCOC0OQ0;
begin
OOQOOCOOQ0;
Result:=O000OCOOQ0;
end;
function OQQCOCOOQ0.OQQOOCOOQ0(OCQOOCOOQ0:OCCCOC0OQ0):string;
var
O0COOCOOQ0:integer;
begin
O0COOCOOQ0:=OCQOOCOOQ0.O00OOC0OQ0(OID_COMMON_NAME);
if O0COOCOOQ0<0 then begin
O0COOCOOQ0:=OCQOOCOOQ0.O00OOC0OQ0(OID_ORGANIZATIONAL_UNIT_NAME);
if O0COOCOOQ0<0 then begin
O0COOCOOQ0:=OCQOOCOOQ0.O00OOC0OQ0(OID_ORGANIZATION_NAME);
if O0COOCOOQ0<0 then begin
O0COOCOOQ0:=OCQOOCOOQ0.O00OOC0OQ0(OID_RSA_emailAddr);
if O0COOCOOQ0<0 then
O0COOCOOQ0:=0;
end;
end;
end;
Result:=OCQOOCOOQ0.OOOQ0C0OQ0[O0COOCOOQ0];
end;
function OQQCOCOOQ0.OQOOOCOOQ0:string;
begin
O0QOOCOOQ0;
Result:=OQQOOCOOQ0(OCCCOCOOQ0);
end;
function OQQCOCOOQ0.OCOOOCOOQ0:string;
begin
OOQOOCOOQ0;
Result:=OQQOOCOOQ0(O000OCOOQ0);
end;
function OQQCOCOOQ0.OCCOOCOOQ0:TDateTime;
begin
O0000COOQ0;
Result:=OOO0OCOOQ0['NotAfter'].O0OQCOQOQ0;
end;
function OQQCOCOOQ0.O00Q0COOQ0:TDateTime;
begin
O0000COOQ0;
Result:=OOO0OCOOQ0['NotBefore'].O0OQCOQOQ0;
end;
function OQQCOCOOQ0.OO0Q0COOQ0:string;
begin
O0000COOQ0;
Result:=string(OOO0OCOOQ0['SerialNumber'].OCCO0OQOQ0);
end;
function OQQCOCOOQ0.OQ0Q0COOQ0:O00O00OOQ0;
begin
O0000COOQ0;
if O0O0OCOOQ0=nil then begin
O0O0OCOOQ0:=O00O00OOQ0.Create;
O0O0OCOOQ0.OC0O00OOQ0(OOO0OCOOQ0['Signature']);
end;
Result:=O0O0OCOOQ0;
end;
function OQQCOCOOQ0.OC0Q0COOQ0:integer;
begin
O0000COOQ0;
Result:=OOO0OCOOQ0['Version'].OO0QCOQOQ0+1;
end;
procedure OQQCOCOOQ0.O0OQ0COOQ0;
var
OOOQ0COOQ0,OQOQ0COOQ0:OQ0OOOQOQ0;
OCOQ0COOQ0:O0O0CCOOQ0;
O0QQ0COOQ0:string;
OOQQ0COOQ0:TBytes;
OQQQ0COOQ0:boolean;
OCQQ0COOQ0:integer;
begin
O0000COOQ0;
if OO00OCOOQ0=nil then begin
OO00OCOOQ0:=OQ0OCCOOQ0.Create;
OOOQ0COOQ0:=OOO0OCOOQ0['Extensions'];
SetLength(OOQQ0COOQ0,0);
for OCQQ0COOQ0:=0 to OOOQ0COOQ0.O0QQCOQOQ0-1 do begin
OQOQ0COOQ0:=OOOQ0COOQ0.OCOQCOQOQ0[OCQQ0COOQ0];
O0QQ0COOQ0:=OQOQ0COOQ0['ExtnID'].OC0QCOQOQ0;
OQQQ0COOQ0:=OQOQ0COOQ0['Critical'].O00QCOQOQ0;
OOQQ0COOQ0:=OQOQ0COOQ0['ExtnValue'].OQCO0OQOQ0;
OCOQ0COOQ0:=nil;
try
if(O0QQ0COOQ0=OID_BASIC_CONSTRAINTS)or(O0QQ0COOQ0=OID_BASIC_CONSTRAINTS2)then
OCOQ0COOQ0:=OQQC0C0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if O0QQ0COOQ0=OID_KEY_USAGE then
OCOQ0COOQ0:=OQC00C0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if O0QQ0COOQ0=OID_ENHANCED_KEY_USAGE then
OCOQ0COOQ0:=OOCO0C0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if O0QQ0COOQ0=OID_SUBJECT_KEY_IDENTIFIER then
OCOQ0COOQ0:=OO0QCC0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if(O0QQ0COOQ0=OID_AUTHORITY_KEY_IDENTIFIER)or(O0QQ0COOQ0=OID_AUTHORITY_KEY_IDENTIFIER2)then
OCOQ0COOQ0:=O0OQCC0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if O0QQ0COOQ0=OID_SUBJECT_ALTERNATIVE_NAME then
OCOQ0COOQ0:=O00QQC0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if O0QQ0COOQ0=OID_ISSUER_ALTERNATIVE_NAME then
OCOQ0COOQ0:=O00QQC0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if O0QQ0COOQ0=OID_SUBJECT_DIRECTORY_ATTRIBUTES then
OCOQ0COOQ0:=O0OQQC0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if(O0QQ0COOQ0=OID_CERTIFICATE_POLICIES)or(O0QQ0COOQ0=OID_CERTIFICATE_ANY_POLICY)then
OCOQ0COOQ0:=O0CCCC0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
if O0QQ0COOQ0=OID_POLICY_MAPPINGS then
OCOQ0COOQ0:=O0QOCC0OQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0)
else
OCOQ0COOQ0:=O0O0CCOOQ0.Create(O0QQ0COOQ0,OQQQ0COOQ0,OOQQ0COOQ0);
OO00OCOOQ0.Add(OCOQ0COOQ0);
except
OCOQ0COOQ0.Free;
raise;
end;
end;
end;
end;
function OQQCOCOOQ0.O0CQ0COOQ0:OQ0OCCOOQ0;
begin
O0OQ0COOQ0;
Result:=OO00OCOOQ0;
end;
function OQQCOCOOQ0.OOCQ0COOQ0:string;
var
OQCQ0COOQ0:O0O0CCOOQ0;
OCCQ0COOQ0:integer;
begin
O0OQ0COOQ0;
Result:='';
for OCCQ0COOQ0:=0 to OO00OCOOQ0.Count-1 do begin
OQCQ0COOQ0:=OO00OCOOQ0[OCCQ0COOQ0];
if OQCQ0COOQ0 is OO0QCC0OQ0 then begin
Result:=OO0QCC0OQ0(OQCQ0COOQ0).OC0QCC0OQ0;
Exit;
end;
end;
end;
function OQQCOCOOQ0.O00C0COOQ0:OOOCQCOOQ0;
var
OO0C0COOQ0:TBytes;
OQ0C0COOQ0:OCC000QOQ0;
OC0C0COOQ0:OOCOOQQOQ0;
O0OC0COOQ0:boolean;
OOOC0COOQ0:string;
begin
O0000COOQ0;
if(OQ00OCOOQ0<>nil)and not OQ00OCOOQ0.OQCCCOOOQ0 then begin
FreeAndNil(OQ00OCOOQ0);
FreeAndNil(OC00OCOOQ0);
end;
if OQ00OCOOQ0=nil then begin
SetLength(OO0C0COOQ0,0);
if(OC00CCOOQ0<>nil)and(OC00CCOOQ0.OO00Q0QOQ0<>nil)then
OO0C0COOQ0:=OC00CCOOQ0.OO00Q0QOQ0.OOOOC0QOQ0(OCO0OCOOQ0,OQ0C0COOQ0,OC0C0COOQ0,O0OC0COOQ0);
OQ00OCOOQ0:=OOOCQCOOQ0.Create(nil);
OC00OCOOQ0:=OOOCQCOOQ0.Create(nil);
OQ00OCOOQ0.OOCOOOOOQ0(Self);
if Length(OO0C0COOQ0)=0 then begin
OOOC0COOQ0:=OOO0OCOOQ0['SubjectPublicKeyInfo']['Algorithm']['Algorithm'].OC0QCOQOQ0;
if(OOOC0COOQ0=OID_RSA_ENCRYPTION)or(OOOC0COOQ0=OID_RSA_PKCS1)then
OC0C0COOQ0:=O0COOQQOQ0
else
if OOOC0COOQ0=OID_DSA_ENCRYPTION then
OC0C0COOQ0:=OCQOOQQOQ0
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
OQ00OCOOQ0.OCOQ0OOOQ0(OOO0OCOOQ0['SubjectPublicKeyInfo']['SubjectPublicKey'].OQCO0OQOQ0,OOQ000QOQ0,OC0C0COOQ0,True);
end
else
OQ00OCOOQ0.OCOQ0OOOQ0(OO0C0COOQ0,OQ0C0COOQ0,OC0C0COOQ0,O0OC0COOQ0);
OC00OCOOQ0.Assign(OQ00OCOOQ0);
end;
Result:=OQ00OCOOQ0;
end;
procedure OQQCOCOOQ0.OO000COOQ0;
begin
if OQ00OCOOQ0<>nil then begin
try
Assert(OC00OCOOQ0<>nil);
if not OQ00OCOOQ0.OO00COOOQ0 then
raise EScError.Create(seCertKeyCannotBeChanged);
if not OQ00OCOOQ0.OOQO0OOOQ0(OC00OCOOQ0)then
raise EScError.Create(seCertKeyCannotBeChanged);
if not OC00OCOOQ0.OO00COOOQ0 then begin
if(OC00CCOOQ0<>nil)and(OC00CCOOQ0.OO00Q0QOQ0<>nil)then
OC00CCOOQ0.OO00Q0QOQ0.OQ0OC0QOQ0(OCO0OCOOQ0,OQ00OCOOQ0.O0CQ0OOOQ0);
OC00OCOOQ0.OO0Q0OOOQ0(OQ00OCOOQ0);
end;
except
OQ00OCOOQ0.OO0Q0OOOQ0(OC00OCOOQ0);
raise;
end;
end;
end;
procedure OCCOQ0QOQ0.OOQQOCOOQ0(OQQQOCOOQ0:OQQCOCOOQ0);
var
OQC0Q0QOQ0:integer;
begin
OCQQOCOOQ0(OQQQOCOOQ0.OQ00CCOOQ0);
OQQQOCOOQ0.OO00CCOOQ0:=True;
O0CQQ0QOQ0(OQQQOCOOQ0);
if OQQQOCOOQ0.OCQCOCOOQ0<>nil then begin
OQC0Q0QOQ0:=OQQQOCOOQ0.OCQCOCOOQ0.OOOCOCOOQ0(OQQQOCOOQ0);
if OQC0Q0QOQ0>-1 then
OQQQOCOOQ0.OCQCOCOOQ0.OOOQQ0QOQ0.Objects[OQC0Q0QOQ0]:=OQQQOCOOQ0.OCCC0COOQ0;
end;
OQQQOCOOQ0.OCQCOCOOQ0:=Self;
OOOQQ0QOQ0.AddObject(OQQQOCOOQ0.OQ00CCOOQ0,OQQQOCOOQ0);
end;
procedure OCCOQ0QOQ0.OCQQOCOOQ0(const O0CQOCOOQ0:string);
begin
if O0CQOCOOQ0=''then
raise EScError.Create(seCertificateNameMissing);
if OQCQOCOOQ0(O0CQOCOOQ0)<>nil then
raise EScError.Create(seDuplicateCertificateName);
end;
function OCCOQ0QOQ0.O00QOCOOQ0(OO0QOCOOQ0:integer):OQQCOCOOQ0;
begin
Result:=OQQCOCOOQ0(OOOQQ0QOQ0.Objects[OO0QOCOOQ0]);
if Result=nil then begin
Result:=OQQCOCOOQ0.Create(nil);
Result.OCQCOCOOQ0:=Self;
Result.O0CCOCOOQ0:=OOOQQ0QOQ0[OO0QOCOOQ0];
OOOQQ0QOQ0.Objects[OO0QOCOOQ0]:=Result;
end
else
Result.OCQCOCOOQ0:=Self;
end;
procedure OCCOQ0QOQ0.OQ0QOCOOQ0(OC0QOCOOQ0:integer;O0OQOCOOQ0:OQQCOCOOQ0);
begin
OOQCOCOOQ0[OC0QOCOOQ0].Assign(O0OQOCOOQ0);
end;
procedure OCCOQ0QOQ0.OOOQOCOOQ0(OQOQOCOOQ0:OQQCOCOOQ0;const OCOQOCOOQ0:string);
var
O0QQOCOOQ0:integer;
begin
OCQQOCOOQ0(OCOQOCOOQ0);
O0QQOCOOQ0:=OOOQQ0QOQ0.IndexOfObject(OQOQOCOOQ0);
if O0QQOCOOQ0<0 then begin
if OQOQOCOOQ0.OO00CCOOQ0 then begin
OQOQOCOOQ0.O0CCOCOOQ0:=OCOQOCOOQ0;
O0CQQ0QOQ0(OQOQOCOOQ0);
end;
OOOQQ0QOQ0.AddObject(OCOQOCOOQ0,OQOQOCOOQ0);
end
else begin
if OQOQOCOOQ0.O0CCOCOOQ0<>''then
if OQOQOCOOQ0.OO00CCOOQ0 then
OOOCQ0QOQ0(OQOQOCOOQ0,OCOQOCOOQ0)
else
OQ0CQ0QOQ0(OQOQOCOOQ0,OCOQOCOOQ0);
OOOQQ0QOQ0[O0QQOCOOQ0]:=OCOQOCOOQ0;
end;
end;
function OCCOQ0QOQ0.OQCQOCOOQ0(const OCCQOCOOQ0:string):OQQCOCOOQ0;
var
O00COCOOQ0:integer;
begin
O00COCOOQ0:=OOOQQ0QOQ0.IndexOf(OCCQOCOOQ0);
if O00COCOOQ0>=0 then
Result:=O00QOCOOQ0(O00COCOOQ0)
else
Result:=nil;
end;
function OCCOQ0QOQ0.OO0COCOOQ0(const OQ0COCOOQ0:string):OQQCOCOOQ0;
begin
Result:=OQCQOCOOQ0(OQ0COCOOQ0);
if Result=nil then
raise EScError.CreateFmt(SCertificateNotFound,[OQ0COCOOQ0],seObjectNotFound);
end;
procedure OCCOQ0QOQ0.OC0COCOOQ0(O0OCOCOOQ0:TStrings);
begin
OOQQQ0QOQ0(O0OCOCOOQ0);
end;
function OCCOQ0QOQ0.OOOCOCOOQ0(OQOCOCOOQ0:OQQCOCOOQ0):integer;
begin
Result:=OOOQQ0QOQ0.IndexOfObject(OQOCOCOOQ0);
end;
procedure OCCOQ0QOQ0.OCOCOCOOQ0(O0QCOCOOQ0:OQQCOCOOQ0);
var
OOCOQ0QOQ0:integer;
begin
OOCOQ0QOQ0:=OOOQQ0QOQ0.IndexOfObject(O0QCOCOOQ0);
if OOCOQ0QOQ0>-1 then begin
O00CQ0QOQ0(O0QCOCOOQ0);
OOOQQ0QOQ0.Delete(OOCOQ0QOQ0);
end;
O0QCOCOOQ0.OCQCOCOOQ0:=nil;
end;
procedure OCCOQ0QOQ0.OCQCQ0QOQ0;
var
OOCQOCOOQ0:OQQCOCOOQ0;
begin
while OOOQQ0QOQ0.Count>0 do begin
OOCQOCOOQ0:=O00QOCOOQ0(OOOQQ0QOQ0.Count-1);
OCOCOCOOQ0(OOCQOCOOQ0);
OOCQOCOOQ0.Free;
end;
end;
function OCCOQ0QOQ0.OCQQQ0QOQ0:TClass;
begin
Result:=OQQCOCOOQ0;
end;
class procedure OOQQQC0OQ0.OQQQQC0OQ0(OCQQQC0OQ0:TCRList);
var
O0CQQC0OQ0:integer;
begin
if OCQQQC0OQ0.Count>0 then begin
for O0CQQC0OQ0:=OCQQQC0OQ0.Count-1 downto 1 do
OQQCOCOOQ0(OCQQQC0OQ0.Items[O0CQQC0OQ0-1]).O0Q00COOQ0(OQQCOCOOQ0(OCQQQC0OQ0.Items[O0CQQC0OQ0]));
OQQCOCOOQ0(OCQQQC0OQ0.Items[0]).O0Q00COOQ0(nil);
end;
end;
class procedure OOCQQC0OQ0.OQCQQC0OQ0(OCCQQC0OQ0:OOOCQCOOQ0;const O00CQC0OQ0:TBytes);
begin
OCCQQC0OQ0.OQ0C0OOOQ0:=O00CQC0OQ0;
end;
class function OOCQQC0OQ0.OO0CQC0OQ0(OQ0CQC0OQ0:OOOCQCOOQ0):TBytes;
begin
Result:=OQ0CQC0OQ0.OQ0C0OOOQ0;
end;
class procedure OOCQQC0OQ0.OC0CQC0OQ0(O0OCQC0OQ0:OOOCQCOOQ0;const OOOCQC0OQ0:OOOOO0QOQ0);
begin
O0OCQC0OQ0.OCCCQCOOQ0;
O0OCQC0OQ0.OCQOOOOOQ0:=OOOCQC0OQ0;
O0OCQC0OQ0.O0QCQCOOQ0:=O0COOQQOQ0;
O0OCQC0OQ0.OQQCQCOOQ0:=True;
end;
class procedure OOCQQC0OQ0.OQOCQC0OQ0(OCOCQC0OQ0:OOOCQCOOQ0;const O0QQ0OOOQ0:TBytes;
const OOQQ0OOOQ0:OCC000QOQ0;const OQQQ0OOOQ0:OOCOOQQOQ0;const OCQQ0OOOQ0:boolean);
begin
OCOCQC0OQ0.OCOQ0OOOQ0(O0QQ0OOOQ0,OOQQ0OOOQ0,OQQQ0OOOQ0,OCQQ0OOOQ0);
end;
class function OOCQQC0OQ0.O0QCQC0OQ0(OOQCQC0OQ0:OOOCQCOOQ0):TBytes;
begin
Result:=OOQCQC0OQ0.O0CQ0OOOQ0;
end;
class procedure OOCQQC0OQ0.OQQCQC0OQ0(OCQCQC0OQ0:OOOCQCOOQ0;const OQCQ0OOOQ0:TBytes);
begin
OCQCQC0OQ0.OOCQ0OOOQ0(OQCQ0OOOQ0);
end;
class procedure O0CCQC0OQ0.OOCCQC0OQ0(OQCCQC0OQ0:OQQCOCOOQ0;O0QC0COOQ0:IntPtr;const OOQC0COOQ0:TBytes);
begin
OQCCQC0OQ0.OCOC0COOQ0(O0QC0COOQ0,OOQC0COOQ0);
end;
class procedure O0CCQC0OQ0.OCCCQC0OQ0(O000QC0OQ0:OQQCOCOOQ0;OCQC0COOQ0:IntPtr);
begin
O000QC0OQ0.OQQC0COOQ0(OCQC0COOQ0);
end;
class procedure OO00QC0OQ0.OQ00QC0OQ0(OC00QC0OQ0:O00O00OOQ0;O0OO00OOQ0:OQ0OOOQOQ0);
begin
OC00QC0OQ0.OC0O00OOQ0(O0OO00OOQ0);
end;
class procedure OO00QC0OQ0.OQ00QC0OQ0(OC00QC0OQ0:OCCCOC0OQ0;O0OO00OOQ0:OQ0OOOQOQ0);
begin
OC00QC0OQ0.O0OOOC0OQ0(O0OO00OOQ0);
end;
class procedure OO00QC0OQ0.OQ00QC0OQ0(OC00QC0OQ0:OQQCQ0OOQ0;O0OO00OOQ0:OQ0OOOQOQ0);
begin
OC00QC0OQ0.OOQ0Q0OOQ0(O0OO00OOQ0);
end;
class procedure OO00QC0OQ0.O0O0QC0OQ0(OOO0QC0OQ0:OOQC00OOQ0;OQO0QC0OQ0:TNotifyEvent);
begin
OOO0QC0OQ0.O0CC00OOQ0:=OQO0QC0OQ0;
end;
initialization
OO0OQC0OQ0:=THash_SHA1.Create;
OCC0QC0OQ0:=GetCurrentDir;
O00OQC0OQ0:=TScRandomLFSR.Create;
finalization
FreeAndNil(O00OQC0OQ0);
FreeAndNil(OO0OQC0OQ0);
end.
