//////////////////////////////////////////////////
//  SecureBridge Components
//  Copyright © 2007-2020 Devart. All right reserved.
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsUtilsUni;
interface
uses
{$IFDEF MSWINDOWS}
Windows,Messages,
{$ENDIF}
{$IFDEF POSIX}
Posix.SysSocket,
{$ENDIF}
{$IFDEF NEXTGEN}
Generics.Collections,
{$ENDIF}
{$IFDEF HAVE_COMPRESS_INTERNAL}
ZLib,ZLibConst,
{$ENDIF}
SysUtils,Classes,SyncObjs,
CLRClasses,CRTypes,CRFunctions,CRVio,CRVioTcp,
{$IFNDEF UNIDACPRO}
TdsSSLConsts;
{$ELSE}
TdsSSLConstsUni;
{$ENDIF}
{$UNDEF TRIAL}
{$UNDEF TRIAL_BPLCALL}
type
OCCCCOQOQ0=(
OC0CCOQOQ0,
O0OCCOQOQ0,
OOOCCOQOQ0,
OQOCCOQOQ0,
OCOCCOQOQ0,
O0QCCOQOQ0,
OOQCCOQOQ0,
OQQCCOQOQ0,
OCQCCOQOQ0,
O0CCCOQOQ0,
OOCCCOQOQ0,
OQCCCOQOQ0
);
TScSymmetricAlgorithms=set of OCCCCOQOQ0;
OOQ0COQOQ0=(
O000COQOQ0,
OO00COQOQ0,
OQ00COQOQ0,
OC00COQOQ0,
O0O0COQOQ0,
OOO0COQOQ0,
OQO0COQOQ0,
OCO0COQOQ0,
O0Q0COQOQ0
);
OC0OCOQOQ0=(OQQ0COQOQ0,OCQ0COQOQ0,O0C0COQOQ0,OOC0COQOQ0,OQC0COQOQ0,OCC0COQOQ0,O00OCOQOQ0,OO0OCOQOQ0,OQ0OCOQOQ0);
TScHashAlgorithms=set of OC0OCOQOQ0;
OQQOCOQOQ0=(O0OOCOQOQ0,OOOOCOQOQ0,OQOOCOQOQ0,OCOOCOQOQ0,O0QOCOQOQ0,OOQOCOQOQ0);
TScHMACAlgorithms=set of OQQOCOQOQ0;
OC0QQOQOQ0=(
OCQOCOQOQ0,O0COCOQOQ0,
OOCOCOQOQ0,OQCOCOQOQ0,
OCCOCOQOQ0,O00QQOQOQ0,OO0QQOQOQ0,
OQ0QQOQOQ0);
TScKeyExchangeAlgorithms=set of OC0QQOQOQ0;
OCOQQOQOQ0=(O0OQQOQOQ0,OOOQQOQOQ0,OQOQQOQOQ0);
TScAsymmetricAlgorithms=set of OCOQQOQOQ0;
O0CCQOQOQ0=(O0QQQOQOQ0,OOQQQOQOQ0,OQQQQOQOQ0,
OCQQQOQOQ0,O0CQQOQOQ0,OOCQQOQOQ0,
OQCQQOQOQ0,OCCQQOQOQ0,
O00CQOQOQ0,OO0CQOQOQ0,OQ0CQOQOQ0,
OC0CQOQOQ0,O0OCQOQOQ0,OOOCQOQOQ0,OQOCQOQOQ0,
OCOCQOQOQ0,O0QCQOQOQ0,OOQCQOQOQ0,OQQCQOQOQ0,OCQCQOQOQ0);
OCOOQOQOQ0=(
OOCCQOQOQ0,OQCCQOQOQ0,OCCCQOQOQ0,
O000QOQOQ0,OO00QOQOQ0,OQ00QOQOQ0,OC00QOQOQ0,
O0O0QOQOQ0,OOO0QOQOQ0,OQO0QOQOQ0,OCO0QOQOQ0,
O0Q0QOQOQ0,OOQ0QOQOQ0,OQQ0QOQOQ0,
OCQ0QOQOQ0,O0C0QOQOQ0,OOC0QOQOQ0,OQC0QOQOQ0,OCC0QOQOQ0,
O00OQOQOQ0,OO0OQOQOQ0,OQ0OQOQOQ0,OC0OQOQOQ0,
O0OOQOQOQ0,OOOOQOQOQ0,
OQOOQOQOQ0
);
OCQOQOQOQ0=(O0QOQOQOQ0,OOQOQOQOQ0,OQQOQOQOQ0);
TScCompressionAlgorithms=set of OCQOQOQOQ0;
OCCOQOQOQ0=(O0COQOQOQ0,OOCOQOQOQ0,OQCOQOQOQ0);
O0OQO0QOQ0=(O00QO0QOQ0,OO0QO0QOQ0,OQ0QO0QOQ0,OC0QO0QOQ0);
TScSSHChannelPermissions=set of O0OQO0QOQ0;
O0QQO0QOQ0=(OOOQO0QOQ0,OQOQO0QOQ0,OCOQO0QOQ0);
type
EScError=class(Exception)
protected
FErrorCode:TScErrorCode;
public
constructor Create(const OOQQO0QOQ0:string);overload;
constructor Create(OQQQO0QOQ0:TScErrorCode);overload;
{$EXTERNALSYM EScError.Create}
constructor CreateFmt(const OCQQO0QOQ0:string;const O0CQO0QOQ0:array of const;OOCQO0QOQ0:TScErrorCode);
{$EXTERNALSYM EScError.CreateFmt}
function Clone:EScError;
property ErrorCode:TScErrorCode read FErrorCode;
end;
OQCQO0QOQ0=class(TCollectionItem)
protected
function OCCQO0QOQ0:string;virtual;
procedure O00CO0QOQ0(const OO0CO0QOQ0:string);virtual;
public
property OQ0CO0QOQ0:string read OCCQO0QOQ0 write O00CO0QOQ0;
end;
OC0CO0QOQ0=class of OQCQO0QOQ0;
O0OCO0QOQ0=class(TOwnedCollection)
private
OOOCO0QOQ0:TNotifyEvent;
function OQOCO0QOQ0:string;
procedure OOQCO0QOQ0(const OO0CO0QOQ0:string);
protected
procedure Update(OQCCO0QOQ0:TCollectionItem);override;
public
procedure Assign(O000O0QOQ0:TPersistent);override;
public
constructor Create(OQ00O0QOQ0:TPersistent;OC00O0QOQ0:OC0CO0QOQ0);
property O0O0O0QOQ0:TNotifyEvent read OOOCO0QOQ0 write OOOCO0QOQ0;
property OOO0O0QOQ0:string read OQOCO0QOQ0 write OOQCO0QOQ0;
end;
OQO0O0QOQ0=class
private
OCO0O0QOQ0:TStream;
O0Q0O0QOQ0:Int64;
OOQ0O0QOQ0:Int64;
public
constructor Create(OCQ0O0QOQ0:TStream;O0C0O0QOQ0,OOC0O0QOQ0:Int64);
procedure OQC0O0QOQ0(OCC0O0QOQ0:TStream;O00OO0QOQ0,OO0OO0QOQ0:Int64);
procedure OQ0OO0QOQ0(O000O0QOQ0:OQO0O0QOQ0);
property OC0OO0QOQ0:TStream read OCO0O0QOQ0;
property O0OOO0QOQ0:Int64 read O0Q0O0QOQ0;
property OOOOO0QOQ0:Int64 read OOQ0O0QOQ0;
end;
OQOOO0QOQ0=class
protected
procedure OCOOO0QOQ0(O0QOO0QOQ0:OQOOO0QOQ0);
function OQQOO0QOQ0:OQOOO0QOQ0;virtual;abstract;
public
procedure OCQOO0QOQ0(O000O0QOQ0:OQOOO0QOQ0);virtual;abstract;
end;
O0COO0QOQ0=class of OQOOO0QOQ0;
OOCOO0QOQ0=class
private
OQCOO0QOQ0:TCRObjectList;
function OCCOO0QOQ0:integer;
function O00Q00QOQ0(OO0Q00QOQ0:integer):OQOOO0QOQ0;
procedure OQ0Q00QOQ0(OC0Q00QOQ0:integer;O0OQ00QOQ0:OQOOO0QOQ0);
protected
procedure OOOQ00QOQ0(OQOQ00QOQ0:OQOOO0QOQ0);
function OCOQ00QOQ0:O0COO0QOQ0;virtual;
public
constructor Create;
destructor Destroy;override;
procedure OQQQ00QOQ0(O000O0QOQ0:OOCOO0QOQ0);virtual;
function OOCQ00QOQ0(OQCQ00QOQ0:OQOOO0QOQ0):integer;
procedure OCCQ00QOQ0;
procedure O00C00QOQ0(OO0C00QOQ0:integer);
function OQ0C00QOQ0(OC0C00QOQ0:OQOOO0QOQ0):integer;
procedure O0OC00QOQ0(OOOC00QOQ0:integer;OQOC00QOQ0:OQOOO0QOQ0);
function OCOC00QOQ0(O0QC00QOQ0:OQOOO0QOQ0):integer;
property OOQC00QOQ0:integer read OCCOO0QOQ0;
property OQQC00QOQ0[Index:integer]:OQOOO0QOQ0 read O00Q00QOQ0 write OQ0Q00QOQ0;
end;
OCQC00QOQ0=procedure(O0CC00QOQ0:TObject;OOCC00QOQ0:TCRVioTcp)of object;
OQCC00QOQ0=procedure(OCCC00QOQ0:TObject;O00000QOQ0:Exception)of object;
OO0000QOQ0=function(OQ0000QOQ0:TObject):boolean of object;
OC0000QOQ0=record
O0O000QOQ0:TNotifyEvent;
OOO000QOQ0:TNotifyEvent;
OQO000QOQ0:OCQC00QOQ0;
OCO000QOQ0:OQCC00QOQ0;
O0Q000QOQ0:OO0000QOQ0;
end;
OOQ000QOQ0=class(TThread)
private
OQQ000QOQ0:TNotifyEvent;
OCQ000QOQ0:TNotifyEvent;
O0C000QOQ0:OCQC00QOQ0;
OOC000QOQ0:OQCC00QOQ0;
OQC000QOQ0:OO0000QOQ0;
OCC000QOQ0:TCRVioTcp;
O00O00QOQ0:boolean;
procedure OO0O00QOQ0(const OQ0O00QOQ0:string;const OC0O00QOQ0:integer;const O0OO00QOQ0:TIPVersion;
OOOO00QOQ0:integer;OQOO00QOQ0:boolean;OCOO00QOQ0:integer);
function OOQO00QOQ0:boolean;
protected
procedure Execute;override;
public
constructor Create(out OCCO00QOQ0:OOQ000QOQ0;const O00QC0QOQ0:OC0000QOQ0;
const OO0QC0QOQ0:string;const OQ0QC0QOQ0:integer;const OC0QC0QOQ0:TIPVersion;
O0OQC0QOQ0:integer;OOOQC0QOQ0:boolean;OQOQC0QOQ0:integer);
destructor Destroy;override;
property O0QQC0QOQ0:boolean read O00O00QOQ0;
property OOQQC0QOQ0:TCRVioTcp read OCC000QOQ0;
property OQQQC0QOQ0:TNotifyEvent read OQQ000QOQ0 write OQQ000QOQ0;
property OCQQC0QOQ0:TNotifyEvent read OCQ000QOQ0 write OCQ000QOQ0;
property O0CQC0QOQ0:OCQC00QOQ0 read O0C000QOQ0 write O0C000QOQ0;
property OOCQC0QOQ0:OQCC00QOQ0 read OOC000QOQ0 write OOC000QOQ0;
property OQCQC0QOQ0:OO0000QOQ0 read OQC000QOQ0 write OQC000QOQ0;
end;
OCCQC0QOQ0=procedure(O00CC0QOQ0:TStream;const OO0CC0QOQ0:TBytes;OQ0CC0QOQ0:integer)of object;
OC0CC0QOQ0=function(O0OCC0QOQ0:TStream;var OOOCC0QOQ0:TBytes;OQOCC0QOQ0:integer):integer of object;
OCOCC0QOQ0=interface
['{94EC0E52-388C-49DA-A1C6-3DEF7B27C117}']
procedure O0QCC0QOQ0(const OOQCC0QOQ0:TValueArr;OQQCC0QOQ0,OCQCC0QOQ0:cardinal;
const O0CCC0QOQ0:TValueArr;OOCCC0QOQ0:cardinal;var OQCCC0QOQ0:cardinal;OCCCC0QOQ0:boolean=True);
function O000C0QOQ0(const OO00C0QOQ0:TValueArr;var OQ00C0QOQ0,OC00C0QOQ0:cardinal;
const O0O0C0QOQ0:TValueArr;OOO0C0QOQ0:cardinal;var OQO0C0QOQ0:cardinal):boolean;
procedure OCO0C0QOQ0(O0Q0C0QOQ0:TStream;OOQ0C0QOQ0:OCCQC0QOQ0);
procedure OQQ0C0QOQ0(OCQ0C0QOQ0:TStream;O0C0C0QOQ0:OC0CC0QOQ0);
end;
OOC0C0QOQ0=class(TInterfacedObject,OCOCC0QOQ0)
private
{$IFDEF HAVE_COMPRESS_INTERNAL}
O0OQQQOCQ0:TZStreamRec;
OOOQQQOCQ0:TZStreamRec;
OQOQQQOCQ0:Boolean;
OCOQQQOCQ0:Boolean;
O0QQQQOCQ0:TBytes;
OOQQQQOCQ0:TBytes;
procedure OQQQQQOCQ0;
procedure OCQQQQOCQ0;
function O0CQQQOCQ0(OOCQQQOCQ0:Integer):Integer;
function OQCQQQOCQ0(OCCQQQOCQ0:Integer):Integer;
{$ENDIF}
public
constructor Create;
destructor Destroy;override;
procedure O0QCC0QOQ0(const OOQCC0QOQ0:TValueArr;OQQCC0QOQ0,OCQCC0QOQ0:cardinal;
const O0CCC0QOQ0:TValueArr;OOCCC0QOQ0:cardinal;var OQCCC0QOQ0:cardinal;OCCCC0QOQ0:boolean=True);
function O000C0QOQ0(const OO00C0QOQ0:TValueArr;var OQ00C0QOQ0,OC00C0QOQ0:cardinal;
const O0O0C0QOQ0:TValueArr;OOO0C0QOQ0:cardinal;var OQO0C0QOQ0:cardinal):boolean;
procedure OCO0C0QOQ0(O0Q0C0QOQ0:TStream;OOQ0C0QOQ0:OCCQC0QOQ0);
procedure OQQ0C0QOQ0(OCQ0C0QOQ0:TStream;O0C0C0QOQ0:OC0CC0QOQ0);
end;
O00OC0QOQ0=class
private
OO0OC0QOQ0:TCriticalSection;
OQ0OC0QOQ0:TEvent;
OC0OC0QOQ0:integer;
O0OOC0QOQ0:integer;
OOOOC0QOQ0:TThreadID;
public
constructor Create;
destructor Destroy;override;
function OOQOC0QOQ0(OQQOC0QOQ0:cardinal=INFINITE):boolean;
procedure OQCOC0QOQ0;
property OCCOC0QOQ0:integer read OC0OC0QOQ0;
end;
O00QQ0QOQ0=class
public
class function OO0QQ0QOQ0(OQ0QQ0QOQ0:TStream):string;
class procedure OOOQQ0QOQ0(OQOQQ0QOQ0:TStream;const OCOQQ0QOQ0:string);
end;
OOQQQ0QOQ0=procedure(OQQQQ0QOQ0:TObject)of object;
OCQQQ0QOQ0=procedure(O0CQQ0QOQ0:TObject;OOCQQ0QOQ0:Exception)of object;
OQCQQ0QOQ0=procedure(OCCQQ0QOQ0:TObject;O00CQ0QOQ0:Boolean)of object;
OO0CQ0QOQ0=procedure(OQ0CQ0QOQ0:TObject;const OC0CQ0QOQ0:string)of object;
O0OCQ0QOQ0=procedure(OOOCQ0QOQ0:TObject;OQOCQ0QOQ0:Exception)of object;
OCOCQ0QOQ0=procedure(O0QCQ0QOQ0:TObject;const OOQCQ0QOQ0:string)of object;
OQQCQ0QOQ0=procedure(OCQCQ0QOQ0:TObject;const O0CCQ0QOQ0:string;OOCCQ0QOQ0:Exception)of object;
OQCCQ0QOQ0=class
private
OCCCQ0QOQ0:TCriticalSection;
O000Q0QOQ0:OCOCQ0QOQ0;
OO00Q0QOQ0:OCOCQ0QOQ0;
OQ00Q0QOQ0:OCOCQ0QOQ0;
OC00Q0QOQ0:OQQCQ0QOQ0;
protected
procedure O0O0Q0QOQ0(const OOO0Q0QOQ0:string);virtual;
procedure OQO0Q0QOQ0(const OCO0Q0QOQ0:string);virtual;
procedure O0Q0Q0QOQ0(const OOQ0Q0QOQ0:string);virtual;
procedure OQQ0Q0QOQ0(const OCQ0Q0QOQ0:string;O0C0Q0QOQ0:Exception);virtual;
public
constructor Create;
destructor Destroy;override;
property OCC0Q0QOQ0:OCOCQ0QOQ0 read O000Q0QOQ0 write O000Q0QOQ0;
property O00OQ0QOQ0:OCOCQ0QOQ0 read OO00Q0QOQ0 write OO00Q0QOQ0;
property OO0OQ0QOQ0:OCOCQ0QOQ0 read OQ00Q0QOQ0 write OQ00Q0QOQ0;
property OQ0OQ0QOQ0:OQQCQ0QOQ0 read OC00Q0QOQ0 write OC00Q0QOQ0;
end;
OC0OQ0QOQ0=class
public
class procedure O0OOQ0QOQ0(OOOOQ0QOQ0:OQCCQ0QOQ0;const OOO0Q0QOQ0:string);overload;
class procedure O0OOQ0QOQ0(OOOOQ0QOQ0:OQCCQ0QOQ0;const OOO0Q0QOQ0:string;const OQOOQ0QOQ0:array of const);overload;
class procedure OCOOQ0QOQ0(O0QOQ0QOQ0:OQCCQ0QOQ0;const OCO0Q0QOQ0:string);overload;
class procedure OCOOQ0QOQ0(O0QOQ0QOQ0:OQCCQ0QOQ0;const OCO0Q0QOQ0:string;const OOQOQ0QOQ0:array of const);overload;
class procedure OQQOQ0QOQ0(OCQOQ0QOQ0:OQCCQ0QOQ0;const OOQ0Q0QOQ0:string);overload;
class procedure OQQOQ0QOQ0(OCQOQ0QOQ0:OQCCQ0QOQ0;const OOQ0Q0QOQ0:string;const O0COQ0QOQ0:array of const);overload;
class procedure OOCOQ0QOQ0(OQCOQ0QOQ0:OQCCQ0QOQ0;const OCQ0Q0QOQ0:string;O0C0Q0QOQ0:Exception);overload;
class procedure OOCOQ0QOQ0(OQCOQ0QOQ0:OQCCQ0QOQ0;const OCQ0Q0QOQ0:string;const OCCOQ0QOQ0:array of const;O0C0Q0QOQ0:Exception);overload;
end;
function O00QOCOOQ0(const OO0QOCOOQ0:string):Encoding;
procedure O0OQOCOOQ0(const OOOQOCOOQ0:string;const OQOQOCOOQ0:Char;out OCOQOCOOQ0:TStringArray);overload;
function O0OQOCOOQ0(const OOOQOCOOQ0:string;const OQOQOCOOQ0:Char):TStringList;overload;
procedure O0OQOCOOQ0(OCQQOCOOQ0:TStrings;const OOOQOCOOQ0:string;const OQOQOCOOQ0:Char;O0CQOCOOQ0:Boolean);overload;
function OCCQOCOOQ0(const O00COCOOQ0:string):string;
function OQ0COCOOQ0(const OC0COCOOQ0:TBytes):string;overload;
function OQ0COCOOQ0(const OC0COCOOQ0:TBytes;const OQOCOCOOQ0:string):string;overload;
function OCOCOCOOQ0(const O0QCOCOOQ0:string):TBytes;
function OOCCOCOOQ0(const OQCCOCOOQ0:Char):Boolean;
function OCCCOCOOQ0(const O000OCOOQ0,OO00OCOOQ0:string):boolean;
function OC00OCOOQ0:TDateTime;
procedure OCO0OCOOQ0(O0Q0OCOOQ0:TCriticalSection);
procedure OOQ0OCOOQ0(OQQ0OCOOQ0:TCriticalSection);
function OCQ0OCOOQ0(O0C0OCOOQ0:Exception):Exception;
function OOC0OCOOQ0:integer;
{$IFDEF VER16P}
{$IFNDEF MSWINDOWS}
function GetCurrentThreadID:TThreadID;
{$ENDIF}
{$ENDIF}
{$IFNDEF VER16P}
function GetHomePath:string;
{$ENDIF}
{$IFDEF POSIX}
type
TSockAddr=sockaddr;
{$EXTERNALSYM TSockAddr}
{$ENDIF}
{$IFNDEF VER7P}
const
HoursPerDay=24;
MinsPerHour=60;
SecsPerMin=60;
UnixDateDelta=25569;
{$ENDIF}
var
OQC0OCOOQ0:OQCCQ0QOQ0;
const
OCC0OCOOQ0=32*1024;
const
O00OOCOOQ0='SecureBridge';
implementation
uses
StrUtils,Types,
{$IFDEF MSWINDOWS}
{$IFDEF WIN32_64}SysConst,Registry,{$ENDIF}
WinSock;
{$ENDIF}
{$IFDEF POSIX}
Posix.SysTime,Posix.Time,Posix.UTime,
Posix.NetinetIn,Posix.Errno;
{$ENDIF}
{$IFDEF UNIX}
Sockets,baseunix,unix,unixutil,netdb;
{$ENDIF}
resourcestring
SInvalidMask='''%s'' is an invalid mask at (%d)';
const
OO0OOCOOQ0:packed array[0..255]of array[1..2]of Char=
('00','01','02','03','04','05','06','07','08','09','0a','0b','0c','0d','0e','0f',
'10','11','12','13','14','15','16','17','18','19','1a','1b','1c','1d','1e','1f',
'20','21','22','23','24','25','26','27','28','29','2a','2b','2c','2d','2e','2f',
'30','31','32','33','34','35','36','37','38','39','3a','3b','3c','3d','3e','3f',
'40','41','42','43','44','45','46','47','48','49','4a','4b','4c','4d','4e','4f',
'50','51','52','53','54','55','56','57','58','59','5a','5b','5c','5d','5e','5f',
'60','61','62','63','64','65','66','67','68','69','6a','6b','6c','6d','6e','6f',
'70','71','72','73','74','75','76','77','78','79','7a','7b','7c','7d','7e','7f',
'80','81','82','83','84','85','86','87','88','89','8a','8b','8c','8d','8e','8f',
'90','91','92','93','94','95','96','97','98','99','9a','9b','9c','9d','9e','9f',
'a0','a1','a2','a3','a4','a5','a6','a7','a8','a9','aa','ab','ac','ad','ae','af',
'b0','b1','b2','b3','b4','b5','b6','b7','b8','b9','ba','bb','bc','bd','be','bf',
'c0','c1','c2','c3','c4','c5','c6','c7','c8','c9','ca','cb','cc','cd','ce','cf',
'd0','d1','d2','d3','d4','d5','d6','d7','d8','d9','da','db','dc','dd','de','df',
'e0','e1','e2','e3','e4','e5','e6','e7','e8','e9','ea','eb','ec','ed','ee','ef',
'f0','f1','f2','f3','f4','f5','f6','f7','f8','f9','fa','fb','fc','fd','fe','ff');
{$IFDEF VER16P}
{$IFNDEF MSWINDOWS}
function GetCurrentThreadID:TThreadID;
begin
Result:=TThread.CurrentThread.ThreadID;
end;
{$ENDIF}
{$ENDIF}
{$IFNDEF VER16P}
function GetHomePath:string;
begin
Result:=GetEnvironmentVariable('HOME');
end;
{$ENDIF}
function OOC0OCOOQ0:integer;
begin
{$IFDEF MSWINDOWS}
Result:=WSAGetLastError;
{$ELSE}
Result:=errno;
{$ENDIF}
end;
type
TScCharsetSpec=record
Name:string;
CodePage:cardinal;
end;
const
OQ0OOCOOQ0:array[0..404]of TScCharsetSpec=(
(Name:'';CodePage:0),
(Name:'US-ASCII';CodePage:20127),
(Name:'ANSI_X3.4-1968';CodePage:20127),
(Name:'iso-ir-6';CodePage:20127),
(Name:'ANSI_X3.4-1986';CodePage:20127),
(Name:'ISO_646.irv:1991';CodePage:20127),
(Name:'ASCII';CodePage:20127),
(Name:'ISO646-US';CodePage:20127),
(Name:'us';CodePage:20127),
(Name:'IBM367';CodePage:20127),
(Name:'cp367';CodePage:20127),
(Name:'csASCII';CodePage:20127),
(Name:'KS_C_5601-1987';CodePage:949),
(Name:'iso-ir-149';CodePage:949),
(Name:'KS_C_5601-1989';CodePage:949),
(Name:'KSC_5601';CodePage:949),
(Name:'korean';CodePage:949),
(Name:'csKSC56011987';CodePage:949),
(Name:'ISO-2022-KR';CodePage:50225),
(Name:'csISO2022KR';CodePage:50225),
(Name:'EUC-KR';CodePage:51949),
(Name:'csEUCKR';CodePage:51949),
(Name:'ISO-2022-JP';CodePage:50220),
(Name:'csISO2022JP';CodePage:50221),
(Name:'GB_2312-80';CodePage:936),
(Name:'iso-ir-58';CodePage:936),
(Name:'chinese';CodePage:936),
(Name:'csISO58GB231280';CodePage:936),
(Name:'ISO-8859-1';CodePage:28591),
(Name:'ISO_8859-1:1987';CodePage:28591),
(Name:'iso-ir-100';CodePage:28591),
(Name:'ISO_8859-1';CodePage:28591),
(Name:'latin1';CodePage:28591),
(Name:'l1';CodePage:28591),
(Name:'IBM819';CodePage:28591),
(Name:'CP819';CodePage:28591),
(Name:'csISOLatin1';CodePage:28591),
(Name:'ISO-8859-2';CodePage:28592),
(Name:'ISO_8859-2:1987';CodePage:28592),
(Name:'iso-ir-101';CodePage:28592),
(Name:'ISO_8859-2';CodePage:28592),
(Name:'latin2';CodePage:28592),
(Name:'l2';CodePage:28592),
(Name:'csISOLatin2';CodePage:28592),
(Name:'ISO-8859-3';CodePage:28593),
(Name:'ISO_8859-3:1988';CodePage:28593),
(Name:'iso-ir-109';CodePage:28593),
(Name:'ISO_8859-3';CodePage:28593),
(Name:'latin3';CodePage:28593),
(Name:'l3';CodePage:28593),
(Name:'csISOLatin3';CodePage:28593),
(Name:'ISO-8859-4';CodePage:28594),
(Name:'ISO_8859-4:1988';CodePage:28594),
(Name:'iso-ir-110';CodePage:28594),
(Name:'ISO_8859-4';CodePage:28594),
(Name:'latin4';CodePage:28594),
(Name:'l4';CodePage:28594),
(Name:'csISOLatin4';CodePage:28594),
(Name:'ISO-8859-6';CodePage:28596),
(Name:'ISO_8859-6:1987';CodePage:708),
(Name:'iso-ir-127';CodePage:708),
(Name:'ISO_8859-6';CodePage:708),
(Name:'ECMA-114';CodePage:708),
(Name:'ASMO-708';CodePage:708),
(Name:'arabic';CodePage:708),
(Name:'csISOLatinArabic';CodePage:708),
(Name:'ISO-8859-7';CodePage:28597),
(Name:'ISO_8859-7:1987';CodePage:28597),
(Name:'iso-ir-126';CodePage:28597),
(Name:'ISO_8859-7';CodePage:28597),
(Name:'ELOT_928';CodePage:28597),
(Name:'ECMA-118';CodePage:28597),
(Name:'greek';CodePage:28597),
(Name:'greek8';CodePage:28597),
(Name:'csISOLatinGreek';CodePage:28597),
(Name:'ISO-8859-8';CodePage:28598),
(Name:'ISO_8859-8:1988';CodePage:28598),
(Name:'iso-ir-138';CodePage:28598),
(Name:'ISO_8859-8';CodePage:28598),
(Name:'hebrew';CodePage:28598),
(Name:'csISOLatinHebrew';CodePage:28598),
(Name:'ISO-8859-8-I';CodePage:38598),
(Name:'ISO_8859-8-I';CodePage:38598),
(Name:'csISO88598I';CodePage:38598),
(Name:'ISO-8859-5';CodePage:28595),
(Name:'ISO_8859-5:1988';CodePage:28595),
(Name:'iso-ir-144';CodePage:28595),
(Name:'ISO_8859-5';CodePage:28595),
(Name:'cyrillic';CodePage:28595),
(Name:'csISOLatinCyrillic';CodePage:28595),
(Name:'ISO-8859-9';CodePage:28599),
(Name:'ISO_8859-9:1989';CodePage:28599),
(Name:'iso-ir-148';CodePage:28599),
(Name:'ISO_8859-9';CodePage:28599),
(Name:'latin5';CodePage:28599),
(Name:'l5';CodePage:28599),
(Name:'csISOLatin5';CodePage:28599),
(Name:'macintosh';CodePage:10000),
(Name:'mac';CodePage:10000),
(Name:'csMacintosh';CodePage:10000),
(Name:'IBM037';CodePage:37),
(Name:'cp037';CodePage:37),
(Name:'ebcdic-cp-us';CodePage:37),
(Name:'ebcdic-cp-ca';CodePage:37),
(Name:'ebcdic-cp-wt';CodePage:37),
(Name:'ebcdic-cp-nl';CodePage:37),
(Name:'csIBM037';CodePage:37),
(Name:'IBM273';CodePage:20273),
(Name:'CP273';CodePage:20273),
(Name:'csIBM273';CodePage:20273),
(Name:'IBM277';CodePage:20277),
(Name:'EBCDIC-CP-DK';CodePage:20277),
(Name:'EBCDIC-CP-NO';CodePage:20277),
(Name:'csIBM277';CodePage:20277),
(Name:'IBM278';CodePage:20278),
(Name:'CP278';CodePage:20278),
(Name:'ebcdic-cp-fi';CodePage:20278),
(Name:'ebcdic-cp-se';CodePage:20278),
(Name:'csIBM278';CodePage:20278),
(Name:'IBM280';CodePage:20280),
(Name:'CP280';CodePage:20280),
(Name:'ebcdic-cp-it';CodePage:20280),
(Name:'csIBM280';CodePage:20280),
(Name:'IBM284';CodePage:20284),
(Name:'CP284';CodePage:20284),
(Name:'ebcdic-cp-es';CodePage:20284),
(Name:'csIBM284';CodePage:20284),
(Name:'IBM285';CodePage:20285),
(Name:'CP285';CodePage:20285),
(Name:'ebcdic-cp-gb';CodePage:20285),
(Name:'csIBM285';CodePage:20285),
(Name:'IBM290';CodePage:20290),
(Name:'cp290';CodePage:20290),
(Name:'EBCDIC-JP-kana';CodePage:20290),
(Name:'csIBM290';CodePage:20290),
(Name:'IBM297';CodePage:20297),
(Name:'cp297';CodePage:20297),
(Name:'ebcdic-cp-fr';CodePage:20297),
(Name:'csIBM297';CodePage:20297),
(Name:'IBM420';CodePage:20420),
(Name:'cp420';CodePage:20420),
(Name:'ebcdic-cp-ar1';CodePage:20420),
(Name:'csIBM420';CodePage:20420),
(Name:'IBM423';CodePage:20423),
(Name:'cp423';CodePage:20423),
(Name:'ebcdic-cp-gr';CodePage:20423),
(Name:'csIBM423';CodePage:20423),
(Name:'IBM424';CodePage:20424),
(Name:'cp424';CodePage:20424),
(Name:'ebcdic-cp-he';CodePage:20424),
(Name:'csIBM424';CodePage:20424),
(Name:'IBM437';CodePage:437),
(Name:'cp437';CodePage:437),
(Name:'437';CodePage:437),
(Name:'csPC8CodePage437';CodePage:437),
(Name:'IBM500';CodePage:500),
(Name:'CP500';CodePage:500),
(Name:'ebcdic-cp-be';CodePage:500),
(Name:'ebcdic-cp-ch';CodePage:500),
(Name:'csIBM500';CodePage:500),
(Name:'IBM775';CodePage:775),
(Name:'cp775';CodePage:775),
(Name:'csPC775Baltic';CodePage:775),
(Name:'IBM850';CodePage:850),
(Name:'cp850';CodePage:850),
(Name:'850';CodePage:850),
(Name:'csPC850Multilingual';CodePage:850),
(Name:'IBM852';CodePage:852),
(Name:'cp852';CodePage:852),
(Name:'852';CodePage:852),
(Name:'csPCp852';CodePage:852),
(Name:'IBM855';CodePage:855),
(Name:'cp855';CodePage:855),
(Name:'855';CodePage:855),
(Name:'csIBM855';CodePage:855),
(Name:'IBM857';CodePage:857),
(Name:'cp857';CodePage:857),
(Name:'857';CodePage:857),
(Name:'csIBM857';CodePage:857),
(Name:'IBM860';CodePage:860),
(Name:'cp860';CodePage:860),
(Name:'860';CodePage:860),
(Name:'csIBM860';CodePage:860),
(Name:'IBM861';CodePage:861),
(Name:'cp861';CodePage:861),
(Name:'861';CodePage:861),
(Name:'cp-is';CodePage:861),
(Name:'csIBM861';CodePage:861),
(Name:'IBM863';CodePage:863),
(Name:'cp863';CodePage:863),
(Name:'863';CodePage:863),
(Name:'csIBM863';CodePage:863),
(Name:'IBM864';CodePage:864),
(Name:'cp864';CodePage:864),
(Name:'csIBM864';CodePage:864),
(Name:'IBM865';CodePage:865),
(Name:'cp865';CodePage:865),
(Name:'865';CodePage:865),
(Name:'csIBM865';CodePage:865),
(Name:'IBM866';CodePage:866),
(Name:'cp866';CodePage:866),
(Name:'866';CodePage:866),
(Name:'csIBM866';CodePage:866),
(Name:'IBM869';CodePage:869),
(Name:'cp869';CodePage:869),
(Name:'869';CodePage:869),
(Name:'cp-gr';CodePage:869),
(Name:'csIBM869';CodePage:869),
(Name:'IBM870';CodePage:870),
(Name:'CP870';CodePage:870),
(Name:'ebcdic-cp-roece';CodePage:870),
(Name:'ebcdic-cp-yu';CodePage:870),
(Name:'csIBM870';CodePage:870),
(Name:'IBM871';CodePage:20871),
(Name:'CP871';CodePage:20871),
(Name:'ebcdic-cp-is';CodePage:20871),
(Name:'csIBM871';CodePage:20871),
(Name:'IBM880';CodePage:20880),
(Name:'cp880';CodePage:20880),
(Name:'EBCDIC-Cyrillic';CodePage:20880),
(Name:'csIBM880';CodePage:20880),
(Name:'IBM905';CodePage:20905),
(Name:'CP905';CodePage:20905),
(Name:'ebcdic-cp-tr';CodePage:20905),
(Name:'csIBM905';CodePage:20905),
(Name:'IBM1026';CodePage:1026),
(Name:'CP1026';CodePage:1026),
(Name:'csIBM1026';CodePage:1026),
(Name:'KOI8-R';CodePage:20866),
(Name:'csKOI8R';CodePage:20866),
(Name:'KOI8-U';CodePage:21866),
(Name:'IBM00858';CodePage:858),
(Name:'CCSID00858';CodePage:858),
(Name:'CP00858';CodePage:858),
(Name:'PC-Multilingual-850+euro';CodePage:858),
(Name:'IBM00924';CodePage:20924),
(Name:'CCSID00924';CodePage:20924),
(Name:'CP00924';CodePage:20924),
(Name:'ebcdic-Latin9--euro';CodePage:20924),
(Name:'IBM01140';CodePage:1140),
(Name:'CCSID01140';CodePage:1140),
(Name:'CP01140';CodePage:1140),
(Name:'ebcdic-us-37+euro';CodePage:1140),
(Name:'IBM01141';CodePage:1141),
(Name:'CCSID01141';CodePage:1141),
(Name:'CP01141';CodePage:1141),
(Name:'ebcdic-de-273+euro';CodePage:1141),
(Name:'IBM01142';CodePage:1142),
(Name:'CCSID01142';CodePage:1142),
(Name:'CP01142';CodePage:1142),
(Name:'ebcdic-dk-277+euro';CodePage:1142),
(Name:'ebcdic-no-277+euro';CodePage:1142),
(Name:'IBM01143';CodePage:1143),
(Name:'CCSID01143';CodePage:1143),
(Name:'CP01143';CodePage:1143),
(Name:'ebcdic-fi-278+euro';CodePage:1143),
(Name:'ebcdic-se-278+euro';CodePage:1143),
(Name:'IBM01144';CodePage:1144),
(Name:'CCSID01144';CodePage:1144),
(Name:'CP01144';CodePage:1144),
(Name:'ebcdic-it-280+euro';CodePage:1144),
(Name:'IBM01145';CodePage:1145),
(Name:'CCSID01145';CodePage:1145),
(Name:'CP01145';CodePage:1145),
(Name:'ebcdic-es-284+euro';CodePage:1145),
(Name:'IBM01146';CodePage:1146),
(Name:'CCSID01146';CodePage:1146),
(Name:'CP01146';CodePage:1146),
(Name:'ebcdic-gb-285+euro';CodePage:1146),
(Name:'IBM01147';CodePage:1147),
(Name:'CCSID01147';CodePage:1147),
(Name:'CP01147';CodePage:1147),
(Name:'ebcdic-fr-297+euro';CodePage:1147),
(Name:'IBM01148';CodePage:1148),
(Name:'CCSID01148';CodePage:1148),
(Name:'CP01148';CodePage:1148),
(Name:'ebcdic-international-500+euro';CodePage:1148),
(Name:'IBM01149';CodePage:1149),
(Name:'CCSID01149';CodePage:1149),
(Name:'CP01149';CodePage:1149),
(Name:'ebcdic-is-871+euro';CodePage:1149),
(Name:'UTF-16BE';CodePage:1201),
(Name:'UTF-16LE';CodePage:1200),
(Name:'UTF-16';CodePage:1200),
(Name:'UTF-32';CodePage:12000),
(Name:'UTF-32BE';CodePage:12001),
(Name:'UTF-32LE';CodePage:12000),
(Name:'UTF-8';CodePage:65001),
(Name:'ISO-8859-13';CodePage:28603),
(Name:'ISO-8859-15';CodePage:28605),
(Name:'ISO_8859-15';CodePage:28605),
(Name:'Latin-9';CodePage:28605),
(Name:'GBK';CodePage:936),
(Name:'CP936';CodePage:936),
(Name:'MS936';CodePage:936),
(Name:'windows-936';CodePage:936),
(Name:'GB18030';CodePage:54936),
(Name:'Shift_JIS';CodePage:932),
(Name:'MS_Kanji';CodePage:932),
(Name:'csShiftJIS';CodePage:932),
(Name:'EUC-JP';CodePage:20932),
(Name:'Extended_UNIX_Code_Packed_Format_for_Japanese';CodePage:20932),
(Name:'csEUCPkdFmtJapanese';CodePage:20932),
(Name:'DOS-862';CodePage:862),
(Name:'windows-874';CodePage:874),
(Name:'cp875';CodePage:875),
(Name:'IBM01047';CodePage:1047),
(Name:'unicodeFFFE';CodePage:1201),
(Name:'Johab';CodePage:1361),
(Name:'x-mac-japanese';CodePage:10001),
(Name:'x-mac-chinesetrad';CodePage:10002),
(Name:'x-mac-korean';CodePage:10003),
(Name:'x-mac-arabic';CodePage:10004),
(Name:'x-mac-hebrew';CodePage:10005),
(Name:'x-mac-greek';CodePage:10006),
(Name:'x-mac-cyrillic';CodePage:10007),
(Name:'x-mac-chinesesimp';CodePage:10008),
(Name:'x-mac-romanian';CodePage:10010),
(Name:'x-mac-ukrainian';CodePage:10017),
(Name:'x-mac-thai';CodePage:10021),
(Name:'x-mac-ce';CodePage:10029),
(Name:'x-mac-icelandic';CodePage:10079),
(Name:'x-mac-turkish';CodePage:10081),
(Name:'x-mac-croatian';CodePage:10082),
(Name:'x-Chinese-CNS';CodePage:20000),
(Name:'x-cp20001';CodePage:20001),
(Name:'x-Chinese-Eten';CodePage:20002),
(Name:'x-cp20003';CodePage:20003),
(Name:'x-cp20004';CodePage:20004),
(Name:'x-cp20005';CodePage:20005),
(Name:'x-IA5';CodePage:20105),
(Name:'x-IA5-German';CodePage:20106),
(Name:'x-IA5-Swedish';CodePage:20107),
(Name:'x-IA5-Norwegian';CodePage:20108),
(Name:'x-cp20261';CodePage:20261),
(Name:'x-cp20269';CodePage:20269),
(Name:'x-EBCDIC-KoreanExtended';CodePage:20833),
(Name:'x-cp20936';CodePage:20936),
(Name:'x-cp20949';CodePage:20949),
(Name:'cp1025';CodePage:21025),
(Name:'x-Europa';CodePage:29001),
(Name:'x-cp50227';CodePage:50227),
(Name:'EUC-CN';CodePage:51936),
(Name:'x-iscii-de';CodePage:57002),
(Name:'x-iscii-be';CodePage:57003),
(Name:'x-iscii-ta';CodePage:57004),
(Name:'x-iscii-te';CodePage:57005),
(Name:'x-iscii-as';CodePage:57006),
(Name:'x-iscii-or';CodePage:57007),
(Name:'x-iscii-ka';CodePage:57008),
(Name:'x-iscii-ma';CodePage:57009),
(Name:'x-iscii-gu';CodePage:57010),
(Name:'x-iscii-pa';CodePage:57011),
(Name:'x-EBCDIC-Arabic';CodePage:20420),
(Name:'x-EBCDIC-CyrillicRussian';CodePage:20880),
(Name:'x-EBCDIC-CyrillicSerbianBulgarian';CodePage:21025),
(Name:'x-EBCDIC-DenmarkNorway';CodePage:20277),
(Name:'x-ebcdic-denmarknorway-euro';CodePage:1142),
(Name:'x-EBCDIC-FinlandSweden';CodePage:20278),
(Name:'x-ebcdic-finlandsweden-euro';CodePage:1143),
(Name:'X-EBCDIC-France';CodePage:1143),
(Name:'x-ebcdic-france-euro';CodePage:1147),
(Name:'x-EBCDIC-Germany';CodePage:20273),
(Name:'x-ebcdic-germany-euro';CodePage:1141),
(Name:'x-EBCDIC-GreekModern';CodePage:875),
(Name:'x-EBCDIC-Greek';CodePage:20423),
(Name:'x-EBCDIC-Hebrew';CodePage:20424),
(Name:'x-EBCDIC-Icelandic';CodePage:20871),
(Name:'x-ebcdic-icelandic-euro';CodePage:1149),
(Name:'x-ebcdic-international-euro';CodePage:1148),
(Name:'x-EBCDIC-Italy';CodePage:20280),
(Name:'x-ebcdic-italy-euro';CodePage:1144),
(Name:'x-EBCDIC-JapaneseAndKana';CodePage:50930),
(Name:'x-EBCDIC-JapaneseAndJapaneseLatin';CodePage:50939),
(Name:'x-EBCDIC-JapaneseAndUSCanada';CodePage:50931),
(Name:'x-EBCDIC-JapaneseKatakana';CodePage:20290),
(Name:'x-EBCDIC-KoreanAndKoreanExtended';CodePage:50933),
(Name:'x-EBCDIC-SimplifiedChinese';CodePage:50935),
(Name:'X-EBCDIC-Spain';CodePage:20284),
(Name:'x-ebcdic-spain-euro';CodePage:1145),
(Name:'x-EBCDIC-Thai';CodePage:20838),
(Name:'x-EBCDIC-TraditionalChinese';CodePage:50937),
(Name:'x-EBCDIC-Turkish';CodePage:20905),
(Name:'x-EBCDIC-UK';CodePage:20285),
(Name:'x-ebcdic-uk-euro';CodePage:1146),
(Name:'x-ebcdic-cp-us-euro';CodePage:1140),
(Name:'UTF-7';CodePage:65000),
(Name:'IBM-Thai';CodePage:20838),
(Name:'csIBMThai';CodePage:20838),
(Name:'GB2312';CodePage:936),
(Name:'csGB2312';CodePage:936),
(Name:'Big5';CodePage:950),
(Name:'csBig5';CodePage:950),
(Name:'HZ-GB-2312';CodePage:52936),
(Name:'windows-1250';CodePage:1250),
(Name:'windows-1251';CodePage:1251),
(Name:'windows-1252';CodePage:1252),
(Name:'windows-1253';CodePage:1253),
(Name:'windows-1254';CodePage:1254),
(Name:'windows-1255';CodePage:1255),
(Name:'windows-1256';CodePage:1256),
(Name:'windows-1257';CodePage:1257),
(Name:'windows-1258';CodePage:1258),
(Name:'DOS-720';CodePage:720),
(Name:'ibm737';CodePage:737)
);
function O00QOCOOQ0(const OO0QOCOOQ0:string):Encoding;
var
OQ0QOCOOQ0:cardinal;
OC0QOCOOQ0:integer;
begin
Result:=nil;
if OO0QOCOOQ0<>'' then begin
OQ0QOCOOQ0:=0;
for OC0QOCOOQ0:=Low(OQ0OOCOOQ0)to High(OQ0OOCOOQ0)do begin
if AnsiSameText(OQ0OOCOOQ0[OC0QOCOOQ0].Name,OO0QOCOOQ0)then begin
OQ0QOCOOQ0:=OQ0OOCOOQ0[OC0QOCOOQ0].CodePage;
Break;
end;
end;
if OQ0QOCOOQ0<>0 then
Result:={$IFDEF NEXTGEN}Encoding{$ENDIF}(Encoding.GetEncoding(OQ0QOCOOQ0));
end;
if not Assigned(Result)then
Result:=Encoding.Default;
end;
function OCQ0OCOOQ0(O0C0OCOOQ0:Exception):Exception;
begin
Result:=nil;
if O0C0OCOOQ0<>nil then
if O0C0OCOOQ0.ClassName=EScError.ClassName then
Result:=EScError(O0C0OCOOQ0).Clone
else
if O0C0OCOOQ0.ClassName=SocketException.ClassName then
Result:=SocketException.Create(O0C0OCOOQ0.Message,SocketException(O0C0OCOOQ0).ErrorCode)
else
if O0C0OCOOQ0.ClassName=ArgumentException.ClassName then
Result:=ArgumentException.Create(O0C0OCOOQ0.Message)
else
if O0C0OCOOQ0.ClassName=InvalidDataException.ClassName then
Result:=InvalidDataException.Create(O0C0OCOOQ0.Message)
else
if O0C0OCOOQ0.ClassName=InvalidOperationException.ClassName then
Result:=InvalidOperationException.Create(O0C0OCOOQ0.Message)
else
if O0C0OCOOQ0.ClassName=JSONException.ClassName then
Result:=JSONException.Create(O0C0OCOOQ0.Message)
else
if O0C0OCOOQ0.ClassName=OperationCanceledException.ClassName then
Result:=OperationCanceledException.Create(O0C0OCOOQ0.Message)
else
Result:=Exception.Create(O0C0OCOOQ0.Message);
end;
procedure OCO0OCOOQ0(O0Q0OCOOQ0:TCriticalSection);
begin
O0Q0OCOOQ0.Enter;
end;
procedure OOQ0OCOOQ0(OQQ0OCOOQ0:TCriticalSection);
begin
OQQ0OCOOQ0.Leave;
end;
procedure O0OQOCOOQ0(const OOOQOCOOQ0:string;const OQOQOCOOQ0:Char;out OCOQOCOOQ0:TStringArray);
var
O0QQOCOOQ0,OOQQOCOOQ0,OQQQOCOOQ0:integer;
begin
SetLength(OCOQOCOOQ0,0);
if Length(OOOQOCOOQ0)=0 then
Exit;
O0QQOCOOQ0:=0;
OOQQOCOOQ0:=1;
for OQQQOCOOQ0:=1 to Length(OOOQOCOOQ0)do begin
if OOOQOCOOQ0[OQQQOCOOQ0]=OQOQOCOOQ0 then begin
Inc(O0QQOCOOQ0);
SetLength(OCOQOCOOQ0,O0QQOCOOQ0);
OCOQOCOOQ0[O0QQOCOOQ0-1]:=Copy(OOOQOCOOQ0,OOQQOCOOQ0,OQQQOCOOQ0-OOQQOCOOQ0);
OOQQOCOOQ0:=OQQQOCOOQ0+1;
end;
end;
OQQQOCOOQ0:=Length(OOOQOCOOQ0);
if OOOQOCOOQ0[OQQQOCOOQ0]<>OQOQOCOOQ0 then begin
Inc(O0QQOCOOQ0);
SetLength(OCOQOCOOQ0,O0QQOCOOQ0);
OCOQOCOOQ0[O0QQOCOOQ0-1]:=Copy(OOOQOCOOQ0,OOQQOCOOQ0,OQQQOCOOQ0-OOQQOCOOQ0+1);
end;
end;
function O0OQOCOOQ0(const OOOQOCOOQ0:string;const OQOQOCOOQ0:Char):TStringList;
var
OOQQOCOOQ0,OQQQOCOOQ0:integer;
begin
Result:=TStringList.Create;
OOQQOCOOQ0:=1;
for OQQQOCOOQ0:=1 to Length(OOOQOCOOQ0)do begin
if OOOQOCOOQ0[OQQQOCOOQ0]=OQOQOCOOQ0 then begin
Result.Add(Copy(OOOQOCOOQ0,OOQQOCOOQ0,OQQQOCOOQ0-OOQQOCOOQ0));
OOQQOCOOQ0:=OQQQOCOOQ0+1;
end;
end;
OQQQOCOOQ0:=Length(OOOQOCOOQ0);
if OOOQOCOOQ0[OQQQOCOOQ0]<>OQOQOCOOQ0 then
Result.Add(Copy(OOOQOCOOQ0,OOQQOCOOQ0,OQQQOCOOQ0-OOQQOCOOQ0+1));
end;
procedure O0OQOCOOQ0(OCQQOCOOQ0:TStrings;const OOOQOCOOQ0:string;const OQOQOCOOQ0:Char;O0CQOCOOQ0:Boolean);
var
OOCQOCOOQ0,OQCQOCOOQ0:string;
OOQQOCOOQ0,OQQQOCOOQ0:integer;
begin
if OCQQOCOOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OCQQOCOOQ0.Clear;
if O0CQOCOOQ0 then begin
OOCQOCOOQ0:=Trim(OOOQOCOOQ0);
if OOCQOCOOQ0='' then
Exit;
end
else
OOCQOCOOQ0:=OOOQOCOOQ0;
OOQQOCOOQ0:=1;
for OQQQOCOOQ0:=1 to Length(OOCQOCOOQ0)do begin
if OOCQOCOOQ0[OQQQOCOOQ0]=OQOQOCOOQ0 then begin
if O0CQOCOOQ0 then
OQCQOCOOQ0:=Trim(Copy(OOCQOCOOQ0,OOQQOCOOQ0,OQQQOCOOQ0-OOQQOCOOQ0))
else
OQCQOCOOQ0:=Copy(OOCQOCOOQ0,OOQQOCOOQ0,OQQQOCOOQ0-OOQQOCOOQ0);
if OQCQOCOOQ0<>'' then
OCQQOCOOQ0.Add(OQCQOCOOQ0);
OOQQOCOOQ0:=OQQQOCOOQ0+1;
end;
end;
if O0CQOCOOQ0 then
OQCQOCOOQ0:=Trim(Copy(OOCQOCOOQ0,OOQQOCOOQ0,Length(OOOQOCOOQ0)))
else
OQCQOCOOQ0:=Copy(OOCQOCOOQ0,OOQQOCOOQ0,Length(OOOQOCOOQ0));
if OQCQOCOOQ0<>'' then
OCQQOCOOQ0.Add(OQCQOCOOQ0);
end;
function OCCQOCOOQ0(const O00COCOOQ0:string):string;
var
OO0COCOOQ0:integer;
begin
Result:=O00COCOOQ0;
OO0COCOOQ0:=Pos(' ',Result);
while OO0COCOOQ0>0 do begin
Result:=Copy(Result,1,OO0COCOOQ0-1)+Copy(Result,OO0COCOOQ0+1,Length(Result));
OO0COCOOQ0:=Pos(' ',Result);
end;
end;
function OQ0COCOOQ0(const OC0COCOOQ0:TBytes):string;
var
O0OCOCOOQ0,OOOCOCOOQ0:integer;
begin
SetLength(Result,Length(OC0COCOOQ0)*2);
OOOCOCOOQ0:=1;
for O0OCOCOOQ0:=0 to Length(OC0COCOOQ0)-1 do begin
Result[OOOCOCOOQ0]:=OO0OOCOOQ0[OC0COCOOQ0[O0OCOCOOQ0]][1];
Result[OOOCOCOOQ0+1]:=OO0OOCOOQ0[OC0COCOOQ0[O0OCOCOOQ0]][2];
Inc(OOOCOCOOQ0,2);
end;
end;
function OQ0COCOOQ0(const OC0COCOOQ0:TBytes;const OQOCOCOOQ0:string):string;
var
O0OCOCOOQ0,OOOCOCOOQ0:integer;
begin
if Length(OC0COCOOQ0)=0 then begin
Result:='';
Exit;
end;
SetLength(Result,Length(OC0COCOOQ0)*3-1);
Result[1]:=OO0OOCOOQ0[OC0COCOOQ0[0]][1];
Result[2]:=OO0OOCOOQ0[OC0COCOOQ0[0]][2];
OOOCOCOOQ0:=3;
for O0OCOCOOQ0:=1 to Length(OC0COCOOQ0)-1 do begin
Result[OOOCOCOOQ0]:=OQOCOCOOQ0[1];
Result[OOOCOCOOQ0+1]:=OO0OOCOOQ0[OC0COCOOQ0[O0OCOCOOQ0]][1];
Result[OOOCOCOOQ0+2]:=OO0OOCOOQ0[OC0COCOOQ0[O0OCOCOOQ0]][2];
Inc(OOOCOCOOQ0,3);
end;
end;
function OCOCOCOOQ0(const O0QCOCOOQ0:string):TBytes;
const
OOQCOCOOQ0:array['0'..'f']of Byte=
(0,1,2,3,4,5,6,7,8,9,0,0,0,0,0,0,
0,10,11,12,13,14,15,0,0,0,0,0,0,0,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
0,10,11,12,13,14,15);
var
OQQCOCOOQ0,OCQCOCOOQ0:integer;
O0CCOCOOQ0:integer;
begin
if(Length(O0QCOCOOQ0)and 1)=1 then begin
O0CCOCOOQ0:=(Length(O0QCOCOOQ0)shr 1)+1;
SetLength(Result,O0CCOCOOQ0);
Result[0]:=OOQCOCOOQ0[O0QCOCOOQ0[1]];
OQQCOCOOQ0:=1;
OCQCOCOOQ0:=2;
end
else begin
O0CCOCOOQ0:=Length(O0QCOCOOQ0)shr 1;
SetLength(Result,O0CCOCOOQ0);
OQQCOCOOQ0:=0;
OCQCOCOOQ0:=1;
end;
while OQQCOCOOQ0<O0CCOCOOQ0 do begin
if not CharInSet(O0QCOCOOQ0[OCQCOCOOQ0],['0'..'f'])or not CharInSet(O0QCOCOOQ0[OCQCOCOOQ0+1],['0'..'f'])then
Break;
Result[OQQCOCOOQ0]:=(OOQCOCOOQ0[O0QCOCOOQ0[OCQCOCOOQ0]]shl 4)+OOQCOCOOQ0[O0QCOCOOQ0[OCQCOCOOQ0+1]];
Inc(OQQCOCOOQ0);
Inc(OCQCOCOOQ0,2);
end;
end;
function OOCCOCOOQ0(const OQCCOCOOQ0:Char):Boolean;
begin
Result:=((OQCCOCOOQ0>='a')and(OQCCOCOOQ0<='z'))or((OQCCOCOOQ0>='A')and(OQCCOCOOQ0<='Z'));
end;
function OC00OCOOQ0:TDateTime;
{$IFDEF MSWINDOWS}
var
O0O0OCOOQ0:TTimeZoneInformation;
OOO0OCOOQ0:integer;
OQO0OCOOQ0:integer;
{$ENDIF}
{$IFDEF POSIX}
var
OCCCOOOCQ0:time_t;
O000OOOCQ0:timeval;
OO00OOOCQ0:tm;
{$ENDIF}
begin
{$IFDEF MSWINDOWS}
OOO0OCOOQ0:=GetTimeZoneInformation(O0O0OCOOQ0);
OQO0OCOOQ0:=O0O0OCOOQ0.Bias+(OOO0OCOOQ0-1)*O0O0OCOOQ0.DaylightBias;
Result:=EncodeTime(Abs(OQO0OCOOQ0)div 60,Abs(OQO0OCOOQ0)mod 60,0,0);
if OQO0OCOOQ0>0 then
Result:=0.0-Result;
{$ENDIF}
{$IFDEF POSIX}
gettimeofday(O000OOOCQ0,nil);
OCCCOOOCQ0:=O000OOOCQ0.tv_sec;
localtime_r(OCCCOOOCQ0,OO00OOOCQ0);
Result:=OO00OOOCQ0.tm_gmtoff/(60*60*24);
{$ENDIF}
{$IFDEF UNIX}
Result:=Tzseconds/(60*60*24);
{$ENDIF}
end;
constructor EScError.Create(const OOQQO0QOQ0:string);
begin
inherited Create(OOQQO0QOQ0);
FErrorCode:=seInternalError;
end;
constructor EScError.Create(OQQQO0QOQ0:TScErrorCode);
begin
inherited Create(ScErrorMessages[OQQQO0QOQ0]);
FErrorCode:=OQQQO0QOQ0;
end;
constructor EScError.CreateFmt(const OCQQO0QOQ0:string;const O0CQO0QOQ0:array of const;OOCQO0QOQ0:TScErrorCode);
begin
inherited CreateFmt(OCQQO0QOQ0,O0CQO0QOQ0);
FErrorCode:=OOCQO0QOQ0;
end;
function EScError.Clone:EScError;
begin
Result:=EScError.Create(Self.Message);
Result.FErrorCode:=Self.FErrorCode;
end;
function OQCQO0QOQ0.OCCQO0QOQ0:string;
begin
Result:='';
end;
procedure OQCQO0QOQ0.O00CO0QOQ0(const OO0CO0QOQ0:string);
begin
end;
constructor O0OCO0QOQ0.Create(OQ00O0QOQ0:TPersistent;OC00O0QOQ0:OC0CO0QOQ0);
begin
inherited Create(OQ00O0QOQ0,OC00O0QOQ0);
end;
procedure O0OCO0QOQ0.Update(OQCCO0QOQ0:TCollectionItem);
begin
if Assigned(O0O0O0QOQ0)then O0O0O0QOQ0(Self);
end;
procedure O0OCO0QOQ0.Assign(O000O0QOQ0:TPersistent);
begin
inherited Assign(O000O0QOQ0);
end;
function O0OCO0QOQ0.OQOCO0QOQ0:string;
var
OCOCO0QOQ0:StringBuilder;
O0QCO0QOQ0:Integer;
begin
OCOCO0QOQ0:=StringBuilder.Create;
try
for O0QCO0QOQ0:=0 to Count-1 do begin
if O0QCO0QOQ0>0 then
OCOCO0QOQ0.Append(',');
OCOCO0QOQ0.Append(OQCQO0QOQ0(Items[O0QCO0QOQ0]).OQ0CO0QOQ0);
end;
Result:=OCOCO0QOQ0.ToString;
finally
OCOCO0QOQ0.Free;
end;
end;
procedure O0OCO0QOQ0.OOQCO0QOQ0(const OO0CO0QOQ0:string);
var
OQQCO0QOQ0,OCQCO0QOQ0:Integer;
O0CCO0QOQ0:Integer;
begin
if OOO0O0QOQ0<>OO0CO0QOQ0 then begin
Clear;
O0CCO0QOQ0:=Length(TrimRight(OO0CO0QOQ0));
if O0CCO0QOQ0=0 then
Exit;
OCQCO0QOQ0:=0;
while OCQCO0QOQ0<O0CCO0QOQ0 do begin
OQQCO0QOQ0:=OCQCO0QOQ0+1;
OCQCO0QOQ0:=PosEx(',',OO0CO0QOQ0,OQQCO0QOQ0);
if OCQCO0QOQ0=0 then
OCQCO0QOQ0:=O0CCO0QOQ0+1;
OQCQO0QOQ0(Add).OQ0CO0QOQ0:=Trim(Copy(OO0CO0QOQ0,OQQCO0QOQ0,OCQCO0QOQ0-OQQCO0QOQ0));
end;
end;
end;
constructor OQO0O0QOQ0.Create(OCQ0O0QOQ0:TStream;O0C0O0QOQ0,OOC0O0QOQ0:Int64);
begin
inherited Create;
OQC0O0QOQ0(OCQ0O0QOQ0,O0C0O0QOQ0,OOC0O0QOQ0);
end;
procedure OQO0O0QOQ0.OQC0O0QOQ0(OCC0O0QOQ0:TStream;O00OO0QOQ0,OO0OO0QOQ0:Int64);
begin
OCO0O0QOQ0:=OCC0O0QOQ0;
O0Q0O0QOQ0:=O00OO0QOQ0;
OOQ0O0QOQ0:=OO0OO0QOQ0;
end;
procedure OQO0O0QOQ0.OQ0OO0QOQ0(O000O0QOQ0:OQO0O0QOQ0);
begin
if O000O0QOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OCO0O0QOQ0:=O000O0QOQ0.OCO0O0QOQ0;
O0Q0O0QOQ0:=O000O0QOQ0.O0Q0O0QOQ0;
OOQ0O0QOQ0:=O000O0QOQ0.OOQ0O0QOQ0;
end;
class function O00QQ0QOQ0.OO0QQ0QOQ0(OQ0QQ0QOQ0:TStream):string;
var
OC0QQ0QOQ0:TBytes;
O0OQQ0QOQ0:integer;
begin
SetLength(OC0QQ0QOQ0,1024);
O0OQQ0QOQ0:=0;
while OQ0QQ0QOQ0.Read(OC0QQ0QOQ0[O0OQQ0QOQ0],1)>0 do begin
if OC0QQ0QOQ0[O0OQQ0QOQ0]=$0A then
Break;
Inc(O0OQQ0QOQ0);
if O0OQQ0QOQ0=Length(OC0QQ0QOQ0)then
SetLength(OC0QQ0QOQ0,O0OQQ0QOQ0*2);
end;
Result:=Encoding.Default.GetString(OC0QQ0QOQ0,0,O0OQQ0QOQ0);
end;
class procedure O00QQ0QOQ0.OOOQQ0QOQ0(OQOQQ0QOQ0:TStream;const OCOQQ0QOQ0:string);
var
O0QQQ0QOQ0:Byte;
begin
if OCOQQ0QOQ0<>'' then
OQOQQ0QOQ0.WriteBuffer(Encoding.Default.GetBytes(OCOQQ0QOQ0)[0],Length(OCOQQ0QOQ0));
O0QQQ0QOQ0:=$0A;
OQOQQ0QOQ0.WriteBuffer(O0QQQ0QOQ0,1);
end;
procedure OQOOO0QOQ0.OCOOO0QOQ0(O0QOO0QOQ0:OQOOO0QOQ0);
var
OOQOO0QOQ0:string;
begin
if O0QOO0QOQ0<>nil then
OOQOO0QOQ0:=O0QOO0QOQ0.ClassName
else
OOQOO0QOQ0:='nil';
raise EScError.CreateFmt(SAssignError,[OOQOO0QOQ0,ClassName],seAssignError);
end;
constructor OOCOO0QOQ0.Create;
begin
inherited;
OQCOO0QOQ0:=TCRObjectList.Create;
end;
destructor OOCOO0QOQ0.Destroy;
begin
OQCOO0QOQ0.Free;
inherited;
end;
procedure OOCOO0QOQ0.OQQQ00QOQ0(O000O0QOQ0:OOCOO0QOQ0);
var
OCQQ00QOQ0:OQOOO0QOQ0;
O0CQ00QOQ0:integer;
begin
if O000O0QOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
if Self=O000O0QOQ0 then
Exit;
OQCOO0QOQ0.Clear;
for O0CQ00QOQ0:=0 to O000O0QOQ0.OQCOO0QOQ0.Count-1 do begin
if O000O0QOQ0.OQCOO0QOQ0[O0CQ00QOQ0]<>nil then begin
OCQQ00QOQ0:=OQOOO0QOQ0(O000O0QOQ0.OQCOO0QOQ0[O0CQ00QOQ0]).OQQOO0QOQ0;
OQCOO0QOQ0.Add(OCQQ00QOQ0);
end;
end;
end;
function OOCOO0QOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OQOOO0QOQ0;
end;
procedure OOCOO0QOQ0.OOOQ00QOQ0(OQOQ00QOQ0:OQOOO0QOQ0);
begin
if not(OQOQ00QOQ0 is OCOQ00QOQ0)then
raise EScError.CreateFmt(SInvalidObjectClass,[OCOQ00QOQ0.ClassName,OQOQ00QOQ0.ClassName],seInvalidObjectClass);
end;
function OOCOO0QOQ0.OOCQ00QOQ0(OQCQ00QOQ0:OQOOO0QOQ0):integer;
begin
OOOQ00QOQ0(OQCQ00QOQ0);
Result:=OQCOO0QOQ0.Add(OQCQ00QOQ0);
end;
procedure OOCOO0QOQ0.OCCQ00QOQ0;
begin
OQCOO0QOQ0.Clear;
end;
procedure OOCOO0QOQ0.O00C00QOQ0(OO0C00QOQ0:integer);
begin
OQCOO0QOQ0.Delete(OO0C00QOQ0);
end;
function OOCOO0QOQ0.OQ0C00QOQ0(OC0C00QOQ0:OQOOO0QOQ0):integer;
begin
Result:=OQCOO0QOQ0.IndexOf(OC0C00QOQ0);
end;
procedure OOCOO0QOQ0.O0OC00QOQ0(OOOC00QOQ0:integer;OQOC00QOQ0:OQOOO0QOQ0);
begin
OOOQ00QOQ0(OQOC00QOQ0);
OQCOO0QOQ0.Insert(OOOC00QOQ0,OQOC00QOQ0);
end;
function OOCOO0QOQ0.OCOC00QOQ0(O0QC00QOQ0:OQOOO0QOQ0):integer;
begin
Result:=OQCOO0QOQ0.Remove(O0QC00QOQ0);
end;
function OOCOO0QOQ0.OCCOO0QOQ0:integer;
begin
Result:=OQCOO0QOQ0.Count;
end;
function OOCOO0QOQ0.O00Q00QOQ0(OO0Q00QOQ0:integer):OQOOO0QOQ0;
begin
Result:=OQOOO0QOQ0(OQCOO0QOQ0.Items[OO0Q00QOQ0]);
end;
procedure OOCOO0QOQ0.OQ0Q00QOQ0(OC0Q00QOQ0:integer;O0OQ00QOQ0:OQOOO0QOQ0);
begin
OOOQ00QOQ0(O0OQ00QOQ0);
OQCOO0QOQ0.Items[OC0Q00QOQ0]:=O0OQ00QOQ0;
end;
constructor OOQ000QOQ0.Create(out OCCO00QOQ0:OOQ000QOQ0;
const O00QC0QOQ0:OC0000QOQ0;
const OO0QC0QOQ0:string;const OQ0QC0QOQ0:integer;const OC0QC0QOQ0:TIPVersion;
O0OQC0QOQ0:integer;OOOQC0QOQ0:boolean;OQOQC0QOQ0:integer);
begin
OQQ000QOQ0:=O00QC0QOQ0.O0O000QOQ0;
OCQ000QOQ0:=O00QC0QOQ0.OOO000QOQ0;
O0C000QOQ0:=O00QC0QOQ0.OQO000QOQ0;
OOC000QOQ0:=O00QC0QOQ0.OCO000QOQ0;
OQC000QOQ0:=O00QC0QOQ0.O0Q000QOQ0;
OO0O00QOQ0(OO0QC0QOQ0,OQ0QC0QOQ0,OC0QC0QOQ0,O0OQC0QOQ0,OOOQC0QOQ0,OQOQC0QOQ0);
OCCO00QOQ0:=Self;
inherited Create(False);
end;
destructor OOQ000QOQ0.Destroy;
begin
inherited;
OCC000QOQ0.Free;
end;
procedure OOQ000QOQ0.OO0O00QOQ0(const OQ0O00QOQ0:string;const OC0O00QOQ0:integer;
const O0OO00QOQ0:TIPVersion;OOOO00QOQ0:integer;OQOO00QOQ0:boolean;OCOO00QOQ0:integer);
var
O0QO00QOQ0:integer;
begin
OCC000QOQ0:=TCRVioTcp.Create;
OCC000QOQ0.BindAddress:=OQ0O00QOQ0;
OCC000QOQ0.Port:=OC0O00QOQ0;
OCC000QOQ0.IPVersion:=O0OO00QOQ0;
OCC000QOQ0.ReceiveTimeout:=OOOO00QOQ0;
OCC000QOQ0.Bind;
if OQOO00QOQ0 then
O0QO00QOQ0:=1
else
O0QO00QOQ0:=0;
OCC000QOQ0.SetSocketOption(SOL_SOCKET,SO_KEEPALIVE,O0QO00QOQ0);
OCC000QOQ0.Listen(OCOO00QOQ0);
end;
function OOQ000QOQ0.OOQO00QOQ0:boolean;
begin
if Assigned(OQC000QOQ0)then
Result:=OQC000QOQ0(Self)
else
Result:=False;
end;
procedure OOQ000QOQ0.Execute;
var
OCQO00QOQ0:TCRVioTcp;
O0CO00QOQ0:NativeInt;
OOCO00QOQ0:PSockAddr;
begin
try
try
if Assigned(OQQ000QOQ0)then
OQQ000QOQ0(Self);
while not Terminated and not OOQO00QOQ0 do begin
if not OCC000QOQ0.WaitForData or Terminated then
Continue;
try
OCC000QOQ0.Accept(O0CO00QOQ0,OOCO00QOQ0);
OCQO00QOQ0:=OCC000QOQ0.CreateNew(O0CO00QOQ0,OOCO00QOQ0);
if Assigned(O0C000QOQ0)then
O0C000QOQ0(Self,OCQO00QOQ0)
else
OCQO00QOQ0.Free;
except
on E:Exception do
if Assigned(OOC000QOQ0)then
OOC000QOQ0(Self,E);
end;
end;
OCC000QOQ0.Close;
finally
if Assigned(OCQ000QOQ0)then
OCQ000QOQ0(Self);
end;
finally
O00O00QOQ0:=True;
end;
end;
constructor OOC0C0QOQ0.Create;
begin
inherited;
{$IFDEF HAVE_COMPRESS_INTERNAL}
SetLength(O0QQQQOCQ0,OCC0OCOOQ0);
SetLength(OOQQQQOCQ0,OCC0OCOOQ0+1024);
{$ENDIF}
end;
destructor OOC0C0QOQ0.Destroy;
begin
{$IFDEF HAVE_COMPRESS_INTERNAL}
if OQOQQQOCQ0 then
deflateEnd(O0OQQQOCQ0);
if OCOQQQOCQ0 then
inflateEnd(OOOQQQOCQ0);
{$ENDIF}
inherited;
end;
{$IFDEF HAVE_COMPRESS_INTERNAL}
procedure OOC0C0QOQ0.OQQQQQOCQ0;
begin
FillChar(O0OQQQOCQ0,sizeof(O0OQQQOCQ0),0);
O0OQQQOCQ0.zalloc:=zlibAllocMem;
O0OQQQOCQ0.zfree:=zlibFreeMem;
O0CQQQOCQ0(deflateInit_(O0OQQQOCQ0,Z_DEFAULT_COMPRESSION,ZLIB_VERSION,sizeof(O0OQQQOCQ0)));
OQOQQQOCQ0:=True;
end;
procedure OOC0C0QOQ0.OCQQQQOCQ0;
begin
FillChar(OOOQQQOCQ0,sizeof(OOOQQQOCQ0),0);
OOOQQQOCQ0.zalloc:=zlibAllocMem;
OOOQQQOCQ0.zfree:=zlibFreeMem;
OQCQQQOCQ0(inflateInit_(OOOQQQOCQ0,ZLIB_VERSION,sizeof(OOOQQQOCQ0)));
OCOQQQOCQ0:=True;
end;
function OOC0C0QOQ0.O0CQQQOCQ0(OOCQQQOCQ0:Integer):Integer;
begin
Result:=OOCQQQOCQ0;
if OOCQQQOCQ0<0 then
raise {$IFDEF VER12P}EZCompressionError{$ELSE}ECompressionError{$ENDIF}.Create(sError);
end;
function OOC0C0QOQ0.OQCQQQOCQ0(OCCQQQOCQ0:Integer):Integer;
begin
Result:=OCCQQQOCQ0;
if OCCQQQOCQ0<0 then
raise {$IFDEF VER12P}EZDecompressionError{$ELSE}EDecompressionError{$ENDIF}.Create(sError);
end;
{$ENDIF}
procedure OOC0C0QOQ0.O0QCC0QOQ0(const OOQCC0QOQ0:TValueArr;OQQCC0QOQ0,OCQCC0QOQ0:cardinal;
const O0CCC0QOQ0:TValueArr;OOCCC0QOQ0:cardinal;var OQCCC0QOQ0:cardinal;OCCCC0QOQ0:boolean=True);
{$IFDEF HAVE_COMPRESS_INTERNAL}
var
O00CQQOCQ0:integer;
{$ENDIF}
begin
{$IFDEF HAVE_COMPRESS_INTERNAL}
if not OQOQQQOCQ0 then
OQQQQQOCQ0;
O0OQQQOCQ0.next_in:=PtrOffset(OOQCC0QOQ0,OQQCC0QOQ0);
O0OQQQOCQ0.avail_in:=OCQCC0QOQ0;
O0OQQQOCQ0.next_out:=PtrOffset(O0CCC0QOQ0,OOCCC0QOQ0);
O0OQQQOCQ0.avail_out:=OQCCC0QOQ0;
O0OQQQOCQ0.total_out:=0;
try
if OCCCC0QOQ0 then
O00CQQOCQ0:=O0CQQQOCQ0(deflate(O0OQQQOCQ0,Z_PARTIAL_FLUSH))
else
O00CQQOCQ0:=O0CQQQOCQ0(deflate(O0OQQQOCQ0,Z_NO_FLUSH));
if((O00CQQOCQ0<>Z_STREAM_END)and(O00CQQOCQ0<>Z_OK))or(O0OQQQOCQ0.avail_in>0)then
raise EZlibError.CreateRes(@sTargetBufferTooSmall);
OQCCC0QOQ0:=O0OQQQOCQ0.total_out;
except
O0CQQQOCQ0(deflateEnd(O0OQQQOCQ0));
OQQQQQOCQ0;
raise;
end;
{$ELSE}
OQCCC0QOQ0:=0;
{$ENDIF}
end;
function OOC0C0QOQ0.O000C0QOQ0(const OO00C0QOQ0:TValueArr;var OQ00C0QOQ0,OC00C0QOQ0:cardinal;
const O0O0C0QOQ0:TValueArr;OOO0C0QOQ0:cardinal;var OQO0C0QOQ0:cardinal):boolean;
{$IFDEF HAVE_COMPRESS_INTERNAL}
var
OO0CQQOCQ0:integer;
{$ENDIF}
begin
{$IFDEF HAVE_COMPRESS_INTERNAL}
if not OCOQQQOCQ0 then
OCQQQQOCQ0;
OOOQQQOCQ0.next_in:=PtrOffset(OO00C0QOQ0,OQ00C0QOQ0);
OOOQQQOCQ0.avail_in:=OC00C0QOQ0;
OOOQQQOCQ0.next_out:=PtrOffset(O0O0C0QOQ0,OOO0C0QOQ0);
OOOQQQOCQ0.avail_out:=OQO0C0QOQ0;
OOOQQQOCQ0.total_out:=0;
try
OO0CQQOCQ0:=OQCQQQOCQ0(inflate(OOOQQQOCQ0,Z_PARTIAL_FLUSH));
if((OO0CQQOCQ0<>Z_STREAM_END)and(OO0CQQOCQ0<>Z_OK))then
raise EZlibError.CreateRes(@sTargetBufferTooSmall);
OQ00C0QOQ0:=OQ00C0QOQ0+OC00C0QOQ0-cardinal(OOOQQQOCQ0.avail_in);
OC00C0QOQ0:=OOOQQQOCQ0.avail_in;
OQO0C0QOQ0:=OOOQQQOCQ0.total_out;
Result:=OOOQQQOCQ0.avail_in=0;
except
OQCQQQOCQ0(inflateEnd(OOOQQQOCQ0));
OCQQQQOCQ0;
raise;
end;
{$ELSE}
Result:=True;
OQO0C0QOQ0:=0;
{$ENDIF}
end;
procedure OOC0C0QOQ0.OCO0C0QOQ0(O0Q0C0QOQ0:TStream;OOQ0C0QOQ0:OCCQC0QOQ0);
{$IFDEF HAVE_COMPRESS_INTERNAL}
var
OQ0CQQOCQ0:TZStreamRec;
OC0CQQOCQ0:integer;
O0OCQQOCQ0,OOOCQQOCQ0:integer;
OQOCQQOCQ0:integer;
{$ENDIF}
begin
{$IFDEF HAVE_COMPRESS_INTERNAL}
FillChar(OQ0CQQOCQ0,sizeof(OQ0CQQOCQ0),0);
OQ0CQQOCQ0.zalloc:=zlibAllocMem;
OQ0CQQOCQ0.zfree:=zlibFreeMem;
O0CQQQOCQ0(deflateInit_(OQ0CQQOCQ0,Z_DEFAULT_COMPRESSION,ZLIB_VERSION,sizeof(OQ0CQQOCQ0)));
O0OCQQOCQ0:=0;
OC0CQQOCQ0:=O0Q0C0QOQ0.Read(O0QQQQOCQ0,Length(O0QQQQOCQ0));
while OC0CQQOCQ0>0 do begin
OQ0CQQOCQ0.next_in:=@O0QQQQOCQ0[0];
OQ0CQQOCQ0.avail_in:=OC0CQQOCQ0;
repeat
OQ0CQQOCQ0.next_out:=@OOQQQQOCQ0[O0OCQQOCQ0];
OQ0CQQOCQ0.avail_out:=Length(OOQQQQOCQ0)-O0OCQQOCQ0;
O0CQQQOCQ0(deflate(OQ0CQQOCQ0,Z_NO_FLUSH));
OOOCQQOCQ0:=Length(OOQQQQOCQ0)-integer(OQ0CQQOCQ0.avail_out);
if OOOCQQOCQ0>=1024 then begin
OOQ0C0QOQ0(O0Q0C0QOQ0,OOQQQQOCQ0,OOOCQQOCQ0);
O0OCQQOCQ0:=0;
end
else
O0OCQQOCQ0:=OOOCQQOCQ0;
until(OQ0CQQOCQ0.avail_in=0)and(OQ0CQQOCQ0.avail_out>0);
OC0CQQOCQ0:=O0Q0C0QOQ0.Read(O0QQQQOCQ0,Length(O0QQQQOCQ0));
end;
repeat
OQ0CQQOCQ0.next_out:=@OOQQQQOCQ0[O0OCQQOCQ0];
OQ0CQQOCQ0.avail_out:=Length(OOQQQQOCQ0)-O0OCQQOCQ0;
OQOCQQOCQ0:=O0CQQQOCQ0(deflate(OQ0CQQOCQ0,Z_FINISH));
OOOCQQOCQ0:=Length(OOQQQQOCQ0)-integer(OQ0CQQOCQ0.avail_out);
if OOOCQQOCQ0>0 then begin
OOQ0C0QOQ0(O0Q0C0QOQ0,OOQQQQOCQ0,OOOCQQOCQ0);
O0OCQQOCQ0:=0;
end;
until(OQOCQQOCQ0=Z_STREAM_END)and(OQ0CQQOCQ0.avail_out>0);
O0CQQQOCQ0(deflateEnd(OQ0CQQOCQ0));
{$ELSE}
raise Exception.Create('Operation is not implemented');
{$ENDIF}
end;
procedure OOC0C0QOQ0.OQQ0C0QOQ0(OCQ0C0QOQ0:TStream;O0C0C0QOQ0:OC0CC0QOQ0);
{$IFDEF HAVE_COMPRESS_INTERNAL}
var
OCOCQQOCQ0:TZStreamRec;
O0QCQQOCQ0,OOQCQQOCQ0:integer;
OQQCQQOCQ0:integer;
{$ENDIF}
begin
{$IFDEF HAVE_COMPRESS_INTERNAL}
FillChar(OCOCQQOCQ0,sizeof(OCOCQQOCQ0),0);
OCOCQQOCQ0.zalloc:=zlibAllocMem;
OCOCQQOCQ0.zfree:=zlibFreeMem;
OQCQQQOCQ0(inflateInit_(OCOCQQOCQ0,ZLIB_VERSION,sizeof(OCOCQQOCQ0)));
O0QCQQOCQ0:=O0C0C0QOQ0(OCQ0C0QOQ0,O0QQQQOCQ0,Length(O0QQQQOCQ0));
while O0QCQQOCQ0>0 do begin
OCOCQQOCQ0.next_in:=@O0QQQQOCQ0[0];
OCOCQQOCQ0.avail_in:=O0QCQQOCQ0;
repeat
OCOCQQOCQ0.next_out:=@OOQQQQOCQ0[0];
OCOCQQOCQ0.avail_out:=Length(OOQQQQOCQ0);
OQCQQQOCQ0(inflate(OCOCQQOCQ0,Z_NO_FLUSH));
OOQCQQOCQ0:=Length(OOQQQQOCQ0)-integer(OCOCQQOCQ0.avail_out);
if OOQCQQOCQ0<>0 then
OCQ0C0QOQ0.Write(OOQQQQOCQ0,OOQCQQOCQ0);
until(OCOCQQOCQ0.avail_in=0)and(OCOCQQOCQ0.avail_out>0);
O0QCQQOCQ0:=O0C0C0QOQ0(OCQ0C0QOQ0,O0QQQQOCQ0,Length(O0QQQQOCQ0));
end;
repeat
OCOCQQOCQ0.next_out:=@OOQQQQOCQ0[0];
OCOCQQOCQ0.avail_out:=Length(OOQQQQOCQ0);
OQQCQQOCQ0:=inflate(OCOCQQOCQ0,Z_FINISH);
if OQQCQQOCQ0<>Z_BUF_ERROR then
OQQCQQOCQ0:=OQCQQQOCQ0(OQQCQQOCQ0);
OOQCQQOCQ0:=Length(OOQQQQOCQ0)-integer(OCOCQQOCQ0.avail_out);
if OOQCQQOCQ0<>0 then
OCQ0C0QOQ0.Write(OOQQQQOCQ0,OOQCQQOCQ0);
until((OQQCQQOCQ0=Z_STREAM_END)and(OCOCQQOCQ0.avail_out>0))or(OQQCQQOCQ0=Z_BUF_ERROR);
OQCQQQOCQ0(inflateEnd(OCOCQQOCQ0));
{$ELSE}
raise Exception.Create('Operation is not implemented');
{$ENDIF}
end;
constructor O00OC0QOQ0.Create;
const
OCOOC0QOQ0=1;
begin
inherited;
OO0OC0QOQ0:=TCriticalSection.Create;
OQ0OC0QOQ0:=CreateEvent;
OC0OC0QOQ0:=OCOOC0QOQ0;
O0OOC0QOQ0:=0;
OOOOC0QOQ0:={$IFDEF DARWIN}nil{$ELSE}0{$ENDIF};
end;
destructor O00OC0QOQ0.Destroy;
begin
OO0OC0QOQ0.Free;
OQ0OC0QOQ0.Free;
inherited;
end;
function O00OC0QOQ0.OOQOC0QOQ0(OQQOC0QOQ0:cardinal=INFINITE):boolean;
var
OCQOC0QOQ0,O0COC0QOQ0:{$IFDEF FPC}UInt64{$ELSE}cardinal{$ENDIF};
OOCOC0QOQ0:TThreadID;
begin
OO0OC0QOQ0.Enter;
try
OOCOC0QOQ0:=GetCurrentThreadId;
if OOOOC0QOQ0=OOCOC0QOQ0 then begin
Inc(O0OOC0QOQ0);
Result:=True;
Exit;
end;
Result:=OC0OC0QOQ0>0;
if Result then begin
OOOOC0QOQ0:=OOCOC0QOQ0;
Inc(O0OOC0QOQ0);
Dec(OC0OC0QOQ0);
Exit;
end;
OQ0OC0QOQ0.ResetEvent;
finally
OO0OC0QOQ0.Leave;
end;
while OQQOC0QOQ0>0 do begin
O0COC0QOQ0:={$IFDEF FPC}GetTickCount64{$ELSE}GetTickCount{$ENDIF};
OQ0OC0QOQ0.WaitFor(OQQOC0QOQ0);
OO0OC0QOQ0.Enter;
try
Result:=OC0OC0QOQ0>0;
if Result then begin
OOOOC0QOQ0:=OOCOC0QOQ0;
Inc(O0OOC0QOQ0);
Dec(OC0OC0QOQ0);
Exit;
end;
OQ0OC0QOQ0.ResetEvent;
finally
OO0OC0QOQ0.Leave;
end;
OCQOC0QOQ0:=GetTickInterval(O0COC0QOQ0,{$IFDEF FPC}GetTickCount64{$ELSE}GetTickCount{$ENDIF});
if OQQOC0QOQ0>OCQOC0QOQ0 then
OQQOC0QOQ0:=OQQOC0QOQ0-OCQOC0QOQ0
else
OQQOC0QOQ0:=0;
end;
end;
procedure O00OC0QOQ0.OQCOC0QOQ0;
begin
OO0OC0QOQ0.Enter;
try
Dec(O0OOC0QOQ0);
if O0OOC0QOQ0=0 then begin
Inc(OC0OC0QOQ0);
OOOOC0QOQ0:={$IFDEF DARWIN}nil{$ELSE}0{$ENDIF};
OQ0OC0QOQ0.SetEvent;
end;
finally
OO0OC0QOQ0.Leave;
end;
end;
class procedure OC0OQ0QOQ0.O0OOQ0QOQ0(OOOOQ0QOQ0:OQCCQ0QOQ0;const OOO0Q0QOQ0:string);
begin
if Assigned(OOOOQ0QOQ0)then
OOOOQ0QOQ0.O0O0Q0QOQ0(OOO0Q0QOQ0);
end;
class procedure OC0OQ0QOQ0.O0OOQ0QOQ0(OOOOQ0QOQ0:OQCCQ0QOQ0;const OOO0Q0QOQ0:string;const OQOOQ0QOQ0:array of const);
begin
if Assigned(OOOOQ0QOQ0)then
OOOOQ0QOQ0.O0O0Q0QOQ0(Format(OOO0Q0QOQ0,OQOOQ0QOQ0));
end;
class procedure OC0OQ0QOQ0.OCOOQ0QOQ0(O0QOQ0QOQ0:OQCCQ0QOQ0;const OCO0Q0QOQ0:string);
begin
if Assigned(O0QOQ0QOQ0)then
O0QOQ0QOQ0.OQO0Q0QOQ0(OCO0Q0QOQ0);
end;
class procedure OC0OQ0QOQ0.OCOOQ0QOQ0(O0QOQ0QOQ0:OQCCQ0QOQ0;const OCO0Q0QOQ0:string;const OOQOQ0QOQ0:array of const);
begin
if Assigned(O0QOQ0QOQ0)then
O0QOQ0QOQ0.OQO0Q0QOQ0(Format(OCO0Q0QOQ0,OOQOQ0QOQ0));
end;
class procedure OC0OQ0QOQ0.OQQOQ0QOQ0(OCQOQ0QOQ0:OQCCQ0QOQ0;const OOQ0Q0QOQ0:string);
begin
if Assigned(OCQOQ0QOQ0)then
OCQOQ0QOQ0.O0Q0Q0QOQ0(OOQ0Q0QOQ0);
end;
class procedure OC0OQ0QOQ0.OQQOQ0QOQ0(OCQOQ0QOQ0:OQCCQ0QOQ0;const OOQ0Q0QOQ0:string;const O0COQ0QOQ0:array of const);
begin
if Assigned(OCQOQ0QOQ0)then
OCQOQ0QOQ0.O0Q0Q0QOQ0(Format(OOQ0Q0QOQ0,O0COQ0QOQ0));
end;
class procedure OC0OQ0QOQ0.OOCOQ0QOQ0(OQCOQ0QOQ0:OQCCQ0QOQ0;const OCQ0Q0QOQ0:string;O0C0Q0QOQ0:Exception);
begin
if Assigned(OQCOQ0QOQ0)then
if O0C0Q0QOQ0<>nil then
OQCOQ0QOQ0.OQQ0Q0QOQ0(OCQ0Q0QOQ0+#13#10+O0C0Q0QOQ0.Message,O0C0Q0QOQ0)
else
OQCOQ0QOQ0.OQQ0Q0QOQ0(OCQ0Q0QOQ0,nil);
end;
class procedure OC0OQ0QOQ0.OOCOQ0QOQ0(OQCOQ0QOQ0:OQCCQ0QOQ0;const OCQ0Q0QOQ0:string;const OCCOQ0QOQ0:array of const;O0C0Q0QOQ0:Exception);
begin
if Assigned(OQCOQ0QOQ0)then
if O0C0Q0QOQ0<>nil then
OQCOQ0QOQ0.OQQ0Q0QOQ0(Format(OCQ0Q0QOQ0,OCCOQ0QOQ0)+#13#10+O0C0Q0QOQ0.Message,O0C0Q0QOQ0)
else
OQCOQ0QOQ0.OQQ0Q0QOQ0(Format(OCQ0Q0QOQ0,OCCOQ0QOQ0),nil);
end;
constructor OQCCQ0QOQ0.Create;
begin
inherited;
OCCCQ0QOQ0:=TCriticalSection.Create;
end;
destructor OQCCQ0QOQ0.Destroy;
begin
OCCCQ0QOQ0.Free;
inherited;
end;
procedure OQCCQ0QOQ0.O0O0Q0QOQ0(const OOO0Q0QOQ0:string);
begin
OCCCQ0QOQ0.Enter;
try
if Assigned(O000Q0QOQ0)then
O000Q0QOQ0(Self,OOO0Q0QOQ0);
finally
OCCCQ0QOQ0.Leave;
end;
end;
procedure OQCCQ0QOQ0.OQO0Q0QOQ0(const OCO0Q0QOQ0:string);
begin
OCCCQ0QOQ0.Enter;
try
if Assigned(OO00Q0QOQ0)then
OO00Q0QOQ0(Self,OCO0Q0QOQ0);
finally
OCCCQ0QOQ0.Leave;
end;
end;
procedure OQCCQ0QOQ0.O0Q0Q0QOQ0(const OOQ0Q0QOQ0:string);
begin
OCCCQ0QOQ0.Enter;
try
if Assigned(OQ00Q0QOQ0)then
OQ00Q0QOQ0(Self,OOQ0Q0QOQ0);
finally
OCCCQ0QOQ0.Leave;
end;
end;
procedure OQCCQ0QOQ0.OQQ0Q0QOQ0(const OCQ0Q0QOQ0:string;O0C0Q0QOQ0:Exception);
begin
OCCCQ0QOQ0.Enter;
try
if Assigned(OC00Q0QOQ0)then
OC00Q0QOQ0(Self,OCQ0Q0QOQ0,O0C0Q0QOQ0);
finally
OCCCQ0QOQ0.Leave;
end;
end;
type
{$IFDEF VER12P}
{$WARN WIDECHAR_REDUCED OFF}
{$ENDIF}
TMaskSet=set of Char;
OC0OOCOOQ0=^TMaskSet;
TMaskStates=(msLiteral,msAny,msSet,msMBCSLiteral);
O0OOOCOOQ0=record
OOOOOCOOQ0:Boolean;
case OQOOOCOOQ0:TMaskStates of
msLiteral:(OCOOOCOOQ0:Char);
msAny:();
msSet:(
O0QOOCOOQ0:Boolean;
OOQOOCOOQ0:OC0OOCOOQ0);
msMBCSLiteral:(OQQOOCOOQ0,OCQOOCOOQ0:Char);
end;
O0COOCOOQ0=class
private
OOCOOCOOQ0:array of O0OOOCOOQ0;
protected
function OQCOOCOOQ0(const OCCOOCOOQ0:string):Integer;
procedure O00C0COOQ0;
function OQ0C0COOQ0(const OC0C0COOQ0:string):Boolean;
public
constructor Create(const OQO00COOQ0:string);
destructor Destroy;override;
function OOQ00COOQ0(const OQQ00COOQ0:string):Boolean;
end;
const
OCQ00COOQ0=30;
function O0COOCOOQ0.OQCOOCOOQ0(const OCCOOCOOQ0:string):Integer;
var
O00Q0COOQ0:Integer;
OO0Q0COOQ0:Boolean;
OQ0Q0COOQ0:Char;
OC0Q0COOQ0,O0OQ0COOQ0:Char;
OOOQ0COOQ0:PChar;
OQOQ0COOQ0:Boolean;
OCOQ0COOQ0:TMaskSet;
O0QQ0COOQ0:Integer;
procedure OOQQ0COOQ0;
begin
raise Exception.CreateResFmt(@SInvalidMask,[OCCOOCOOQ0,OOOQ0COOQ0-PChar(OCCOOCOOQ0)+1]);
end;
procedure OQQQ0COOQ0;
begin
OO0Q0COOQ0:=False;
OQOQ0COOQ0:=False;
OCOQ0COOQ0:=[];
end;
procedure OCQQ0COOQ0(O0CQ0COOQ0:TMaskStates);
begin
if O00Q0COOQ0<=High(OOCOOCOOQ0)then
begin
if OO0Q0COOQ0 then
begin
Inc(O0QQ0COOQ0);
if O0QQ0COOQ0>OCQ00COOQ0 then OOQQ0COOQ0;
end;
OOCOOCOOQ0[O00Q0COOQ0].OOOOOCOOQ0:=OO0Q0COOQ0;
OOCOOCOOQ0[O00Q0COOQ0].OQOOOCOOQ0:=O0CQ0COOQ0;
case O0CQ0COOQ0 of
msLiteral:OOCOOCOOQ0[O00Q0COOQ0].OCOOOCOOQ0:=UpCase(OQ0Q0COOQ0);
msSet:
begin
OOCOOCOOQ0[O00Q0COOQ0].O0QOOCOOQ0:=OQOQ0COOQ0;
New(OOCOOCOOQ0[O00Q0COOQ0].OOQOOCOOQ0);
OOCOOCOOQ0[O00Q0COOQ0].OOQOOCOOQ0^:=OCOQ0COOQ0;
end;
msMBCSLiteral:
begin
OOCOOCOOQ0[O00Q0COOQ0].OQQOOCOOQ0:=OC0Q0COOQ0;
OOCOOCOOQ0[O00Q0COOQ0].OCQOOCOOQ0:=O0OQ0COOQ0;
end;
end;
end;
Inc(O00Q0COOQ0);
OQQQ0COOQ0;
end;
procedure OOCQ0COOQ0;
var
OQCQ0COOQ0:Char;
OCCQ0COOQ0:Char;
begin
Inc(OOOQ0COOQ0);
if OOOQ0COOQ0^='!' then
begin
OQOQ0COOQ0:=True;
Inc(OOOQ0COOQ0);
end;
OQCQ0COOQ0:=#0;
while not(OOOQ0COOQ0^in[#0,']'])do
begin
if {$IFDEF VER14P}IsLeadChar(OOOQ0COOQ0^){$ELSE}CharInSet(OOOQ0COOQ0^,LeadBytes){$ENDIF} then
Inc(OOOQ0COOQ0)
else
case OOOQ0COOQ0^of
'-':
if OQCQ0COOQ0=#0 then OOQQ0COOQ0
else
begin
Inc(OOOQ0COOQ0);
for OCCQ0COOQ0:=OQCQ0COOQ0 to UpCase(OOOQ0COOQ0^)do
OCOQ0COOQ0:=OCOQ0COOQ0+[OCCQ0COOQ0];
end;
else
OQCQ0COOQ0:=UpCase(OOOQ0COOQ0^);
OCOQ0COOQ0:=OCOQ0COOQ0+[OQCQ0COOQ0];
end;
Inc(OOOQ0COOQ0);
end;
if(OOOQ0COOQ0^<>']')or(OCOQ0COOQ0=[])then OOQQ0COOQ0;
OCQQ0COOQ0(msSet);
end;
begin
OOOQ0COOQ0:=PChar(OCCOOCOOQ0);
O00Q0COOQ0:=0;
O0QQ0COOQ0:=0;
OQQQ0COOQ0;
while OOOQ0COOQ0^<>#0 do
begin
case OOOQ0COOQ0^of
'*':OO0Q0COOQ0:=True;
'?':if not OO0Q0COOQ0 then OCQQ0COOQ0(msAny);
'[':OOCQ0COOQ0;
else
if {$IFDEF VER14P}IsLeadChar(OOOQ0COOQ0^){$ELSE}CharInSet(OOOQ0COOQ0^,LeadBytes){$ENDIF} then
begin
OC0Q0COOQ0:=OOOQ0COOQ0^;
Inc(OOOQ0COOQ0);
O0OQ0COOQ0:=OOOQ0COOQ0^;
OCQQ0COOQ0(msMBCSLiteral);
end
else
begin
OQ0Q0COOQ0:=OOOQ0COOQ0^;
OCQQ0COOQ0(msLiteral);
end;
end;
Inc(OOOQ0COOQ0);
end;
OQ0Q0COOQ0:=#0;
OCQQ0COOQ0(msLiteral);
Result:=O00Q0COOQ0;
end;
function O0COOCOOQ0.OQ0C0COOQ0(const OC0C0COOQ0:string):Boolean;
type
O0OC0COOQ0=record
OOOC0COOQ0:PChar;
OQOC0COOQ0:Integer;
end;
var
OCOC0COOQ0:Integer;
O0QC0COOQ0:array of O0OC0COOQ0;
OOQC0COOQ0:Integer;
OQQC0COOQ0:PChar;
procedure OCQC0COOQ0(O0CC0COOQ0:PChar;OOCC0COOQ0:Integer);
begin
O0QC0COOQ0[OCOC0COOQ0].OOOC0COOQ0:=O0CC0COOQ0;
O0QC0COOQ0[OCOC0COOQ0].OQOC0COOQ0:=OOCC0COOQ0;
Inc(OCOC0COOQ0);
end;
function OQCC0COOQ0(var OCCC0COOQ0:PChar;var O0000COOQ0:Integer):Boolean;
begin
if OCOC0COOQ0=0 then
Result:=False
else
begin
Dec(OCOC0COOQ0);
OCCC0COOQ0:=O0QC0COOQ0[OCOC0COOQ0].OOOC0COOQ0;
O0000COOQ0:=O0QC0COOQ0[OCOC0COOQ0].OQOC0COOQ0;
Result:=True;
end;
end;
function OO000COOQ0(OQ000COOQ0:PChar;OC000COOQ0:Integer):Boolean;
var
O0O00COOQ0:Integer;
begin
Result:=False;
for O0O00COOQ0:=OC000COOQ0 to High(OOCOOCOOQ0)do
begin
if OOCOOCOOQ0[O0O00COOQ0].OOOOOCOOQ0 then
begin
case OOCOOCOOQ0[O0O00COOQ0].OQOOOCOOQ0 of
msLiteral:
while(OQ000COOQ0^<>#0)and(UpCase(OQ000COOQ0^)<>OOCOOCOOQ0[O0O00COOQ0].OCOOOCOOQ0)do Inc(OQ000COOQ0);
msSet:
while(OQ000COOQ0^<>#0)and not(OOCOOCOOQ0[O0O00COOQ0].O0QOOCOOQ0 xor(UpCase(OQ000COOQ0^)in OOCOOCOOQ0[O0O00COOQ0].OOQOOCOOQ0^))do Inc(OQ000COOQ0);
msMBCSLiteral:
while(OQ000COOQ0^<>#0)do
begin
if(OQ000COOQ0^<>OOCOOCOOQ0[O0O00COOQ0].OQQOOCOOQ0)then Inc(OQ000COOQ0,2)
else
begin
Inc(OQ000COOQ0);
if(OQ000COOQ0^=OOCOOCOOQ0[O0O00COOQ0].OCQOOCOOQ0)then Break;
Inc(OQ000COOQ0);
end;
end;
end;
if OQ000COOQ0^<>#0 then
OCQC0COOQ0(@OQ000COOQ0[1],O0O00COOQ0);
end;
case OOCOOCOOQ0[O0O00COOQ0].OQOOOCOOQ0 of
msLiteral:if UpCase(OQ000COOQ0^)<>OOCOOCOOQ0[O0O00COOQ0].OCOOOCOOQ0 then Exit;
msSet:if not(OOCOOCOOQ0[O0O00COOQ0].O0QOOCOOQ0 xor(UpCase(OQ000COOQ0^)in OOCOOCOOQ0[O0O00COOQ0].OOQOOCOOQ0^))then Exit;
msMBCSLiteral:
begin
if OQ000COOQ0^<>OOCOOCOOQ0[O0O00COOQ0].OQQOOCOOQ0 then Exit;
Inc(OQ000COOQ0);
if OQ000COOQ0^<>OOCOOCOOQ0[O0O00COOQ0].OCQOOCOOQ0 then Exit;
end;
msAny:
if OQ000COOQ0^=#0 then
begin
Result:=False;
Exit;
end;
end;
Inc(OQ000COOQ0);
end;
Result:=True;
end;
begin
SetLength(O0QC0COOQ0,OCQ00COOQ0);
Result:=True;
OCOC0COOQ0:=0;
OQQC0COOQ0:=PChar(OC0C0COOQ0);
OOQC0COOQ0:=Low(OOCOOCOOQ0);
repeat
if OO000COOQ0(OQQC0COOQ0,OOQC0COOQ0)then Exit;
until not OQCC0COOQ0(OQQC0COOQ0,OOQC0COOQ0);
Result:=False;
end;
procedure O0COOCOOQ0.O00C0COOQ0;
var
OO0C0COOQ0:Integer;
begin
for OO0C0COOQ0:=Low(OOCOOCOOQ0)to High(OOCOOCOOQ0)do
if OOCOOCOOQ0[OO0C0COOQ0].OQOOOCOOQ0=msSet then Dispose(OOCOOCOOQ0[OO0C0COOQ0].OOQOOCOOQ0);
end;
constructor O0COOCOOQ0.Create(const OQO00COOQ0:string);
var
OCO00COOQ0:Integer;
begin
inherited Create;
SetLength(OOCOOCOOQ0,1);
OCO00COOQ0:=OQCOOCOOQ0(OQO00COOQ0);
O00C0COOQ0;
SetLength(OOCOOCOOQ0,OCO00COOQ0);
OQCOOCOOQ0(OQO00COOQ0);
end;
destructor O0COOCOOQ0.Destroy;
begin
O00C0COOQ0;
SetLength(OOCOOCOOQ0,0);
inherited;
end;
function O0COOCOOQ0.OOQ00COOQ0(const OQQ00COOQ0:string):Boolean;
begin
Result:=OQ0C0COOQ0(OQQ00COOQ0);
end;
function OCCCOCOOQ0(const O000OCOOQ0,OO00OCOOQ0:string):Boolean;
var
OQ00OCOOQ0:O0COOCOOQ0;
begin
OQ00OCOOQ0:=O0COOCOOQ0.Create(OO00OCOOQ0);
try
Result:=OQ00OCOOQ0.OOQ00COOQ0(O000OCOOQ0);
finally
OQ00OCOOQ0.Free;
end;
end;
initialization
OQC0OCOOQ0:=OQCCQ0QOQ0.Create;
finalization
OQC0OCOOQ0.Free;
end.
