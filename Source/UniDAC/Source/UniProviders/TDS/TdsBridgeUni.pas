//////////////////////////////////////////////////
//  SecureBridge Components
//  Copyright © 2007-2020 Devart. All right reserved.
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsBridgeUni;
interface
uses
{$IFDEF MSWINDOWS}
{$IFNDEF FPC}
{$IFNDEF BCB}
{$NOINCLUDE winsock}
{$HPPEMIT '#include <winsock2.h>'}
{$ENDIF}
{$ENDIF}
WinSock,
Windows,Registry,
{$ENDIF}
{$IFDEF VER16P}System.Types,{$ELSE}Types,{$ENDIF}
{$IFDEF POSIX}
Posix.SysSocket,Posix.Unistd,Posix.Stdio,
{$ENDIF}
{$IFDEF UNIX}
Sockets,
{$ENDIF}
{$IFDEF NEXTGEN}Generics.Collections,{$ELSE}Contnrs,{$ENDIF}
Classes,SysUtils,SyncObjs,
CLRClasses,CRTypes,CRFunctions,
CRHashAlgorithm,CRSymmetricAlgorithm,CRHMAC,CRCipher,CRRNG,CRBigInteger,
{$IFNDEF UNIDACPRO}
TdsSSLConsts,TdsUtils,
TdsASN1,TdsOids,TdsCertificateConsts,TdsCertificateExts,TdsEC25519;
{$ELSE}
TdsSSLConstsUni,TdsUtilsUni,
TdsASN1Uni,TdsOidsUni,TdsCertificateConstsUni,TdsCertificateExtsUni,TdsEC25519Uni;
{$ENDIF}
{$IFDEF FPC}
{$IFDEF MSWINDOWS}
const
HKEY_CURRENT_USER=NativeUint($80000001);
{$ENDIF}
{$ENDIF}
const
OOOQOO0OQ0='.';
OQOQOO0OQ0='key';
OCOQOO0OQ0='usr';
O0QQOO0OQ0='crt';
OOQQOO0OQ0='crl';
type
OOCQOO0OQ0=(OQQQOO0OQ0,OCQQOO0OQ0,O0CQOO0OQ0);
type
OQCQOO0OQ0=record
OCCQOO0OQ0:TBytes;
O00COO0OQ0:TBytes;
OO0COO0OQ0:TBytes;
end;
OQ0COO0OQ0=record
OC0COO0OQ0:TBigInteger;
O0OCOO0OQ0:TBigInteger;
OOOCOO0OQ0:TBigInteger;
OQOCOO0OQ0:TBigInteger;
OCOCOO0OQ0:TBigInteger;
end;
O0QCOO0OQ0=record
OOQCOO0OQ0:TBigInteger;
OQQCOO0OQ0:TBigInteger;
OCQCOO0OQ0:TBigInteger;
O0CCOO0OQ0:TBigInteger;
OOCCOO0OQ0:TBigInteger;
OQCCOO0OQ0:TBigInteger;
OCCCOO0OQ0:TBigInteger;
O000OO0OQ0:TBigInteger;
end;
OO00OO0OQ0=record
OQ00OO0OQ0:cardinal;
OC00OO0OQ0:cardinal;
O0O0OO0OQ0:cardinal;
OOO0OO0OQ0:cardinal;
OQO0OO0OQ0:cardinal;
OCO0OO0OQ0:cardinal;
O0Q0OO0OQ0:cardinal;
OOQ0OO0OQ0:cardinal;
OQQ0OO0OQ0:cardinal;
OCQ0OO0OQ0:cardinal;
O0C0OO0OQ0:cardinal;
OOC0OO0OQ0:cardinal;
OQC0OO0OQ0:cardinal;
OCC0OO0OQ0:cardinal;
O00OOO0OQ0:cardinal;
OO0OOO0OQ0:cardinal;
OQ0OOO0OQ0:cardinal;
OC0OOO0OQ0:cardinal;
end;
O0OOOO0OQ0=record
OOOOOO0OQ0:cardinal;
OQOOOO0OQ0:cardinal;
OCOOOO0OQ0:cardinal;
O0QOOO0OQ0:cardinal;
OOQOOO0OQ0:cardinal;
OQQOOO0OQ0:cardinal;
OCQOOO0OQ0:cardinal;
O0COOO0OQ0:cardinal;
OOCOOO0OQ0:cardinal;
OQCOOO0OQ0:cardinal;
OCCOOO0OQ0:cardinal;
O00Q0O0OQ0:cardinal;
OO0Q0O0OQ0:cardinal;
OQ0Q0O0OQ0:cardinal;
OC0Q0O0OQ0:cardinal;
O0OQ0O0OQ0:cardinal;
OOOQ0O0OQ0:cardinal;
end;
OQOQ0O0OQ0=class;
OOC00O0OQ0=class of OQOQ0O0OQ0;
TScECParameters=record
ECName:OCOOQOQOQ0;
CryptographyClass:OOC00O0OQ0;
Size:integer;
p:string;
a,b:string;
Gx,Gy:string;
n:string;
OID:string;
SSHName:string;
end;
T32BytesField=class(TPersistent)
private
OQC00O0OQ0:OO0CCC0OQ0;
public
constructor Create;overload;
constructor Create(const OCC00O0OQ0:TBytes);overload;
procedure Assign(OOOC0O0OQ0:TPersistent);override;
function Equal(O00O0O0OQ0:T32BytesField):boolean;
function GetBytes:TBytes;
end;
OO0O0O0OQ0=class of OQ0O0O0OQ0;
OQ0O0O0OQ0=class
public
procedure OC0O0O0OQ0(OOOC0O0OQ0:OQ0O0O0OQ0);virtual;abstract;
function Equals(O0OO0O0OQ0:OQ0O0O0OQ0):boolean;reintroduce;virtual;abstract;
end;
OOOO0O0OQ0=class(OQ0O0O0OQ0)
public
OQOO0O0OQ0,OCOO0O0OQ0,O0QO0O0OQ0:TBigInteger;
destructor Destroy;override;
procedure OC0O0O0OQ0(OOOC0O0OQ0:OQ0O0O0OQ0);override;
function Equals(O0OO0O0OQ0:OQ0O0O0OQ0):boolean;reintroduce;override;
end;
OQQO0O0OQ0=class(OQ0O0O0OQ0)
public
OCQO0O0OQ0:OO0CCC0OQ0;
procedure OC0O0O0OQ0(OOOC0O0OQ0:OQ0O0O0OQ0);override;
function Equals(O0OO0O0OQ0:OQ0O0O0OQ0):boolean;reintroduce;override;
end;
O0CO0O0OQ0=record
OOCO0O0OQ0:OCOOQOQOQ0;
OQCO0O0OQ0:OQOQ0O0OQ0;
OCCO0O0OQ0:OQ0O0O0OQ0;
O00QCO0OQ0:TPersistent;
end;
OQOQ0O0OQ0=class
protected
OCOQ0O0OQ0:boolean;
O0QQ0O0OQ0:integer;
OOQQ0O0OQ0:boolean;
function OQQQ0O0OQ0(OCQQ0O0OQ0:TBigInteger):TBytes;
procedure OQCQ0O0OQ0(var OCCQ0O0OQ0:O0CO0O0OQ0;O00C0O0OQ0:IScRandom=nil);virtual;abstract;
function OO0C0O0OQ0:integer;virtual;abstract;
public
constructor Create;overload;virtual;
constructor Create(const OC0C0O0OQ0:TScECParameters);overload;virtual;
procedure O0OC0O0OQ0(OOOC0O0OQ0:OQOQ0O0OQ0);virtual;
function Equals(OQOC0O0OQ0:OQOQ0O0OQ0):boolean;reintroduce;virtual;abstract;
function OCOC0O0OQ0:OO0O0O0OQ0;virtual;abstract;
function O0QC0O0OQ0:TPersistentClass;virtual;abstract;
function OOQC0O0OQ0(OQQC0O0OQ0:OQ0O0O0OQ0;OCQC0O0OQ0:TObject):OQ0O0O0OQ0;virtual;abstract;
function O0CC0O0OQ0(const OOCC0O0OQ0:TBytes;OQCC0O0OQ0,OCCC0O0OQ0:integer):OQ0O0O0OQ0;virtual;abstract;
function O0000O0OQ0(OO000O0OQ0:OQ0O0O0OQ0):TBytes;virtual;abstract;
function OQ000O0OQ0(const OC000O0OQ0:TBytes;O0O00O0OQ0:TObject;OOO00O0OQ0:OQ0O0O0OQ0):TBytes;virtual;abstract;
function OQO00O0OQ0(const OCO00O0OQ0,O0Q00O0OQ0:TBytes;OOQ00O0OQ0:OQ0O0O0OQ0):boolean;virtual;abstract;
property OQQ00O0OQ0:integer read O0QQ0O0OQ0;
property OCQ00O0OQ0:integer read OO0C0O0OQ0;
property O0C00O0OQ0:boolean read OOQQ0O0OQ0 write OOQQ0O0OQ0;
end;
OO0QCO0OQ0=class(OQOQ0O0OQ0)
private
OQ0QCO0OQ0:TBigInteger;
OC0QCO0OQ0:TBigInteger;
O0OQCO0OQ0:TBigInteger;
OOOQCO0OQ0:TBigInteger;
OQOQCO0OQ0:OOOO0O0OQ0;
OCOQCO0OQ0:TBytes;
O0QQCO0OQ0:integer;
class function OOQQCO0OQ0(OQQQCO0OQ0:TBigInteger):TIntArr;
procedure OC0CCO0OQ0(O0OCCO0OQ0:OOOO0O0OQ0;OOOCCO0OQ0:OOOO0O0OQ0);
procedure OQOCCO0OQ0(OCOCCO0OQ0:OOOO0O0OQ0);
protected
function O0QCCO0OQ0(OOQCCO0OQ0:IScRandom=nil):TBigInteger;
procedure OQCQ0O0OQ0(var OCCQ0O0OQ0:O0CO0O0OQ0;O00C0O0OQ0:IScRandom=nil);override;
function OO0C0O0OQ0:integer;override;
procedure OCQCCO0OQ0;virtual;abstract;
procedure O0CCCO0OQ0(OOCCCO0OQ0:OOOO0O0OQ0);virtual;abstract;
procedure OQCCCO0OQ0(OCCCCO0OQ0,O000CO0OQ0:OOOO0O0OQ0;OO00CO0OQ0:OOOO0O0OQ0);virtual;abstract;
procedure OQ00CO0OQ0(OC00CO0OQ0:OOOO0O0OQ0;O0O0CO0OQ0:OOOO0O0OQ0);virtual;abstract;
procedure OOO0CO0OQ0(OQO0CO0OQ0:OOOO0O0OQ0);virtual;abstract;
function OCO0CO0OQ0:boolean;virtual;
function O0Q0CO0OQ0(OOQ0CO0OQ0:OOOO0O0OQ0):boolean;virtual;abstract;
public
constructor Create;overload;override;
constructor Create(const OC0C0O0OQ0:TScECParameters);overload;override;
destructor Destroy;override;
procedure O0OC0O0OQ0(OOOC0O0OQ0:OQOQ0O0OQ0);override;
function Equals(OQOC0O0OQ0:OQOQ0O0OQ0):boolean;reintroduce;override;
function OCOC0O0OQ0:OO0O0O0OQ0;override;
function O0QC0O0OQ0:TPersistentClass;override;
function OOQC0O0OQ0(OQQC0O0OQ0:OQ0O0O0OQ0;OCQC0O0OQ0:TObject):OQ0O0O0OQ0;override;
function O0CC0O0OQ0(const OOCC0O0OQ0:TBytes;OQCC0O0OQ0,OCCC0O0OQ0:integer):OQ0O0O0OQ0;override;
function O0000O0OQ0(OO000O0OQ0:OQ0O0O0OQ0):TBytes;override;
function OQ000O0OQ0(const OC000O0OQ0:TBytes;O0O00O0OQ0:TObject;OOO00O0OQ0:OQ0O0O0OQ0):TBytes;override;
function OQO00O0OQ0(const OCO00O0OQ0,O0Q00O0OQ0:TBytes;OOQ00O0OQ0:OQ0O0O0OQ0):boolean;override;
end;
OOCQQO0OQ0=class(OO0QCO0OQ0)
protected
procedure OCQCCO0OQ0;override;
procedure O0CCCO0OQ0(OOCCCO0OQ0:OOOO0O0OQ0);override;
procedure OQCCCO0OQ0(OCCCCO0OQ0,O000CO0OQ0:OOOO0O0OQ0;OO00CO0OQ0:OOOO0O0OQ0);override;
procedure OQ00CO0OQ0(OC00CO0OQ0:OOOO0O0OQ0;O0O0CO0OQ0:OOOO0O0OQ0);override;
procedure OOO0CO0OQ0(OQO0CO0OQ0:OOOO0O0OQ0);override;
function O0Q0CO0OQ0(OOQ0CO0OQ0:OOOO0O0OQ0):boolean;override;
end;
OCQ0QO0OQ0=class(OO0QCO0OQ0)
private
O0C0QO0OQ0:integer;
procedure OOC0QO0OQ0(OQC0QO0OQ0,OCC0QO0OQ0:OOOO0O0OQ0;O00OQO0OQ0:OOOO0O0OQ0);
procedure OQQOQO0OQ0(OCQOQO0OQ0:OOOO0O0OQ0;O0COQO0OQ0:OOOO0O0OQ0);
procedure OOCOQO0OQ0(OQCOQO0OQ0,OCCOQO0OQ0:OOOO0O0OQ0;O00QO00OQ0:OOOO0O0OQ0);
procedure OCQQO00OQ0(O0CQO00OQ0:OOOO0O0OQ0;OOCQO00OQ0:OOOO0O0OQ0);
protected
procedure OCQCCO0OQ0;override;
procedure O0CCCO0OQ0(OOCCCO0OQ0:OOOO0O0OQ0);override;
procedure OQCCCO0OQ0(OCCCCO0OQ0,O000CO0OQ0:OOOO0O0OQ0;OO00CO0OQ0:OOOO0O0OQ0);override;
procedure OQ00CO0OQ0(OC00CO0OQ0:OOOO0O0OQ0;O0O0CO0OQ0:OOOO0O0OQ0);override;
procedure OOO0CO0OQ0(OQO0CO0OQ0:OOOO0O0OQ0);override;
function OCO0CO0OQ0:boolean;override;
function O0Q0CO0OQ0(OOQ0CO0OQ0:OOOO0O0OQ0):boolean;override;
end;
OQOCO00OQ0=(OC0CO00OQ0,O0OCO00OQ0,OOOCO00OQ0);
OCOCO00OQ0=class(OQOQ0O0OQ0)
protected
O0QCO00OQ0:OQOCO00OQ0;
function OOQCO00OQ0(OQQCO00OQ0:T32BytesField):OQQO0O0OQ0;
procedure OQCQ0O0OQ0(var OCCQ0O0OQ0:O0CO0O0OQ0;O00C0O0OQ0:IScRandom=nil);override;
function OO0C0O0OQ0:integer;override;
public
constructor Create;overload;override;
constructor Create(const OC0C0O0OQ0:TScECParameters);overload;override;
procedure O0OC0O0OQ0(OOOC0O0OQ0:OQOQ0O0OQ0);override;
function Equals(OQOC0O0OQ0:OQOQ0O0OQ0):boolean;reintroduce;override;
function OCOC0O0OQ0:OO0O0O0OQ0;override;
function O0QC0O0OQ0:TPersistentClass;override;
function OOQC0O0OQ0(OQQC0O0OQ0:OQ0O0O0OQ0;OCQC0O0OQ0:TObject):OQ0O0O0OQ0;override;
function O0CC0O0OQ0(const OOCC0O0OQ0:TBytes;OQCC0O0OQ0,OCCC0O0OQ0:integer):OQ0O0O0OQ0;override;
function O0000O0OQ0(OO000O0OQ0:OQ0O0O0OQ0):TBytes;override;
function OQ000O0OQ0(const O0CCO00OQ0:TBytes;O0O00O0OQ0:TObject;OOO00O0OQ0:OQ0O0O0OQ0):TBytes;override;
function OQO00O0OQ0(const OOCCO00OQ0,O0Q00O0OQ0:TBytes;OOQ00O0OQ0:OQ0O0O0OQ0):boolean;override;
end;
OQCCO00OQ0=class
private
class function OCCCO00OQ0(const O000O00OQ0,OO00O00OQ0:TBytes):TBytes;
class function OOO0O00OQ0(const OQO0O00OQ0,OCO0O00OQ0:TBytes;O0Q0O00OQ0:integer):TBytes;
public
class function OCQ0O00OQ0(const O0C0O00OQ0:OC0OCOQOQ0;
const OOC0O00OQ0:string;const OQC0O00OQ0:TBytes;
OCC0O00OQ0:integer;O00OO00OQ0:integer;OO0OO00OQ0:boolean):TBytes;
class function OCQOO00OQ0(const O0COO00OQ0:string;const OOCOO00OQ0:TBytes;
OQCOO00OQ0:integer;OCCOO00OQ0:integer):TBytes;
class function OOQQ000OQ0(const OQQQ000OQ0:OC0OCOQOQ0;
const OCQQ000OQ0:string;const O0CQ000OQ0:TBytes;
OOCQ000OQ0:OOCQOO0OQ0;OQCQ000OQ0:integer;
OCCQ000OQ0:integer):TBytes;
class function OCO0000OQ0(const O0Q0000OQ0:string;const OOQ0000OQ0:TBytes;OQQ0000OQ0:integer;OCQ0000OQ0:integer):TBytes;
class function OQOO000OQ0(const OCOO000OQ0:string;const O0QO000OQ0:TBytes;
const OOQO000OQ0:string):TSymmetricAlgorithm;
end;
type
OCQQC00OQ0=(OOOQC00OQ0,OQOQC00OQ0,OCOQC00OQ0,O0QQC00OQ0,OOQQC00OQ0,OQQQC00OQ0);
O00CC00OQ0=(O0CQC00OQ0,OOCQC00OQ0,OQCQC00OQ0,OCCQC00OQ0);
OC0CC00OQ0=(OO0CC00OQ0,OQ0CC00OQ0);
O0OCC00OQ0=class;
O0QOQ00OQ0=class of O0OCC00OQ0;
OOQOQ00OQ0=class;
O0OCOCC0Q0=class of OOQOQ00OQ0;
OOOCOCC0Q0=class;
OC0C0CC0Q0=class;
OQ000CC0Q0=class;
OO0O0CC0Q0=class;
OC0QCCC0Q0=class;
OOOCCCC0Q0=class;
TScCertificate=class;
OC000QC0Q0=class;
OOQOQ00OQ0=class(TPersistent)
protected
{$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
OQQOQ00OQ0:OOOCOCC0Q0;
OCQOQ00OQ0:TCriticalSection;
O0COQ00OQ0:string;
OOCOQ00OQ0:boolean;
OQCOQ00OQ0:boolean;
procedure OCCOQ00OQ0(const O00QOCC0Q0:boolean);
procedure OO0QOCC0Q0(const OQ0QOCC0Q0:string);virtual;
procedure OC0QOCC0Q0(O0OQOCC0Q0:OOOCOCC0Q0);virtual;
procedure OQOQOCC0Q0;virtual;
procedure OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);virtual;
procedure OOQQOCC0Q0;virtual;
function OQQQOCC0Q0:OOQOQ00OQ0;
procedure OCQQOCC0Q0;
property O0CQOCC0Q0:string read O0COQ00OQ0 write OO0QOCC0Q0;
public
constructor Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);virtual;
destructor Destroy;override;
procedure Assign(OOOC0O0OQ0:TPersistent);override;
function Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;reintroduce;virtual;
property OQ0COCC0Q0:OOOCOCC0Q0 read OQQOQ00OQ0 write OC0QOCC0Q0;
property OC0COCC0Q0:boolean read OOCOQ00OQ0 write OCCOQ00OQ0;
end;
OO0OCQC0Q0=class(OOQOQ00OQ0)
private
OQ0OCQC0Q0:TList;
OC0OCQC0Q0:OCOQQOQOQ0;
O0OOCQC0Q0:OOQQOOOOQ0;
OOOOCQC0Q0:OOCCOOOOQ0;
function OQOOCQC0Q0:OC0C0CC0Q0;
procedure OCOOCQC0Q0(O0QOCQC0Q0:OC0C0CC0Q0);
procedure OOQOCQC0Q0;
procedure OQQOCQC0Q0;
class procedure OCQOCQC0Q0(O0COCQC0Q0,OOCOCQC0Q0:integer;
OQCOCQC0Q0:IScRandom;var OCCOCQC0Q0,O00QQQC0Q0:TBigInteger);
class function OQ0CQQC0Q0(OC0CQQC0Q0,O0OCQQC0Q0:TBigInteger;
OOOCQQC0Q0:IScRandom):TBigInteger;
procedure O0CCQQC0Q0(const OOCCQQC0Q0:integer;OQCCQQC0Q0:IScRandom);
procedure OC00QQC0Q0(const O0O0QQC0Q0:integer;OOO0QQC0Q0:IScRandom);
procedure OQC0QQC0Q0;
procedure OCC0QQC0Q0;
function OOOOQQC0Q0(const OQOOQQC0Q0:TBytes):TBytes;
function OOCOQQC0Q0(const OQCOQQC0Q0:TBytes):TBytes;
procedure OO0QOOC0Q0(const OQ0QOOC0Q0:OC0OCOQOQ0;out OC0QOOC0Q0:PByteArray;out O0OQOOC0Q0:integer);
procedure OOOQOOC0Q0(OQOQOOC0Q0:TStringList;const OCOQOOC0Q0:string;out O0QQOOC0Q0:string);
function OQQCOOC0Q0(OCQCOOC0Q0:TStringList;const O0CCOOC0Q0:string;out OOCCOOC0Q0:string):TBytes;
function OQ00OOC0Q0(OC00OOC0Q0:TStringList;const O0O0OOC0Q0:string;const OOO0OOC0Q0:string;out OQO0OOC0Q0:string):TBytes;
procedure O00OOOC0Q0(OO0OOOC0Q0:TStream;const OQ0OOOC0Q0:string;
OC0OOOC0Q0:OCCCCOQOQ0;var O0OOOOC0Q0:TBytes);
function OOCOOOC0Q0(const OQCOOOC0Q0:string;out OCCOOOC0Q0:string):TBytes;
procedure OC0Q0OC0Q0(O0OQ0OC0Q0:TStream;const OOOQ0OC0Q0:TBytes;const OQOQ0OC0Q0:string);
function OOQQ0OC0Q0(const OQQQ0OC0Q0:TBytes;out OCQQ0OC0Q0:OCOQQOQOQ0;out O0CQ0OC0Q0:boolean):boolean;
procedure OQCQ0OC0Q0(const OCCQ0OC0Q0:TBytes;O00C0OC0Q0:OCOQQOQOQ0;OO0C0OC0Q0:boolean);
procedure OOOC0OC0Q0(const OQOC0OC0Q0:TBytes);
procedure OCQC0OC0Q0(const O0CC0OC0Q0:TBytes;const OOCC0OC0Q0:string);
procedure O0C00OC0Q0(const OOC00OC0Q0:TBytes);
procedure O0OO0OC0Q0(const OOOO0OC0Q0:TBytes;const OQOO0OC0Q0:string);
procedure O0CO0OC0Q0(const OOCO0OC0Q0:TBytes;const OQCO0OC0Q0:string);
procedure O0QQCOC0Q0(const OOQQCOC0Q0:TBytes);
procedure OQQQCOC0Q0(const OCQQCOC0Q0,O0CQCOC0Q0:TBytes);
procedure O00CCOC0Q0(const OO0CCOC0Q0:TBytes;OQ0CCOC0Q0:OQOCO00OQ0);
procedure OOOCCOC0Q0(const OQOCCOC0Q0:TBytes;OCOCCOC0Q0:OQOCO00OQ0);
procedure OOQCCOC0Q0(const OQQCCOC0Q0:TBytes);overload;
procedure OOQCCOC0Q0(O0CCCOC0Q0:OOO0QCOOQ0);overload;
function O0Q0COC0Q0:TBytes;
function OQQ0COC0Q0:TBytes;
function O0OOCOC0Q0(OOOOCOC0Q0:boolean):TBytes;
function OCOOCOC0Q0:TBytes;
function OOQOCOC0Q0:TBytes;
function O0COCOC0Q0(const OOCOCOC0Q0:string;OQCOCOC0Q0:OCCCCOQOQ0):TBytes;
function OQQQQOC0Q0(const OCQQQOC0Q0:string):TBytes;
function O0OCQOC0Q0:TBytes;
procedure OOOCQOC0Q0(const OQOCQOC0Q0:TBytes);
function OQ00QOC0Q0(OC00QOC0Q0:cardinal):OO00OO0OQ0;
function OCO0QOC0Q0(O0Q0QOC0Q0:cardinal):O0OOOO0OQ0;
procedure O0C0QOC0Q0(const OOC0QOC0Q0:TBytes;OQC0QOC0Q0:boolean);
procedure O00OQOC0Q0(const OO0OQOC0Q0,OQ0OQOC0Q0:TBytes);
procedure O0OOQOC0Q0(const OOOOQOC0Q0,OQOOQOC0Q0:TBytes);
procedure OCOOQOC0Q0(const O0QOQOC0Q0:TBytes;OOQOQOC0Q0:OQOCO00OQ0);
{$IFDEF MSWINDOWS}
function OQQOQOC0Q0:TBytes;
function O00QO0C0Q0:TBytes;
{$ENDIF}
class function OQOQO0C0Q0(const OCOQO0C0Q0:TBytes;O0QQO0C0Q0:integer;OOQQO0C0Q0:OC0OCOQOQ0):TBytes;
function OO0CO0C0Q0(const OQ0CO0C0Q0:TBytes;OC0CO0C0Q0:O0QQOOOOQ0):TBytes;
function OO00O0C0Q0(const OQ00O0C0Q0:TBytes;OC00O0C0Q0:OC0OCOQOQ0;O0O0O0C0Q0:O0QQOOOOQ0):TBytes;
function OQOOO0C0Q0(const OCOOO0C0Q0,O0QOO0C0Q0:TBytes;OOQOO0C0Q0:OC0OCOQOQ0;OQQOO0C0Q0:O0QQOOOOQ0):boolean;
function OCQQ00C0Q0(const O0CQ00C0Q0:TBytes;OOCQ00C0Q0:O0QQOOOOQ0):TBytes;
function OOQC00C0Q0(const OQQC00C0Q0:TBytes):TBytes;
function OQ0000C0Q0(const OC0000C0Q0,O0O000C0Q0:TBytes):boolean;
function OCC000C0Q0(const O00O00C0Q0:TBytes;OO0O00C0Q0:OC0OCOQOQ0;OQ0O00C0Q0:O0QQOOOOQ0):TBytes;
function O0OO00C0Q0(const OOOO00C0Q0,OQOO00C0Q0:TBytes;OCOO00C0Q0:OC0OCOQOQ0;O0QO00C0Q0:O0QQOOOOQ0):boolean;
function OQQO00C0Q0(const OCQO00C0Q0:TBytes):TBytes;
function O0CO00C0Q0(const OOCO00C0Q0,OQCO00C0Q0:TBytes):boolean;
class function OCCO00C0Q0(const O00QC0C0Q0,OO0QC0C0Q0:OQ0COO0OQ0;OQ0QC0C0Q0:boolean):boolean;
class function OC0QC0C0Q0(const O0OQC0C0Q0,OOOQC0C0Q0:O0QCOO0OQ0;OQOQC0C0Q0:boolean):boolean;
class function OCOQC0C0Q0(const O0QQC0C0Q0,OOQQC0C0Q0:O0CO0O0OQ0;OQQQC0C0Q0:boolean):boolean;
function OCQQC0C0Q0:OCOQQOQOQ0;
function O0CQC0C0Q0:integer;
function OOCQC0C0Q0:integer;
function OQCQC0C0Q0:boolean;
function OCCQC0C0Q0:TBytes;
procedure O00CC0C0Q0(const OO0CC0C0Q0:TBytes);
procedure OQ0CC0C0Q0(OC0CC0C0Q0:OOQQOOOOQ0);
procedure O0OCC0C0Q0(OOOCC0C0Q0:OOCCOOOOQ0);
protected
OQOCC0C0Q0:OQ0COO0OQ0;
OCOCC0C0Q0:O0QCOO0OQ0;
O0QCC0C0Q0:O0CO0O0OQ0;
procedure OOQCC0C0Q0(OQQCC0C0Q0:TObject);
procedure OCQCC0C0Q0(O0CCC0C0Q0:TObject);
procedure OC0QOCC0Q0(O0OQOCC0Q0:OOOCOCC0Q0);override;
procedure OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);override;
procedure OOQQOCC0Q0;override;
procedure O0O0C0C0Q0(const OOO0C0C0Q0:TBytes;
const OQO0C0C0Q0:O00CC00OQ0;const OCO0C0C0Q0:OCOQQOQOQ0;const O0Q0C0C0Q0:boolean);
function OOQ0C0C0Q0:TBytes;
procedure OQQ0C0C0Q0(const OCQ0C0C0Q0:TBytes);
procedure OQOQOCC0Q0;override;
public
constructor Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);override;
destructor Destroy;override;
procedure OQC0C0C0Q0(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string;out OCC0C0C0Q0:string);overload;
procedure OQC0C0C0Q0(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string='');overload;
procedure OQC0C0C0Q0(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string;out OCC0C0C0Q0:string);overload;
procedure OQC0C0C0Q0(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string='');overload;
procedure OOQOC0C0Q0(const OCQOOQC0Q0:string;const OQQOC0C0Q0:boolean;const OCQOC0C0Q0:string;
const O0COC0C0Q0:OCCCCOQOQ0=OC0CCOQOQ0;const OOCOC0C0Q0:OCQQC00OQ0=OOOQC00OQ0;const OQCOC0C0Q0:string='');overload;
procedure OOQOC0C0Q0(OOCOOQC0Q0:TStream;const OQQOC0C0Q0:boolean;const OCQOC0C0Q0:string;
const O0COC0C0Q0:OCCCCOQOQ0=OC0CCOQOQ0;const OOCOC0C0Q0:OCQQC00OQ0=OOOQC00OQ0;const OQCOC0C0Q0:string='');overload;
procedure OC0QQ0C0Q0(const O0OQQ0C0Q0:OCOQQOQOQ0;const OOOQQ0C0Q0:integer;OQOQQ0C0Q0:IScRandom=nil);
procedure OCOQQ0C0Q0(const O0QQQ0C0Q0:OCOOQOQOQ0;OOQQQ0C0Q0:IScRandom=nil);
procedure OQQQQ0C0Q0(const OC0OOQC0Q0:OC0OCOQOQ0;out O0OOOQC0Q0:TBytes);overload;
procedure OQQQQ0C0Q0(const OC0OOQC0Q0:OC0OCOQOQ0;out O0OOOQC0Q0:string);overload;
function Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;reintroduce;override;
function OOCQQ0C0Q0(const OQCOOQC0Q0:TBytes;OCCOOQC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;O00Q0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):TBytes;
function O00CQ0C0Q0(const OC000O0OQ0:TBytes;OO0Q0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQ0Q0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):TBytes;
function OO0CQ0C0Q0(const OC0Q0QC0Q0,O0OQ0QC0Q0:TBytes;OOOQ0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQOQ0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):boolean;
function O0OCQ0C0Q0(const OCOQ0QC0Q0,O0QQ0QC0Q0:TBytes;OOQQ0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQQQ0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):boolean;
function OOOCQ0C0Q0(const OCQQ0QC0Q0:TBytes;OQOCQ0C0Q0:O0QQOOOOQ0=O0OQOOOOQ0):TBytes;
function O0QCQ0C0Q0(const O0CQ0QC0Q0:TBytes;OOQCQ0C0Q0:O0QQOOOOQ0=O0OQOOOOQ0):TBytes;
property OCQCQ0C0Q0:OCOQQOQOQ0 read OCQQC0C0Q0;
property O0CCQ0C0Q0:integer read OOCQC0C0Q0;
property OOCCQ0C0Q0:boolean read OQCQC0C0Q0;
property OQCCQ0C0Q0:string read O0COQ00OQ0 write OO0QOCC0Q0;
property OCCCQ0C0Q0:OC0C0CC0Q0 read OQOOCQC0Q0 write OCOOCQC0Q0;
property O000Q0C0Q0:O0CO0O0OQ0 read O0QCC0C0Q0;
property OO00Q0C0Q0:OQ0COO0OQ0 read OQOCC0C0Q0;
property OQ00Q0C0Q0:O0QCOO0OQ0 read OCOCC0C0Q0;
property OC00Q0C0Q0:OOQQOOOOQ0 read O0OOCQC0Q0 write OQ0CC0C0Q0;
property O0O0Q0C0Q0:OOCCOOOOQ0 read OOOOCQC0Q0 write O0OCC0C0Q0;
end;
OOOCOCC0Q0=class
protected
{$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
OQOCOCC0Q0:O0OCC00OQ0;
OCOCOCC0Q0:TCriticalSection;
O0QCOCC0Q0:TStringList;
function OOQCOCC0Q0:integer;
procedure OQQCOCC0Q0;
function OCQCOCC0Q0:O0OCOCC0Q0;virtual;abstract;
function O0CCOCC0Q0:string;virtual;abstract;
procedure OOCCOCC0Q0(OQCCOCC0Q0:OOQOQ00OQ0);
procedure OCCCOCC0Q0(O000OCC0Q0:OOQOQ00OQ0);
procedure OO00OCC0Q0(OQ00OCC0Q0:OOQOQ00OQ0);
procedure OC00OCC0Q0(O0O0OCC0Q0:OOQOQ00OQ0;const OOO0OCC0Q0:string);
procedure OQO0OCC0Q0(OCO0OCC0Q0:OOQOQ00OQ0;const O0Q0OCC0Q0:string);
procedure OOQ0OCC0Q0(const OQQ0OCC0Q0:string);
function OCQ0OCC0Q0(O0C0OCC0Q0:integer):OOQOQ00OQ0;
procedure OOC0OCC0Q0(OQC0OCC0Q0:integer;OCC0OCC0Q0:OOQOQ00OQ0);
procedure O00OOCC0Q0(OO0OOCC0Q0:OOQOQ00OQ0;const OQ0OOCC0Q0:string);
function O0OOOCC0Q0(const OOOOOCC0Q0:string):OOQOQ00OQ0;
function OCOOOCC0Q0(const O0QOOCC0Q0:string):OOQOQ00OQ0;
procedure OOQOOCC0Q0(OQQOOCC0Q0:TStrings);
function O0COOCC0Q0(OOCOOCC0Q0:OOQOQ00OQ0):boolean;
property OCCOOCC0Q0[Index:integer]:OOQOQ00OQ0 read OCQ0OCC0Q0 write OOC0OCC0Q0;
public
constructor Create(OO0Q0CC0Q0:O0OCC00OQ0);virtual;
destructor Destroy;override;
procedure OC0Q0CC0Q0(O0OQ0CC0Q0:OOQOQ00OQ0);
function OQOQ0CC0Q0(OCOQ0CC0Q0:OOQOQ00OQ0):integer;
procedure O0QQ0CC0Q0(OOQQ0CC0Q0:OOQOQ00OQ0);
procedure OCQQ0CC0Q0;
procedure OOCQ0CC0Q0;
procedure O00C0CC0Q0;virtual;
property OO0C0CC0Q0:integer read OOQCOCC0Q0;
property OQ0C0CC0Q0:O0OCC00OQ0 read OQOCOCC0Q0;
end;
OC0C0CC0Q0=class(OOOCOCC0Q0)
protected
function O0OC0CC0Q0(OOOC0CC0Q0:integer):OO0OCQC0Q0;
procedure OQOC0CC0Q0(OCOC0CC0Q0:integer;O0QC0CC0Q0:OO0OCQC0Q0);
function OCQCOCC0Q0:O0OCOCC0Q0;override;
function O0CCOCC0Q0:string;override;
public
procedure OOQC0CC0Q0(const OQQC0CC0Q0:string);
function OCQC0CC0Q0(const O0CC0CC0Q0:string):OO0OCQC0Q0;
function OOCC0CC0Q0(const OQCC0CC0Q0:string):OO0OCQC0Q0;
procedure OCCC0CC0Q0(O0000CC0Q0:TStrings);
property OO000CC0Q0[Index:integer]:OO0OCQC0Q0 read O0OC0CC0Q0 write OQOC0CC0Q0;default;
end;
O0OCC00OQ0=class(TComponent)
private
OOOCC00OQ0:TCriticalSection;
OQOCC00OQ0:OC0C0CC0Q0;
OCOCC00OQ0:OQ000CC0Q0;
O0QCC00OQ0:OO0O0CC0Q0;
OOQCC00OQ0:OC0QCCC0Q0;
class function OQQCC00OQ0(const OCQCC00OQ0:OCCCCOQOQ0;const O0CCC00OQ0:string):TSymmetricAlgorithm;
protected
OO00C00OQ0:boolean;
OQ00C00OQ0:boolean;
procedure OC00C00OQ0(const O0O0C00OQ0:Boolean);
function OOO0C00OQ0:OC0C0CC0Q0;virtual;
function OQO0C00OQ0:OQ000CC0Q0;virtual;
function OCO0C00OQ0:OO0O0CC0Q0;virtual;
function O0Q0C00OQ0:OC0QCCC0Q0;virtual;
procedure OOQ0C00OQ0;virtual;
procedure OQQ0C00OQ0;
procedure OCQ0C00OQ0(O0C0C00OQ0:OOQOQ00OQ0);
procedure OOC0C00OQ0(OQC0C00OQ0:OOQOQ00OQ0);virtual;abstract;
procedure OCC0C00OQ0(O00OC00OQ0:OOQOQ00OQ0);
procedure OO0OC00OQ0(OQ0OC00OQ0:OOQOQ00OQ0);virtual;abstract;
procedure OC0OC00OQ0(O0OOC00OQ0:OOQOQ00OQ0);
procedure OOOOC00OQ0(OQOOC00OQ0:OOQOQ00OQ0);virtual;abstract;
procedure OCOOC00OQ0(O0QOC00OQ0:OOQOQ00OQ0;const OOQOC00OQ0:string;OQQOC00OQ0:boolean=True);
procedure OCQOC00OQ0(O0COC00OQ0:OOQOQ00OQ0;const OOCOC00OQ0:string;OQCOC00OQ0:boolean);virtual;abstract;
procedure OCCOC00OQ0(const O00QQ00OQ0:O0OCOCC0Q0;OO0QQ00OQ0:TStrings);
procedure OQ0QQ00OQ0(const OC0QQ00OQ0:O0OCOCC0Q0;O0OQQ00OQ0:TStrings);virtual;abstract;
procedure OOOQQ00OQ0;virtual;abstract;
procedure OQOQQ00OQ0;virtual;
class procedure OCOQQ00OQ0(O0QQQ00OQ0:TStream;OOQQQ00OQ0:OOQOQ00OQ0;const OQQQQ00OQ0:OCCCCOQOQ0;const OCQQQ00OQ0:string);
class procedure OOOCQ00OQ0(OQOCQ00OQ0:TStream;OCOCQ00OQ0:OOQOQ00OQ0;const O0QCQ00OQ0:OCCCCOQOQ0;const OOQCQ00OQ0:string);
public
constructor Create(OC00Q00OQ0:TComponent);override;
destructor Destroy;override;
procedure DeleteStorage;
procedure OOO0Q00OQ0(const OQO0Q00OQ0:string;const OCO0Q00OQ0:string='');overload;
procedure OOO0Q00OQ0(O0Q0Q00OQ0:TStream;const OCO0Q00OQ0:string='');overload;
procedure OOO0Q00OQ0(OOQ0Q00OQ0:OOOCCCC0Q0);overload;
property OQ0OQ00OQ0:OC0C0CC0Q0 read OOO0C00OQ0;
property OC0OQ00OQ0:OQ000CC0Q0 read OQO0C00OQ0;
property O0OOQ00OQ0:OO0O0CC0Q0 read OCO0C00OQ0;
property OOOOQ00OQ0:OC0QCCC0Q0 read O0Q0C00OQ0;
published
property OQOOQ00OQ0:boolean read OO00C00OQ0 write OC00C00OQ0 default False;
property OCOOQ00OQ0:boolean read OQ00C00OQ0 write OQ00C00OQ0 default True;
end;
{$IFDEF VER16P}
[ComponentPlatformsAttribute({$IFDEF STD}pidDevartWinPlatforms{$ELSE}pidDevartAllPlatforms{$ENDIF})]
{$ENDIF}
OOO0Q0C0Q0=class(O0OCC00OQ0)
protected
procedure OOC0C00OQ0(OQC0C00OQ0:OOQOQ00OQ0);override;
procedure OO0OC00OQ0(OQ0OC00OQ0:OOQOQ00OQ0);override;
procedure OOOOC00OQ0(OQOOC00OQ0:OOQOQ00OQ0);override;
procedure OCQOC00OQ0(O0COC00OQ0:OOQOQ00OQ0;const OOCOC00OQ0:string;OQCOC00OQ0:boolean);override;
procedure OQ0QQ00OQ0(const OC0QQ00OQ0:O0OCOCC0Q0;O0OQQ00OQ0:TStrings);override;
procedure OOOQQ00OQ0;override;
end;
{$IFDEF VER16P}
[ComponentPlatformsAttribute({$IFDEF STD}pidDevartWinPlatforms{$ELSE}pidDevartAllPlatforms{$ENDIF})]
{$ENDIF}
OQO0Q0C0Q0=class(O0OCC00OQ0)
private
OCO0Q0C0Q0:string;
O0Q0Q0C0Q0:OCCCCOQOQ0;
OOQ0Q0C0Q0:string;
OQQ0Q0C0Q0:string;
OCQ0Q0C0Q0:string;
O0C0Q0C0Q0:string;
OOC0Q0C0Q0:string;
procedure OQC0Q0C0Q0(const OCC0Q0C0Q0:string);
procedure O00OQ0C0Q0(const OO0OQ0C0Q0:string);
procedure OQ0OQ0C0Q0(const OC0OQ0C0Q0:string);
procedure O0OOQ0C0Q0(const OOOOQ0C0Q0:string);
procedure OQOOQ0C0Q0(const OCOOQ0C0Q0:string);
function O0QOQ0C0Q0:string;
function OOQOQ0C0Q0(OQQOQ0C0Q0:O0OCOCC0Q0):string;
procedure OCQOQ0C0Q0(O0COQ0C0Q0:OOQOQ00OQ0;out OOCOQ0C0Q0,OQCOQ0C0Q0:string);
function OCCOQ0C0Q0(O00QOCQ0Q0:OOQOQ00OQ0;OO0QOCQ0Q0:boolean=False):string;
protected
procedure AssignTo(OQOQOCQ0Q0:TPersistent);override;
procedure DefineProperties(O0QQOCQ0Q0:TFiler);override;
procedure OOQQOCQ0Q0(OQQQOCQ0Q0:TReader);
procedure OCQQOCQ0Q0(O0CQOCQ0Q0:TWriter);
procedure OOCQOCQ0Q0(OQCQOCQ0Q0:TReader);
procedure OCCQOCQ0Q0(O00COCQ0Q0:TWriter);
procedure OO0COCQ0Q0(OQ0COCQ0Q0:TReader);
procedure OC0COCQ0Q0(O0OCOCQ0Q0:TWriter);
procedure OOOCOCQ0Q0(OQOCOCQ0Q0:TReader);
procedure OCOCOCQ0Q0(O0QCOCQ0Q0:TWriter);
procedure OOQCOCQ0Q0(OQQCOCQ0Q0:TReader);
procedure OCQCOCQ0Q0(O0CCOCQ0Q0:TWriter);
procedure OOC0C00OQ0(OQC0C00OQ0:OOQOQ00OQ0);override;
procedure OO0OC00OQ0(OQ0OC00OQ0:OOQOQ00OQ0);override;
procedure OOOOC00OQ0(OQOOC00OQ0:OOQOQ00OQ0);override;
procedure OCQOC00OQ0(O0COC00OQ0:OOQOQ00OQ0;const OOCOC00OQ0:string;OQCOC00OQ0:boolean);override;
procedure OQ0QQ00OQ0(const OC0QQ00OQ0:O0OCOCC0Q0;O0OQQ00OQ0:TStrings);override;
procedure OOOQQ00OQ0;override;
public
constructor Create(OC00Q00OQ0:TComponent);override;
procedure OQC0OCQ0Q0(const OCC0OCQ0Q0:string);
published
property O0COOCQ0Q0:OCCCCOQOQ0 read O0Q0Q0C0Q0 write O0Q0Q0C0Q0 default OC0CCOQOQ0;
property OOCOOCQ0Q0:string read OCO0Q0C0Q0 write OCO0Q0C0Q0;
property OQCOOCQ0Q0:string read OOQ0Q0C0Q0 write OQC0Q0C0Q0 stored False;
property OCCOOCQ0Q0:string read OQQ0Q0C0Q0 write O00OQ0C0Q0 stored False;
property O00Q0CQ0Q0:string read OCQ0Q0C0Q0 write OQ0OQ0C0Q0 stored False;
property OO0Q0CQ0Q0:string read O0C0Q0C0Q0 write O0OOQ0C0Q0 stored False;
property OQ0Q0CQ0Q0:string read OOC0Q0C0Q0 write OQOOQ0C0Q0 stored False;
end;
{$IFDEF MSWINDOWS}
{$IFDEF VER16P}
[ComponentPlatformsAttribute(pidWin32 or pidWin64)]
{$ENDIF}
OC0Q0CQ0Q0=class(O0OCC00OQ0)
private
O0OQ0CQ0Q0:OCCCCOQOQ0;
OOOQ0CQ0Q0:string;
OQOQ0CQ0Q0:string;
OCOQ0CQ0Q0:TRegistry;
procedure O0QQ0CQ0Q0(const OOQQ0CQ0Q0:string);
procedure OQQQ0CQ0Q0(const OCQQ0CQ0Q0:NativeUint);
function O0CQ0CQ0Q0:NativeUint;
protected
procedure AssignTo(OQOQOCQ0Q0:TPersistent);override;
procedure DefineProperties(O0QQOCQ0Q0:TFiler);override;
procedure OCCQ0CQ0Q0(O00C0CQ0Q0:TReader);
procedure OO0C0CQ0Q0(OQ0C0CQ0Q0:TWriter);
function OC0C0CQ0Q0(O0OC0CQ0Q0:O0OCOCC0Q0):string;
procedure OOOC0CQ0Q0(OQOC0CQ0Q0:OOQOQ00OQ0;out OCOC0CQ0Q0,O0QC0CQ0Q0:string);
procedure OOC0C00OQ0(OQC0C00OQ0:OOQOQ00OQ0);override;
procedure OO0OC00OQ0(OQ0OC00OQ0:OOQOQ00OQ0);override;
procedure OOOOC00OQ0(OQOOC00OQ0:OOQOQ00OQ0);override;
procedure OCQOC00OQ0(O0COC00OQ0:OOQOQ00OQ0;const OOCOC00OQ0:string;OQCOC00OQ0:boolean);override;
procedure OQ0QQ00OQ0(const OC0QQ00OQ0:O0OCOCC0Q0;O0OQQ00OQ0:TStrings);override;
procedure OOOQQ00OQ0;override;
public
constructor Create(OC00Q00OQ0:TComponent);override;
destructor Destroy;override;
procedure OC000CQ0Q0(const OCC0OCQ0Q0:string);
published
property O0Q00CQ0Q0:OCCCCOQOQ0 read O0OQ0CQ0Q0 write O0OQ0CQ0Q0 default OC0CCOQOQ0;
property OOQ00CQ0Q0:string read OOOQ0CQ0Q0 write OOOQ0CQ0Q0;
{$HPPEMIT '#ifdef KeyPath'}
{$HPPEMIT '#undef KeyPath'}
{$HPPEMIT '#endif'}
property OQQ00CQ0Q0:string read OQOQ0CQ0Q0 write O0QQ0CQ0Q0 stored False;
property OCQ00CQ0Q0:NativeUint read O0CQ0CQ0Q0 write OQQQ0CQ0Q0 default HKEY_CURRENT_USER;
end;
{$ENDIF}
OCC00CQ0Q0=(O0C00CQ0Q0,OOC00CQ0Q0,OQC00CQ0Q0);
TScUserAuthentications=set of OCC00CQ0Q0;
O00O0CQ0Q0=class(OOQOQ00OQ0)
private
OO0O0CQ0Q0:string;
OQ0O0CQ0Q0:string;
OC0O0CQ0Q0:string;
O0OO0CQ0Q0:TScSSHChannelPermissions;
OOOO0CQ0Q0:TScUserAuthentications;
OQOO0CQ0Q0:string;
OCOO0CQ0Q0:string;
O0QO0CQ0Q0:OO0OCQC0Q0;
function OOQO0CQ0Q0:OQ000CC0Q0;
procedure OQQO0CQ0Q0(OCQO0CQ0Q0:OQ000CC0Q0);
procedure O0CO0CQ0Q0(const OOCO0CQ0Q0:string);
procedure OQCO0CQ0Q0(const OCCO0CQ0Q0:string);
procedure O00QCCQ0Q0(const OO0QCCQ0Q0:string);
procedure OQ0QCCQ0Q0(const OC0QCCQ0Q0:TScSSHChannelPermissions);
procedure O0OQCCQ0Q0(const OOOQCCQ0Q0:string);
procedure OCOQCCQ0Q0(const O0QQCCQ0Q0:TScUserAuthentications);
procedure OOQQCCQ0Q0(O0QC0CC0Q0:OO0OCQC0Q0);
procedure OQQQCCQ0Q0;
protected
procedure OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);override;
procedure OO0QOCC0Q0(const OQ0QOCC0Q0:string);override;
procedure OCQQCCQ0Q0(const O0CQCCQ0Q0:TBytes);
function OCCQCCQ0Q0:TBytes;
procedure OC0CCCQ0Q0(const O0OCCCQ0Q0:TBytes);
function OCQCCCQ0Q0:TBytes;
public
constructor Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);override;
destructor Destroy;override;
function Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;reintroduce;override;
property O000CCQ0Q0:string read O0COQ00OQ0 write OO0QOCC0Q0;
property OO00CCQ0Q0:string read OO0O0CQ0Q0 write O0CO0CQ0Q0;
property OQ00CCQ0Q0:string read OQ0O0CQ0Q0 write OQCO0CQ0Q0;
property OC00CCQ0Q0:TScSSHChannelPermissions read O0OO0CQ0Q0 write OQ0QCCQ0Q0;
property O0O0CCQ0Q0:string read OC0O0CQ0Q0 write O00QCCQ0Q0;
property OOO0CCQ0Q0:TScUserAuthentications read OOOO0CQ0Q0 write OCOQCCQ0Q0;
property OQO0CCQ0Q0:string read OCOO0CQ0Q0;
property OCO0CCQ0Q0:string read OQOO0CQ0Q0 write O0OQCCQ0Q0;
property O0Q0CCQ0Q0:OO0OCQC0Q0 read O0QO0CQ0Q0 write OOQQCCQ0Q0;
property OOQ0CCQ0Q0:OQ000CC0Q0 read OOQO0CQ0Q0 write OQQO0CQ0Q0;
end;
OQ000CC0Q0=class(OOOCOCC0Q0)
protected
function OC000CC0Q0(O0O00CC0Q0:integer):O00O0CQ0Q0;
procedure OOO00CC0Q0(OQO00CC0Q0:integer;OCO00CC0Q0:O00O0CQ0Q0);
function OCQCOCC0Q0:O0OCOCC0Q0;override;
function O0CCOCC0Q0:string;override;
public
procedure O0Q00CC0Q0(const OOQ00CC0Q0:string);
function OQQ00CC0Q0(const OCQ00CC0Q0:string):O00O0CQ0Q0;
function O0C00CC0Q0(const OOC00CC0Q0:string):O00O0CQ0Q0;
procedure OQC00CC0Q0(OCC00CC0Q0:TStrings);
property O00O0CC0Q0[Index:integer]:O00O0CQ0Q0 read OC000CC0Q0 write OOO00CC0Q0;default;
end;
TScCertificateStatus=(
csValid,
csOtherError,csExpired,
csInsecureSignature,csInvalidPolicies,
csUnknownCriticalExtension,
csCRLNotFound,csCRLIsNotValid,csCertificateIsRevoked,
csInvalidBasicConstraints,csInvalidKeyUsage,csIssuerNotEqualSubject,
csInvalidSubjectName,csUntrustedRoot,csInvalidSignature
);
TScCertificateStatusSet=set of TScCertificateStatus;
OQQ0CCQ0Q0=procedure(OCQ0CCQ0Q0:TObject;O0C0CCQ0Q0:OCCQO0OOQ0;OOC0CCQ0Q0:boolean;out OQC0CCQ0Q0:OC000QC0Q0)of object;
OCC0CCQ0Q0=procedure(O00OCCQ0Q0:IntPtr)of object;
TScCertificate=class(OOQOQ00OQ0)
private
OQ00QCC0Q0:OQOCCQOOQ0;
OC00QCC0Q0:TBytes;
O0O0QCC0Q0:IntPtr;
OOO0QCC0Q0:OOOCQOOOQ0;
OQO0QCC0Q0:OOOCQOOOQ0;
OCO0QCC0Q0:OQQ0OC0OQ0;
O0Q0QCC0Q0:OQQQQ0OOQ0;
OOQ0QCC0Q0:OO0OCQC0Q0;
OQQ0QCC0Q0:OO0OCQC0Q0;
OCQ0QCC0Q0:OCQC0OOOQ0;
O0C0QCC0Q0:OQQ0C0OOQ0;
OOC0QCC0Q0:OCC0CCQ0Q0;
OQC0QCC0Q0:integer;
function OCC0QCC0Q0:OO0O0CC0Q0;
procedure O00OQCC0Q0(OO0OQCC0Q0:OO0O0CC0Q0);
class function OQ0OQCC0Q0(const OC0OQCC0Q0,O0OOQCC0Q0:string):string;
function OOQOQCC0Q0:string;
function OQQOQCC0Q0:string;
procedure OCQOQCC0Q0;
procedure O0COQCC0Q0;
class function OOCOQCC0Q0(OQCOQCC0Q0:OOOCQOOOQ0):string;
function O00QOQC0Q0:OOOCQOOOQ0;
function OO0QOQC0Q0:OOOCQOOOQ0;
function OQ0QOQC0Q0:TDateTime;
function OC0QOQC0Q0:TDateTime;
function O0OQOQC0Q0:string;
function OOOQOQC0Q0:OCQC0OOOQ0;
function OQOQOQC0Q0:TBytes;
function OCOQOQC0Q0:integer;
procedure O0QQOQC0Q0;
function OOQQOQC0Q0:OQQ0OC0OQ0;
function OQQQOQC0Q0:string;
function OOCQOQC0Q0:OO0OCQC0Q0;
function O00COQC0Q0:boolean;
protected
procedure OO0COQC0Q0(OQ0COQC0Q0:IntPtr;OC0COQC0Q0:OCC0CCQ0Q0);
procedure OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);override;
procedure OOQQOCC0Q0;override;
procedure O0OCOQC0Q0;
class procedure OOOCOQC0Q0(OQOCOQC0Q0:OCQC0OOOQ0;
out OCOCOQC0Q0:OC0OCOQOQ0;out O0QCOQC0Q0:O0QQOOOOQ0);
function OOQCOQC0Q0(OQQCOQC0Q0:TScCertificate):boolean;
function OCCCOQC0Q0(O000OQC0Q0,OO00OQC0Q0:OQ0O00OOQ0):boolean;
procedure OQO0OQC0Q0(OCO0OQC0Q0:OQQ0CCQ0Q0;O0Q0OQC0Q0:OCCQO0OOQ0;
OOQ0OQC0Q0:OC000QC0Q0;OQQ0OQC0Q0:TScCertificate;var OCQ0OQC0Q0:TScCertificateStatusSet);
procedure OQC0OQC0Q0;
public
constructor Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);override;
procedure SetRawData(OCC0OQC0Q0:IntPtr;O00OOQC0Q0:OCC0CCQ0Q0;const OO0OOQC0Q0:TBytes);
function GetRawData:TBytes;
function Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;reintroduce;override;
procedure GetFingerprint(const OC0OOQC0Q0:OC0OCOQOQ0;out O0OOOQC0Q0:TBytes);overload;
procedure GetFingerprint(const OC0OOQC0Q0:OC0OCOQOQ0;out O0OOOQC0Q0:string);overload;
procedure ImportFrom(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string='');overload;
procedure ImportFrom(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string='');overload;
procedure ExportTo(const OCQOOQC0Q0:string;const O0COOQC0Q0:OC0CC00OQ0=OQ0CC00OQ0);overload;
procedure ExportTo(OOCOOQC0Q0:TStream;const O0COOQC0Q0:OC0CC00OQ0=OQ0CC00OQ0);overload;
function Sign(const OQCOOQC0Q0:TBytes;OCCOOQC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;O00Q0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):TBytes;
function SignHash(const OC000O0OQ0:TBytes;OO0Q0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQ0Q0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):TBytes;
function VerifySign(const OC0Q0QC0Q0,O0OQ0QC0Q0:TBytes;OOOQ0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQOQ0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):boolean;
function VerifyHashSign(const OCOQ0QC0Q0,O0QQ0QC0Q0:TBytes;OOQQ0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQQQ0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):boolean;
function Encrypt(const OCQQ0QC0Q0:TBytes):TBytes;
function Decrypt(const O0CQ0QC0Q0:TBytes):TBytes;
procedure VerifyCertificateChain(OOCQ0QC0Q0:OQQ0CCQ0Q0;OQCQ0QC0Q0:TScCertificate;var OCCQ0QC0Q0:TScCertificateStatusSet);
procedure VerifyCRLRevocation(O0QC0QC0Q0:OQQ0CCQ0Q0;OOQC0QC0Q0:TScCertificate;var OQQC0QC0Q0:TScCertificateStatusSet);
property Issuer:string read OOQOQCC0Q0;
property IssuerName:OOOCQOOOQ0 read O00QOQC0Q0;
property Subject:string read OQQOQCC0Q0;
property SubjectName:OOOCQOOOQ0 read OO0QOQC0Q0;
property NotAfter:TDateTime read OQ0QOQC0Q0;
property NotBefore:TDateTime read OC0QOQC0Q0;
property SerialNumber:string read O0OQOQC0Q0;
property SignatureAlgorithm:OCQC0OOOQ0 read OOOQOQC0Q0;
property Signature:TBytes read OQOQOQC0Q0;
property Version:integer read OCOQOQC0Q0;
property Extensions:OQQ0OC0OQ0 read OOQQOQC0Q0;
property SubjectKeyIdentifier:string read OQQQOQC0Q0;
property CRLReason:OQQ0C0OOQ0 read O0C0QCC0Q0;
property IsSelfSigned:boolean read O00COQC0Q0;
property Handle:IntPtr read O0O0QCC0Q0;
property Key:OO0OCQC0Q0 read OOCQOQC0Q0;
property CertName:string read O0COQ00OQ0 write OO0QOCC0Q0;
property CertificateList:OO0O0CC0Q0 read OCC0QCC0Q0 write O00OQCC0Q0;
end;
OO0O0CC0Q0=class(OOOCOCC0Q0)
protected
function OQ0O0CC0Q0(OC0O0CC0Q0:integer):TScCertificate;
procedure O0OO0CC0Q0(OOOO0CC0Q0:integer;OQOO0CC0Q0:TScCertificate);
function OCQCOCC0Q0:O0OCOCC0Q0;override;
function O0CCOCC0Q0:string;override;
public
procedure OCOO0CC0Q0(const O0QO0CC0Q0:string);
function OOQO0CC0Q0(const OQQO0CC0Q0:string):TScCertificate;
function OCQO0CC0Q0(const O0CO0CC0Q0:string):TScCertificate;
procedure OOCO0CC0Q0(OQCO0CC0Q0:TStrings);
function OCCO0CC0Q0(O00QCCC0Q0:OOOCQOOOQ0):TScCertificate;
property OQ0QCCC0Q0[Index:integer]:TScCertificate read OQ0O0CC0Q0 write O0OO0CC0Q0;default;
end;
TScCertificateChain=class
public
class procedure VerifyChain(OO0OCCQ0Q0:OQQ0CCQ0Q0;OQ0OCCQ0Q0:TCRList;out OC0OCCQ0Q0:TScCertificateStatusSet);
end;
OOOOCCQ0Q0=class(OQOOO0QOQ0)
private
OQOOCCQ0Q0:string;
OCOOCCQ0Q0:TDateTime;
O0QOCCQ0Q0:OQQ0OC0OQ0;
OOQOCCQ0Q0:TBytes;
function OQQOCCQ0Q0:OQQ0OC0OQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create;
destructor Destroy;override;
procedure OCQOO0QOQ0(OOOC0O0OQ0:OQOOO0QOQ0);override;
property OCCOCCQ0Q0:string read OQOOCCQ0Q0;
property O00QQCQ0Q0:TDateTime read OCOOCCQ0Q0;
property OO0QQCQ0Q0:OQQ0OC0OQ0 read OQQOCCQ0Q0;
end;
OQ0QQCQ0Q0=class(OOCOO0QOQ0)
private
function OC0QQCQ0Q0(O0OQQCQ0Q0:integer):OOOOCCQ0Q0;
procedure OOOQQCQ0Q0(OQOQQCQ0Q0:integer;OCOQQCQ0Q0:OOOOCCQ0Q0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property O0QQQCQ0Q0[Index:integer]:OOOOCCQ0Q0 read OC0QQCQ0Q0 write OOOQQCQ0Q0;default;
end;
OC000QC0Q0=class(OOQOQ00OQ0)
private
O0O00QC0Q0:OQOCCQOOQ0;
OOO00QC0Q0:TBytes;
OQO00QC0Q0:boolean;
OCO00QC0Q0:OCQC0OOOQ0;
O0Q00QC0Q0:OOOCQOOOQ0;
OOQ00QC0Q0:OQQ0OC0OQ0;
OQQ00QC0Q0:OQ0QQCQ0Q0;
function OCQ00QC0Q0:OC0QCCC0Q0;
procedure O0C00QC0Q0(OOC00QC0Q0:OC0QCCC0Q0);
function OQC00QC0Q0:integer;
function OCC00QC0Q0:TBytes;
function O00O0QC0Q0:OCQC0OOOQ0;
function OO0O0QC0Q0:string;
function OQ0O0QC0Q0:OOOCQOOOQ0;
function OC0O0QC0Q0:TDateTime;
function O0OO0QC0Q0:TDateTime;
function OOOO0QC0Q0:OQQ0OC0OQ0;
function OQOO0QC0Q0:OQ0QQCQ0Q0;
procedure OCOO0QC0Q0;
procedure O0QO0QC0Q0;
protected
procedure OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);override;
procedure OOQQOCC0Q0;override;
function OQCO0QC0Q0(OQQCOQC0Q0:TScCertificate):boolean;
procedure OCCO0QC0Q0(const OO0OOQC0Q0:TBytes);
public
constructor Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);override;
function Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;reintroduce;override;
function OO0QCQC0Q0(OQ0QCQC0Q0:TScCertificate;OC0QCQC0Q0:OCQ0C0OOQ0):boolean;overload;
function OO0QCQC0Q0(O0CQCQC0Q0:OC000QC0Q0):boolean;overload;
function O00CCQC0Q0(OO0CCQC0Q0:TScCertificate;out OQ0CCQC0Q0:OQQ0C0OOQ0):boolean;
procedure OCQCCQC0Q0(O0CCCQC0Q0:TScCertificate;var OOCCCQC0Q0:TScCertificateStatusSet);
procedure OCCCCQC0Q0(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string='');overload;
procedure OCCCCQC0Q0(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string='');overload;
procedure O000CQC0Q0(const OCQOOQC0Q0:string;const O0COOQC0Q0:OC0CC00OQ0=OQ0CC00OQ0);overload;
procedure O000CQC0Q0(OOCOOQC0Q0:TStream;const O0COOQC0Q0:OC0CC00OQ0=OQ0CC00OQ0);overload;
class function OO00CQC0Q0(const OQ00CQC0Q0:string):OC000QC0Q0;
property OQO0CQC0Q0:integer read OQC00QC0Q0;
property OCO0CQC0Q0:TBytes read OCC00QC0Q0;
property O0Q0CQC0Q0:OCQC0OOOQ0 read O00O0QC0Q0;
property OOQ0CQC0Q0:string read OO0O0QC0Q0;
property OQQ0CQC0Q0:OOOCQOOOQ0 read OQ0O0QC0Q0;
property OCQ0CQC0Q0:TDateTime read OC0O0QC0Q0;
property O0C0CQC0Q0:TDateTime read O0OO0QC0Q0;
property OOC0CQC0Q0:OQQ0OC0OQ0 read OOOO0QC0Q0;
property OQC0CQC0Q0:OQ0QQCQ0Q0 read OQOO0QC0Q0;
property OCC0CQC0Q0:string read O0COQ00OQ0 write OO0QOCC0Q0;
property O00OCQC0Q0:OC0QCCC0Q0 read OCQ00QC0Q0 write O0C00QC0Q0;
end;
OC0QCCC0Q0=class(OOOCOCC0Q0)
protected
function O0OQCCC0Q0(OOOQCCC0Q0:integer):OC000QC0Q0;
procedure OQOQCCC0Q0(OCOQCCC0Q0:integer;O0QQCCC0Q0:OC000QC0Q0);
function OCQCOCC0Q0:O0OCOCC0Q0;override;
function O0CCOCC0Q0:string;override;
public
class function OOQQCCC0Q0(const OQQQCCC0Q0:string):string;
procedure O0CQCCC0Q0(const OOCQCCC0Q0:string);
function OQCQCCC0Q0(const OCCQCCC0Q0:string):OC000QC0Q0;
function O00CCCC0Q0(const OO0CCCC0Q0:string):OC000QC0Q0;
procedure OQ0CCCC0Q0(OC0CCCC0Q0:TStrings);
property O0OCCCC0Q0[Index:integer]:OC000QC0Q0 read O0OQCCC0Q0 write OQOQCCC0Q0;default;
end;
OOQQQCQ0Q0=class
private
OQQQQCQ0Q0:OOQOQ00OQ0;
OCQQQCQ0Q0:string;
O0CQQCQ0Q0:TBytes;
OOCQQCQ0Q0:string;
OQCQQCQ0Q0:TBytes;
public
destructor Destroy;override;
property O00CQCQ0Q0:OOQOQ00OQ0 read OQQQQCQ0Q0;
property OO0CQCQ0Q0:string read OCQQQCQ0Q0;
property OQ0CQCQ0Q0:TBytes read O0CQQCQ0Q0;
property OC0CQCQ0Q0:string read OOCQQCQ0Q0;
property O0OCQCQ0Q0:TBytes read OQCQQCQ0Q0;
end;
OOOCCCC0Q0=class
private
OQOCCCC0Q0:TCRList;
OCOCCCC0Q0:TCRList;
O0QCCCC0Q0:TCRList;
OOQCCCC0Q0:TCRList;
OQQCCCC0Q0:TScCertificate;
OCQCCCC0Q0:TScCertificate;
procedure O0CCCCC0Q0(const OOCCCCC0Q0:TBytes;const OQCCCCC0Q0:string);
public
constructor Create;
destructor Destroy;override;
procedure OQ0OCCC0Q0;
class function OOOOCCC0Q0(OQOOCCC0Q0:TStream):string;
procedure O00QQCC0Q0(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string='');overload;
procedure O00QQCC0Q0(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string='');overload;
property O0CCQCC0Q0:TScCertificate read OQQCCCC0Q0 write OQQCCCC0Q0;
property OOCCQCC0Q0:TScCertificate read OCQCCCC0Q0 write OCQCCCC0Q0;
property OQCCQCC0Q0:TCRList read OQOCCCC0Q0;
property OCCCQCC0Q0:TCRList read OCOCCCC0Q0;
property O000QCC0Q0:TCRList read O0QCCCC0Q0;
property OO00QCC0Q0:TCRList read OOQCCCC0Q0;
end;
OOOCQCQ0Q0=class
public
class procedure OQOCQCQ0Q0(OCOCQCQ0Q0:OO0OCQC0Q0;const O0QCQCQ0Q0:TBytes);
class function OOQCQCQ0Q0(OQQCQCQ0Q0:OO0OCQC0Q0):TBytes;
class procedure OCQCQCQ0Q0(O0CCQCQ0Q0:OO0OCQC0Q0;const OOCCQCQ0Q0:O0QCOO0OQ0);
class procedure OQCCQCQ0Q0(OCCCQCQ0Q0:OO0OCQC0Q0;const OOO0C0C0Q0:TBytes;
const OQO0C0C0Q0:O00CC00OQ0;const OCO0C0C0Q0:OCOQQOQOQ0;const O0Q0C0C0Q0:boolean);
class function O000QCQ0Q0(OO00QCQ0Q0:OO0OCQC0Q0):TBytes;
class procedure OQ00QCQ0Q0(OC00QCQ0Q0:OO0OCQC0Q0;const OCQ0C0C0Q0:TBytes);
end;
O0O0QCQ0Q0=class
public
class procedure OOO0QCQ0Q0(OQO0QCQ0Q0:TScCertificate;OQ0COQC0Q0:IntPtr;OC0COQC0Q0:OCC0CCQ0Q0);
end;
OCO0QCQ0Q0=procedure(O0Q0QCQ0Q0:TObject;
OOQ0QCQ0Q0:OO0OCQC0Q0;
var OQQ0QCQ0Q0:boolean
)of object;
OCQ0QCQ0Q0=procedure(O0C0QCQ0Q0:TObject;
OOC0QCQ0Q0:TScCertificate;OQC0QCQ0Q0:TCRList;
var OCC0QCQ0Q0:TScCertificateStatusSet
)of object;
const
O00OQCQ0Q0=64;
OO0OQCQ0Q0=48;
const
OQ0OQCQ0Q0:array[TScCertificateStatus]of TScErrorCode=(
seSuccess,
seCertificateNotValid,seCertNotValidityPeriod,
seInsecureSignature,seInvalidPolicies,
seUnknownCriticalExtension,
seCRLNotFound,seCRLIsNotValid,seCertificateIsRevoked,
seCertCANotValid,seCertKeyUsageNotValid,seIssuerNotEqualSubject,
seInvalidSubjectName,seCertNotTrusted,seCertSignatureNotValid
);
var
OC0OQCQ0Q0:string;
O0OOQCQ0Q0:IScRandom;
OOOOQCQ0Q0:O0OCC00OQ0=nil;
implementation
uses
StrUtils,Math,
CRBase64,CRHash,CRDECUtil,CRCryptoTransformIntf,
CRHttp,
{$IFNDEF UNIDACPRO}
TdsReaderWriter,TdsAlgorithmSupport,TdsCipherSuites;
{$ELSE}
TdsReaderWriterUni,TdsAlgorithmSupportUni,TdsCipherSuitesUni;
{$ENDIF}
const
OQOOQCQ0Q0=1;
OCOOQCQ0Q0=11;
O0QOQCQ0Q0=1;
OOQOQCQ0Q0=2;
OQQOQCQ0Q0=3;
OCQOQCQ0Q0=4;
O0COQCQ0Q0='1';
OOCOQCQ0Q0='2';
OQCOQCQ0Q0='\SOFTWARE\Devart\SecureBridge\';
OCCOQCQ0Q0='SSHPERMS';
O00QOQQ0Q0='EXTDATA';
OO0QOQQ0Q0='_tmp';
OQ0QOQQ0Q0='\Keys';
OC0QOQQ0Q0='\Users';
O0OQOQQ0Q0='\Certificates';
OOOQOQQ0Q0='\CRLs';
const
OQOQOQQ0Q0:array[0..3]of O0OCOCC0Q0=(
OO0OCQC0Q0,O00O0CQ0Q0,TScCertificate,OC000QC0Q0
);
const
OCOQOQQ0Q0:array[O0OQO0QOQ0]of integer=(
1,
2,
4,
8
);
const
O0QQOQQ0Q0=4;
type
OOQQOQQ0Q0=class
private
OQQQOQQ0Q0:array of cardinal;
public
constructor Create(O0CQOQQ0Q0:integer);
function OC0COQQ0Q0:cardinal;
function O0QCOQQ0Q0(OOQCOQQ0Q0:integer):integer;
end;
const
OCQCOQQ0Q0:array[0..255]of integer=(
0,1,1,2,1,2,2,3,1,2,2,3,2,3,3,4,1,2,2,3,2,3,3,4,2,3,3,4,3,4,4,5,1,
2,2,3,2,3,3,4,2,3,3,4,3,4,4,5,2,3,3,4,3,4,4,5,3,4,4,5,4,5,5,6,1,2,
2,3,2,3,3,4,2,3,3,4,3,4,4,5,2,3,3,4,3,4,4,5,3,4,4,5,4,5,5,6,2,3,3,
4,3,4,4,5,3,4,4,5,4,5,5,6,3,4,4,5,4,5,5,6,4,5,5,6,5,6,6,7,1,2,2,3,
2,3,3,4,2,3,3,4,3,4,4,5,2,3,3,4,3,4,4,5,3,4,4,5,4,5,5,6,2,3,3,4,3,
4,4,5,3,4,4,5,4,5,5,6,3,4,4,5,4,5,5,6,4,5,5,6,5,6,6,7,2,3,3,4,3,4,
4,5,3,4,4,5,4,5,5,6,3,4,4,5,4,5,5,6,4,5,5,6,5,6,6,7,3,4,4,5,4,5,5,
6,4,5,5,6,5,6,6,7,4,5,5,6,5,6,6,7,5,6,6,7,6,7,7,8
);
constructor OOQQOQQ0Q0.Create(O0CQOQQ0Q0:integer);
var
OOCQOQQ0Q0,OQCQOQQ0Q0,OCCQOQQ0Q0:integer;
O00COQQ0Q0,OO0COQQ0Q0,OQ0COQQ0Q0:integer;
begin
inherited Create;
if O0CQOQQ0Q0<4 then
O0CQOQQ0Q0:=4;
OOCQOQQ0Q0:=(O0CQOQQ0Q0-3)div(32*2);
SetLength(OQQQOQQ0Q0,OOCQOQQ0Q0);
OQCQOQQ0Q0:=OOCQOQQ0Q0*32;
OCCQOQQ0Q0:=Round(sqrt(OQCQOQQ0Q0))+1;
for O00COQQ0Q0:=0 to OCCQOQQ0Q0-1 do begin
if(OQQQOQQ0Q0[O00COQQ0Q0 div 32]and(1 shl(O00COQQ0Q0 and(32-1))))=0 then begin
OQ0COQQ0Q0:=3+O00COQQ0Q0*2;
OO0COQQ0Q0:=O00COQQ0Q0+OQ0COQQ0Q0;
while OO0COQQ0Q0<OQCQOQQ0Q0 do begin
OQQQOQQ0Q0[OO0COQQ0Q0 div 32]:=OQQQOQQ0Q0[OO0COQQ0Q0 div 32]or(cardinal(1)shl(OO0COQQ0Q0 and(32-1)));
OO0COQQ0Q0:=OO0COQQ0Q0+OQ0COQQ0Q0;
end;
end;
end;
end;
function OOQQOQQ0Q0.OC0COQQ0Q0:cardinal;
var
O0OCOQQ0Q0,OOOCOQQ0Q0,OQOCOQQ0Q0:cardinal;
OCOCOQQ0Q0:integer;
begin
OQOCOQQ0Q0:=2;
for OCOCOQQ0Q0:=0 to Length(OQQQOQQ0Q0)-1 do begin
OOOCOQQ0Q0:=OQQQOQQ0Q0[OCOCOQQ0Q0];
O0OCOQQ0Q0:=0;
while OOOCOQQ0Q0<>0 do begin
O0OCOQQ0Q0:=O0OCOQQ0Q0+cardinal(OCQCOQQ0Q0[OOOCOQQ0Q0 and$FF]);
OOOCOQQ0Q0:=OOOCOQQ0Q0 shr 8;
end;
OQOCOQQ0Q0:=OQOCOQQ0Q0+(32-O0OCOQQ0Q0);
end;
Result:=OQOCOQQ0Q0;
end;
function OOQQOQQ0Q0.O0QCOQQ0Q0(OOQCOQQ0Q0:integer):integer;
var
OQQCOQQ0Q0:integer;
begin
OQQCOQQ0Q0:=((OOQCOQQ0Q0-3)div 2)+1;
case OOQCOQQ0Q0 of
0:Result:=2;
1:Result:=2;
2:Result:=3;
else
while True do begin
if(OQQCOQQ0Q0 div 32)>=Length(OQQQOQQ0Q0)then begin
Result:=0;
Exit;
end;
if(OQQQOQQ0Q0[OQQCOQQ0Q0 div 32]and(1 shl(OQQCOQQ0Q0 and(32-1))))=0 then begin
Result:=OQQCOQQ0Q0*2+3;
Exit;
end;
Inc(OQQCOQQ0Q0);
end;
end;
end;
constructor T32BytesField.Create;
begin
inherited;
end;
constructor T32BytesField.Create(const OCC00O0OQ0:TBytes);
begin
inherited Create;
if Length(OCC00O0OQ0)>=sizeof(OO0CCC0OQ0)then
Move(OCC00O0OQ0[0],OQC00O0OQ0[0],sizeof(OO0CCC0OQ0));
end;
procedure T32BytesField.Assign(OOOC0O0OQ0:TPersistent);
begin
if IsClass(OOOC0O0OQ0,T32BytesField)then begin
Move(T32BytesField(OOOC0O0OQ0).OQC00O0OQ0[0],OQC00O0OQ0[0],sizeof(OO0CCC0OQ0));
end
else
inherited Assign(OOOC0O0OQ0);
end;
function T32BytesField.Equal(O00O0O0OQ0:T32BytesField):boolean;
begin
Result:=MemCompare(@OQC00O0OQ0[0],@O00O0O0OQ0.OQC00O0OQ0[0],sizeof(OO0CCC0OQ0))=0;
end;
function T32BytesField.GetBytes:TBytes;
begin
SetLength(Result,sizeof(OO0CCC0OQ0));
Move(OQC00O0OQ0[0],Result[0],sizeof(OO0CCC0OQ0));
end;
destructor OOOO0O0OQ0.Destroy;
begin
OQOO0O0OQ0.Free;
OCOO0O0OQ0.Free;
O0QO0O0OQ0.Free;
inherited;
end;
procedure OOOO0O0OQ0.OC0O0O0OQ0(OOOC0O0OQ0:OQ0O0O0OQ0);
begin
if IsClass(OOOC0O0OQ0,OOOO0O0OQ0)then begin
FreeAndNil(OQOO0O0OQ0);
FreeAndNil(OCOO0O0OQ0);
FreeAndNil(O0QO0O0OQ0);
if OOOO0O0OQ0(OOOC0O0OQ0).OQOO0O0OQ0<>nil then
OQOO0O0OQ0:=TBigInteger.Create(OOOO0O0OQ0(OOOC0O0OQ0).OQOO0O0OQ0);
if OOOO0O0OQ0(OOOC0O0OQ0).OCOO0O0OQ0<>nil then
OCOO0O0OQ0:=TBigInteger.Create(OOOO0O0OQ0(OOOC0O0OQ0).OCOO0O0OQ0);
if OOOO0O0OQ0(OOOC0O0OQ0).O0QO0O0OQ0<>nil then
O0QO0O0OQ0:=TBigInteger.Create(OOOO0O0OQ0(OOOC0O0OQ0).O0QO0O0OQ0);
end
else
if OOOC0O0OQ0<>nil then
raise EConvertError.CreateFmt(SAssignError,[OOOC0O0OQ0.ClassName,ClassName]);
end;
function OOOO0O0OQ0.Equals(O0OO0O0OQ0:OQ0O0O0OQ0):boolean;
begin
Result:=IsClass(O0OO0O0OQ0,OOOO0O0OQ0)and
((OQOO0O0OQ0=nil)or OQOO0O0OQ0.Equal(OOOO0O0OQ0(O0OO0O0OQ0).OQOO0O0OQ0))and
((OCOO0O0OQ0=nil)or OCOO0O0OQ0.Equal(OOOO0O0OQ0(O0OO0O0OQ0).OCOO0O0OQ0))and
((O0QO0O0OQ0=nil)or O0QO0O0OQ0.Equal(OOOO0O0OQ0(O0OO0O0OQ0).O0QO0O0OQ0));
end;
procedure OQQO0O0OQ0.OC0O0O0OQ0(OOOC0O0OQ0:OQ0O0O0OQ0);
begin
if IsClass(OOOC0O0OQ0,OQQO0O0OQ0)then begin
Move(OQQO0O0OQ0(OOOC0O0OQ0).OCQO0O0OQ0[0],OCQO0O0OQ0[0],sizeof(OO0CCC0OQ0));
end
else
if OOOC0O0OQ0<>nil then
raise EConvertError.CreateFmt(SAssignError,[OOOC0O0OQ0.ClassName,ClassName]);
end;
function OQQO0O0OQ0.Equals(O0OO0O0OQ0:OQ0O0O0OQ0):boolean;
begin
Result:=IsClass(O0OO0O0OQ0,OQQO0O0OQ0)and
(MemCompare(@OCQO0O0OQ0[0],@OQQO0O0OQ0(O0OO0O0OQ0).OCQO0O0OQ0[0],sizeof(OO0CCC0OQ0))=0);
end;
constructor OQOQ0O0OQ0.Create;
begin
inherited Create;
OCOQ0O0OQ0:=False;
end;
constructor OQOQ0O0OQ0.Create(const OC0C0O0OQ0:TScECParameters);
begin
inherited Create;
OCOQ0O0OQ0:=True;
O0QQ0O0OQ0:=OC0C0O0OQ0.Size;
end;
procedure OQOQ0O0OQ0.O0OC0O0OQ0(OOOC0O0OQ0:OQOQ0O0OQ0);
begin
if OOOC0O0OQ0=nil then
Exit;
if ClassType<>OOOC0O0OQ0.ClassType then
raise EConvertError.CreateFmt(SAssignError,[OOOC0O0OQ0.ClassName,ClassName]);
OCOQ0O0OQ0:=OOOC0O0OQ0.OCOQ0O0OQ0;
O0QQ0O0OQ0:=OOOC0O0OQ0.O0QQ0O0OQ0;
end;
function OQOQ0O0OQ0.OQQQ0O0OQ0(OCQQ0O0OQ0:TBigInteger):TBytes;
var
O0CQ0O0OQ0:string;
OOCQ0O0OQ0:integer;
begin
O0CQ0O0OQ0:=OCQQ0O0OQ0.ToString(16);
Result:=OCOCOCOOQ0(O0CQ0O0OQ0);
OOCQ0O0OQ0:=Length(Result);
if OOCQ0O0OQ0<O0QQ0O0OQ0 then begin
SetLength(Result,O0QQ0O0OQ0);
Move(Result[0],Result[O0QQ0O0OQ0-OOCQ0O0OQ0],OOCQ0O0OQ0);
FillChar(Result[0],O0QQ0O0OQ0-OOCQ0O0OQ0,0);
end;
end;
constructor OO0QCO0OQ0.Create;
begin
inherited Create;
end;
constructor OO0QCO0OQ0.Create(const OC0C0O0OQ0:TScECParameters);
begin
inherited Create(OC0C0O0OQ0);
OQ0QCO0OQ0:=TBigInteger.Create(OC0C0O0OQ0.p,16);
OC0QCO0OQ0:=TBigInteger.Create(OC0C0O0OQ0.a,16);
O0OQCO0OQ0:=TBigInteger.Create(OC0C0O0OQ0.b,16);
OOOQCO0OQ0:=TBigInteger.Create(OC0C0O0OQ0.n,16);
OQOQCO0OQ0:=OOOO0O0OQ0.Create;
OQOQCO0OQ0.OQOO0O0OQ0:=TBigInteger.Create(OC0C0O0OQ0.Gx,16);
OQOQCO0OQ0.OCOO0O0OQ0:=TBigInteger.Create(OC0C0O0OQ0.Gy,16);
OQOQCO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(1);
OCQCCO0OQ0;
end;
destructor OO0QCO0OQ0.Destroy;
begin
OQ0QCO0OQ0.Free;
OC0QCO0OQ0.Free;
O0OQCO0OQ0.Free;
OOOQCO0OQ0.Free;
OQOQCO0OQ0.Free;
inherited;
end;
function OO0QCO0OQ0.Equals(OQOC0O0OQ0:OQOQ0O0OQ0):boolean;
begin
Result:=(ClassType=OQOC0O0OQ0.ClassType)and
(O0QQ0O0OQ0=OQOC0O0OQ0.O0QQ0O0OQ0)and
OQ0QCO0OQ0.Equal(OO0QCO0OQ0(OQOC0O0OQ0).OQ0QCO0OQ0)and
OC0QCO0OQ0.Equal(OO0QCO0OQ0(OQOC0O0OQ0).OC0QCO0OQ0)and
O0OQCO0OQ0.Equal(OO0QCO0OQ0(OQOC0O0OQ0).O0OQCO0OQ0)and
OOOQCO0OQ0.Equal(OO0QCO0OQ0(OQOC0O0OQ0).OOOQCO0OQ0)and
OQOQCO0OQ0.Equals(OO0QCO0OQ0(OQOC0O0OQ0).OQOQCO0OQ0);
end;
procedure OO0QCO0OQ0.O0OC0O0OQ0(OOOC0O0OQ0:OQOQ0O0OQ0);
var
OCQ0CO0OQ0:OO0QCO0OQ0;
begin
if OOOC0O0OQ0=nil then
Exit;
inherited O0OC0O0OQ0(OOOC0O0OQ0);
OCQ0CO0OQ0:=OO0QCO0OQ0(OOOC0O0OQ0);
OCOQCO0OQ0:=OCQ0CO0OQ0.OCOQCO0OQ0;
O0QQCO0OQ0:=OCQ0CO0OQ0.O0QQCO0OQ0;
FreeAndNil(OQ0QCO0OQ0);
if OCQ0CO0OQ0.OQ0QCO0OQ0<>nil then
OQ0QCO0OQ0:=TBigInteger.Create(OCQ0CO0OQ0.OQ0QCO0OQ0);
FreeAndNil(OC0QCO0OQ0);
if OCQ0CO0OQ0.OC0QCO0OQ0<>nil then
OC0QCO0OQ0:=TBigInteger.Create(OCQ0CO0OQ0.OC0QCO0OQ0);
FreeAndNil(O0OQCO0OQ0);
if OCQ0CO0OQ0.O0OQCO0OQ0<>nil then
O0OQCO0OQ0:=TBigInteger.Create(OCQ0CO0OQ0.O0OQCO0OQ0);
FreeAndNil(OOOQCO0OQ0);
if OCQ0CO0OQ0.OOOQCO0OQ0<>nil then
OOOQCO0OQ0:=TBigInteger.Create(OCQ0CO0OQ0.OOOQCO0OQ0);
FreeAndNil(OQOQCO0OQ0);
if OCQ0CO0OQ0.OQOQCO0OQ0<>nil then begin
OQOQCO0OQ0:=OOOO0O0OQ0.Create;
OQOQCO0OQ0.OC0O0O0OQ0(OCQ0CO0OQ0.OQOQCO0OQ0);
end;
OCQCCO0OQ0;
end;
function OO0QCO0OQ0.OCOC0O0OQ0:OO0O0O0OQ0;
begin
Result:=OOOO0O0OQ0;
end;
function OO0QCO0OQ0.O0QC0O0OQ0:TPersistentClass;
begin
Result:=TBigInteger;
end;
function OO0QCO0OQ0.OO0C0O0OQ0:integer;
begin
Result:=OQ0QCO0OQ0.BitCount;
end;
function OO0QCO0OQ0.O0QCCO0OQ0(OOQCCO0OQ0:IScRandom=nil):TBigInteger;
var
OQQCCO0OQ0:TBytes;
begin
if OOQCCO0OQ0=nil then
OOQCCO0OQ0:=O0OOQCQ0Q0;
if OOQCCO0OQ0=nil then
raise Exception.Create(SInternalError);
SetLength(OQQCCO0OQ0,O0QQ0O0OQ0);
OOQCCO0OQ0.Random(OQQCCO0OQ0,0,Length(OQQCCO0OQ0));
Result:=TBigInteger.Create(OQQCCO0OQ0);
try
if Result.GreaterOrEqual(OOOQCO0OQ0)and(OQQCCO0OQ0[0]>1)then begin
OQQCCO0OQ0[0]:=1;
FreeAndNil(Result);
Result:=TBigInteger.Create(OQQCCO0OQ0);
end;
if Result.GreaterOrEqual(OOOQCO0OQ0)then begin
OQQCCO0OQ0[0]:=0;
OQQCCO0OQ0[1]:=1;
FreeAndNil(Result);
Result:=TBigInteger.Create(OQQCCO0OQ0);
end;
FillChar(OQQCCO0OQ0[0],Length(OQQCCO0OQ0),0);
except
Result.Free;
raise;
end;
end;
procedure OO0QCO0OQ0.OQCQ0O0OQ0(var OCCQ0O0OQ0:O0CO0O0OQ0;O00C0O0OQ0:IScRandom=nil);
begin
OCCQ0O0OQ0.O00QCO0OQ0:=O0QCCO0OQ0(O00C0O0OQ0);
OCCQ0O0OQ0.OCCO0O0OQ0:=OOQC0O0OQ0(OQOQCO0OQ0,OCCQ0O0OQ0.O00QCO0OQ0);
if not O0Q0CO0OQ0(OOOO0O0OQ0(OCCQ0O0OQ0.OCCO0O0OQ0))then
raise EScError.Create(seWrongEllipticCurvesParameters);
end;
class function OO0QCO0OQ0.OOQQCO0OQ0(OQQQCO0OQ0:TBigInteger):TIntArr;
var
OCQQCO0OQ0:integer;
O0CQCO0OQ0,OOCQCO0OQ0,OQCQCO0OQ0:integer;
OCCQCO0OQ0,O00CCO0OQ0:integer;
OO0CCO0OQ0:cardinal;
OQ0CCO0OQ0:integer;
begin
O0CQCO0OQ0:=1 shl O0QQOQQ0Q0;
OOCQCO0OQ0:=O0CQCO0OQ0 shl 1;
OO0CCO0OQ0:=OOCQCO0OQ0-1;
if OQQQCO0OQ0.IsNegative then
OCCQCO0OQ0:=-1
else
OCCQCO0OQ0:=1;
OQCQCO0OQ0:=OQQQCO0OQ0.BitCount;
SetLength(Result,OQCQCO0OQ0+1);
OCQQCO0OQ0:=OQQQCO0OQ0.IntValue and OO0CCO0OQ0;
OQ0CCO0OQ0:=0;
while(OCQQCO0OQ0<>0)or((OQ0CCO0OQ0+O0QQOQQ0Q0+1)<OQCQCO0OQ0)do begin
O00CCO0OQ0:=0;
if(OCQQCO0OQ0 and 1)<>0 then begin
if(OCQQCO0OQ0 and O0CQCO0OQ0)<>0 then begin
O00CCO0OQ0:=OCQQCO0OQ0-OOCQCO0OQ0;
if(OQ0CCO0OQ0+O0QQOQQ0Q0+1)>=OQCQCO0OQ0 then begin
O00CCO0OQ0:=OCQQCO0OQ0 and(OO0CCO0OQ0 shr 1);
end;
end
else
O00CCO0OQ0:=OCQQCO0OQ0;
if(O00CCO0OQ0<=-O0CQCO0OQ0)or(O00CCO0OQ0>=O0CQCO0OQ0)or((O00CCO0OQ0 and 1)=0)then
raise EScError.Create(sewNAFError);
OCQQCO0OQ0:=OCQQCO0OQ0-O00CCO0OQ0;
if(OCQQCO0OQ0<>0)and(OCQQCO0OQ0<>OOCQCO0OQ0)and(OCQQCO0OQ0<>O0CQCO0OQ0)then
raise EScError.Create(sewNAFError);
end;
if OQ0CCO0OQ0>=(OQCQCO0OQ0+1)then
raise EScError.Create(sewNAFError);
Result[OQ0CCO0OQ0]:=OCCQCO0OQ0*O00CCO0OQ0;
Inc(OQ0CCO0OQ0);
OCQQCO0OQ0:=OCQQCO0OQ0 shr 1;
OCQQCO0OQ0:=OCQQCO0OQ0+(O0CQCO0OQ0*OQQQCO0OQ0.GetBit(OQ0CCO0OQ0+O0QQOQQ0Q0));
if OCQQCO0OQ0>OOCQCO0OQ0 then
raise EScError.Create(sewNAFError);
end;
SetLength(Result,OQ0CCO0OQ0);
end;
function OO0QCO0OQ0.OOQC0O0OQ0(OQQC0O0OQ0:OQ0O0O0OQ0;OCQC0O0OQ0:TObject):OQ0O0O0OQ0;
var
O0C0CO0OQ0:TIntArr;
OOC0CO0OQ0:integer;
OQC0CO0OQ0:array of OOOO0O0OQ0;
OCC0CO0OQ0:OOOO0O0OQ0;
O00OCO0OQ0,OO0OCO0OQ0,OQ0OCO0OQ0:boolean;
OC0OCO0OQ0:integer;
begin
if not IsClass(OQQC0O0OQ0,OOOO0O0OQ0)then
raise EScError.Create(seInvalidInputArgs);
if not IsClass(OCQC0O0OQ0,TBigInteger)then
raise EScError.Create(seInvalidInputArgs);
if OOOO0O0OQ0(OQQC0O0OQ0).O0QO0O0OQ0.BitCount<>1 then
raise EScError.Create(seInvalidInputArgs);
OCC0CO0OQ0:=OOOO0O0OQ0.Create;
try
O0C0CO0OQ0:=OOQQCO0OQ0(TBigInteger(OCQC0O0OQ0));
SetLength(OQC0CO0OQ0,1 shl(O0QQOQQ0Q0-1));
for OC0OCO0OQ0:=0 to Length(OQC0CO0OQ0)-1 do
OQC0CO0OQ0[OC0OCO0OQ0]:=OOOO0O0OQ0.Create;
OC0CCO0OQ0(OOOO0O0OQ0(OQQC0O0OQ0),OQC0CO0OQ0[0]);
OQ00CO0OQ0(OQC0CO0OQ0[0],OCC0CO0OQ0);
for OC0OCO0OQ0:=1 to Length(OQC0CO0OQ0)-1 do begin
OQCCCO0OQ0(OCC0CO0OQ0,OQC0CO0OQ0[OC0OCO0OQ0-1],OQC0CO0OQ0[OC0OCO0OQ0]);
if OCO0CO0OQ0 then
OOO0CO0OQ0(OQC0CO0OQ0[OC0OCO0OQ0]);
end;
O00OCO0OQ0:=True;
OO0OCO0OQ0:=False;
for OC0OCO0OQ0:=Length(O0C0CO0OQ0)-1 downto 0 do begin
if not O00OCO0OQ0 then
OQ00CO0OQ0(OCC0CO0OQ0,OCC0CO0OQ0);
OOC0CO0OQ0:=O0C0CO0OQ0[OC0OCO0OQ0];
if OOC0CO0OQ0<>0 then begin
OQ0OCO0OQ0:=OOC0CO0OQ0<0;
if OQ0OCO0OQ0 then
OOC0CO0OQ0:=-OOC0CO0OQ0;
if OQ0OCO0OQ0<>OO0OCO0OQ0 then begin
if not O00OCO0OQ0 then
O0CCCO0OQ0(OCC0CO0OQ0);
OO0OCO0OQ0:=not OO0OCO0OQ0;
end;
if O00OCO0OQ0 then begin
OC0CCO0OQ0(OQC0CO0OQ0[OOC0CO0OQ0 shr 1],OCC0CO0OQ0);
O00OCO0OQ0:=False;
end
else
OQCCCO0OQ0(OCC0CO0OQ0,OQC0CO0OQ0[OOC0CO0OQ0 shr 1],OCC0CO0OQ0);
end;
end;
if O00OCO0OQ0 then
OQOCCO0OQ0(OCC0CO0OQ0)
else
if OO0OCO0OQ0 then
O0CCCO0OQ0(OCC0CO0OQ0);
OOO0CO0OQ0(OCC0CO0OQ0);
Result:=OCC0CO0OQ0;
OCC0CO0OQ0:=nil;
finally
for OC0OCO0OQ0:=0 to Length(OQC0CO0OQ0)-1 do
OQC0CO0OQ0[OC0OCO0OQ0].Free;
OCC0CO0OQ0.Free;
end;
end;
function OO0QCO0OQ0.OCO0CO0OQ0:boolean;
begin
Result:=False;
end;
procedure OO0QCO0OQ0.OQOCCO0OQ0(OCOCCO0OQ0:OOOO0O0OQ0);
begin
if OCOCCO0OQ0.O0QO0O0OQ0<>nil then
OCOCCO0OQ0.O0QO0O0OQ0.SetToZero
else
OCOCCO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(0);
end;
procedure OO0QCO0OQ0.OC0CCO0OQ0(O0OCCO0OQ0:OOOO0O0OQ0;OOOCCO0OQ0:OOOO0O0OQ0);
begin
if O0OCCO0OQ0=OOOCCO0OQ0 then
Exit;
FreeAndNil(OOOCCO0OQ0.OQOO0O0OQ0);
FreeAndNil(OOOCCO0OQ0.OCOO0O0OQ0);
FreeAndNil(OOOCCO0OQ0.O0QO0O0OQ0);
OOOCCO0OQ0.OQOO0O0OQ0:=TBigInteger.Create(O0OCCO0OQ0.OQOO0O0OQ0);
OOOCCO0OQ0.OCOO0O0OQ0:=TBigInteger.Create(O0OCCO0OQ0.OCOO0O0OQ0);
OOOCCO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(O0OCCO0OQ0.O0QO0O0OQ0);
end;
function OO0QCO0OQ0.O0CC0O0OQ0(const OOCC0O0OQ0:TBytes;OQCC0O0OQ0,OCCC0O0OQ0:integer):OQ0O0O0OQ0;
var
O0OOCO0OQ0:OOOO0O0OQ0;
begin
O0OOCO0OQ0:=OOOO0O0OQ0.Create;
Result:=O0OOCO0OQ0;
try
if(OCCC0O0OQ0=1)and(OOCC0O0OQ0[OQCC0O0OQ0]=0)then begin
O0OOCO0OQ0.OQOO0O0OQ0:=TBigInteger.Create(0);
O0OOCO0OQ0.OCOO0O0OQ0:=TBigInteger.Create(0);
O0OOCO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(0);
Exit;
end;
if OCCC0O0OQ0<>(1+O0QQ0O0OQ0*2)then
raise EScError.Create(seWrongECPointFormat);
if OOCC0O0OQ0[OQCC0O0OQ0]<>4 then
raise EScError.Create(seWrongECPointFormat);
O0OOCO0OQ0.OQOO0O0OQ0:=TBigInteger.Create(OOCC0O0OQ0,1+OQCC0O0OQ0,O0QQ0O0OQ0);
O0OOCO0OQ0.OCOO0O0OQ0:=TBigInteger.Create(OOCC0O0OQ0,1+OQCC0O0OQ0+O0QQ0O0OQ0,O0QQ0O0OQ0);
if(O0OOCO0OQ0.OQOO0O0OQ0.BitCount=0)and(O0OOCO0OQ0.OCOO0O0OQ0.BitCount=0)then
O0OOCO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(0)
else
O0OOCO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(1);
if not O0Q0CO0OQ0(O0OOCO0OQ0)then
raise EScError.Create(seWrongECPointFormat);
except
O0OOCO0OQ0.Free;
raise;
end;
end;
function OO0QCO0OQ0.O0000O0OQ0(OO000O0OQ0:OQ0O0O0OQ0):TBytes;
var
OOOOCO0OQ0:TBytes;
begin
if not IsClass(OO000O0OQ0,OOOO0O0OQ0)then
raise EScError.Create(seInvalidInputArgs);
if OOOO0O0OQ0(OO000O0OQ0).O0QO0O0OQ0.BitCount=0 then begin
SetLength(Result,1);
Result[0]:=0;
Exit;
end;
SetLength(Result,1+O0QQ0O0OQ0*2);
SetLength(OOOOCO0OQ0,0);
Result[0]:=4;
OOOOCO0OQ0:=OOOO0O0OQ0(OO000O0OQ0).OQOO0O0OQ0.GetBytes(O0QQ0O0OQ0);
Move(OOOOCO0OQ0[0],Result[1],Length(OOOOCO0OQ0));
OOOOCO0OQ0:=OOOO0O0OQ0(OO000O0OQ0).OCOO0O0OQ0.GetBytes(O0QQ0O0OQ0);
Move(OOOOCO0OQ0[0],Result[1+O0QQ0O0OQ0],Length(OOOOCO0OQ0));
end;
function OO0QCO0OQ0.OQ000O0OQ0(const OC000O0OQ0:TBytes;O0O00O0OQ0:TObject;OOO00O0OQ0:OQ0O0O0OQ0):TBytes;
var
OQOOCO0OQ0:TBigInteger;
OCOOCO0OQ0,O0QOCO0OQ0,OOQOCO0OQ0,OQQOCO0OQ0,OCQOCO0OQ0,O0COCO0OQ0:TBigInteger;
OOCOCO0OQ0:OOOO0O0OQ0;
OQCOCO0OQ0:OQOCCQOOQ0;
OCCOCO0OQ0:OOO00COCQ0;
begin
if not IsClass(O0O00O0OQ0,TBigInteger)then
raise EScError.Create(seInvalidInputArgs);
O0QOCO0OQ0:=nil;
OCOOCO0OQ0:=nil;
OOQOCO0OQ0:=nil;
OQQOCO0OQ0:=nil;
OCQOCO0OQ0:=nil;
O0COCO0OQ0:=nil;
if Length(OC000O0OQ0)>O0QQ0O0OQ0 then
OQOOCO0OQ0:=TBigInteger.Create(OC000O0OQ0,0,O0QQ0O0OQ0)
else
OQOOCO0OQ0:=TBigInteger.Create(OC000O0OQ0);
try
repeat
repeat
FreeAndNil(O0QOCO0OQ0);
FreeAndNil(OCOOCO0OQ0);
O0QOCO0OQ0:=O0QCCO0OQ0;
OOCOCO0OQ0:=OOOO0O0OQ0(OOQC0O0OQ0(OQOQCO0OQ0,O0QOCO0OQ0));
try
OCOOCO0OQ0:=OOCOCO0OQ0.OQOO0O0OQ0.Mod_(OOOQCO0OQ0);
finally
FreeAndNil(OOCOCO0OQ0);
end;
until OCOOCO0OQ0.BitCount<>0;
FreeAndNil(OQQOCO0OQ0);
FreeAndNil(OCQOCO0OQ0);
FreeAndNil(OOQOCO0OQ0);
OQQOCO0OQ0:=TBigInteger(O0O00O0OQ0).Mul(OCOOCO0OQ0);
O0COCO0OQ0:=OQQOCO0OQ0.Mod_(OOOQCO0OQ0);
OCQOCO0OQ0:=O0COCO0OQ0.Add(OQOOCO0OQ0);
FreeAndNil(O0COCO0OQ0);
O0COCO0OQ0:=O0QOCO0OQ0;
O0QOCO0OQ0:=O0QOCO0OQ0.ModInverse(OOOQCO0OQ0);
FreeAndNil(O0COCO0OQ0);
O0COCO0OQ0:=O0QOCO0OQ0.Mul(OCQOCO0OQ0);
OOQOCO0OQ0:=O0COCO0OQ0.Mod_(OOOQCO0OQ0);
FreeAndNil(O0COCO0OQ0);
until OOQOCO0OQ0.BitCount<>0;
if O0C00O0OQ0 then begin
OCCOCO0OQ0:=OOO00COCQ0.Create;
try
OCCOCO0OQ0.OQQC0COCQ0(OCOOCO0OQ0.GetBytes);
OCCOCO0OQ0.OQQC0COCQ0(OOQOCO0OQ0.GetBytes);
Result:=OCCOCO0OQ0.OQCOOCOCQ0;
finally
OCCOCO0OQ0.Free;
end;
end
else begin
OQCOCO0OQ0:=OQOCCQOOQ0.Create;
try
if not OQCOCO0OQ0.OOO0QQOOQ0(OCC00COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQCOCO0OQ0['R'].OCQOOQOOQ0:=OCOOCO0OQ0.GetBytes;
OQCOCO0OQ0['S'].OCQOOQOOQ0:=OOQOCO0OQ0.GetBytes;
Result:=OQCOCO0OQ0.O0O0QQOOQ0;
finally
OQCOCO0OQ0.Free;
end;
end;
finally
OQOOCO0OQ0.Free;
O0QOCO0OQ0.Free;
OCOOCO0OQ0.Free;
OOQOCO0OQ0.Free;
OQQOCO0OQ0.Free;
OCQOCO0OQ0.Free;
O0COCO0OQ0.Free;
end;
end;
function OO0QCO0OQ0.OQO00O0OQ0(const OCO00O0OQ0,O0Q00O0OQ0:TBytes;OOQ00O0OQ0:OQ0O0O0OQ0):boolean;
var
O00QQO0OQ0:OQOCCQOOQ0;
OO0QQO0OQ0:TBigInteger;
OQ0QQO0OQ0,OC0QQO0OQ0,O0OQQO0OQ0,OOOQQO0OQ0,OQOQQO0OQ0,OCOQQO0OQ0,O0QQQO0OQ0:TBigInteger;
OOQQQO0OQ0,OQQQQO0OQ0,OCQQQO0OQ0:OOOO0O0OQ0;
O0CQQO0OQ0:OO000COCQ0;
begin
Result:=False;
OQ0QQO0OQ0:=nil;
OC0QQO0OQ0:=nil;
O0OQQO0OQ0:=nil;
OOOQQO0OQ0:=nil;
OQOQQO0OQ0:=nil;
OCOQQO0OQ0:=nil;
O0QQQO0OQ0:=nil;
OQQQQO0OQ0:=nil;
OCQQQO0OQ0:=nil;
OOQQQO0OQ0:=nil;
if Length(OCO00O0OQ0)>O0QQ0O0OQ0 then
OO0QQO0OQ0:=TBigInteger.Create(OCO00O0OQ0,0,O0QQ0O0OQ0)
else
OO0QQO0OQ0:=TBigInteger.Create(OCO00O0OQ0);
try
if O0C00O0OQ0 then begin
O0CQQO0OQ0:=OO000COCQ0.Create(O0Q00O0OQ0);
try
OQ0QQO0OQ0:=O0CQQO0OQ0.OQC0OCOCQ0;
OC0QQO0OQ0:=O0CQQO0OQ0.OQC0OCOCQ0;
finally
O0CQQO0OQ0.Free;
end;
end
else begin
O00QQO0OQ0:=OQOCCQOOQ0.Create;
try
if not O00QQO0OQ0.OOO0QQOOQ0(OCC00COOQ0,O0Q00O0OQ0)then
raise EScError.Create(seWrongDataFormat);
OQ0QQO0OQ0:=TBigInteger.Create(O00QQO0OQ0['R'].OCQOOQOOQ0);
OC0QQO0OQ0:=TBigInteger.Create(O00QQO0OQ0['S'].OCQOOQOOQ0);
finally
O00QQO0OQ0.Free;
end;
end;
if OQ0QQO0OQ0.GreaterOrEqual(OOOQCO0OQ0)or OQ0QQO0OQ0.IsNegative or(OQ0QQO0OQ0.BitCount=0)or
OC0QQO0OQ0.GreaterOrEqual(OOOQCO0OQ0)or OC0QQO0OQ0.IsNegative or(OC0QQO0OQ0.BitCount=0)then
Exit;
O0OQQO0OQ0:=OC0QQO0OQ0.ModInverse(OOOQCO0OQ0);
O0QQQO0OQ0:=OO0QQO0OQ0.Mul(O0OQQO0OQ0);
OOOQQO0OQ0:=O0QQQO0OQ0.Mod_(OOOQCO0OQ0);
FreeAndNil(O0QQQO0OQ0);
O0QQQO0OQ0:=OQ0QQO0OQ0.Mul(O0OQQO0OQ0);
OQOQQO0OQ0:=O0QQQO0OQ0.Mod_(OOOQCO0OQ0);
FreeAndNil(O0QQQO0OQ0);
OQQQQO0OQ0:=OOOO0O0OQ0(OOQC0O0OQ0(OQOQCO0OQ0,OOOQQO0OQ0));
if OQQQQO0OQ0.O0QO0O0OQ0.BitCount=0 then
Exit;
OCQQQO0OQ0:=OOOO0O0OQ0(OOQC0O0OQ0(OOQ00O0OQ0,OQOQQO0OQ0));
if OCQQQO0OQ0.O0QO0O0OQ0.BitCount=0 then
Exit;
OOQQQO0OQ0:=OOOO0O0OQ0.Create;
OQCCCO0OQ0(OQQQQO0OQ0,OCQQQO0OQ0,OOQQQO0OQ0);
if(OOQQQO0OQ0.O0QO0O0OQ0=nil)or(OOQQQO0OQ0.O0QO0O0OQ0.BitCount=0)then
Exit;
OOO0CO0OQ0(OOQQQO0OQ0);
OCOQQO0OQ0:=OOQQQO0OQ0.OQOO0O0OQ0.Mod_(OOOQCO0OQ0);
Result:=OCOQQO0OQ0.Equal(OQ0QQO0OQ0);
finally
OO0QQO0OQ0.Free;
OQ0QQO0OQ0.Free;
OC0QQO0OQ0.Free;
O0OQQO0OQ0.Free;
OOOQQO0OQ0.Free;
OQOQQO0OQ0.Free;
OCOQQO0OQ0.Free;
O0QQQO0OQ0.Free;
OQQQQO0OQ0.Free;
OCQQQO0OQ0.Free;
OOQQQO0OQ0.Free;
end;
end;
procedure OOCQQO0OQ0.OCQCCO0OQ0;
begin
if OQ0QCO0OQ0=nil then
raise EScError.Create(seECCryptographyNotInitialized);
OQ0QCO0OQ0.PrepareForBarrettReduction;
end;
procedure OOCQQO0OQ0.O0CCCO0OQ0(OOCCCO0OQ0:OOOO0O0OQ0);
var
OQCQQO0OQ0:TBigInteger;
begin
	if(OOCCCO0OQ0.OCOO0O0OQ0.BitCount=0)or(OOCCCO0OQ0.O0QO0O0OQ0.BitCount=0)then
Exit;
OQCQQO0OQ0:=OOCCCO0OQ0.OCOO0O0OQ0;
OOCCCO0OQ0.OCOO0O0OQ0:=OQ0QCO0OQ0.Minus(OOCCCO0OQ0.OCOO0O0OQ0);
OQCQQO0OQ0.Free;
end;
procedure OOCQQO0OQ0.OQCCCO0OQ0(OCCCCO0OQ0,O000CO0OQ0:OOOO0O0OQ0;OO00CO0OQ0:OOOO0O0OQ0);
var
OCCQQO0OQ0:boolean;
O00CQO0OQ0,OO0CQO0OQ0,OQ0CQO0OQ0,OC0CQO0OQ0,O0OCQO0OQ0,OOOCQO0OQ0,OQOCQO0OQ0,OCOCQO0OQ0,O0QCQO0OQ0,OOQCQO0OQ0,OQQCQO0OQ0:TBigInteger;
begin
OCCQQO0OQ0:=(OCCCCO0OQ0=O000CO0OQ0)or OCCCCO0OQ0.Equals(O000CO0OQ0);
if OCCQQO0OQ0 then begin
OQ00CO0OQ0(OCCCCO0OQ0,OO00CO0OQ0);
Exit;
end;
if OCCCCO0OQ0.O0QO0O0OQ0.BitCount=0 then begin
OC0CCO0OQ0(O000CO0OQ0,OO00CO0OQ0);
Exit;
end;
if O000CO0OQ0.O0QO0O0OQ0.BitCount=0 then begin
OC0CCO0OQ0(OCCCCO0OQ0,OO00CO0OQ0);
Exit;
end;
O00CQO0OQ0:=nil;
OO0CQO0OQ0:=nil;
OQ0CQO0OQ0:=nil;
OC0CQO0OQ0:=nil;
O0OCQO0OQ0:=nil;
OOOCQO0OQ0:=nil;
OQOCQO0OQ0:=nil;
OCOCQO0OQ0:=nil;
O0QCQO0OQ0:=nil;
OOQCQO0OQ0:=nil;
OQQCQO0OQ0:=nil;
try
if O000CO0OQ0.O0QO0O0OQ0.BitCount=1 then begin
OQ0CQO0OQ0:=TBigInteger.Create(OCCCCO0OQ0.OQOO0O0OQ0);
OC0CQO0OQ0:=TBigInteger.Create(OCCCCO0OQ0.OCOO0O0OQ0);
end
else begin
FreeAndNil(OO0CQO0OQ0);
OO0CQO0OQ0:=O000CO0OQ0.O0QO0O0OQ0.ModMul(O000CO0OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OQ0CQO0OQ0);
OQ0CQO0OQ0:=OCCCCO0OQ0.OQOO0O0OQ0.ModMul(OO0CQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=OO0CQO0OQ0.ModMul(O000CO0OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OC0CQO0OQ0);
OC0CQO0OQ0:=OCCCCO0OQ0.OCOO0O0OQ0.ModMul(OO0CQO0OQ0,OQ0QCO0OQ0);
end;
if OCCCCO0OQ0.O0QO0O0OQ0.BitCount=1 then begin
O0OCQO0OQ0:=TBigInteger.Create(O000CO0OQ0.OQOO0O0OQ0);
OOOCQO0OQ0:=TBigInteger.Create(O000CO0OQ0.OCOO0O0OQ0);
end
else begin
FreeAndNil(OO0CQO0OQ0);
OO0CQO0OQ0:=OCCCCO0OQ0.O0QO0O0OQ0.ModMul(OCCCCO0OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(O0OCQO0OQ0);
O0OCQO0OQ0:=O000CO0OQ0.OQOO0O0OQ0.ModMul(OO0CQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=OO0CQO0OQ0.ModMul(OCCCCO0OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OOOCQO0OQ0);
OOOCQO0OQ0:=O000CO0OQ0.OCOO0O0OQ0.ModMul(OO0CQO0OQ0,OQ0QCO0OQ0);
end;
FreeAndNil(OQOCQO0OQ0);
OQOCQO0OQ0:=OQ0CQO0OQ0.Minus(O0OCQO0OQ0);
if OQOCQO0OQ0.IsNegative then begin
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OQOCQO0OQ0;
OQOCQO0OQ0:=OQOCQO0OQ0.Add(OQ0QCO0OQ0);
end;
FreeAndNil(O0QCQO0OQ0);
O0QCQO0OQ0:=OC0CQO0OQ0.Minus(OOOCQO0OQ0);
if O0QCQO0OQ0.IsNegative then begin
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=O0QCQO0OQ0;
O0QCQO0OQ0:=O0QCQO0OQ0.Add(OQ0QCO0OQ0);
end;
if OQOCQO0OQ0.BitCount=0 then begin
if O0QCQO0OQ0.BitCount=0 then
OQ00CO0OQ0(OCCCCO0OQ0,OO00CO0OQ0)
else
OQOCCO0OQ0(OO00CO0OQ0);
Exit;
end;
OOQCQO0OQ0:=OQ0CQO0OQ0.Add(O0OCQO0OQ0);
OQQCQO0OQ0:=OC0CQO0OQ0.Add(OOOCQO0OQ0);
if(OCCCCO0OQ0.O0QO0O0OQ0.BitCount=1)and(O000CO0OQ0.O0QO0O0OQ0.BitCount=1)then begin
FreeAndNil(OO00CO0OQ0.O0QO0O0OQ0);
OO00CO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(OQOCQO0OQ0);
end
else begin
FreeAndNil(OO0CQO0OQ0);
if OCCCCO0OQ0.O0QO0O0OQ0.BitCount=1 then
OO0CQO0OQ0:=TBigInteger.Create(O000CO0OQ0.O0QO0O0OQ0)
else
if O000CO0OQ0.O0QO0O0OQ0.BitCount=1 then
OO0CQO0OQ0:=TBigInteger.Create(OCCCCO0OQ0.O0QO0O0OQ0)
else
OO0CQO0OQ0:=OCCCCO0OQ0.O0QO0O0OQ0.ModMul(O000CO0OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OO00CO0OQ0.O0QO0O0OQ0);
OO00CO0OQ0.O0QO0O0OQ0:=OO0CQO0OQ0.ModMul(OQOCQO0OQ0,OQ0QCO0OQ0);
end;
FreeAndNil(OO0CQO0OQ0);
OO0CQO0OQ0:=O0QCQO0OQ0.ModMul(O0QCQO0OQ0,OQ0QCO0OQ0);
OCOCQO0OQ0:=OQOCQO0OQ0.ModMul(OQOCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(O0OCQO0OQ0);
O0OCQO0OQ0:=OOQCQO0OQ0.ModMul(OCOCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OO00CO0OQ0.OQOO0O0OQ0);
OO00CO0OQ0.OQOO0O0OQ0:=OO0CQO0OQ0.Minus(O0OCQO0OQ0);
if OO00CO0OQ0.OQOO0O0OQ0.IsNegative then begin
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO00CO0OQ0.OQOO0O0OQ0;
OO00CO0OQ0.OQOO0O0OQ0:=OO00CO0OQ0.OQOO0O0OQ0.Add(OQ0QCO0OQ0);
end;
FreeAndNil(OO0CQO0OQ0);
OO0CQO0OQ0:=OO00CO0OQ0.OQOO0O0OQ0.Shl_(1);
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=OO0CQO0OQ0.BarrettReduction(OQ0QCO0OQ0);
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=O0OCQO0OQ0.Minus(OO0CQO0OQ0);
if OO0CQO0OQ0.IsNegative then begin
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=OO0CQO0OQ0.Add(OQ0QCO0OQ0);
end;
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=OO0CQO0OQ0.ModMul(O0QCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OQOCQO0OQ0;
OQOCQO0OQ0:=OCOCQO0OQ0.ModMul(OQOCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OQ0CQO0OQ0);
OQ0CQO0OQ0:=OQQCQO0OQ0.ModMul(OQOCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=OO0CQO0OQ0.Minus(OQ0CQO0OQ0);
if OO0CQO0OQ0.IsNegative then begin
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=OO0CQO0OQ0.Add(OQ0QCO0OQ0);
end;
if OO0CQO0OQ0.IsOdd then begin
FreeAndNil(O00CQO0OQ0);
O00CQO0OQ0:=OO0CQO0OQ0;
OO0CQO0OQ0:=OO0CQO0OQ0.Add(OQ0QCO0OQ0);
end;
FreeAndNil(OO00CO0OQ0.OCOO0O0OQ0);
OO00CO0OQ0.OCOO0O0OQ0:=OO0CQO0OQ0.Shr_(1);
finally
OO0CQO0OQ0.Free;
OQ0CQO0OQ0.Free;
OC0CQO0OQ0.Free;
O0OCQO0OQ0.Free;
OOOCQO0OQ0.Free;
OQOCQO0OQ0.Free;
OCOCQO0OQ0.Free;
O0QCQO0OQ0.Free;
OOQCQO0OQ0.Free;
OQQCQO0OQ0.Free;
O00CQO0OQ0.Free;
end;
end;
procedure OOCQQO0OQ0.OQ00CO0OQ0(OC00CO0OQ0:OOOO0O0OQ0;O0O0CO0OQ0:OOOO0O0OQ0);
var
OCQCQO0OQ0,O0CCQO0OQ0,OOCCQO0OQ0,OQCCQO0OQ0,OCCCQO0OQ0:TBigInteger;
begin
if OC00CO0OQ0.O0QO0O0OQ0.BitCount=0 then begin
OQOCCO0OQ0(O0O0CO0OQ0);
Exit;
end;
OCQCQO0OQ0:=nil;
O0CCQO0OQ0:=nil;
OOCCQO0OQ0:=nil;
OQCCQO0OQ0:=nil;
OCCCQO0OQ0:=nil;
try
if OC00CO0OQ0.O0QO0O0OQ0.BitCount=1 then begin
FreeAndNil(O0CCQO0OQ0);
O0CCQO0OQ0:=OC00CO0OQ0.OQOO0O0OQ0.ModMul(OC00CO0OQ0.OQOO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OOCCQO0OQ0);
OOCCQO0OQ0:=O0CCQO0OQ0.Shl_(1);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=O0CCQO0OQ0;
O0CCQO0OQ0:=O0CCQO0OQ0.Add(OOCCQO0OQ0);
FreeAndNil(OOCCQO0OQ0);
OOCCQO0OQ0:=O0CCQO0OQ0.Add(OC0QCO0OQ0);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OOCCQO0OQ0;
OOCCQO0OQ0:=OOCCQO0OQ0.BarrettReduction(OQ0QCO0OQ0);
end
else begin
FreeAndNil(O0CCQO0OQ0);
O0CCQO0OQ0:=OC00CO0OQ0.OQOO0O0OQ0.ModMul(OC00CO0OQ0.OQOO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OOCCQO0OQ0);
OOCCQO0OQ0:=O0CCQO0OQ0.Shl_(1);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=O0CCQO0OQ0;
O0CCQO0OQ0:=O0CCQO0OQ0.Add(OOCCQO0OQ0);
FreeAndNil(OOCCQO0OQ0);
OOCCQO0OQ0:=OC00CO0OQ0.O0QO0O0OQ0.ModMul(OC00CO0OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OOCCQO0OQ0;
OOCCQO0OQ0:=OOCCQO0OQ0.ModMul(OOCCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OOCCQO0OQ0;
OOCCQO0OQ0:=OOCCQO0OQ0.ModMul(OC0QCO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OOCCQO0OQ0;
OOCCQO0OQ0:=OOCCQO0OQ0.Add(O0CCQO0OQ0);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OOCCQO0OQ0;
OOCCQO0OQ0:=OOCCQO0OQ0.BarrettReduction(OQ0QCO0OQ0);
end;
FreeAndNil(O0CCQO0OQ0);
if OC00CO0OQ0.O0QO0O0OQ0.BitCount=1 then
O0CCQO0OQ0:=TBigInteger.Create(OC00CO0OQ0.OCOO0O0OQ0)
else
O0CCQO0OQ0:=OC00CO0OQ0.OCOO0O0OQ0.ModMul(OC00CO0OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(O0O0CO0OQ0.O0QO0O0OQ0);
O0O0CO0OQ0.O0QO0O0OQ0:=O0CCQO0OQ0.Shl_(1);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=O0O0CO0OQ0.O0QO0O0OQ0;
O0O0CO0OQ0.O0QO0O0OQ0:=O0O0CO0OQ0.O0QO0O0OQ0.BarrettReduction(OQ0QCO0OQ0);
OCCCQO0OQ0:=OC00CO0OQ0.OCOO0O0OQ0.ModMul(OC00CO0OQ0.OCOO0O0OQ0,OQ0QCO0OQ0);
OQCCQO0OQ0:=OC00CO0OQ0.OQOO0O0OQ0.ModMul(OCCCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OQCCQO0OQ0;
OQCCQO0OQ0:=OQCCQO0OQ0.Shl_(2);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OQCCQO0OQ0;
OQCCQO0OQ0:=OQCCQO0OQ0.BarrettReduction(OQ0QCO0OQ0);
FreeAndNil(O0CCQO0OQ0);
O0CCQO0OQ0:=OQCCQO0OQ0.Shl_(1);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OOCCQO0OQ0.ModMul(OOCCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(O0O0CO0OQ0.OQOO0O0OQ0);
O0O0CO0OQ0.OQOO0O0OQ0:=OCQCQO0OQ0.Minus(O0CCQO0OQ0);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=O0O0CO0OQ0.OQOO0O0OQ0;
O0O0CO0OQ0.OQOO0O0OQ0:=O0O0CO0OQ0.OQOO0O0OQ0.Mod_(OQ0QCO0OQ0);
FreeAndNil(O0CCQO0OQ0);
O0CCQO0OQ0:=OCCCQO0OQ0.ModMul(OCCCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OCCCQO0OQ0);
OCCCQO0OQ0:=O0CCQO0OQ0.Shl_(3);
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OCCCQO0OQ0;
OCCCQO0OQ0:=OCCCQO0OQ0.BarrettReduction(OQ0QCO0OQ0);
FreeAndNil(O0CCQO0OQ0);
O0CCQO0OQ0:=OQCCQO0OQ0.Minus(O0O0CO0OQ0.OQOO0O0OQ0);
if O0CCQO0OQ0.IsNegative then begin
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=O0CCQO0OQ0;
O0CCQO0OQ0:=O0CCQO0OQ0.Add(OQ0QCO0OQ0);
end;
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=OOCCQO0OQ0.ModMul(O0CCQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(O0O0CO0OQ0.OCOO0O0OQ0);
O0O0CO0OQ0.OCOO0O0OQ0:=OCQCQO0OQ0.Minus(OCCCQO0OQ0);
if O0O0CO0OQ0.OCOO0O0OQ0.IsNegative then begin
FreeAndNil(OCQCQO0OQ0);
OCQCQO0OQ0:=O0O0CO0OQ0.OCOO0O0OQ0;
O0O0CO0OQ0.OCOO0O0OQ0:=O0O0CO0OQ0.OCOO0O0OQ0.Add(OQ0QCO0OQ0);
end;
finally
O0CCQO0OQ0.Free;
OOCCQO0OQ0.Free;
OQCCQO0OQ0.Free;
OCCCQO0OQ0.Free;
OCQCQO0OQ0.Free;
end;
end;
function OOCQQO0OQ0.O0Q0CO0OQ0(OOQ0CO0OQ0:OOOO0O0OQ0):boolean;
var
O0O0QO0OQ0:TBigInteger;
OOO0QO0OQ0,OQO0QO0OQ0,OCO0QO0OQ0,O0Q0QO0OQ0,OOQ0QO0OQ0,OQQ0QO0OQ0:TBigInteger;
begin
Assert(OQ0QCO0OQ0<>nil);
Assert(OC0QCO0OQ0<>nil);
Assert(O0OQCO0OQ0<>nil);
Assert(OOQ0CO0OQ0.OQOO0O0OQ0<>nil);
Assert(OOQ0CO0OQ0.OCOO0O0OQ0<>nil);
OOO0QO0OQ0:=nil;
OQO0QO0OQ0:=nil;
OCO0QO0OQ0:=nil;
O0Q0QO0OQ0:=nil;
OOQ0QO0OQ0:=nil;
OQQ0QO0OQ0:=nil;
O0O0QO0OQ0:=TBigInteger.Create(3);
try
OOO0QO0OQ0:=OOQ0CO0OQ0.OQOO0O0OQ0.ModPow(O0O0QO0OQ0,OQ0QCO0OQ0);
OQO0QO0OQ0:=OC0QCO0OQ0.ModMul(OOQ0CO0OQ0.OQOO0O0OQ0,OQ0QCO0OQ0);
OCO0QO0OQ0:=OOO0QO0OQ0.Add(OQO0QO0OQ0);
O0Q0QO0OQ0:=OCO0QO0OQ0.Add(O0OQCO0OQ0);
OOQ0QO0OQ0:=O0Q0QO0OQ0.Mod_(OQ0QCO0OQ0);
OQQ0QO0OQ0:=OOQ0CO0OQ0.OCOO0O0OQ0.ModMul(OOQ0CO0OQ0.OCOO0O0OQ0,OQ0QCO0OQ0);
Result:=OOQ0QO0OQ0.Equal(OQQ0QO0OQ0);
finally
O0O0QO0OQ0.Free;
OOO0QO0OQ0.Free;
OQO0QO0OQ0.Free;
OCO0QO0OQ0.Free;
O0Q0QO0OQ0.Free;
OOQ0QO0OQ0.Free;
OQQ0QO0OQ0.Free;
end;
end;
procedure OOCQQO0OQ0.OOO0CO0OQ0(OQO0CO0OQ0:OOOO0O0OQ0);
var
O000QO0OQ0,OO00QO0OQ0,OQ00QO0OQ0,OC00QO0OQ0:TBigInteger;
begin
if(OQO0CO0OQ0.O0QO0O0OQ0=nil)or(OQO0CO0OQ0.O0QO0O0OQ0.BitCount=0)then
raise EScError.Create(sePointInfinitive);
if OQO0CO0OQ0.O0QO0O0OQ0.BitCount=1 then
Exit;
OO00QO0OQ0:=nil;
OQ00QO0OQ0:=nil;
OC00QO0OQ0:=nil;
O000QO0OQ0:=OQO0CO0OQ0.O0QO0O0OQ0.ModInverse(OQ0QCO0OQ0);
try
OO00QO0OQ0:=O000QO0OQ0.ModMul(O000QO0OQ0,OQ0QCO0OQ0);
OC00QO0OQ0:=OQO0CO0OQ0.OQOO0O0OQ0;
OQO0CO0OQ0.OQOO0O0OQ0:=OQO0CO0OQ0.OQOO0O0OQ0.ModMul(OO00QO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OC00QO0OQ0);
OQ00QO0OQ0:=OO00QO0OQ0.ModMul(O000QO0OQ0,OQ0QCO0OQ0);
OC00QO0OQ0:=OQO0CO0OQ0.OCOO0O0OQ0;
OQO0CO0OQ0.OCOO0O0OQ0:=OQO0CO0OQ0.OCOO0O0OQ0.ModMul(OQ00QO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OC00QO0OQ0);
FreeAndNil(OQO0CO0OQ0.O0QO0O0OQ0);
OQO0CO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(1);
finally
O000QO0OQ0.Free;
OO00QO0OQ0.Free;
OQ00QO0OQ0.Free;
OC00QO0OQ0.Free;
end;
end;
procedure OCQ0QO0OQ0.OCQCCO0OQ0;
begin
if(OQ0QCO0OQ0=nil)or(OC0QCO0OQ0=nil)then
raise EScError.Create(seECCryptographyNotInitialized);
OQ0QCO0OQ0.PrepareForGF2mCalc;
O0C0QO0OQ0:=OC0QCO0OQ0.BitCount;
end;
procedure OCQ0QO0OQ0.O0CCCO0OQ0(OOCCCO0OQ0:OOOO0O0OQ0);
begin
if OOCCCO0OQ0.O0QO0O0OQ0.BitCount=0 then
Exit;
if OOCCCO0OQ0.O0QO0O0OQ0.BitCount>1 then
OOO0CO0OQ0(OOCCCO0OQ0);
OOCCCO0OQ0.OCOO0O0OQ0.XorSelf(OOCCCO0OQ0.OQOO0O0OQ0);
end;
procedure OCQ0QO0OQ0.OQCCCO0OQ0(OCCCCO0OQ0,O000CO0OQ0:OOOO0O0OQ0;OO00CO0OQ0:OOOO0O0OQ0);
begin
if(O0C0QO0OQ0=0)or(O0C0QO0OQ0=1)then
OOCOQO0OQ0(OCCCCO0OQ0,O000CO0OQ0,OO00CO0OQ0)
else
OOC0QO0OQ0(OCCCCO0OQ0,O000CO0OQ0,OO00CO0OQ0);
end;
procedure OCQ0QO0OQ0.OQ00CO0OQ0(OC00CO0OQ0:OOOO0O0OQ0;O0O0CO0OQ0:OOOO0O0OQ0);
begin
if(O0C0QO0OQ0=0)or(O0C0QO0OQ0=1)then
OCQQO00OQ0(OC00CO0OQ0,O0O0CO0OQ0)
else
OQQOQO0OQ0(OC00CO0OQ0,O0O0CO0OQ0);
end;
procedure OCQ0QO0OQ0.OOC0QO0OQ0(OQC0QO0OQ0,OCC0QO0OQ0:OOOO0O0OQ0;O00OQO0OQ0:OOOO0O0OQ0);
var
OO0OQO0OQ0,OQ0OQO0OQ0,OC0OQO0OQ0,O0OOQO0OQ0,OOOOQO0OQ0,OQOOQO0OQ0,OCOOQO0OQ0,O0QOQO0OQ0,OOQOQO0OQ0:TBigInteger;
begin
if OQC0QO0OQ0.O0QO0O0OQ0.BitCount=0 then begin
OC0CCO0OQ0(OCC0QO0OQ0,O00OQO0OQ0);
Exit;
end;
if OCC0QO0OQ0.O0QO0O0OQ0.BitCount=0 then begin
OC0CCO0OQ0(OQC0QO0OQ0,O00OQO0OQ0);
Exit;
end;
OC0OQO0OQ0:=nil;
O0OOQO0OQ0:=nil;
OOOOQO0OQ0:=nil;
OQOOQO0OQ0:=nil;
OCOOQO0OQ0:=nil;
O0QOQO0OQ0:=nil;
OOQOQO0OQ0:=nil;
OO0OQO0OQ0:=TBigInteger.Create(OQC0QO0OQ0.OQOO0O0OQ0);
OQ0OQO0OQ0:=TBigInteger.Create(OQC0QO0OQ0.OCOO0O0OQ0);
try
if not OO0OQO0OQ0.Equal(OCC0QO0OQ0.OQOO0O0OQ0)then begin
OC0OQO0OQ0:=OO0OQO0OQ0.Xor_(OCC0QO0OQ0.OQOO0O0OQ0);
O0OOQO0OQ0:=OQ0OQO0OQ0.Xor_(OCC0QO0OQ0.OCOO0O0OQ0);
O0QOQO0OQ0:=O0OOQO0OQ0.ModDiv_GF2m(OC0OQO0OQ0,OQ0QCO0OQ0);
OQOOQO0OQ0:=O0QOQO0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
OQOOQO0OQ0.XorSelf(O0QOQO0OQ0);
OQOOQO0OQ0.XorSelf(OC0QCO0OQ0);
FreeAndNil(O00OQO0OQ0.OQOO0O0OQ0);
O00OQO0OQ0.OQOO0O0OQ0:=OQOOQO0OQ0.Xor_(OC0OQO0OQ0);
OCOOQO0OQ0:=OO0OQO0OQ0.Xor_(O00OQO0OQ0.OQOO0O0OQ0);
OOQOQO0OQ0:=OCOOQO0OQ0;
OCOOQO0OQ0:=OCOOQO0OQ0.ModMul_GF2m(O0QOQO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OOQOQO0OQ0);
OCOOQO0OQ0.XorSelf(O00OQO0OQ0.OQOO0O0OQ0);
FreeAndNil(O00OQO0OQ0.OCOO0O0OQ0);
O00OQO0OQ0.OCOO0O0OQ0:=OCOOQO0OQ0.Xor_(OQ0OQO0OQ0);
end
else begin
if not OQ0OQO0OQ0.Equal(OCC0QO0OQ0.OCOO0O0OQ0)or(OCC0QO0OQ0.OQOO0O0OQ0.BitCount=0)then begin
OQOCCO0OQ0(O00OQO0OQ0);
Exit;
end;
O0QOQO0OQ0:=OQ0OQO0OQ0.ModDiv_GF2m(OO0OQO0OQ0,OQ0QCO0OQ0);
O0QOQO0OQ0.XorSelf(OO0OQO0OQ0);
OQOOQO0OQ0:=O0QOQO0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
OQOOQO0OQ0.XorSelf(O0QOQO0OQ0);
FreeAndNil(O00OQO0OQ0.OQOO0O0OQ0);
O00OQO0OQ0.OQOO0O0OQ0:=OQOOQO0OQ0.Xor_(OC0QCO0OQ0);
OCOOQO0OQ0:=O00OQO0OQ0.OQOO0O0OQ0.ModMul_GF2m(O0QOQO0OQ0,OQ0QCO0OQ0);
OCOOQO0OQ0.XorSelf(O00OQO0OQ0.OQOO0O0OQ0);
OOOOQO0OQ0:=OO0OQO0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
FreeAndNil(O00OQO0OQ0.OCOO0O0OQ0);
O00OQO0OQ0.OCOO0O0OQ0:=OCOOQO0OQ0.Xor_(OOOOQO0OQ0);
end;
FreeAndNil(O00OQO0OQ0.O0QO0O0OQ0);
O00OQO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(1);
finally
OO0OQO0OQ0.Free;
OQ0OQO0OQ0.Free;
OC0OQO0OQ0.Free;
O0OOQO0OQ0.Free;
OOOOQO0OQ0.Free;
OQOOQO0OQ0.Free;
OCOOQO0OQ0.Free;
O0QOQO0OQ0.Free;
OOQOQO0OQ0.Free;
end;
end;
procedure OCQ0QO0OQ0.OQQOQO0OQ0(OCQOQO0OQ0:OOOO0O0OQ0;O0COQO0OQ0:OOOO0O0OQ0);
begin
OOC0QO0OQ0(OCQOQO0OQ0,OCQOQO0OQ0,O0COQO0OQ0);
end;
procedure OCQ0QO0OQ0.OOCOQO0OQ0(OQCOQO0OQ0,OCCOQO0OQ0:OOOO0O0OQ0;O00QO00OQ0:OOOO0O0OQ0);
var
OO0QO00OQ0,OQ0QO00OQ0,OC0QO00OQ0,O0OQO00OQ0,OOOQO00OQ0,OQOQO00OQ0,OCOQO00OQ0,O0QQO00OQ0,OOQQO00OQ0,OQQQO00OQ0:TBigInteger;
begin
if OQCOQO0OQ0.O0QO0O0OQ0.BitCount=0 then begin
OC0CCO0OQ0(OCCOQO0OQ0,O00QO00OQ0);
Exit;
end;
if OCCOQO0OQ0.O0QO0O0OQ0.BitCount=0 then begin
OC0CCO0OQ0(OQCOQO0OQ0,O00QO00OQ0);
Exit;
end;
if OCCOQO0OQ0.O0QO0O0OQ0.BitCount<>1 then
raise EScError.Create(seInvalidInputArgs);
OO0QO00OQ0:=nil;
OQ0QO00OQ0:=nil;
OC0QO00OQ0:=nil;
O0OQO00OQ0:=nil;
OOOQO00OQ0:=nil;
OQOQO00OQ0:=nil;
OCOQO00OQ0:=nil;
O0QQO00OQ0:=nil;
OOQQO00OQ0:=nil;
OQQQO00OQ0:=nil;
try
OC0QO00OQ0:=OQCOQO0OQ0.O0QO0O0OQ0.ModMul_GF2m(OCCOQO0OQ0.OQOO0O0OQ0,OQ0QCO0OQ0);
OQOQO00OQ0:=OQCOQO0OQ0.OQOO0O0OQ0.Xor_(OC0QO00OQ0);
FreeAndNil(OC0QO00OQ0);
OC0QO00OQ0:=OQCOQO0OQ0.O0QO0O0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
OCOQO00OQ0:=OQCOQO0OQ0.O0QO0O0OQ0.ModMul_GF2m(OQOQO00OQ0,OQ0QCO0OQ0);
O0OQO00OQ0:=OC0QO00OQ0.ModMul_GF2m(OCCOQO0OQ0.OCOO0O0OQ0,OQ0QCO0OQ0);
OOOQO00OQ0:=OQCOQO0OQ0.OCOO0O0OQ0.Xor_(O0OQO00OQ0);
if OQOQO00OQ0.BitCount=0 then begin
if OOOQO00OQ0.BitCount=0 then
OCQQO00OQ0(OCCOQO0OQ0,O00QO00OQ0)
else
OQOCCO0OQ0(O00QO00OQ0);
Exit;
end;
OO0QO00OQ0:=TBigInteger.Create(OCCOQO0OQ0.OQOO0O0OQ0);
OQ0QO00OQ0:=TBigInteger.Create(OCCOQO0OQ0.OCOO0O0OQ0);
FreeAndNil(O00QO00OQ0.O0QO0O0OQ0);
O00QO00OQ0.O0QO0O0OQ0:=OCOQO00OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
OOQQO00OQ0:=OCOQO00OQ0.ModMul_GF2m(OOOQO00OQ0,OQ0QCO0OQ0);
if OC0QCO0OQ0.BitCount=1 then
OCOQO00OQ0.XorSelf(OC0QO00OQ0);
FreeAndNil(OC0QO00OQ0);
OC0QO00OQ0:=OQOQO00OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
O0QQO00OQ0:=OC0QO00OQ0.ModMul_GF2m(OCOQO00OQ0,OQ0QCO0OQ0);
FreeAndNil(OC0QO00OQ0);
OC0QO00OQ0:=OOOQO00OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
FreeAndNil(O00QO00OQ0.OQOO0O0OQ0);
O00QO00OQ0.OQOO0O0OQ0:=O0QQO00OQ0.Xor_(OC0QO00OQ0);
O00QO00OQ0.OQOO0O0OQ0.XorSelf(OOQQO00OQ0);
FreeAndNil(OC0QO00OQ0);
OC0QO00OQ0:=OO0QO00OQ0.ModMul_GF2m(O00QO00OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
OC0QO00OQ0.XorSelf(O00QO00OQ0.OQOO0O0OQ0);
OOQQO00OQ0.XorSelf(O00QO00OQ0.O0QO0O0OQ0);
FreeAndNil(O00QO00OQ0.OCOO0O0OQ0);
O00QO00OQ0.OCOO0O0OQ0:=OOQQO00OQ0.ModMul_GF2m(OC0QO00OQ0,OQ0QCO0OQ0);
FreeAndNil(OC0QO00OQ0);
OC0QO00OQ0:=OO0QO00OQ0.Xor_(OQ0QO00OQ0);
OQQQO00OQ0:=O00QO00OQ0.O0QO0O0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
FreeAndNil(O0OQO00OQ0);
O0OQO00OQ0:=OQQQO00OQ0.ModMul_GF2m(OC0QO00OQ0,OQ0QCO0OQ0);
O00QO00OQ0.OCOO0O0OQ0.XorSelf(O0OQO00OQ0);
finally
OO0QO00OQ0.Free;
OQ0QO00OQ0.Free;
OC0QO00OQ0.Free;
O0OQO00OQ0.Free;
OOOQO00OQ0.Free;
OQOQO00OQ0.Free;
OCOQO00OQ0.Free;
O0QQO00OQ0.Free;
OOQQO00OQ0.Free;
OQQQO00OQ0.Free;
end;
end;
procedure OCQ0QO0OQ0.OCQQO00OQ0(O0CQO00OQ0:OOOO0O0OQ0;OOCQO00OQ0:OOOO0O0OQ0);
var
OQCQO00OQ0,OCCQO00OQ0,O00CO00OQ0:TBigInteger;
begin
if O0CQO00OQ0.O0QO0O0OQ0.BitCount=0 then begin
OQOCCO0OQ0(OOCQO00OQ0);
Exit;
end;
OQCQO00OQ0:=nil;
OCCQO00OQ0:=nil;
O00CO00OQ0:=nil;
try
OQCQO00OQ0:=O0CQO00OQ0.O0QO0O0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
OCCQO00OQ0:=O0CQO00OQ0.OQOO0O0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
FreeAndNil(OOCQO00OQ0.O0QO0O0OQ0);
OOCQO00OQ0.O0QO0O0OQ0:=OQCQO00OQ0.ModMul_GF2m(OCCQO00OQ0,OQ0QCO0OQ0);
O00CO00OQ0:=OCCQO00OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
FreeAndNil(OCCQO00OQ0);
OCCQO00OQ0:=OQCQO00OQ0;
OQCQO00OQ0:=OQCQO00OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
FreeAndNil(OCCQO00OQ0);
OCCQO00OQ0:=OQCQO00OQ0.ModMul_GF2m(O0OQCO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OOCQO00OQ0.OQOO0O0OQ0);
OOCQO00OQ0.OQOO0O0OQ0:=O00CO00OQ0.Xor_(OCCQO00OQ0);
FreeAndNil(OQCQO00OQ0);
OQCQO00OQ0:=O0CQO00OQ0.OCOO0O0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
if OC0QCO0OQ0.BitCount=1 then
OQCQO00OQ0.XorSelf(OOCQO00OQ0.O0QO0O0OQ0);
OQCQO00OQ0.XorSelf(OCCQO00OQ0);
FreeAndNil(O00CO00OQ0);
O00CO00OQ0:=OOCQO00OQ0.OQOO0O0OQ0.ModMul_GF2m(OQCQO00OQ0,OQ0QCO0OQ0);
FreeAndNil(OQCQO00OQ0);
OQCQO00OQ0:=OCCQO00OQ0.ModMul_GF2m(OOCQO00OQ0.O0QO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OOCQO00OQ0.OCOO0O0OQ0);
OOCQO00OQ0.OCOO0O0OQ0:=O00CO00OQ0.Xor_(OQCQO00OQ0);
finally
OQCQO00OQ0.Free;
OCCQO00OQ0.Free;
O00CO00OQ0.Free;
end;
end;
function OCQ0QO0OQ0.O0Q0CO0OQ0(OOQ0CO0OQ0:OOOO0O0OQ0):boolean;
var
OQQ0QO0OQ0,OO0CO00OQ0,OQ0CO00OQ0:TBigInteger;
begin
Assert(OQ0QCO0OQ0<>nil);
Assert(OC0QCO0OQ0<>nil);
Assert(O0OQCO0OQ0<>nil);
Assert(OOQ0CO0OQ0.OQOO0O0OQ0<>nil);
Assert(OOQ0CO0OQ0.OCOO0O0OQ0<>nil);
OO0CO00OQ0:=nil;
OQQ0QO0OQ0:=nil;
OQ0CO00OQ0:=nil;
try
OO0CO00OQ0:=OOQ0CO0OQ0.OQOO0O0OQ0.Xor_(OC0QCO0OQ0);
OQ0CO00OQ0:=OO0CO00OQ0;
OO0CO00OQ0:=OO0CO00OQ0.ModMul_GF2m(OOQ0CO0OQ0.OQOO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OQ0CO00OQ0);
OO0CO00OQ0.XorSelf(OOQ0CO0OQ0.OCOO0O0OQ0);
OQ0CO00OQ0:=OO0CO00OQ0;
OO0CO00OQ0:=OO0CO00OQ0.ModMul_GF2m(OOQ0CO0OQ0.OQOO0O0OQ0,OQ0QCO0OQ0);
FreeAndNil(OQ0CO00OQ0);
OO0CO00OQ0.XorSelf(O0OQCO0OQ0);
OQQ0QO0OQ0:=OOQ0CO0OQ0.OCOO0O0OQ0.ModSqr_GF2m(OQ0QCO0OQ0);
OO0CO00OQ0.XorSelf(OQQ0QO0OQ0);
Result:=OO0CO00OQ0.BitCount=0;
finally
OO0CO00OQ0.Free;
OQQ0QO0OQ0.Free;
OQ0CO00OQ0.Free;
end;
end;
procedure OCQ0QO0OQ0.OOO0CO0OQ0(OQO0CO0OQ0:OOOO0O0OQ0);
var
O000QO0OQ0,OO00QO0OQ0,OC00QO0OQ0:TBigInteger;
begin
if(OQO0CO0OQ0.O0QO0O0OQ0=nil)or(OQO0CO0OQ0.O0QO0O0OQ0.BitCount=0)then
raise EScError.Create(sePointInfinitive);
if OQO0CO0OQ0.O0QO0O0OQ0.BitCount=1 then
Exit;
OO00QO0OQ0:=nil;
OC00QO0OQ0:=nil;
O000QO0OQ0:=OQO0CO0OQ0.O0QO0O0OQ0.ModInv_GF2m(OQ0QCO0OQ0);
try
OC00QO0OQ0:=OQO0CO0OQ0.OQOO0O0OQ0;
OQO0CO0OQ0.OQOO0O0OQ0:=OQO0CO0OQ0.OQOO0O0OQ0.ModMul_GF2m(O000QO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OC00QO0OQ0);
OO00QO0OQ0:=O000QO0OQ0.ModMul_GF2m(O000QO0OQ0,OQ0QCO0OQ0);
OC00QO0OQ0:=OQO0CO0OQ0.OCOO0O0OQ0;
OQO0CO0OQ0.OCOO0O0OQ0:=OQO0CO0OQ0.OCOO0O0OQ0.ModMul_GF2m(OO00QO0OQ0,OQ0QCO0OQ0);
FreeAndNil(OC00QO0OQ0);
FreeAndNil(OQO0CO0OQ0.O0QO0O0OQ0);
OQO0CO0OQ0.O0QO0O0OQ0:=TBigInteger.Create(1);
finally
O000QO0OQ0.Free;
OO00QO0OQ0.Free;
OC00QO0OQ0.Free;
end;
end;
function OCQ0QO0OQ0.OCO0CO0OQ0:boolean;
begin
Result:=True;
end;
constructor OCOCO00OQ0.Create;
begin
inherited Create;
O0QQ0O0OQ0:=32;
O0QCO00OQ0:=OC0CO00OQ0;
end;
constructor OCOCO00OQ0.Create(const OC0C0O0OQ0:TScECParameters);
begin
Create;
end;
function OCOCO00OQ0.Equals(OQOC0O0OQ0:OQOQ0O0OQ0):boolean;
begin
Result:=(ClassType=OQOC0O0OQ0.ClassType)and
(O0QQ0O0OQ0=OQOC0O0OQ0.O0QQ0O0OQ0);
end;
procedure OCOCO00OQ0.O0OC0O0OQ0(OOOC0O0OQ0:OQOQ0O0OQ0);
begin
if OOOC0O0OQ0=nil then
Exit;
inherited O0OC0O0OQ0(OOOC0O0OQ0);
end;
function OCOCO00OQ0.OCOC0O0OQ0:OO0O0O0OQ0;
begin
Result:=OQQO0O0OQ0;
end;
function OCOCO00OQ0.O0QC0O0OQ0:TPersistentClass;
begin
Result:=T32BytesField;
end;
function OCOCO00OQ0.OO0C0O0OQ0:integer;
begin
Result:=O0QQ0O0OQ0*8;
end;
procedure OCOCO00OQ0.OQCQ0O0OQ0(var OCCQ0O0OQ0:O0CO0O0OQ0;O00C0O0OQ0:IScRandom=nil);
begin
if O00C0O0OQ0=nil then
O00C0O0OQ0:=O0OOQCQ0Q0;
if O00C0O0OQ0=nil then
raise Exception.Create(SInternalError);
OCCQ0O0OQ0.O00QCO0OQ0:=T32BytesField.Create;
O00C0O0OQ0.Random(@T32BytesField(OCCQ0O0OQ0.O00QCO0OQ0).OQC00O0OQ0[0],sizeof(OO0CCC0OQ0));
OCCQ0O0OQ0.OCCO0O0OQ0:=OOQCO00OQ0(T32BytesField(OCCQ0O0OQ0.O00QCO0OQ0));
end;
function OCOCO00OQ0.OOQCO00OQ0(OQQCO00OQ0:T32BytesField):OQQO0O0OQ0;
const
OCQCO00OQ0:OO0CCC0OQ0=(9,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
begin
Result:=OQQO0O0OQ0.Create;
try
case O0QCO00OQ0 of
OC0CO00OQ0:
OQ0CCC0OQ0(Result.OCQO0O0OQ0,OQQCO00OQ0.OQC00O0OQ0,OCQCO00OQ0);
O0OCO00OQ0:
OO00CC0OQ0(OQQCO00OQ0.OQC00O0OQ0,Result.OCQO0O0OQ0);
else
raise EScError.Create(SPreHashTypeNotSupported);
end;
except
Result.Free;
raise;
end;
end;
function OCOCO00OQ0.OOQC0O0OQ0(OQQC0O0OQ0:OQ0O0O0OQ0;OCQC0O0OQ0:TObject):OQ0O0O0OQ0;
begin
if not IsClass(OQQC0O0OQ0,OQQO0O0OQ0)or not IsClass(OCQC0O0OQ0,T32BytesField)then
raise EScError.Create(seInvalidInputArgs);
Result:=OQQO0O0OQ0.Create;
try
OQ0CCC0OQ0(OQQO0O0OQ0(Result).OCQO0O0OQ0,T32BytesField(OCQC0O0OQ0).OQC00O0OQ0,OQQO0O0OQ0(OQQC0O0OQ0).OCQO0O0OQ0);
except
Result.Free;
raise;
end;
end;
function OCOCO00OQ0.O0CC0O0OQ0(const OOCC0O0OQ0:TBytes;OQCC0O0OQ0,OCCC0O0OQ0:integer):OQ0O0O0OQ0;
begin
if OCCC0O0OQ0<>O0QQ0O0OQ0 then
raise EScError.Create(seWrongECPointFormat);
Result:=OQQO0O0OQ0.Create;
try
Move(OOCC0O0OQ0[OQCC0O0OQ0],OQQO0O0OQ0(Result).OCQO0O0OQ0[0],OCCC0O0OQ0);
except
Result.Free;
raise;
end;
end;
function OCOCO00OQ0.O0000O0OQ0(OO000O0OQ0:OQ0O0O0OQ0):TBytes;
begin
if not IsClass(OO000O0OQ0,OQQO0O0OQ0)then
raise EScError.Create(seInvalidInputArgs);
SetLength(Result,O0QQ0O0OQ0);
Move(OQQO0O0OQ0(OO000O0OQ0).OCQO0O0OQ0[0],Result[0],O0QQ0O0OQ0);
end;
function OCOCO00OQ0.OQ000O0OQ0(const O0CCO00OQ0:TBytes;O0O00O0OQ0:TObject;OOO00O0OQ0:OQ0O0O0OQ0):TBytes;
begin
if not IsClass(OOO00O0OQ0,OQQO0O0OQ0)or not IsClass(O0O00O0OQ0,T32BytesField)then
raise EScError.Create(seInvalidInputArgs);
Result:=OCO0CC0OQ0(O0CCO00OQ0,T32BytesField(O0O00O0OQ0).OQC00O0OQ0,OQQO0O0OQ0(OOO00O0OQ0).OCQO0O0OQ0);
end;
function OCOCO00OQ0.OQO00O0OQ0(const OOCCO00OQ0,O0Q00O0OQ0:TBytes;OOQ00O0OQ0:OQ0O0O0OQ0):boolean;
begin
if not IsClass(OOQ00O0OQ0,OQQO0O0OQ0)then
raise EScError.Create(seInvalidInputArgs);
Result:=OO0OCC0OQ0(OOCCO00OQ0,O0Q00O0OQ0,OQQO0O0OQ0(OOQ00O0OQ0).OCQO0O0OQ0);
end;
class function OQCCO00OQ0.OCQ0O00OQ0(const O0C0O00OQ0:OC0OCOQOQ0;
const OOC0O00OQ0:string;const OQC0O00OQ0:TBytes;
OCC0O00OQ0:integer;O00OO00OQ0:integer;OO0OO00OQ0:boolean):TBytes;
var
OQ0OO00OQ0:THashAlgorithm;
OC0OO00OQ0,O0OOO00OQ0,OOOOO00OQ0,OQOOO00OQ0:TBytes;
OCOOO00OQ0,O0QOO00OQ0,OOQOO00OQ0:integer;
OQQOO00OQ0:integer;
begin
OQ0OO00OQ0:=OOOQ0C0OQ0.OOCQ0C0OQ0(O0C0O00OQ0);
try
OC0OO00OQ0:=Encoding.UTF8.GetBytes(OOC0O00OQ0);
OCOOO00OQ0:=Min(Length(OQC0O00OQ0),8);
SetLength(O0OOO00OQ0,Length(OC0OO00OQ0)+OCOOO00OQ0);
if Length(OC0OO00OQ0)>0 then
Move(OC0OO00OQ0[0],O0OOO00OQ0[0],Length(OC0OO00OQ0));
if OCOOO00OQ0>0 then
Move(OQC0O00OQ0[0],O0OOO00OQ0[Length(OC0OO00OQ0)],OCOOO00OQ0);
O0QOO00OQ0:=OQ0OO00OQ0.HashSize;
SetLength(Result,OCC0O00OQ0);
OOOOO00OQ0:=O0OOO00OQ0;
for OQQOO00OQ0:=0 to O00OO00OQ0-1 do
OOOOO00OQ0:=OQ0OO00OQ0.ComputeHash(OOOOO00OQ0);
Move(OOOOO00OQ0[0],Result[0],Min(OCC0O00OQ0,O0QOO00OQ0));
if O0QOO00OQ0<OCC0O00OQ0 then begin
SetLength(OQOOO00OQ0,Length(O0OOO00OQ0)+O0QOO00OQ0);
if Length(O0OOO00OQ0)>0 then
if OO0OO00OQ0 then
Move(O0OOO00OQ0[0],OQOOO00OQ0[0],Length(O0OOO00OQ0))
else
Move(O0OOO00OQ0[0],OQOOO00OQ0[O0QOO00OQ0],Length(O0OOO00OQ0));
OOQOO00OQ0:=O0QOO00OQ0;
while OOQOO00OQ0<OCC0O00OQ0 do begin
if OO0OO00OQ0 then
Move(OOOOO00OQ0[0],OQOOO00OQ0[Length(O0OOO00OQ0)],O0QOO00OQ0)
else
Move(OOOOO00OQ0[0],OQOOO00OQ0[0],O0QOO00OQ0);
OOOOO00OQ0:=OQOOO00OQ0;
for OQQOO00OQ0:=0 to O00OO00OQ0-1 do
OOOOO00OQ0:=OQ0OO00OQ0.ComputeHash(OOOOO00OQ0);
Move(OOOOO00OQ0[0],Result[OOQOO00OQ0],Min(OCC0O00OQ0-OOQOO00OQ0,O0QOO00OQ0));
OOQOO00OQ0:=OOQOO00OQ0+O0QOO00OQ0;
end;
end;
finally
OQ0OO00OQ0.Free;
end;
if Length(O0OOO00OQ0)>0 then
FillChar(O0OOO00OQ0[0],Length(O0OOO00OQ0),0);
if Length(OC0OO00OQ0)>0 then
FillChar(OC0OO00OQ0[0],Length(OC0OO00OQ0),0);
FillChar(OOOOO00OQ0[0],Length(OOOOO00OQ0),0);
end;
class function OQCCO00OQ0.OCQOO00OQ0(const O0COO00OQ0:string;const OOCOO00OQ0:TBytes;
OQCOO00OQ0:integer;OCCOO00OQ0:integer):TBytes;
var
O00Q000OQ0:IHashTransform;
OO0Q000OQ0,OQ0Q000OQ0:TBytes;
OC0Q000OQ0,O0OQ000OQ0,OOOQ000OQ0:integer;
OQOQ000OQ0:cardinal;
OCOQ000OQ0,O0QQ000OQ0:integer;
begin
OC0Q000OQ0:=Length(OOCOO00OQ0);
SetLength(OO0Q000OQ0,OC0Q000OQ0+4);
Buffer.BlockCopy(OOCOO00OQ0,0,OO0Q000OQ0,0,OC0Q000OQ0);
SetLength(Result,OQCOO00OQ0);
SetLength(OQ0Q000OQ0,0);
OOOQ000OQ0:=0;
O00Q000OQ0:=OOOQ0C0OQ0.OCCQ0C0OQ0(O0OOCOQOQ0,Encoding.UTF8.GetBytes(O0COO00OQ0));
OQOQ000OQ0:=1;
while OQCOO00OQ0>0 do begin
if OQCOO00OQ0>O00Q000OQ0.HashSize then
O0OQ000OQ0:=O00Q000OQ0.HashSize
else
O0OQ000OQ0:=OQCOO00OQ0;
OO0Q000OQ0[OC0Q000OQ0]:=byte(OQOQ000OQ0 shr 24);
OO0Q000OQ0[OC0Q000OQ0+1]:=byte(OQOQ000OQ0 shr 16);
OO0Q000OQ0[OC0Q000OQ0+2]:=byte(OQOQ000OQ0 shr 8);
OO0Q000OQ0[OC0Q000OQ0+3]:=byte(OQOQ000OQ0);
OQ0Q000OQ0:=O00Q000OQ0.ComputeHash(OO0Q000OQ0);
Buffer.BlockCopy(OQ0Q000OQ0,0,Result,OOOQ000OQ0,O0OQ000OQ0);
for OCOQ000OQ0:=1 to OCCOO00OQ0-1 do begin
OQ0Q000OQ0:=O00Q000OQ0.ComputeHash(OQ0Q000OQ0);
for O0QQ000OQ0:=0 to O0OQ000OQ0-1 do
Result[OOOQ000OQ0+O0QQ000OQ0]:=Result[OOOQ000OQ0+O0QQ000OQ0]xor OQ0Q000OQ0[O0QQ000OQ0];
end;
OQCOO00OQ0:=OQCOO00OQ0-O0OQ000OQ0;
OOOQ000OQ0:=OOOQ000OQ0+O0OQ000OQ0;
Inc(OQOQ000OQ0);
end;
end;
class function OQCCO00OQ0.OOQQ000OQ0(const OQQQ000OQ0:OC0OCOQOQ0;
const OCQQ000OQ0:string;const O0CQ000OQ0:TBytes;
OOCQ000OQ0:OOCQOO0OQ0;OQCQ000OQ0:integer;
OCCQ000OQ0:integer):TBytes;
var
O00C000OQ0:THashAlgorithm;
OO0C000OQ0,OQ0C000OQ0:integer;
OC0C000OQ0:byte;
O0OC000OQ0:TBytes;
OOOC000OQ0,OQOC000OQ0:TBytes;
OCOC000OQ0,O0QC000OQ0,OOQC000OQ0,OQQC000OQ0,OCQC000OQ0:integer;
O0CC000OQ0,OOCC000OQ0:integer;
OQCC000OQ0,OCCC000OQ0,O000000OQ0:TBytes;
OO00000OQ0,OQ00000OQ0,OC00000OQ0,O0O0000OQ0:TBigInteger;
OOO0000OQ0,OQO0000OQ0:integer;
begin
O00C000OQ0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OQQQ000OQ0);
try
OO0C000OQ0:=O00C000OQ0.HashSize;
if OO0C000OQ0>32 then
OQ0C000OQ0:=128
else
OQ0C000OQ0:=64;
case OOCQ000OQ0 of
OQQQOO0OQ0:
OC0C000OQ0:=1;
OCQQOO0OQ0:
OC0C000OQ0:=2;
O0CQOO0OQ0:
OC0C000OQ0:=3;
else
raise ArgumentException.Create('KeyPurpose');
end;
{$IFNDEF VER10P}
SetLength(O000000OQ0,0);
SetLength(OQCC000OQ0,0);
SetLength(OOOC000OQ0,0);
{$ENDIF}
SetLength(O0OC000OQ0,OQ0C000OQ0);
FillChar(O0OC000OQ0[0],Length(O0OC000OQ0),OC0C000OQ0);
O0QC000OQ0:=Length(O0CQ000OQ0);
OQQC000OQ0:=((O0QC000OQ0+OQ0C000OQ0-1)div OQ0C000OQ0)*OQ0C000OQ0;
OOOC000OQ0:=Encoding.BigEndianUnicode.GetBytes(OCQQ000OQ0);
OCOC000OQ0:=Length(OOOC000OQ0);
if OCOC000OQ0>0 then begin
Inc(OCOC000OQ0,2);
OOQC000OQ0:=((OCOC000OQ0+OQ0C000OQ0-1)div OQ0C000OQ0)*OQ0C000OQ0;
end
else
OOQC000OQ0:=0;
OCQC000OQ0:=OQQC000OQ0+OOQC000OQ0;
SetLength(OQOC000OQ0,OCQC000OQ0);
O0CC000OQ0:=0;
if O0QC000OQ0>0 then begin
while(O0CC000OQ0+O0QC000OQ0)<=OQQC000OQ0 do begin
Move(O0CQ000OQ0[0],OQOC000OQ0[O0CC000OQ0],O0QC000OQ0);
Inc(O0CC000OQ0,O0QC000OQ0);
end;
if OQQC000OQ0-O0CC000OQ0>0 then
Move(O0CQ000OQ0[0],OQOC000OQ0[O0CC000OQ0],OQQC000OQ0-O0CC000OQ0);
O0CC000OQ0:=OQQC000OQ0;
end;
if OCOC000OQ0>0 then begin
while(O0CC000OQ0+OCOC000OQ0)<=OCQC000OQ0 do begin
Move(OOOC000OQ0[0],OQOC000OQ0[O0CC000OQ0],Length(OOOC000OQ0));
Inc(O0CC000OQ0,OCOC000OQ0);
end;
if OCQC000OQ0-O0CC000OQ0>0 then
Move(OOOC000OQ0[0],OQOC000OQ0[O0CC000OQ0],OCQC000OQ0-O0CC000OQ0);
end;
SetLength(OCCC000OQ0,OQ0C000OQ0);
SetLength(Result,OCCQ000OQ0);
OOCC000OQ0:=0;
while True do begin
O00C000OQ0.TransformBlock(O0OC000OQ0,0,OQ0C000OQ0);
O00C000OQ0.TransformFinalBlock(OQOC000OQ0,0,OCQC000OQ0);
OQCC000OQ0:=O00C000OQ0.Hash;
O00C000OQ0.Initialize;
for OOO0000OQ0:=0 to OQCQ000OQ0-2 do
OQCC000OQ0:=O00C000OQ0.ComputeHash(OQCC000OQ0);
Move(OQCC000OQ0[0],Result[OOCC000OQ0],Min(OCCQ000OQ0,OO0C000OQ0));
if OO0C000OQ0>=OCCQ000OQ0 then
Break;
Dec(OCCQ000OQ0,OO0C000OQ0);
Inc(OOCC000OQ0,OO0C000OQ0);
O0CC000OQ0:=0;
while(O0CC000OQ0+OO0C000OQ0)<=OQ0C000OQ0 do begin
Move(OQCC000OQ0[0],OCCC000OQ0[O0CC000OQ0],OO0C000OQ0);
Inc(O0CC000OQ0,OO0C000OQ0);
end;
if OQ0C000OQ0-O0CC000OQ0>0 then
Move(OQCC000OQ0[0],OCCC000OQ0[O0CC000OQ0],OQ0C000OQ0-O0CC000OQ0);
OQ00000OQ0:=nil;
OC00000OQ0:=nil;
O0O0000OQ0:=nil;
OO00000OQ0:=TBigInteger.Create(OCCC000OQ0);
try
OQ00000OQ0:=OO00000OQ0.Add(1);
OQO0000OQ0:=0;
while OQO0000OQ0<OCQC000OQ0 do begin
FreeAndNil(OC00000OQ0);
OC00000OQ0:=TBigInteger.Create(OQOC000OQ0,OQO0000OQ0,OQ0C000OQ0);
FreeAndNil(O0O0000OQ0);
O0O0000OQ0:=OC00000OQ0.Add(OQ00000OQ0);
O000000OQ0:=O0O0000OQ0.GetBytes;
if Length(O000000OQ0)>OQ0C000OQ0 then
Move(O000000OQ0[1],OQOC000OQ0[OQO0000OQ0],OQ0C000OQ0)
else
if Length(O000000OQ0)<OQ0C000OQ0 then begin
FillChar(OQOC000OQ0[OQO0000OQ0],OQ0C000OQ0-Length(O000000OQ0),0);
Move(O000000OQ0[0],OQOC000OQ0[OQO0000OQ0+OQ0C000OQ0-Length(O000000OQ0)],Length(O000000OQ0));
end
else
Move(O000000OQ0[0],OQOC000OQ0[OQO0000OQ0],OQ0C000OQ0);
Inc(OQO0000OQ0,OQ0C000OQ0);
end;
finally
OO00000OQ0.Free;
OQ00000OQ0.Free;
OC00000OQ0.Free;
O0O0000OQ0.Free;
end;
end;
finally
O00C000OQ0.Free;
end;
if Length(OOOC000OQ0)>0 then
FillChar(OOOC000OQ0[0],Length(OOOC000OQ0),0);
if Length(OQOC000OQ0)>0 then
FillChar(OQOC000OQ0[0],Length(OQOC000OQ0),0);
end;
class function OQCCO00OQ0.OCCCO00OQ0(const O000O00OQ0,OO00O00OQ0:TBytes):TBytes;
const
OQ00O00OQ0:array[0..31]of byte=
($63,$79,$78,$4F,$6D,$6F,$72,$68,$63,$69,$74,$61,$77,$6F,$6C,$42,
$68,$73,$69,$66,$74,$61,$77,$53,$61,$6E,$79,$44,$65,$74,$69,$6D);
var
OC00O00OQ0:TCipher_BlowfishLE;
O0O0O00OQ0:integer;
begin
OC00O00OQ0:=TCipher_BlowfishLE.Create;
try
OC00O00OQ0.Mode:=cmECB;
OC00O00OQ0.InitEx(O000O00OQ0,OO00O00OQ0);
for O0O0O00OQ0:=1 to 64 do begin
OC00O00OQ0.InitEx(OO00O00OQ0);
OC00O00OQ0.InitEx(O000O00OQ0);
end;
SetLength(Result,Length(OQ00O00OQ0));
Move(OQ00O00OQ0[0],Result[0],Length(OQ00O00OQ0));
for O0O0O00OQ0:=1 to 64 do
OC00O00OQ0.EncodeBuffer(@Result[0],0,Length(Result),@Result[0],0);
finally
OC00O00OQ0.Free;
end;
end;
class function OQCCO00OQ0.OOO0O00OQ0(const OQO0O00OQ0,OCO0O00OQ0:TBytes;O0Q0O00OQ0:integer):TBytes;
var
OOQ0O00OQ0:THashAlgorithm;
OQQ0O00OQ0:array[0..3]of byte;
begin
OOQ0O00OQ0:=THash_SHA2_512.Create;
try
if O0Q0O00OQ0<>0 then begin
OOQ0O00OQ0.TransformBlock(OCO0O00OQ0,0,Length(OCO0O00OQ0));
PutIntBE(O0Q0O00OQ0,TValueArr(@OQQ0O00OQ0),0);
OOQ0O00OQ0.TransformFinalBlock(TValueArr(@OQQ0O00OQ0),4);
end
else
OOQ0O00OQ0.ComputeHash(OCO0O00OQ0);
Result:=OCCCO00OQ0(OQO0O00OQ0,OOQ0O00OQ0.Hash);
finally
OOQ0O00OQ0.Free;
end;
end;
class function OQCCO00OQ0.OCO0000OQ0(const O0Q0000OQ0:string;const OOQ0000OQ0:TBytes;OQQ0000OQ0:integer;OCQ0000OQ0:integer):TBytes;
var
O0C0000OQ0:THashAlgorithm;
OOC0000OQ0,OQC0000OQ0,OCC0000OQ0,O00O000OQ0:TBytes;
OO0O000OQ0,OQ0O000OQ0,OC0O000OQ0:integer;
O0OO000OQ0,OOOO000OQ0:integer;
begin
O0C0000OQ0:=THash_SHA2_512.Create;
try
O0C0000OQ0.ComputeHash(Encoding.UTF8.GetBytes(O0Q0000OQ0));
SetLength(OOC0000OQ0,Length(O0C0000OQ0.Hash));
Buffer.BlockCopy(O0C0000OQ0.Hash,0,OOC0000OQ0,0,Length(O0C0000OQ0.Hash));
finally
O0C0000OQ0.Free;
end;
SetLength(Result,OCQ0000OQ0);
SetLength(O00O000OQ0,0);
SetLength(OCC0000OQ0,0);
SetLength(OQC0000OQ0,32);
OO0O000OQ0:=(OCQ0000OQ0+31)div 32;
for OQ0O000OQ0:=0 to OO0O000OQ0-1 do begin
FillChar(OQC0000OQ0[0],32,0);
OCC0000OQ0:=OOQ0000OQ0;
for OC0O000OQ0:=0 to OQQ0000OQ0-1 do begin
if OC0O000OQ0=0 then
O00O000OQ0:=OOO0O00OQ0(OOC0000OQ0,OCC0000OQ0,OQ0O000OQ0+1)
else
O00O000OQ0:=OOO0O00OQ0(OOC0000OQ0,OCC0000OQ0,0);
OCC0000OQ0:=O00O000OQ0;
for O0OO000OQ0:=0 to 31 do
OQC0000OQ0[O0OO000OQ0]:=OQC0000OQ0[O0OO000OQ0]xor O00O000OQ0[O0OO000OQ0];
end;
O0OO000OQ0:=OQ0O000OQ0;
OOOO000OQ0:=0;
while O0OO000OQ0<OCQ0000OQ0 do begin
Result[O0OO000OQ0]:=OQC0000OQ0[OOOO000OQ0];
Inc(O0OO000OQ0,OO0O000OQ0);
Inc(OOOO000OQ0);
end
end;
FillChar(OOC0000OQ0[0],Length(OOC0000OQ0),0);
end;
class function OQCCO00OQ0.OQOO000OQ0(const OCOO000OQ0:string;
const O0QO000OQ0:TBytes;const OOQO000OQ0:string):TSymmetricAlgorithm;
var
OQQO000OQ0:OQOCCQOOQ0;
OCQO000OQ0,O0CO000OQ0,OOCO000OQ0:TBytes;
OQCO000OQ0:integer;
OCCO000OQ0:OCCCCOQOQ0;
O00QC00OQ0:OOQ0COQOQ0;
OO0QC00OQ0:TCipherMode;
OQ0QC00OQ0,OC0QC00OQ0:integer;
O0OQC00OQ0:OC0OCOQOQ0;
begin
Result:=nil;
SetLength(OCQO000OQ0,0);
SetLength(O0CO000OQ0,0);
SetLength(OOCO000OQ0,0);
OQQO000OQ0:=OQOCCQOOQ0.Create;
try
if OCOO000OQ0=OID_PBES2 then begin
if not OQQO000OQ0.OOO0QQOOQ0(O0CCCCOOQ0,O0QO000OQ0)then
Exit;
O0CO000OQ0:=OQQO000OQ0['Salt'].OQOOOQOOQ0;
OQCO000OQ0:=OQQO000OQ0['Iters'].OQQOOQOOQ0;
OOCO000OQ0:=OQQO000OQ0['IV'].OQOOOQOOQ0;
OCCO000OQ0:=OOOQ0C0OQ0.OOCQCC0OQ0(OQQO000OQ0['Algo'].O0COOQOOQ0);
OCQO000OQ0:=OCQOO00OQ0(OOQO000OQ0,O0CO000OQ0,OOOQ0C0OQ0.OOOC0C0OQ0(OCCO000OQ0),OQCO000OQ0);
Result:=OOOQ0C0OQ0.OQOQ0C0OQ0(OCCO000OQ0,OCQO000OQ0,OOCO000OQ0);
end
else
if Copy(OCOO000OQ0,1,Length(OID_PKCS5))=OID_PKCS5 then begin
if OCOO000OQ0=OID_pbeWithMD2AndDES_CBC then begin
O0OQC00OQ0:=OQ0OCOQOQ0;
O00QC00OQ0:=O000COQOQ0;
end
else
if OCOO000OQ0=OID_pbeWithMD2AndRC2_CBC then begin
O0OQC00OQ0:=OQ0OCOQOQ0;
O00QC00OQ0:=OCO0COQOQ0;
end
else
if OCOO000OQ0=OID_pbeWithMD5AndDES_CBC then begin
O0OQC00OQ0:=O00OCOQOQ0;
O00QC00OQ0:=O000COQOQ0;
end
else
if OCOO000OQ0=OID_pbeWithMD5AndRC2_CBC then begin
O0OQC00OQ0:=O00OCOQOQ0;
O00QC00OQ0:=OCO0COQOQ0;
end
else
if OCOO000OQ0=OID_pbeWithSHA1AndDES_CBC then begin
O0OQC00OQ0:=OCQ0COQOQ0;
O00QC00OQ0:=O000COQOQ0;
end
else
if OCOO000OQ0=OID_pbeWithSHA1AndRC2_CBC then begin
O0OQC00OQ0:=OCQ0COQOQ0;
O00QC00OQ0:=OCO0COQOQ0;
end
else
Exit;
if not OQQO000OQ0.OOO0QQOOQ0(OOCCCCOOQ0,O0QO000OQ0)then
Exit;
O0CO000OQ0:=OQQO000OQ0['Salt'].OQOOOQOOQ0;
OQCO000OQ0:=OQQO000OQ0['Iters'].OQQOOQOOQ0;
OCQO000OQ0:=OCQ0O00OQ0(O0OQC00OQ0,OOQO000OQ0,O0CO000OQ0,16,OQCO000OQ0,False);
SetLength(OOCO000OQ0,8);
Move(OCQO000OQ0[8],OOCO000OQ0[0],8);
SetLength(OCQO000OQ0,8);
Result:=OOOQ0C0OQ0.OQQQ0C0OQ0(O00QC00OQ0,cmCBC);
Result.Key:=OCQO000OQ0;
Result.IV:=OOCO000OQ0;
end
else
if Copy(OCOO000OQ0,1,Length(OID_PKCS12_PBE_IDS))=OID_PKCS12_PBE_IDS then begin
if OCOO000OQ0=OID_pbeWithSHAAnd128BitRC4 then begin
O00QC00OQ0:=O0Q0COQOQ0;
OO0QC00OQ0:=cmECB;
OQ0QC00OQ0:=16;
OC0QC00OQ0:=0;
end
else
if OCOO000OQ0=OID_pbeWithSHAAnd40BitRC4 then begin
O00QC00OQ0:=O0Q0COQOQ0;
OO0QC00OQ0:=cmECB;
OQ0QC00OQ0:=5;
OC0QC00OQ0:=0;
end
else
if OCOO000OQ0=OID_pbeWithSHAAnd3KeyTripleDES_CBC then begin
O00QC00OQ0:=OO00COQOQ0;
OO0QC00OQ0:=cmCBC;
OQ0QC00OQ0:=24;
OC0QC00OQ0:=8;
end
else
if OCOO000OQ0=OID_pbeWithSHAAnd2KeyTripleDES_CBC then begin
O00QC00OQ0:=OO00COQOQ0;
OO0QC00OQ0:=cmCBC;
OQ0QC00OQ0:=16;
OC0QC00OQ0:=8;
end
else
if OCOO000OQ0=OID_pbeWithSHAAnd128BitRC2_CBC then begin
O00QC00OQ0:=OCO0COQOQ0;
OO0QC00OQ0:=cmCBC;
OQ0QC00OQ0:=16;
OC0QC00OQ0:=8;
end
else
if OCOO000OQ0=OID_pbeWithSHAAnd40BitRC2_CBC then begin
O00QC00OQ0:=OCO0COQOQ0;
OO0QC00OQ0:=cmCBC;
OQ0QC00OQ0:=5;
OC0QC00OQ0:=8;
end
else
Exit;
if not OQQO000OQ0.OOO0QQOOQ0(OQCCCCOOQ0,O0QO000OQ0)then
Exit;
O0CO000OQ0:=OQQO000OQ0['Salt'].OQOOOQOOQ0;
OQCO000OQ0:=OQQO000OQ0['Iters'].OQQOOQOOQ0;
OCQO000OQ0:=OOQQ000OQ0(OCQ0COQOQ0,OOQO000OQ0,O0CO000OQ0,OQQQOO0OQ0,OQCO000OQ0,OQ0QC00OQ0);
if OC0QC00OQ0>0 then
OOCO000OQ0:=OOQQ000OQ0(OCQ0COQOQ0,OOQO000OQ0,O0CO000OQ0,OCQQOO0OQ0,OQCO000OQ0,OC0QC00OQ0);
Result:=OOOQ0C0OQ0.OQQQ0C0OQ0(O00QC00OQ0,OO0QC00OQ0);
Result.Key:=OCQO000OQ0;
Result.IV:=OOCO000OQ0;
end;
if Length(OCQO000OQ0)>0 then
FillChar(OCQO000OQ0[0],Length(OCQO000OQ0),0);
finally
OQQO000OQ0.Free;
end;
end;
procedure O0CCOQQ0Q0(OOCCOQQ0Q0:TStream;const OQCCOQQ0Q0:TBytes;OCCCOQQ0Q0:integer;O000OQQ0Q0:Boolean);
procedure OO00OQQ0Q0(const OQ00OQQ0Q0:TBytes;OC00OQQ0Q0,O0O0OQQ0Q0:integer);
begin
if(O0O0OQQ0Q0<>0)and(OOCCOQQ0Q0.Write(OQ00OQQ0Q0[OC00OQQ0Q0],O0O0OQQ0Q0)<>O0O0OQQ0Q0)then
raise EWriteError.Create('Stream write error');
end;
const
OOO0OQQ0Q0:byte=10;
OQO0OQQ0Q0:byte=92;
var
OCO0OQQ0Q0:integer;
begin
OCO0OQQ0Q0:=0;
while OCO0OQQ0Q0<Length(OQCCOQQ0Q0)do begin
if OCCCOQQ0Q0>=(Length(OQCCOQQ0Q0)-OCO0OQQ0Q0)then begin
OO00OQQ0Q0(OQCCOQQ0Q0,OCO0OQQ0Q0,Length(OQCCOQQ0Q0)-OCO0OQQ0Q0);
end
else
if O000OQQ0Q0 then begin
OO00OQQ0Q0(OQCCOQQ0Q0,OCO0OQQ0Q0,OCCCOQQ0Q0-1);
OOCCOQQ0Q0.WriteBuffer(OQO0OQQ0Q0,1);
Dec(OCO0OQQ0Q0);
end
else begin
OO00OQQ0Q0(OQCCOQQ0Q0,OCO0OQQ0Q0,OCCCOQQ0Q0);
end;
OOCCOQQ0Q0.WriteBuffer(OOO0OQQ0Q0,1);
OCO0OQQ0Q0:=OCO0OQQ0Q0+OCCCOQQ0Q0;
end;
end;
constructor OO0OCQC0Q0.Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);
begin
inherited Create(OQCQOCC0Q0);
O0OOCQC0Q0:=OOQQOOOOQ0.Create;
OOOOCQC0Q0:=OOCCOOOOQ0.Create;
OQ0OCQC0Q0:=TList.Create;
OC0OCQC0Q0:=OOOQQOQOQ0;
end;
destructor OO0OCQC0Q0.Destroy;
begin
O0OOCQC0Q0.Free;
OOOOCQC0Q0.Free;
inherited;
OQ0OCQC0Q0.Free;
end;
procedure OO0OCQC0Q0.OOQOCQC0Q0;
begin
raise EScError.Create(seBrokenKey);
end;
procedure OO0OCQC0Q0.OQQOCQC0Q0;
begin
if not OOCOQ00OQ0 then
OOQOCQC0Q0;
end;
procedure OO0OCQC0Q0.OOQCC0C0Q0(OQQCC0C0Q0:TObject);
begin
if IsClass(OQQCC0C0Q0,O00O0CQ0Q0)or IsClass(OQQCC0C0Q0,TScCertificate)then
OQ0OCQC0Q0.Add(OQQCC0C0Q0);
end;
procedure OO0OCQC0Q0.OCQCC0C0Q0(O0CCC0C0Q0:TObject);
begin
OQ0OCQC0Q0.Remove(O0CCC0C0Q0);
end;
procedure OO0OCQC0Q0.OQOQOCC0Q0;
var
O0C0C0C0Q0:TObject;
OOC0C0C0Q0:integer;
begin
inherited;
for OOC0C0C0Q0:=0 to OQ0OCQC0Q0.Count-1 do begin
O0C0C0C0Q0:=OQ0OCQC0Q0[OOC0C0C0Q0];
if IsClass(O0C0C0C0Q0,O00O0CQ0Q0)then
O00O0CQ0Q0(O0C0C0C0Q0).OQOQOCC0Q0
else
if IsClass(O0C0C0C0Q0,TScCertificate)then
TScCertificate(O0C0C0C0Q0).O0OCOQC0Q0;
end;
end;
procedure OO0OCQC0Q0.OOQQOCC0Q0;
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
FreeAndNil(OQOCC0C0Q0.OC0COO0OQ0);
FreeAndNil(OQOCC0C0Q0.O0OCOO0OQ0);
FreeAndNil(OQOCC0C0Q0.OOOCOO0OQ0);
FreeAndNil(OQOCC0C0Q0.OQOCOO0OQ0);
FreeAndNil(OQOCC0C0Q0.OCOCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OOQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OQQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OCQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.O0CCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OOCCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OQCCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OCCCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.O000OO0OQ0);
FreeAndNil(O0QCC0C0Q0.OQCO0O0OQ0);
FreeAndNil(O0QCC0C0Q0.OCCO0O0OQ0);
FreeAndNil(O0QCC0C0Q0.O00QCO0OQ0);
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
procedure OO0OCQC0Q0.OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);
procedure OQCCC0C0Q0(const OCCCC0C0Q0:OQ0COO0OQ0);
begin
if OCCCC0C0Q0.O0OCOO0OQ0<>nil then
OQOCC0C0Q0.O0OCOO0OQ0:=TBigInteger.Create(OCCCC0C0Q0.O0OCOO0OQ0);
if OCCCC0C0Q0.OOOCOO0OQ0<>nil then
OQOCC0C0Q0.OOOCOO0OQ0:=TBigInteger.Create(OCCCC0C0Q0.OOOCOO0OQ0);
if OCCCC0C0Q0.OQOCOO0OQ0<>nil then
OQOCC0C0Q0.OQOCOO0OQ0:=TBigInteger.Create(OCCCC0C0Q0.OQOCOO0OQ0);
if OCCCC0C0Q0.OCOCOO0OQ0<>nil then
OQOCC0C0Q0.OCOCOO0OQ0:=TBigInteger.Create(OCCCC0C0Q0.OCOCOO0OQ0);
if OCCCC0C0Q0.OC0COO0OQ0<>nil then
OQOCC0C0Q0.OC0COO0OQ0:=TBigInteger.Create(OCCCC0C0Q0.OC0COO0OQ0);
end;
procedure O000C0C0Q0(const OO00C0C0Q0:O0QCOO0OQ0);
begin
if OO00C0C0Q0.OCCCOO0OQ0<>nil then
OCOCC0C0Q0.OCCCOO0OQ0:=TBigInteger.Create(OO00C0C0Q0.OCCCOO0OQ0);
if OO00C0C0Q0.O000OO0OQ0<>nil then
OCOCC0C0Q0.O000OO0OQ0:=TBigInteger.Create(OO00C0C0Q0.O000OO0OQ0);
if OO00C0C0Q0.OOQCOO0OQ0<>nil then
OCOCC0C0Q0.OOQCOO0OQ0:=TBigInteger.Create(OO00C0C0Q0.OOQCOO0OQ0);
if OO00C0C0Q0.OQQCOO0OQ0<>nil then
OCOCC0C0Q0.OQQCOO0OQ0:=TBigInteger.Create(OO00C0C0Q0.OQQCOO0OQ0);
if OO00C0C0Q0.OCQCOO0OQ0<>nil then
OCOCC0C0Q0.OCQCOO0OQ0:=TBigInteger.Create(OO00C0C0Q0.OCQCOO0OQ0);
if OO00C0C0Q0.O0CCOO0OQ0<>nil then
OCOCC0C0Q0.O0CCOO0OQ0:=TBigInteger.Create(OO00C0C0Q0.O0CCOO0OQ0);
if OO00C0C0Q0.OOCCOO0OQ0<>nil then
OCOCC0C0Q0.OOCCOO0OQ0:=TBigInteger.Create(OO00C0C0Q0.OOCCOO0OQ0);
if OO00C0C0Q0.OQCCOO0OQ0<>nil then
OCOCC0C0Q0.OQCCOO0OQ0:=TBigInteger.Create(OO00C0C0Q0.OQCCOO0OQ0);
end;
procedure OQ00C0C0Q0(const OC00C0C0Q0:O0CO0O0OQ0);
begin
O0QCC0C0Q0.OOCO0O0OQ0:=OC00C0C0Q0.OOCO0O0OQ0;
if OC00C0C0Q0.OQCO0O0OQ0<>nil then begin
O0QCC0C0Q0.OQCO0O0OQ0:=OOC00O0OQ0(OC00C0C0Q0.OQCO0O0OQ0.ClassType).Create;
O0QCC0C0Q0.OQCO0O0OQ0.O0OC0O0OQ0(OC00C0C0Q0.OQCO0O0OQ0);
if OC00C0C0Q0.OCCO0O0OQ0<>nil then begin
O0QCC0C0Q0.OCCO0O0OQ0:=O0QCC0C0Q0.OQCO0O0OQ0.OCOC0O0OQ0.Create;
O0QCC0C0Q0.OCCO0O0OQ0.OC0O0O0OQ0(OC00C0C0Q0.OCCO0O0OQ0);
end;
if OC00C0C0Q0.O00QCO0OQ0<>nil then begin
O0QCC0C0Q0.O00QCO0OQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0QC0O0OQ0.Create;
O0QCC0C0Q0.O00QCO0OQ0.Assign(OC00C0C0Q0.O00QCO0OQ0);
end;
end;
end;
begin
if not IsClass(O0QQOCC0Q0,OO0OCQC0Q0)then
raise EScError.CreateFmt(SInvalidObjectClass,[OO0OCQC0Q0.ClassName,O0QQOCC0Q0.ClassName],seInvalidObjectClass);
OOQQOCC0Q0;
OC0OCQC0Q0:=OO0OCQC0Q0(O0QQOCC0Q0).OC0OCQC0Q0;
case OC0OCQC0Q0 of
OOOQQOQOQ0:
O000C0C0Q0(OO0OCQC0Q0(O0QQOCC0Q0).OCOCC0C0Q0);
O0OQQOQOQ0:
OQCCC0C0Q0(OO0OCQC0Q0(O0QQOCC0Q0).OQOCC0C0Q0);
OQOQQOQOQ0:
OQ00C0C0Q0(OO0OCQC0Q0(O0QQOCC0Q0).O0QCC0C0Q0);
else
Assert(False);
end;
OOCOQ00OQ0:=O0QQOCC0Q0.OOCOQ00OQ0;
end;
procedure OO0OCQC0Q0.OC00QQC0Q0(const O0O0QQC0Q0:integer;OOO0QQC0Q0:IScRandom);
var
OQO0QQC0Q0,OCO0QQC0Q0:TBigInteger;
O0Q0QQC0Q0,OOQ0QQC0Q0,OQQ0QQC0Q0,OCQ0QQC0Q0,O0C0QQC0Q0,OOC0QQC0Q0:TBigInteger;
begin
if OOO0QQC0Q0=nil then
OOO0QQC0Q0:=O0OOQCQ0Q0;
if OOO0QQC0Q0=nil then
raise Exception.Create(SInternalError);
OOQ0QQC0Q0:=nil;
OQQ0QQC0Q0:=nil;
OCO0QQC0Q0:=nil;
OCQ0QQC0Q0:=nil;
O0C0QQC0Q0:=nil;
OOC0QQC0Q0:=nil;
OQO0QQC0Q0:=TBigInteger.Create(1);
O0Q0QQC0Q0:=TBigInteger.Create(65537);
try
while True do begin
while True do begin
FreeAndNil(OOQ0QQC0Q0);
FreeAndNil(OQQ0QQC0Q0);
OOQ0QQC0Q0:=TBigInteger.GenPseudoPrime(O0O0QQC0Q0 shr 1,64,OOO0QQC0Q0);
OQQ0QQC0Q0:=TBigInteger.GenPseudoPrime(O0O0QQC0Q0 shr 1,64,OOO0QQC0Q0);
FreeAndNil(OCO0QQC0Q0);
OCO0QQC0Q0:=OOQ0QQC0Q0.gcd(OQQ0QQC0Q0);
if OCO0QQC0Q0.Equal(OQO0QQC0Q0)then
Break;
end;
FreeAndNil(OCQ0QQC0Q0);
FreeAndNil(O0C0QQC0Q0);
FreeAndNil(OOC0QQC0Q0);
OCQ0QQC0Q0:=OOQ0QQC0Q0.Minus(OQO0QQC0Q0);
O0C0QQC0Q0:=OQQ0QQC0Q0.Minus(OQO0QQC0Q0);
OOC0QQC0Q0:=OCQ0QQC0Q0.Mul(O0C0QQC0Q0);
FreeAndNil(OCO0QQC0Q0);
OCO0QQC0Q0:=O0Q0QQC0Q0.gcd(OOC0QQC0Q0);
if OCO0QQC0Q0.Equal(OQO0QQC0Q0)then
break;
end;
OCOCC0C0Q0.OCCCOO0OQ0:=TBigInteger.Create(O0Q0QQC0Q0);
OCOCC0C0Q0.O000OO0OQ0:=OOQ0QQC0Q0.Mul(OQQ0QQC0Q0);
OCOCC0C0Q0.OOQCOO0OQ0:=O0Q0QQC0Q0.ModInverse(OOC0QQC0Q0);
OCOCC0C0Q0.O0CCOO0OQ0:=OQQ0QQC0Q0.ModInverse(OOQ0QQC0Q0);
OCOCC0C0Q0.OOCCOO0OQ0:=OCOCC0C0Q0.OOQCOO0OQ0.Mod_(OCQ0QQC0Q0);
OCOCC0C0Q0.OQCCOO0OQ0:=OCOCC0C0Q0.OOQCOO0OQ0.Mod_(O0C0QQC0Q0);
OCOCC0C0Q0.OQQCOO0OQ0:=OOQ0QQC0Q0;
OOQ0QQC0Q0:=nil;
OCOCC0C0Q0.OCQCOO0OQ0:=OQQ0QQC0Q0;
OQQ0QQC0Q0:=nil;
OC0OCQC0Q0:=OOOQQOQOQ0;
OOCOQ00OQ0:=True;
finally
OQO0QQC0Q0.Free;
OOQ0QQC0Q0.Free;
OQQ0QQC0Q0.Free;
OCO0QQC0Q0.Free;
OCQ0QQC0Q0.Free;
O0C0QQC0Q0.Free;
OOC0QQC0Q0.Free;
O0Q0QQC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OCC0QQC0Q0;
var
O00OQQC0Q0:TBigInteger;
OO0OQQC0Q0,OQ0OQQC0Q0:TBigInteger;
OC0OQQC0Q0,O0OOQQC0Q0:TBigInteger;
begin
OC0OQQC0Q0:=OCOCC0C0Q0.OCQCOO0OQ0.ModInverse(OCOCC0C0Q0.OQQCOO0OQ0);
try
if not OC0OQQC0Q0.Equal(OCOCC0C0Q0.O0CCOO0OQ0)then begin
OC0OQQC0Q0.Free;
OC0OQQC0Q0:=OCOCC0C0Q0.OQQCOO0OQ0.ModInverse(OCOCC0C0Q0.OCQCOO0OQ0);
if not OC0OQQC0Q0.Equal(OCOCC0C0Q0.O0CCOO0OQ0)then
OOQOCQC0Q0;
O0OOQQC0Q0:=OCOCC0C0Q0.OCQCOO0OQ0;
OCOCC0C0Q0.OCQCOO0OQ0:=OCOCC0C0Q0.OQQCOO0OQ0;
OCOCC0C0Q0.OQQCOO0OQ0:=O0OOQQC0Q0;
end;
finally
OC0OQQC0Q0.Free;
end;
OO0OQQC0Q0:=nil;
OQ0OQQC0Q0:=nil;
O00OQQC0Q0:=TBigInteger.Create(1);
try
OO0OQQC0Q0:=OCOCC0C0Q0.OQQCOO0OQ0.Minus(O00OQQC0Q0);
OQ0OQQC0Q0:=OCOCC0C0Q0.OCQCOO0OQ0.Minus(O00OQQC0Q0);
OCOCC0C0Q0.OOCCOO0OQ0:=OCOCC0C0Q0.OOQCOO0OQ0.Mod_(OO0OQQC0Q0);
OCOCC0C0Q0.OQCCOO0OQ0:=OCOCC0C0Q0.OOQCOO0OQ0.Mod_(OQ0OQQC0Q0);
finally
O00OQQC0Q0.Free;
OO0OQQC0Q0.Free;
OQ0OQQC0Q0.Free;
end;
end;
class procedure OO0OCQC0Q0.OCQOCQC0Q0(O0COCQC0Q0,OOCOCQC0Q0:integer;
OQCOCQC0Q0:IScRandom;var OCCOCQC0Q0,O00QQQC0Q0:TBigInteger);
var
OO0QQQC0Q0,OQ0QQQC0Q0,OC0QQQC0Q0,O0OQQQC0Q0,OOOQQQC0Q0,OQOQQQC0Q0:TBigInteger;
OCOQQQC0Q0:OOQQOQQ0Q0;
O0QQQQC0Q0,OOQQQQC0Q0,OQQQQQC0Q0:array of Int64;
OCQQQQC0Q0,O0CQQQC0Q0:Int64;
OOCQQQC0Q0:cardinal;
OQCQQQC0Q0:boolean;
OCCQQQC0Q0,O00CQQC0Q0,OO0CQQC0Q0:integer;
begin
OCOQQQC0Q0:=OOQQOQQ0Q0.Create(16000);
try
OOCQQQC0Q0:=OCOQQQC0Q0.OC0COQQ0Q0-1;
SetLength(OQQQQQC0Q0,OOCQQQC0Q0);
SetLength(O0QQQQC0Q0,OOCQQQC0Q0);
SetLength(OOQQQQC0Q0,OOCQQQC0Q0);
OCCQQQC0Q0:=0;
OO0CQQC0Q0:=2;
while OO0CQQC0Q0<>0 do begin
OQQQQQC0Q0[OCCQQQC0Q0]:=OO0CQQC0Q0;
OO0CQQC0Q0:=OCOQQQC0Q0.O0QCOQQ0Q0(OO0CQQC0Q0);
Inc(OCCQQQC0Q0);
end;
finally
OCOQQQC0Q0.Free;
end;
OQ0QQQC0Q0:=nil;
OC0QQQC0Q0:=nil;
O0OQQQC0Q0:=nil;
OO0QQQC0Q0:=TBigInteger.Create(1);
try
O00QQQC0Q0:=TBigInteger.GenPseudoPrime(OOCOCQC0Q0,50,OQCOCQC0Q0);
for OCCQQQC0Q0:=0 to OOCQQQC0Q0-1 do begin
OOOQQQC0Q0:=O00QQQC0Q0.Mod_(OQQQQQC0Q0[OCCQQQC0Q0]);
try
O0QQQQC0Q0[OCCQQQC0Q0]:=({$IFDEF VER25P}Int64{$ENDIF}(OOOQQQC0Q0.LongValue)*2)mod OQQQQQC0Q0[OCCQQQC0Q0];
finally
OOOQQQC0Q0.Free;
end;
end;
while True do begin
OQ0QQQC0Q0:=TBigInteger.Create;
OQ0QQQC0Q0.GenRandomBits(O0COCQC0Q0,OQCOCQC0Q0);
OQ0QQQC0Q0.SetBit(O0COCQC0Q0-1);
OC0QQQC0Q0:=O00QQQC0Q0.Shl_(1);
O0OQQQC0Q0:=OQ0QQQC0Q0.Mod_(OC0QQQC0Q0);
if not OQ0QQQC0Q0.Equal(O0OQQQC0Q0)then begin
OQOQQQC0Q0:=OQ0QQQC0Q0;
OQ0QQQC0Q0:=OQ0QQQC0Q0.Minus(O0OQQQC0Q0);
OQOQQQC0Q0.Free;
end;
OQOQQQC0Q0:=OQ0QQQC0Q0;
OQ0QQQC0Q0:=OQ0QQQC0Q0.Add(OO0QQQC0Q0);
OQOQQQC0Q0.Free;
FreeAndNil(OC0QQQC0Q0);
FreeAndNil(O0OQQQC0Q0);
if OQ0QQQC0Q0.BitCount<=(O0COCQC0Q0-1)then
Continue;
for O00CQQC0Q0:=0 to OOCQQQC0Q0-1 do begin
OOOQQQC0Q0:=OQ0QQQC0Q0.Mod_(OQQQQQC0Q0[O00CQQC0Q0]);
try
OOQQQQC0Q0[O00CQQC0Q0]:=OOOQQQC0Q0.LongValue;
finally
OOOQQQC0Q0.Free;
end;
end;
O0OQQQC0Q0:=O00QQQC0Q0.Shl_(1);
OCCQQQC0Q0:=0;
while OCCQQQC0Q0<(1 shl 24)do begin
OQCQQQC0Q0:=True;
for O00CQQC0Q0:=1 to OOCQQQC0Q0-1 do begin
OCQQQQC0Q0:=OQQQQQC0Q0[O00CQQC0Q0];
O0CQQQC0Q0:=OOQQQQC0Q0[O00CQQC0Q0];
if O0CQQQC0Q0>=OCQQQQC0Q0 then
O0CQQQC0Q0:=O0CQQQC0Q0-OCQQQQC0Q0;
if O0CQQQC0Q0=0 then
OQCQQQC0Q0:=False;
OOQQQQC0Q0[O00CQQC0Q0]:=O0CQQQC0Q0+O0QQQQC0Q0[O00CQQC0Q0];
end;
if not OQCQQQC0Q0 then begin
Inc(OCCQQQC0Q0);
Continue;
end;
OC0QQQC0Q0:=O0OQQQC0Q0.Mul(OCCQQQC0Q0);
FreeAndNil(OCCOCQC0Q0);
OCCOCQC0Q0:=OQ0QQQC0Q0.Add(OC0QQQC0Q0);
FreeAndNil(OC0QQQC0Q0);
if OCCOCQC0Q0.BitCount>O0COCQC0Q0 then begin
Inc(OCCQQQC0Q0);
Continue;
end;
if OCCOCQC0Q0.IsProbablePrime(50)then
break;
Inc(OCCQQQC0Q0);
end;
FreeAndNil(O0OQQQC0Q0);
FreeAndNil(OQ0QQQC0Q0);
if OCCQQQC0Q0<(1 shl 24)then
break;
end;
finally
OO0QQQC0Q0.Free;
OQ0QQQC0Q0.Free;
OC0QQQC0Q0.Free;
O0OQQQC0Q0.Free;
end;
end;
class function OO0OCQC0Q0.OQ0CQQC0Q0(OC0CQQC0Q0,O0OCQQC0Q0:TBigInteger;
OOOCQQC0Q0:IScRandom):TBigInteger;
var
OQOCQQC0Q0,OCOCQQC0Q0,O0QCQQC0Q0,OOQCQQC0Q0,OQQCQQC0Q0:TBigInteger;
OCQCQQC0Q0:TBigInteger;
begin
OCOCQQC0Q0:=nil;
O0QCQQC0Q0:=nil;
OCQCQQC0Q0:=nil;
OQOCQQC0Q0:=TBigInteger.Create(1);
try
OCOCQQC0Q0:=O0OCQQC0Q0.Minus(OQOCQQC0Q0);
O0QCQQC0Q0:=OCOCQQC0Q0.Mod_(OC0CQQC0Q0);
if O0QCQQC0Q0.LongValue<>0 then begin
Result:=TBigInteger.Create(0);
Exit;
end;
FreeAndNil(O0QCQQC0Q0);
O0QCQQC0Q0:=OCOCQQC0Q0.Div_(OC0CQQC0Q0);
while True do begin
OQQCQQC0Q0:=nil;
OOQCQQC0Q0:=TBigInteger.Create;
try
OOQCQQC0Q0.GenRandomBits(O0OCQQC0Q0.BitCount,OOOCQQC0Q0);
OQQCQQC0Q0:=OOQCQQC0Q0.Mod_(O0OCQQC0Q0);
FreeAndNil(OCQCQQC0Q0);
OCQCQQC0Q0:=OQQCQQC0Q0.ModPow(O0QCQQC0Q0,O0OCQQC0Q0);
finally
OOQCQQC0Q0.Free;
OQQCQQC0Q0.Free;
end;
if OCQCQQC0Q0.Greater(OQOCQQC0Q0)then
break;
end;
FreeAndNil(OCOCQQC0Q0);
OCOCQQC0Q0:=OCQCQQC0Q0.ModPow(OC0CQQC0Q0,O0OCQQC0Q0);
if OCOCQQC0Q0.NotEqual(OQOCQQC0Q0)then begin
Result:=TBigInteger.Create(0);
Exit;
end;
Result:=OCQCQQC0Q0;
OCQCQQC0Q0:=nil;
finally
OQOCQQC0Q0.Free;
OCOCQQC0Q0.Free;
O0QCQQC0Q0.Free;
OCQCQQC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.O0CCQQC0Q0(const OOCCQQC0Q0:integer;OQCCQQC0Q0:IScRandom);
var
OCCCQQC0Q0,O000QQC0Q0,OO00QQC0Q0,OQ00QQC0Q0:TBigInteger;
begin
if OQCCQQC0Q0=nil then
OQCCQQC0Q0:=O0OOQCQ0Q0;
if OQCCQQC0Q0=nil then
raise Exception.Create(SInternalError);
O000QQC0Q0:=nil;
OO00QQC0Q0:=nil;
OQ00QQC0Q0:=nil;
OCCCQQC0Q0:=TBigInteger.Create(1);
try
OCQOCQC0Q0(OOCCQQC0Q0,160,OQCCQQC0Q0,O000QQC0Q0,OO00QQC0Q0);
OQOCC0C0Q0.O0OCOO0OQ0:=OQ0CQQC0Q0(OO00QQC0Q0,O000QQC0Q0,OQCCQQC0Q0);
OQ00QQC0Q0:=OO00QQC0Q0.Minus(OCCCQQC0Q0);
OQOCC0C0Q0.OC0COO0OQ0:=TBigInteger.Create;
repeat
OQOCC0C0Q0.OC0COO0OQ0.GenRandomBits(OO00QQC0Q0.BitCount,OQCCQQC0Q0);
until OQOCC0C0Q0.OC0COO0OQ0.Greater(OCCCQQC0Q0)and OQOCC0C0Q0.OC0COO0OQ0.Less(OQ00QQC0Q0);
OQOCC0C0Q0.OCOCOO0OQ0:=OQOCC0C0Q0.O0OCOO0OQ0.ModPow(OQOCC0C0Q0.OC0COO0OQ0,O000QQC0Q0);
OQOCC0C0Q0.OOOCOO0OQ0:=O000QQC0Q0;
O000QQC0Q0:=nil;
OQOCC0C0Q0.OQOCOO0OQ0:=OO00QQC0Q0;
OO00QQC0Q0:=nil;
OC0OCQC0Q0:=O0OQQOQOQ0;
OOCOQ00OQ0:=True;
finally
OCCCQQC0Q0.Free;
O000QQC0Q0.Free;
OO00QQC0Q0.Free;
OQ00QQC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OQC0QQC0Q0;
begin
OQOCC0C0Q0.OCOCOO0OQ0:=OQOCC0C0Q0.O0OCOO0OQ0.ModPow(OQOCC0C0Q0.OC0COO0OQ0,OQOCC0C0Q0.OOOCOO0OQ0);
end;
procedure OO0OCQC0Q0.OC0QQ0C0Q0(const O0OQQ0C0Q0:OCOQQOQOQ0;const OOOQQ0C0Q0:integer;OQOQQ0C0Q0:IScRandom=nil);
begin
if not(O0OQQ0C0Q0 in[OOOQQOQOQ0,O0OQQOQOQ0])then
raise EScError.Create(seUseGenerateECMethod);
if(OOOQQ0C0Q0<=0)or((OOOQQ0C0Q0 mod 128)<>0)then
raise EScError.Create(seBitCountMultiple);
OCO0OCOOQ0(OCQOQ00OQ0);
try
OC0COCC0Q0:=False;
case O0OQQ0C0Q0 of
OOOQQOQOQ0:
OC00QQC0Q0(OOOQQ0C0Q0,OQOQQ0C0Q0);
O0OQQOQOQ0:
O0CCQQC0Q0(OOOQQ0C0Q0,OQOQQ0C0Q0);
else
Assert(False);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
OQOQOCC0Q0;
end;
procedure OO0OCQC0Q0.OCOQQ0C0Q0(const O0QQQ0C0Q0:OCOOQOQOQ0;OOQQQ0C0Q0:IScRandom=nil);
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
OC0COCC0Q0:=False;
Assert(O0QCC0C0Q0.OQCO0O0OQ0=nil);
O0QCC0C0Q0.OOCO0O0OQ0:=O0QQQ0C0Q0;
O0QCC0C0Q0.OQCO0O0OQ0:=OQ00Q0Q0Q0[O0QQQ0C0Q0].CryptographyClass.Create(OQ00Q0Q0Q0[O0QQQ0C0Q0]);
try
O0QCC0C0Q0.OQCO0O0OQ0.OQCQ0O0OQ0(O0QCC0C0Q0,OOQQQ0C0Q0);
except
OOQQOCC0Q0;
raise;
end;
OC0OCQC0Q0:=OQOQQOQOQ0;
OOCOQ00OQ0:=True;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
OQOQOCC0Q0;
end;
class function OO0OCQC0Q0.OCCO00C0Q0(const O00QC0C0Q0,OO0QC0C0Q0:OQ0COO0OQ0;OQ0QC0C0Q0:boolean):boolean;
begin
Result:=O00QC0C0Q0.O0OCOO0OQ0.Equal(OO0QC0C0Q0.O0OCOO0OQ0)and O00QC0C0Q0.OOOCOO0OQ0.Equal(OO0QC0C0Q0.OOOCOO0OQ0)and O00QC0C0Q0.OQOCOO0OQ0.Equal(OO0QC0C0Q0.OQOCOO0OQ0)and O00QC0C0Q0.OCOCOO0OQ0.Equal(OO0QC0C0Q0.OCOCOO0OQ0);
if not OQ0QC0C0Q0 and Result then
Result:=O00QC0C0Q0.OC0COO0OQ0.Equal(OO0QC0C0Q0.OC0COO0OQ0);
end;
class function OO0OCQC0Q0.OC0QC0C0Q0(const O0OQC0C0Q0,OOOQC0C0Q0:O0QCOO0OQ0;OQOQC0C0Q0:boolean):boolean;
begin
Result:=O0OQC0C0Q0.OCCCOO0OQ0.Equal(OOOQC0C0Q0.OCCCOO0OQ0)and O0OQC0C0Q0.O000OO0OQ0.Equal(OOOQC0C0Q0.O000OO0OQ0);
if not OQOQC0C0Q0 and Result then
Result:=O0OQC0C0Q0.OOQCOO0OQ0.Equal(OOOQC0C0Q0.OOQCOO0OQ0)and O0OQC0C0Q0.OQQCOO0OQ0.Equal(OOOQC0C0Q0.OQQCOO0OQ0)and O0OQC0C0Q0.OCQCOO0OQ0.Equal(OOOQC0C0Q0.OCQCOO0OQ0)and O0OQC0C0Q0.O0CCOO0OQ0.Equal(OOOQC0C0Q0.O0CCOO0OQ0);
end;
class function OO0OCQC0Q0.OCOQC0C0Q0(const O0QQC0C0Q0,OOQQC0C0Q0:O0CO0O0OQ0;OQQQC0C0Q0:boolean):boolean;
begin
Result:=(O0QQC0C0Q0.OQCO0O0OQ0<>nil)and(OOQQC0C0Q0.OQCO0O0OQ0<>nil)and
(O0QQC0C0Q0.OCCO0O0OQ0<>nil)and(OOQQC0C0Q0.OCCO0O0OQ0<>nil)and
O0QQC0C0Q0.OQCO0O0OQ0.Equals(OOQQC0C0Q0.OQCO0O0OQ0)and
O0QQC0C0Q0.OCCO0O0OQ0.Equals(OOQQC0C0Q0.OCCO0O0OQ0);
if not OQQQC0C0Q0 and Result then begin
Result:=(O0QQC0C0Q0.O00QCO0OQ0<>nil)and(OOQQC0C0Q0.O00QCO0OQ0<>nil)and(O0QQC0C0Q0.O00QCO0OQ0.ClassType=OOQQC0C0Q0.O00QCO0OQ0.ClassType);
if Result then
if IsClass(O0QQC0C0Q0.O00QCO0OQ0,TBigInteger)then
Result:=TBigInteger(O0QQC0C0Q0.O00QCO0OQ0).Equal(TBigInteger(OOQQC0C0Q0.O00QCO0OQ0))
else
if IsClass(O0QQC0C0Q0.O00QCO0OQ0,T32BytesField)then
Result:=T32BytesField(O0QQC0C0Q0.O00QCO0OQ0).Equal(T32BytesField(OOQQC0C0Q0.O00QCO0OQ0))
else
Result:=False;
end;
end;
function OO0OCQC0Q0.Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;
var
O0CQQ0C0Q0:OO0OCQC0Q0;
begin
Result:=IsClass(OO0COCC0Q0,OO0OCQC0Q0);
if not Result then
Exit;
O0CQQ0C0Q0:=OO0OCQC0Q0(OO0COCC0Q0);
OCQQOCC0Q0;
O0CQQ0C0Q0.OCQQOCC0Q0;
Result:=OCQCQ0C0Q0=O0CQQ0C0Q0.OCQCQ0C0Q0;
if Result then
case OCQCQ0C0Q0 of
OOOQQOQOQ0:
Result:=OC0QC0C0Q0(OCOCC0C0Q0,O0CQQ0C0Q0.OCOCC0C0Q0,not(OOCCQ0C0Q0 and O0CQQ0C0Q0.OOCCQ0C0Q0));
O0OQQOQOQ0:
Result:=OCCO00C0Q0(OQOCC0C0Q0,O0CQQ0C0Q0.OQOCC0C0Q0,not(OOCCQ0C0Q0 and O0CQQ0C0Q0.OOCCQ0C0Q0));
OQOQQOQOQ0:
Result:=OCOQC0C0Q0(O0QCC0C0Q0,O0CQQ0C0Q0.O0QCC0C0Q0,not(OOCCQ0C0Q0 and O0CQQ0C0Q0.OOCCQ0C0Q0));
else
Assert(False);
end;
end;
procedure OO0OCQC0Q0.OQQQQ0C0Q0(const OC0OOQC0Q0:OC0OCOQOQ0;out O0OOOQC0Q0:TBytes);
var
OCQQQ0C0Q0:THashAlgorithm;
begin
OCQQOCC0Q0;
OCQQQ0C0Q0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OC0OOQC0Q0);
try
OCQQQ0C0Q0.ComputeHash(OCOOCOC0Q0);
SetLength(O0OOOQC0Q0,Length(OCQQQ0C0Q0.Hash));
Buffer.BlockCopy(OCQQQ0C0Q0.Hash,0,O0OOOQC0Q0,0,Length(OCQQQ0C0Q0.Hash));
finally
OCQQQ0C0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OQQQQ0C0Q0(const OC0OOQC0Q0:OC0OCOQOQ0;out O0OOOQC0Q0:string);
var
OQOOOQC0Q0:TBytes;
begin
OQQQQ0C0Q0(OC0OOQC0Q0,OQOOOQC0Q0);
O0OOOQC0Q0:=OQ0COCOOQ0(OQOOOQC0Q0,':');
end;
procedure OO0OCQC0Q0.OOOQOOC0Q0(OQOQOOC0Q0:TStringList;const OCOQOOC0Q0:string;out O0QQOOC0Q0:string);
var
OOQQOOC0Q0,OQQQOOC0Q0,OCQQOOC0Q0:Integer;
O0CQOOC0Q0:string;
OOCQOOC0Q0,OQCQOOC0Q0:string;
OCCQOOC0Q0:string;
O00COOC0Q0,OO0COOC0Q0:string;
OQ0COOC0Q0,OC0COOC0Q0,O0OCOOC0Q0,OOOCOOC0Q0,OQOCOOC0Q0:TBytes;
OCOCOOC0Q0:THash_SHA1;
O0QCOOC0Q0:TSymmetricAlgorithm;
OOQCOOC0Q0:OO000COCQ0;
begin
O0QQOOC0Q0:='';
OCCQOOC0Q0:='';
O00COOC0Q0:='';
OO0COOC0Q0:='';
SetLength(OQ0COOC0Q0,0);
SetLength(O0OCOOC0Q0,0);
OOQQOOC0Q0:=0;
while OOQQOOC0Q0<OQOQOOC0Q0.Count do begin
O0CQOOC0Q0:=Trim(OQOQOOC0Q0.Strings[OOQQOOC0Q0]);
Inc(OOQQOOC0Q0);
OQQQOOC0Q0:=Pos(':',O0CQOOC0Q0);
if OQQQOOC0Q0<=0 then
Continue;
OOCQOOC0Q0:=Trim(Copy(O0CQOOC0Q0,1,OQQQOOC0Q0-1));
OQCQOOC0Q0:=Trim(Copy(O0CQOOC0Q0,OQQQOOC0Q0+1,Length(O0CQOOC0Q0)-OQQQOOC0Q0));
if SameText(OOCQOOC0Q0,'PuTTY-User-Key-File-2')then begin
if SameText(OQCQOOC0Q0,DSA_TYPE_HEADER)then
OC0OCQC0Q0:=O0OQQOQOQ0
else
if SameText(OQCQOOC0Q0,RSA_TYPE_HEADER)then
OC0OCQC0Q0:=OOOQQOQOQ0
else
if SameText(OQCQOOC0Q0,ED25519_TYPE_HEADER)or
SameText(LeftStr(OQCQOOC0Q0,Length(ECDSA_TYPE_HEADER)),ECDSA_TYPE_HEADER)then
OC0OCQC0Q0:=OQOQQOQOQ0
else
raise EScError.CreateFmt(SUnknownAlgorithmS,[OQCQOOC0Q0],seUnknownAlgorithm);
end
else
if SameText(OOCQOOC0Q0,'Encryption')then
OCCQOOC0Q0:=OQCQOOC0Q0
else
if SameText(OOCQOOC0Q0,'Comment')then
O0QQOOC0Q0:=OQCQOOC0Q0
else
if SameText(OOCQOOC0Q0,'Public-Lines')then begin
OCQQOOC0Q0:=StrToIntDef(OQCQOOC0Q0,-1);
if OCQQOOC0Q0<=0 then
raise EScError.Create(seBrokenKey);
O00COOC0Q0:='';
while(OCQQOOC0Q0>0)and(OOQQOOC0Q0<OQOQOOC0Q0.Count)do begin
O00COOC0Q0:=O00COOC0Q0+OQOQOOC0Q0.Strings[OOQQOOC0Q0];
Inc(OOQQOOC0Q0);
Dec(OCQQOOC0Q0);
end;
if OCQQOOC0Q0<>0 then
raise EScError.Create(seBrokenKey);
end
else
if SameText(OOCQOOC0Q0,'Private-Lines')then begin
OCQQOOC0Q0:=StrToIntDef(OQCQOOC0Q0,-1);
if OCQQOOC0Q0<=0 then
raise EScError.Create(seBrokenKey);
OO0COOC0Q0:='';
while(OCQQOOC0Q0>0)and(OOQQOOC0Q0<OQOQOOC0Q0.Count)do begin
OO0COOC0Q0:=OO0COOC0Q0+OQOQOOC0Q0.Strings[OOQQOOC0Q0];
Inc(OOQQOOC0Q0);
Dec(OCQQOOC0Q0);
end;
if OCQQOOC0Q0<>0 then
raise EScError.Create(seBrokenKey);
end;
end;
if O00COOC0Q0<>'' then begin
OQ0COOC0Q0:=TBase64.Decode(Encoding.Default.GetBytes(O00COOC0Q0));
O0QQCOC0Q0(OQ0COOC0Q0);
end;
OQQOCQC0Q0;
if OO0COOC0Q0<>'' then begin
OQ0COOC0Q0:=TBase64.Decode(Encoding.Default.GetBytes(OO0COOC0Q0));
if not SameText(OCCQOOC0Q0,'none')then begin
if OCOQOOC0Q0='' then
raise EScError.Create('Password not specified');
OCOCOOC0Q0:=THash_SHA1.Create;
try
O0OCOOC0Q0:=Encoding.Default.GetBytes(OCOQOOC0Q0);
SetLength(OC0COOC0Q0,4+Length(O0OCOOC0Q0));
SetLength(OOOCOOC0Q0,2*OCOCOOC0Q0.HashSize);
OC0COOC0Q0[0]:=0;
OC0COOC0Q0[1]:=0;
OC0COOC0Q0[2]:=0;
OC0COOC0Q0[3]:=0;
Move(O0OCOOC0Q0[0],OC0COOC0Q0[4],Length(O0OCOOC0Q0));
OCOCOOC0Q0.ComputeHash(OC0COOC0Q0);
Move(OCOCOOC0Q0.Hash[0],OOOCOOC0Q0[0],OCOCOOC0Q0.HashSize);
OC0COOC0Q0[3]:=1;
OCOCOOC0Q0.ComputeHash(OC0COOC0Q0);
Move(OCOCOOC0Q0.Hash[0],OOOCOOC0Q0[OCOCOOC0Q0.HashSize],OCOCOOC0Q0.HashSize);
finally
OCOCOOC0Q0.Free;
end;
SetLength(OOOCOOC0Q0,32);
SetLength(OQOCOOC0Q0,16);
FillChar(OQOCOOC0Q0[0],Length(OQOCOOC0Q0),0);
O0QCOOC0Q0:=OOOQ0C0OQ0.OQOQ0C0OQ0(OOOQ0C0OQ0.OOCC0C0OQ0(OCCQOOC0Q0),OOOCOOC0Q0,OQOCOOC0Q0);
O0QCOOC0Q0.CreateDecryptor.TransformBlock(@OQ0COOC0Q0[0],0,Length(OQ0COOC0Q0),@OQ0COOC0Q0[0],0);
end;
OOQCOOC0Q0:=OO000COCQ0.Create(OQ0COOC0Q0);
try
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
OCOCC0C0Q0.OOQCOO0OQ0:=OOQCOOC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.OQQCOO0OQ0:=OOQCOOC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.OCQCOO0OQ0:=OOQCOOC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.O0CCOO0OQ0:=OOQCOOC0Q0.OQC0OCOCQ0;
OCC0QQC0Q0;
end;
O0OQQOQOQ0:begin
OQOCC0C0Q0.OC0COO0OQ0:=OOQCOOC0Q0.OQC0OCOCQ0;
end;
OQOQQOQOQ0:begin
if IsClass(O0QCC0C0Q0.OQCO0O0OQ0,OCOCO00OQ0)then begin
OC0COOC0Q0:=OOQCOOC0Q0.OCO0OCOCQ0;
O0QCC0C0Q0.O00QCO0OQ0:=T32BytesField.Create(OC0COOC0Q0);
end
else
O0QCC0C0Q0.O00QCO0OQ0:=OOQCOOC0Q0.OQC0OCOCQ0;
end;
else
raise EScError.CreateFmt(SUnknownAlgorithmS,['EC'],seUnknownAlgorithm);
end;
finally
OOQCOOC0Q0.Free;
end;
end;
OOCOQ00OQ0:=True;
end;
function OO0OCQC0Q0.OQQCOOC0Q0(OCQCOOC0Q0:TStringList;const O0CCOOC0Q0:string;out OOCCOOC0Q0:string):TBytes;
var
OQCCOOC0Q0:string;
OCCCOOC0Q0:string;
O000OOC0Q0:StringBuilder;
OO00OOC0Q0:integer;
begin
OOCCOOC0Q0:='';
O000OOC0Q0:=StringBuilder.Create;
try
OO00OOC0Q0:=1;
while OO00OOC0Q0<OCQCOOC0Q0.Count do begin
OQCCOOC0Q0:=Trim(OCQCOOC0Q0[OO00OOC0Q0]);
if SameText(LeftStr(OQCCOOC0Q0,Length(O0CCOOC0Q0)),O0CCOOC0Q0)then
Break;
if Pos(':',OQCCOOC0Q0)=0 then
O000OOC0Q0.Append(OQCCOOC0Q0)
else begin
OCCCOOC0Q0:=OQCCOOC0Q0;
while(OO00OOC0Q0<OCQCOOC0Q0.Count-1)and(OQCCOOC0Q0[Length(OQCCOOC0Q0)]='\')do begin
Delete(OQCCOOC0Q0,Length(OQCCOOC0Q0),1);
OCCCOOC0Q0:=OCCCOOC0Q0+OQCCOOC0Q0;
Inc(OO00OOC0Q0);
OQCCOOC0Q0:=OCQCOOC0Q0[OO00OOC0Q0];
end;
if SameText(LeftStr(OCCCOOC0Q0,Length(COMMENT_LINE)),COMMENT_LINE)then
OOCCOOC0Q0:=Trim(Copy(OQCCOOC0Q0,Length(COMMENT_LINE)+1,Length(OQCCOOC0Q0)));
end;
Inc(OO00OOC0Q0);
end;
if OO00OOC0Q0>=OCQCOOC0Q0.Count then
OOQOCQC0Q0;
Result:=TBase64.Decode(Encoding.Default.GetBytes(O000OOC0Q0.ToString));
finally
O000OOC0Q0.Free;
end;
end;
function OO0OCQC0Q0.OQ00OOC0Q0(OC00OOC0Q0:TStringList;const O0O0OOC0Q0:string;const OOO0OOC0Q0:string;out OQO0OOC0Q0:string):TBytes;
var
OCO0OOC0Q0,O0Q0OOC0Q0,OOQ0OOC0Q0:string;
OQQ0OOC0Q0,OCQ0OOC0Q0:TBytes;
O0C0OOC0Q0:TSymmetricAlgorithm;
OOC0OOC0Q0:OCCCCOQOQ0;
OQC0OOC0Q0,OCC0OOC0Q0:integer;
begin
if OC00OOC0Q0.Count>3 then
OCO0OOC0Q0:=OC00OOC0Q0[1]
else
OCO0OOC0Q0:='';
if LeftStr(OCO0OOC0Q0,Length(PEM_PROC_TYPE_LINE))=PEM_PROC_TYPE_LINE then begin
OCO0OOC0Q0:=OC00OOC0Q0[2];
SetLength(OQQ0OOC0Q0,0);
SetLength(OCQ0OOC0Q0,0);
if LeftStr(OCO0OOC0Q0,Length(PEM_INFO_LINE))=PEM_INFO_LINE then begin
OCC0OOC0Q0:=Pos(',',OCO0OOC0Q0);
if OCC0OOC0Q0=0 then
OOQOCQC0Q0;
O0Q0OOC0Q0:=Copy(OCO0OOC0Q0,Length(PEM_INFO_LINE)+1,OCC0OOC0Q0-Length(PEM_INFO_LINE)-1);
OOQ0OOC0Q0:=Trim(Copy(OCO0OOC0Q0,OCC0OOC0Q0+1,Length(OCO0OOC0Q0)));
SetLength(OCQ0OOC0Q0,Length(OOQ0OOC0Q0)div 2);
for OQC0OOC0Q0:=0 to Length(OCQ0OOC0Q0)-1 do
OCQ0OOC0Q0[OQC0OOC0Q0]:=StrToInt('$'+OOQ0OOC0Q0[OQC0OOC0Q0*2+1]+OOQ0OOC0Q0[OQC0OOC0Q0*2+2]);
end;
if O0Q0OOC0Q0=PEM_3DESCBC_ALG then
OOC0OOC0Q0:=OC0CCOQOQ0
else
if O0Q0OOC0Q0=PEM_AES128CBC_ALG then
OOC0OOC0Q0:=OOOCCOQOQ0
else
if O0Q0OOC0Q0=PEM_AES192CBC_ALG then
OOC0OOC0Q0:=OQOCCOQOQ0
else
if O0Q0OOC0Q0=PEM_AES256CBC_ALG then
OOC0OOC0Q0:=OCOCCOQOQ0
else
if O0Q0OOC0Q0=PEM_AES128CTR_ALG then
OOC0OOC0Q0:=OCQCCOQOQ0
else
if O0Q0OOC0Q0=PEM_AES192CTR_ALG then
OOC0OOC0Q0:=O0CCCOQOQ0
else
if O0Q0OOC0Q0=PEM_AES256CTR_ALG then
OOC0OOC0Q0:=OOCCCOQOQ0
else
raise EScError.Create(seCipherNotSupported);
OQQ0OOC0Q0:=OQCCO00OQ0.OCQ0O00OQ0(O00OCOQOQ0,O0O0OOC0Q0,OCQ0OOC0Q0,OOOQ0C0OQ0.OOOC0C0OQ0(OOC0OOC0Q0),1,False);
O0C0OOC0Q0:=OOOQ0C0OQ0.OQOQ0C0OQ0(OOC0OOC0Q0,OQQ0OOC0Q0,OCQ0OOC0Q0);
FillChar(OQQ0OOC0Q0[0],Length(OQQ0OOC0Q0),0);
Result:=OQQCOOC0Q0(OC00OOC0Q0,OOO0OOC0Q0,OQO0OOC0Q0);
O0C0OOC0Q0.CreateDecryptor.TransformBlock(Result,0,Length(Result));
end
else
Result:=OQQCOOC0Q0(OC00OOC0Q0,OOO0OOC0Q0,OQO0OOC0Q0);
end;
procedure OO0OCQC0Q0.O00OOOC0Q0(OO0OOOC0Q0:TStream;const OQ0OOOC0Q0:string;
OC0OOOC0Q0:OCCCCOQOQ0;var O0OOOOC0Q0:TBytes);
var
OOOOOOC0Q0:TBytes;
OQOOOOC0Q0:TSymmetricAlgorithm;
OCOOOOC0Q0:TBytes;
O0QOOOC0Q0,OOQOOOC0Q0,OQQOOOC0Q0:integer;
OCQOOOC0Q0,O0COOOC0Q0:string;
begin
case OC0OOOC0Q0 of
OC0CCOQOQ0:
OCQOOOC0Q0:=PEM_3DESCBC_ALG;
OOOCCOQOQ0:
OCQOOOC0Q0:=PEM_AES128CBC_ALG;
OQOCCOQOQ0:
OCQOOOC0Q0:=PEM_AES192CBC_ALG;
OCOCCOQOQ0:
OCQOOOC0Q0:=PEM_AES256CBC_ALG;
OCQCCOQOQ0:
OCQOOOC0Q0:=PEM_AES128CTR_ALG;
O0CCCOQOQ0:
OCQOOOC0Q0:=PEM_AES192CTR_ALG;
OOCCCOQOQ0:
OCQOOOC0Q0:=PEM_AES256CTR_ALG;
else
raise EScError.Create(seCipherNotSupported);
end;
O0COOOC0Q0:=PEM_INFO_LINE+OCQOOOC0Q0+',';
O00QQ0QOQ0.OOOQQ0QOQ0(OO0OOOC0Q0,PEM_PROC_TYPE_LINE);
OO0OOOC0Q0.WriteBuffer(Encoding.Default.GetBytes(O0COOOC0Q0)[0],Length(O0COOOC0Q0));
O0QOOOC0Q0:=Length(O0OOOOC0Q0);
OQQOOOC0Q0:=OOOQ0C0OQ0.OCOC0C0OQ0(OC0OOOC0Q0);
OOQOOOC0Q0:=O0QOOOC0Q0 mod OQQOOOC0Q0;
if OOQOOOC0Q0>0 then begin
OOQOOOC0Q0:=OQQOOOC0Q0-OOQOOOC0Q0;
if OOQOOOC0Q0>0 then begin
SetLength(O0OOOOC0Q0,O0QOOOC0Q0+OOQOOOC0Q0);
System.FillChar(O0OOOOC0Q0[O0QOOOC0Q0],OOQOOOC0Q0,OOQOOOC0Q0);
end;
end;
SetLength(OCOOOOC0Q0,OQQOOOC0Q0);
if O0OOQCQ0Q0=nil then
raise Exception.Create(SInternalError);
O0OOQCQ0Q0.Random(OCOOOOC0Q0,0,Length(OCOOOOC0Q0));
O00QQ0QOQ0.OOOQQ0QOQ0(OO0OOOC0Q0,OQ0COCOOQ0(OCOOOOC0Q0));
O00QQ0QOQ0.OOOQQ0QOQ0(OO0OOOC0Q0,'');
OOOOOOC0Q0:=OQCCO00OQ0.OCQ0O00OQ0(O00OCOQOQ0,OQ0OOOC0Q0,OCOOOOC0Q0,OOOQ0C0OQ0.OOOC0C0OQ0(OC0OOOC0Q0),1,False);
OQOOOOC0Q0:=OOOQ0C0OQ0.OQOQ0C0OQ0(OC0OOOC0Q0,OOOOOOC0Q0,OCOOOOC0Q0);
FillChar(OOOOOOC0Q0[0],Length(OOOOOOC0Q0),0);
OQOOOOC0Q0.CreateEncryptor.TransformBlock(O0OOOOC0Q0,0,Length(O0OOOOC0Q0));
end;
function OO0OCQC0Q0.OOCOOOC0Q0(const OQCOOOC0Q0:string;out OCCOOOC0Q0:string):TBytes;
var
O00Q0OC0Q0:integer;
OO0Q0OC0Q0,OQ0Q0OC0Q0:integer;
begin
O00Q0OC0Q0:=Length(OQCOOOC0Q0);
OO0Q0OC0Q0:=1;
while(OO0Q0OC0Q0<=O00Q0OC0Q0)and(OQCOOOC0Q0[OO0Q0OC0Q0]<>' ')do
Inc(OO0Q0OC0Q0);
OQ0Q0OC0Q0:=OO0Q0OC0Q0+1;
while(OQ0Q0OC0Q0<=O00Q0OC0Q0)and(OQCOOOC0Q0[OQ0Q0OC0Q0]<>' ')do
Inc(OQ0Q0OC0Q0);
if OQ0Q0OC0Q0>O00Q0OC0Q0 then
OCCOOOC0Q0:=''
else
OCCOOOC0Q0:=Copy(OQCOOOC0Q0,OQ0Q0OC0Q0+1,Length(OQCOOOC0Q0));
Result:=TBase64.Decode(Encoding.Default.GetBytes(Copy(OQCOOOC0Q0,OO0Q0OC0Q0+1,OQ0Q0OC0Q0-OO0Q0OC0Q0-1)));
end;
procedure OO0OCQC0Q0.OQC0C0C0Q0(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string;out OCC0C0C0Q0:string);
var
O00OC0C0Q0:string;
OO0OC0C0Q0:Int64;
OQ0OC0C0Q0:string;
OC0OC0C0Q0:TStringList;
O0OOC0C0Q0,OOOOC0C0Q0:TBytes;
OQOOC0C0Q0:integer;
OCOOC0C0Q0:OCOQQOQOQ0;
O0QOC0C0Q0:boolean;
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
OC0COCC0Q0:=False;
OCC0C0C0Q0:='';
if OC0QQCC0Q0.Position=OC0QQCC0Q0.Size then
raise EScError.CreateFmt(SBrokenKey+': Stream.Position = Stream.Size',[],seBrokenKey);
OO0OC0C0Q0:=OC0QQCC0Q0.Position;
SetLength(O0OOC0C0Q0,Min(OC0QQCC0Q0.Size-OC0QQCC0Q0.Position,1024*1024));
OC0QQCC0Q0.Read(O0OOC0C0Q0[0],Length(O0OOC0C0Q0));
OQ0OC0C0Q0:=Encoding.Default.GetString(O0OOC0C0Q0);
OQOOC0C0Q0:=Pos('-----BEGIN ',OQ0OC0C0Q0);
if OQOOC0C0Q0=0 then
OQOOC0C0Q0:=Pos('---- BEGIN ',OQ0OC0C0Q0);
if OQOOC0C0Q0>1 then
Delete(OQ0OC0C0Q0,1,OQOOC0C0Q0-1);
OC0OC0C0Q0:=TStringList.Create;
try
try
OC0OC0C0Q0.Text:=OQ0OC0C0Q0;
if OC0OC0C0Q0.Count>0 then
O00OC0C0Q0:=OC0OC0C0Q0[0]
else
O00OC0C0Q0:='';
if SameText(LeftStr(O00OC0C0Q0,Length(PUTTY_KEY_HEADER_2)),PUTTY_KEY_HEADER_2)then begin
OOOQOOC0Q0(OC0OC0C0Q0,OQ0QQCC0Q0,OCC0C0C0Q0);
end
else
if SameText(LeftStr(O00OC0C0Q0,Length(RSA_TYPE_HEADER)),RSA_TYPE_HEADER)or
SameText(LeftStr(O00OC0C0Q0,Length(DSA_TYPE_HEADER)),DSA_TYPE_HEADER)or
SameText(LeftStr(O00OC0C0Q0,Length(ECDSA_TYPE_HEADER)),ECDSA_TYPE_HEADER)or
SameText(LeftStr(O00OC0C0Q0,Length(ED25519_TYPE_HEADER)),ED25519_TYPE_HEADER)or
SameText(LeftStr(O00OC0C0Q0,Length(SCurve25519_Sha256)),SCurve25519_Sha256)then begin
O0OOC0C0Q0:=OOCOOOC0Q0(O00OC0C0Q0,OCC0C0C0Q0);
OOOC0OC0Q0(O0OOC0C0Q0);
end
else
if O00OC0C0Q0=PKCS1_RSA_PRIV_HEADER then begin
O0OOC0C0Q0:=OQ00OOC0Q0(OC0OC0C0Q0,OQ0QQCC0Q0,PKCS1_RSA_PRIV_FOOTER,OCC0C0C0Q0);
OQCQ0OC0Q0(O0OOC0C0Q0,OOOQQOQOQ0,False);
end
else
if O00OC0C0Q0=PKCS1_RSA_PUB_HEADER then begin
O0OOC0C0Q0:=OQQCOOC0Q0(OC0OC0C0Q0,PKCS1_RSA_PUB_FOOTER,OCC0C0C0Q0);
OQCQ0OC0Q0(O0OOC0C0Q0,OOOQQOQOQ0,True);
end
else
if O00OC0C0Q0=PKCS1_DSA_PRIV_HEADER then begin
O0OOC0C0Q0:=OQ00OOC0Q0(OC0OC0C0Q0,OQ0QQCC0Q0,PKCS1_DSA_PRIV_FOOTER,OCC0C0C0Q0);
OQCQ0OC0Q0(O0OOC0C0Q0,O0OQQOQOQ0,False);
end
else
if O00OC0C0Q0=PKCS1_DSA_PUB_HEADER then begin
O0OOC0C0Q0:=OQQCOOC0Q0(OC0OC0C0Q0,PKCS1_DSA_PUB_FOOTER,OCC0C0C0Q0);
OQCQ0OC0Q0(O0OOC0C0Q0,O0OQQOQOQ0,True);
end
else
if O00OC0C0Q0=EC_PRIV_HEADER then begin
O0OOC0C0Q0:=OQ00OOC0Q0(OC0OC0C0Q0,OQ0QQCC0Q0,EC_PRIV_FOOTER,OCC0C0C0Q0);
OQCQ0OC0Q0(O0OOC0C0Q0,OQOQQOQOQ0,False);
end
else
if O00OC0C0Q0=OPENSSH_PRIV_HEADER then begin
O0OOC0C0Q0:=OQ00OOC0Q0(OC0OC0C0Q0,OQ0QQCC0Q0,OPENSSH_PRIV_FOOTER,OCC0C0C0Q0);
OCQC0OC0Q0(O0OOC0C0Q0,OQ0QQCC0Q0);
end
else
if O00OC0C0Q0=EC_PARAM_HEADER then begin
SetLength(OOOOC0C0Q0,0);
OOOOC0C0Q0:=OQQCOOC0Q0(OC0OC0C0Q0,EC_PARAM_FOOTER,OCC0C0C0Q0);
while OC0OC0C0Q0.Count>0 do begin
if SameText(OC0OC0C0Q0[0],EC_PARAM_FOOTER)then begin
OC0OC0C0Q0.Delete(0);
Break;
end;
OC0OC0C0Q0.Delete(0);
end;
if(OC0OC0C0Q0.Count=0)or(OC0OC0C0Q0[0]<>EC_PRIV_HEADER)then
OOQOCQC0Q0;
O0OOC0C0Q0:=OQ00OOC0Q0(OC0OC0C0Q0,OQ0QQCC0Q0,EC_PRIV_FOOTER,OCC0C0C0Q0);
OQQQCOC0Q0(O0OOC0C0Q0,OOOOC0C0Q0);
end
else
if O00OC0C0Q0=PKCS1_PUB_HEADER then begin
O0OOC0C0Q0:=OQQCOOC0Q0(OC0OC0C0Q0,PKCS1_PUB_FOOTER,OCC0C0C0Q0);
O0C0QOC0Q0(O0OOC0C0Q0,True);
if not OOCOQ00OQ0 then
OQCQ0OC0Q0(O0OOC0C0Q0,OOOQQOQOQ0,True);
if not OOCOQ00OQ0 then
OQCQ0OC0Q0(O0OOC0C0Q0,O0OQQOQOQ0,True);
if not OOCOQ00OQ0 then
OQCQ0OC0Q0(O0OOC0C0Q0,OQOQQOQOQ0,True);
end
else
if O00OC0C0Q0=PKCS8_HEADER then begin
O0OOC0C0Q0:=OQQCOOC0Q0(OC0OC0C0Q0,PKCS8_FOOTER,OCC0C0C0Q0);
O0C00OC0Q0(O0OOC0C0Q0);
end
else
if O00OC0C0Q0=PKCS8_ENC_HEADER then begin
O0OOC0C0Q0:=OQQCOOC0Q0(OC0OC0C0Q0,PKCS8_ENC_FOOTER,OCC0C0C0Q0);
O0OO0OC0Q0(O0OOC0C0Q0,OQ0QQCC0Q0);
end
else
if O00OC0C0Q0=IETF_PRIV_HEADER then begin
O0OOC0C0Q0:=OQQCOOC0Q0(OC0OC0C0Q0,IETF_PRIV_FOOTER,OCC0C0C0Q0);
O0CO0OC0Q0(O0OOC0C0Q0,OQ0QQCC0Q0);
end
else
if O00OC0C0Q0=IETF_PUB_HEADER then begin
O0OOC0C0Q0:=OQQCOOC0Q0(OC0OC0C0Q0,IETF_PUB_FOOTER,OCC0C0C0Q0);
O0QQCOC0Q0(O0OOC0C0Q0);
end
else begin
if OOQQ0OC0Q0(O0OOC0C0Q0,OCOOC0C0Q0,O0QOC0C0Q0)then
try
OQCQ0OC0Q0(O0OOC0C0Q0,OCOOC0C0Q0,O0QOC0C0Q0);
except
end;
try
if not OOCOQ00OQ0 then
O0C00OC0Q0(O0OOC0C0Q0);
except
end;
if not OOCOQ00OQ0 then begin
OC0QQCC0Q0.Position:=OO0OC0C0Q0;
O0OCC00OQ0.OCOQQ00OQ0(OC0QQCC0Q0,Self,OC0CCOQOQ0,'');
end;
end;
except
OOQQOCC0Q0;
raise;
end;
finally
OC0OC0C0Q0.Free;
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
OQQOCQC0Q0;
OQOQOCC0Q0;
end;
procedure OO0OCQC0Q0.OQC0C0C0Q0(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string='');
var
OCC0C0C0Q0:string;
begin
OQC0C0C0Q0(OC0QQCC0Q0,OQ0QQCC0Q0,OCC0C0C0Q0);
end;
procedure OO0OCQC0Q0.OQC0C0C0Q0(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string;out OCC0C0C0Q0:string);
var
OC0QQCC0Q0:TFileStream;
begin
OC0QQCC0Q0:=TFileStream.Create(OO0QQCC0Q0,fmOpenRead);
try
OQC0C0C0Q0(OC0QQCC0Q0,OQ0QQCC0Q0,OCC0C0C0Q0);
finally
OC0QQCC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OQC0C0C0Q0(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string='');
var
OCC0C0C0Q0:string;
begin
OQC0C0C0Q0(OO0QQCC0Q0,OQ0QQCC0Q0,OCC0C0C0Q0);
end;
function OO0OCQC0Q0.OOQQ0OC0Q0(const OQQQ0OC0Q0:TBytes;out OCQQ0OC0Q0:OCOQQOQOQ0;out O0CQ0OC0Q0:boolean):boolean;
var
OOCQ0OC0Q0:OQOCCQOOQ0;
begin
OOCQ0OC0Q0:=OQOCCQOOQ0.Create;
try
Result:=True;
if OOCQ0OC0Q0.OOO0QQOOQ0(OC0O0COOQ0,OQQQ0OC0Q0)then begin
OCQQ0OC0Q0:=OOOQQOQOQ0;
O0CQ0OC0Q0:=False;
Exit;
end;
if OOCQ0OC0Q0.OOO0QQOOQ0(OOOO0COOQ0,OQQQ0OC0Q0)then begin
OCQQ0OC0Q0:=O0OQQOQOQ0;
O0CQ0OC0Q0:=False;
Exit;
end;
if OOCQ0OC0Q0.OOO0QQOOQ0(O0OO0COOQ0,OQQQ0OC0Q0)then begin
OCQQ0OC0Q0:=O0OQQOQOQ0;
O0CQ0OC0Q0:=True;
Exit;
end;
if OOCQ0OC0Q0.OOO0QQOOQ0(OQ0O0COOQ0,OQQQ0OC0Q0)then begin
OCQQ0OC0Q0:=OOOQQOQOQ0;
O0CQ0OC0Q0:=True;
Exit;
end;
if OOCQ0OC0Q0.OOO0QQOOQ0(O0QO0COOQ0,OQQQ0OC0Q0)then begin
OCQQ0OC0Q0:=OQOQQOQOQ0;
O0CQ0OC0Q0:=False;
Exit;
end;
if OOCQ0OC0Q0.OOO0QQOOQ0(OQOO0COOQ0,OQQQ0OC0Q0)then begin
OCQQ0OC0Q0:=OQOQQOQOQ0;
O0CQ0OC0Q0:=True;
Exit;
end;
Result:=False;
finally
OOCQ0OC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OQCQ0OC0Q0(const OCCQ0OC0Q0:TBytes;O00C0OC0Q0:OCOQQOQOQ0;OO0C0OC0Q0:boolean);
var
OQ0C0OC0Q0:OQOCCQOOQ0;
OC0C0OC0Q0:string;
O0OC0OC0Q0:TBytes;
begin
OQ0C0OC0Q0:=OQOCCQOOQ0.Create;
try
OC0OCQC0Q0:=O00C0OC0Q0;
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
if OO0C0OC0Q0 then begin
if not OQ0C0OC0Q0.OOO0QQOOQ0(OQ0O0COOQ0,OCCQ0OC0Q0)then
Exit;
FreeAndNil(OCOCC0C0Q0.OOQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OQQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OCQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.O0CCOO0OQ0);
end
else begin
if not OQ0C0OC0Q0.OOO0QQOOQ0(OC0O0COOQ0,OCCQ0OC0Q0)then
Exit;
OCOCC0C0Q0.OOQCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['D'].OCQOOQOOQ0);
OCOCC0C0Q0.OQQCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['P'].OCQOOQOOQ0);
OCOCC0C0Q0.OCQCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['Q'].OCQOOQOOQ0);
OCOCC0C0Q0.O0CCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['U'].OCQOOQOOQ0);
OCC0QQC0Q0;
end;
OCOCC0C0Q0.O000OO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['PubMod'].OCQOOQOOQ0);
OCOCC0C0Q0.OCCCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['PubExp'].OCQOOQOOQ0);
end;
O0OQQOQOQ0:begin
if OO0C0OC0Q0 then begin
if not OQ0C0OC0Q0.OOO0QQOOQ0(O0OO0COOQ0,OCCQ0OC0Q0)then
Exit;
FreeAndNil(OQOCC0C0Q0.OC0COO0OQ0);
end
else begin
if not OQ0C0OC0Q0.OOO0QQOOQ0(OOOO0COOQ0,OCCQ0OC0Q0)then
Exit;
OQOCC0C0Q0.OC0COO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['X'].OCQOOQOOQ0);
end;
OQOCC0C0Q0.OOOCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['P'].OCQOOQOOQ0);
OQOCC0C0Q0.OQOCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['Q'].OCQOOQOOQ0);
OQOCC0C0Q0.O0OCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['G'].OCQOOQOOQ0);
OQOCC0C0Q0.OCOCOO0OQ0:=TBigInteger.Create(OQ0C0OC0Q0['Y'].OCQOOQOOQ0);
end;
OQOQQOQOQ0:begin
if not OO0C0OC0Q0 then begin
OQQQCOC0Q0(OCCQ0OC0Q0,nil);
if not OOCOQ00OQ0 then
O00CCOC0Q0(OCCQ0OC0Q0,OC0CO00OQ0);
if not OOCOQ00OQ0 then
Exit;
end
else begin
if not OQ0C0OC0Q0.OOO0QQOOQ0(OQOO0COOQ0,OCCQ0OC0Q0)then
Exit;
SetLength(O0OC0OC0Q0,0);
OC0C0OC0Q0:=OQ0C0OC0Q0['Algorithm']['Algorithm'].OCOOOQOOQ0;
O0OC0OC0Q0:=OQ0C0OC0Q0['SubjectPublicKey'].OQOOOQOOQ0;
if OC0C0OC0Q0=OID_EC_PUBLIC_KEY then
OOQCCOC0Q0(OQ0C0OC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0)
else
if OC0C0OC0Q0=OID_EC_PUBLIC_KEY_RESTRICTED then begin
if not OQ0C0OC0Q0.OOO0QQOOQ0(OO0CCCOOQ0,OQ0C0OC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0)then
raise EScError.Create(seUnknownECParametersFormat);
OOQCCOC0Q0(OQ0C0OC0Q0['EcDomain'].OQOOOQOOQ0);
end
else
if OC0C0OC0Q0=OID_X25519_PUBLICKEY then
OOOCCOC0Q0(OQ0C0OC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0,OC0CO00OQ0)
else
if OC0C0OC0Q0=OID_X25519 then
OOOCCOC0Q0(OQ0C0OC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0,OC0CO00OQ0)
else
if OC0C0OC0Q0=OID_Ed25519 then
OOOCCOC0Q0(OQ0C0OC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0,O0OCO00OQ0)
else
raise EScError.Create(seUnknownECParametersFormat);
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
O0QCC0C0Q0.OCCO0O0OQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0CC0O0OQ0(O0OC0OC0Q0,0,Length(O0OC0OC0Q0));
end;
end;
else
Assert(False);
end;
OOCOQ00OQ0:=True;
finally
OQ0C0OC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OOOC0OC0Q0(const OQOC0OC0Q0:TBytes);
var
OCOC0OC0Q0:OO000COCQ0;
O0QC0OC0Q0,OOQC0OC0Q0:string;
OQQC0OC0Q0:TBytes;
begin
OCOC0OC0Q0:=OO000COCQ0.Create(OQOC0OC0Q0);
try
O0QC0OC0Q0:=Encoding.Default.GetString(OCOC0OC0Q0.OCO0OCOCQ0);
OC0OCQC0Q0:=OOOQ0C0OQ0.OCQ00C0OQ0(O0QC0OC0Q0);
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
OCOCC0C0Q0.OCCCOO0OQ0:=OCOC0OC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.O000OO0OQ0:=OCOC0OC0Q0.OQC0OCOCQ0;
FreeAndNil(OCOCC0C0Q0.OOQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OQQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OCQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.O0CCOO0OQ0);
end;
O0OQQOQOQ0:begin
OQOCC0C0Q0.OOOCOO0OQ0:=OCOC0OC0Q0.OQC0OCOCQ0;
OQOCC0C0Q0.OQOCOO0OQ0:=OCOC0OC0Q0.OQC0OCOCQ0;
OQOCC0C0Q0.O0OCOO0OQ0:=OCOC0OC0Q0.OQC0OCOCQ0;
OQOCC0C0Q0.OCOCOO0OQ0:=OCOC0OC0Q0.OQC0OCOCQ0;
FreeAndNil(OQOCC0C0Q0.OC0COO0OQ0);
end;
OQOQQOQOQ0:begin
if SameText(O0QC0OC0Q0,ED25519_TYPE_HEADER)then begin
O0QCC0C0Q0.OOCO0O0OQ0:=OQOOQOQOQ0;
O0QCC0C0Q0.OQCO0O0OQ0:=OCOCO00OQ0.Create;
OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).O0QCO00OQ0:=O0OCO00OQ0;
end
else begin
OOQC0OC0Q0:=Encoding.Default.GetString(OCOC0OC0Q0.OCO0OCOCQ0);
O0QCC0C0Q0.OOCO0O0OQ0:=OCQOC0Q0Q0.OOCCQ0Q0Q0(OOQC0OC0Q0);
O0QCC0C0Q0.OQCO0O0OQ0:=OQ00Q0Q0Q0[O0QCC0C0Q0.OOCO0O0OQ0].CryptographyClass.Create(OQ00Q0Q0Q0[O0QCC0C0Q0.OOCO0O0OQ0]);
end;
SetLength(OQQC0OC0Q0,0);
OQQC0OC0Q0:=OCOC0OC0Q0.OCO0OCOCQ0;
O0QCC0C0Q0.OCCO0O0OQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0CC0O0OQ0(OQQC0OC0Q0,0,Length(OQQC0OC0Q0));
end;
else
Assert(False);
end;
if OCOC0OC0Q0.OC0OOCOCQ0<>0 then
OOQOCQC0Q0;
OOCOQ00OQ0:=True;
finally
OCOC0OC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OCQC0OC0Q0(const O0CC0OC0Q0:TBytes;const OOCC0OC0Q0:string);
var
OQCC0OC0Q0:OO000COCQ0;
OCCC0OC0Q0,O0000OC0Q0,OO000OC0Q0:string;
OQ000OC0Q0:TBytes;
OC000OC0Q0:TBytes;
O0O00OC0Q0:TBytes;
OOO00OC0Q0,OQO00OC0Q0:integer;
OCO00OC0Q0:string;
O0Q00OC0Q0:TSymmetricAlgorithm;
OOQ00OC0Q0,OQQ00OC0Q0,OCQ00OC0Q0:TBytes;
begin
{$IFNDEF VER9P}
SetLength(OC000OC0Q0,0);
SetLength(OQ000OC0Q0,0);
SetLength(OQQ00OC0Q0,0);
SetLength(O0O00OC0Q0,0);
{$ENDIF}
OQCC0OC0Q0:=OO000COCQ0.Create(O0CC0OC0Q0);
try
OCCC0OC0Q0:=Encoding.Default.GetString(OQCC0OC0Q0.O0C0OCOCQ0(Length(OPENSSH_AUTH_MAGIC)));
if not SameText(OCCC0OC0Q0,OPENSSH_AUTH_MAGIC)then
raise EScError.Create(seWrongDataFormat);
O0000OC0Q0:=Encoding.Default.GetString(OQCC0OC0Q0.OCO0OCOCQ0);
OO000OC0Q0:=Encoding.Default.GetString(OQCC0OC0Q0.OCO0OCOCQ0);
OQ000OC0Q0:=OQCC0OC0Q0.OCO0OCOCQ0;
OOO00OC0Q0:=OQCC0OC0Q0.OO00OCOCQ0;
if OOO00OC0Q0<>1 then
raise EScError.Create(seWrongDataFormat);
OQCC0OC0Q0.OCO0OCOCQ0;
OC000OC0Q0:=OQCC0OC0Q0.OCO0OCOCQ0;
finally
OQCC0OC0Q0.Free;
end;
if SameText(OO000OC0Q0,'bcrypt')then begin
if OOCC0OC0Q0='' then
raise EScError.Create('Password not specified');
OQCC0OC0Q0:=OO000COCQ0.Create(OQ000OC0Q0);
try
OQQ00OC0Q0:=OQCC0OC0Q0.OCO0OCOCQ0;
OQO00OC0Q0:=OQCC0OC0Q0.OO00OCOCQ0;
finally
OQCC0OC0Q0.Free;
end;
OOQ00OC0Q0:=OQCCO00OQ0.OCO0000OQ0(OOCC0OC0Q0,OQQ00OC0Q0,OQO00OC0Q0,32+16);
SetLength(OCQ00OC0Q0,16);
Move(OOQ00OC0Q0[32],OCQ00OC0Q0[0],16);
SetLength(OOQ00OC0Q0,32);
O0Q00OC0Q0:=OOOQ0C0OQ0.OQOQ0C0OQ0(OOOQ0C0OQ0.OOCC0C0OQ0(O0000OC0Q0),OOQ00OC0Q0,OCQ00OC0Q0);
O0Q00OC0Q0.CreateDecryptor.TransformBlock(@OC000OC0Q0[0],0,Length(OC000OC0Q0),@OC000OC0Q0[0],0);
end
else
if not SameText(OO000OC0Q0,'none')then
raise EScError.Create('Unsupported key encryption');
OQCC0OC0Q0:=OO000COCQ0.Create(OC000OC0Q0);
try
if OQCC0OC0Q0.OO00OCOCQ0<>OQCC0OC0Q0.OO00OCOCQ0 then
raise EScError.Create(seWrongDataFormat);
OCO00OC0Q0:=Encoding.Default.GetString(OQCC0OC0Q0.OCO0OCOCQ0);
if SameText(OCO00OC0Q0,ED25519_TYPE_HEADER)then begin
OC0OCQC0Q0:=OQOQQOQOQ0;
O0O00OC0Q0:=OQCC0OC0Q0.OCO0OCOCQ0;
if Length(O0O00OC0Q0)<>32 then
raise EScError.Create(seWrongDataFormat);
O0QCC0C0Q0.OOCO0O0OQ0:=OQOOQOQOQ0;
O0QCC0C0Q0.OQCO0O0OQ0:=OCOCO00OQ0.Create;
OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).O0QCO00OQ0:=O0OCO00OQ0;
O0QCC0C0Q0.OCCO0O0OQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0CC0O0OQ0(O0O00OC0Q0,0,Length(O0O00OC0Q0));
O0O00OC0Q0:=OQCC0OC0Q0.OCO0OCOCQ0;
if Length(O0O00OC0Q0)<>64 then
raise EScError.Create(seWrongDataFormat);
O0QCC0C0Q0.O00QCO0OQ0:=T32BytesField.Create(O0O00OC0Q0);
end
else
if SameText(OCO00OC0Q0,RSA_TYPE_HEADER)then begin
OC0OCQC0Q0:=OOOQQOQOQ0;
OCOCC0C0Q0.O000OO0OQ0:=OQCC0OC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.OCCCOO0OQ0:=OQCC0OC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.OOQCOO0OQ0:=OQCC0OC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.O0CCOO0OQ0:=OQCC0OC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.OQQCOO0OQ0:=OQCC0OC0Q0.OQC0OCOCQ0;
OCOCC0C0Q0.OCQCOO0OQ0:=OQCC0OC0Q0.OQC0OCOCQ0;
OCC0QQC0Q0;
end;
OOCOQ00OQ0:=True;
finally
OQCC0OC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.O0C0QOC0Q0(const OOC0QOC0Q0:TBytes;OQC0QOC0Q0:boolean);
var
OCC0QOC0Q0:OQOCCQOOQ0;
begin
OCC0QOC0Q0:=OQOCCQOOQ0.Create;
try
if OQC0QOC0Q0 then begin
if OCC0QOC0Q0.OOO0QQOOQ0(OQ0CCCOOQ0,OOC0QOC0Q0)then
OC0OCQC0Q0:=OOOQQOQOQ0
else
if OCC0QOC0Q0.OOO0QQOOQ0(OC0CCCOOQ0,OOC0QOC0Q0)then
OC0OCQC0Q0:=OOOQQOQOQ0
else
if OCC0QOC0Q0.OOO0QQOOQ0(O0OCCCOOQ0,OOC0QOC0Q0)then
OC0OCQC0Q0:=O0OQQOQOQ0
else
Exit;
end
else begin
if OCC0QOC0Q0.OOO0QQOOQ0(OOOCCCOOQ0,OOC0QOC0Q0)then
OC0OCQC0Q0:=OOOQQOQOQ0
else
if OCC0QOC0Q0.OOO0QQOOQ0(OQOCCCOOQ0,OOC0QOC0Q0)then
OC0OCQC0Q0:=O0OQQOQOQ0
else
Exit;
end;
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
if OQC0QOC0Q0 then begin
FreeAndNil(OCOCC0C0Q0.OOQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OQQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OCQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.O0CCOO0OQ0);
end
else begin
OCOCC0C0Q0.OOQCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['D'].OCQOOQOOQ0);
OCOCC0C0Q0.OQQCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['P'].OCQOOQOOQ0);
OCOCC0C0Q0.OCQCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['Q'].OCQOOQOOQ0);
OCOCC0C0Q0.O0CCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['U'].OCQOOQOOQ0);
OCC0QQC0Q0;
end;
OCOCC0C0Q0.O000OO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['PubMod'].OCQOOQOOQ0);
OCOCC0C0Q0.OCCCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['PubExp'].OCQOOQOOQ0);
end;
O0OQQOQOQ0:begin
OQOCC0C0Q0.OOOCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['P'].OCQOOQOOQ0);
OQOCC0C0Q0.OQOCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['Q'].OCQOOQOOQ0);
OQOCC0C0Q0.O0OCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['G'].OCQOOQOOQ0);
if OQC0QOC0Q0 then begin
FreeAndNil(OQOCC0C0Q0.OC0COO0OQ0);
OQOCC0C0Q0.OCOCOO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['Y'].OCQOOQOOQ0);
end
else begin
OQOCC0C0Q0.OC0COO0OQ0:=TBigInteger.Create(OCC0QOC0Q0['X'].OCQOOQOOQ0);
OQC0QQC0Q0;
end;
end;
OQOQQOQOQ0:
raise EScError.Create(seWrongDataFormat);
else
Assert(False);
end;
OOCOQ00OQ0:=True;
finally
OCC0QOC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.O00OQOC0Q0(const OO0OQOC0Q0,OQ0OQOC0Q0:TBytes);
var
OC0OQOC0Q0:OQOCCQOOQ0;
begin
OC0OQOC0Q0:=OQOCCQOOQ0.Create;
try
OC0OCQC0Q0:=O0OQQOQOQ0;
if not OC0OQOC0Q0.OOO0QQOOQ0(OCOCCCOOQ0,OO0OQOC0Q0)then
OOQOCQC0Q0;
OQOCC0C0Q0.OCOCOO0OQ0:=TBigInteger.Create(OC0OQOC0Q0['Y'].OCQOOQOOQ0);
if not OC0OQOC0Q0.OOO0QQOOQ0(O0QCCCOOQ0,OQ0OQOC0Q0)then
OOQOCQC0Q0;
OQOCC0C0Q0.OOOCOO0OQ0:=TBigInteger.Create(OC0OQOC0Q0['P'].OCQOOQOOQ0);
OQOCC0C0Q0.OQOCOO0OQ0:=TBigInteger.Create(OC0OQOC0Q0['Q'].OCQOOQOOQ0);
OQOCC0C0Q0.O0OCOO0OQ0:=TBigInteger.Create(OC0OQOC0Q0['G'].OCQOOQOOQ0);
OOCOQ00OQ0:=True;
finally
OC0OQOC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.O0OOQOC0Q0(const OOOOQOC0Q0,OQOOQOC0Q0:TBytes);
begin
OC0OCQC0Q0:=OQOQQOQOQ0;
OOQCCOC0Q0(OQOOQOC0Q0);
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
O0QCC0C0Q0.OCCO0O0OQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0CC0O0OQ0(OOOOQOC0Q0,0,Length(OOOOQOC0Q0));
OOCOQ00OQ0:=True;
end;
procedure OO0OCQC0Q0.OCOOQOC0Q0(const O0QOQOC0Q0:TBytes;OOQOQOC0Q0:OQOCO00OQ0);
begin
OC0OCQC0Q0:=OQOQQOQOQ0;
O0QCC0C0Q0.OOCO0O0OQ0:=OQOOQOQOQ0;
O0QCC0C0Q0.OQCO0O0OQ0:=OCOCO00OQ0.Create;
OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).O0QCO00OQ0:=OOQOQOC0Q0;
O0QCC0C0Q0.OCCO0O0OQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0CC0O0OQ0(O0QOQOC0Q0,0,Length(O0QOQOC0Q0));
OOCOQ00OQ0:=True;
end;
procedure OO0OCQC0Q0.O0C00OC0Q0(const OOC00OC0Q0:TBytes);
var
OQC00OC0Q0:OQOCCQOOQ0;
OCC00OC0Q0:string;
O00O0OC0Q0,OO0O0OC0Q0:TBytes;
OQ0O0OC0Q0:boolean;
OC0O0OC0Q0:OQOCO00OQ0;
begin
OQC00OC0Q0:=OQOCCQOOQ0.Create;
try
if not OQC00OC0Q0.OOO0QQOOQ0(OOQCCCOOQ0,OOC00OC0Q0)then
Exit;
OQ0O0OC0Q0:=False;
OC0O0OC0Q0:=OC0CO00OQ0;
OCC00OC0Q0:=OQC00OC0Q0['PrivateKeyAlgorithm']['Algorithm'].OCOOOQOOQ0;
if OCC00OC0Q0=OID_RSA_ENCRYPTION then
OC0OCQC0Q0:=OOOQQOQOQ0
else
if OCC00OC0Q0=OID_DSA_ENCRYPTION then
OC0OCQC0Q0:=O0OQQOQOQ0
else
if OCC00OC0Q0=OID_EC_PUBLIC_KEY then
OC0OCQC0Q0:=OQOQQOQOQ0
else
if OCC00OC0Q0=OID_X25519 then begin
OC0OCQC0Q0:=OQOQQOQOQ0;
OQ0O0OC0Q0:=True;
OC0O0OC0Q0:=OC0CO00OQ0;
end
else
if OCC00OC0Q0=OID_Ed25519 then begin
OC0OCQC0Q0:=OQOQQOQOQ0;
OQ0O0OC0Q0:=True;
OC0O0OC0Q0:=O0OCO00OQ0;
end
else
Exit;
SetLength(OO0O0OC0Q0,0);
SetLength(O00O0OC0Q0,0);
O00O0OC0Q0:=OQC00OC0Q0['PrivateKeyAlgorithm']['Parameters'].O0OOOQOOQ0;
OO0O0OC0Q0:=OQC00OC0Q0['PrivateKey'].OQOOOQOOQ0;
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
if not OQC00OC0Q0.OOO0QQOOQ0(OC0O0COOQ0,OO0O0OC0Q0)then
Exit;
OCOCC0C0Q0.O000OO0OQ0:=TBigInteger.Create(OQC00OC0Q0['PubMod'].OCQOOQOOQ0);
OCOCC0C0Q0.OCCCOO0OQ0:=TBigInteger.Create(OQC00OC0Q0['PubExp'].OCQOOQOOQ0);
OCOCC0C0Q0.OOQCOO0OQ0:=TBigInteger.Create(OQC00OC0Q0['D'].OCQOOQOOQ0);
OCOCC0C0Q0.OQQCOO0OQ0:=TBigInteger.Create(OQC00OC0Q0['P'].OCQOOQOOQ0);
OCOCC0C0Q0.OCQCOO0OQ0:=TBigInteger.Create(OQC00OC0Q0['Q'].OCQOOQOOQ0);
OCOCC0C0Q0.O0CCOO0OQ0:=TBigInteger.Create(OQC00OC0Q0['U'].OCQOOQOOQ0);
OCC0QQC0Q0;
end;
O0OQQOQOQ0:begin
if not OQC00OC0Q0.OOO0QQOOQ0(O0QCCCOOQ0,O00O0OC0Q0)then
Exit;
OQOCC0C0Q0.OOOCOO0OQ0:=TBigInteger.Create(OQC00OC0Q0['P'].OCQOOQOOQ0);
OQOCC0C0Q0.OQOCOO0OQ0:=TBigInteger.Create(OQC00OC0Q0['Q'].OCQOOQOOQ0);
OQOCC0C0Q0.O0OCOO0OQ0:=TBigInteger.Create(OQC00OC0Q0['G'].OCQOOQOOQ0);
if not OQC00OC0Q0.OOO0QQOOQ0(OQQCCCOOQ0,OO0O0OC0Q0)then
Exit;
OQOCC0C0Q0.OC0COO0OQ0:=TBigInteger.Create(OQC00OC0Q0['X'].OCQOOQOOQ0);
OQC0QQC0Q0;
end;
OQOQQOQOQ0:begin
if OQ0O0OC0Q0 then
O00CCOC0Q0(OO0O0OC0Q0,OC0O0OC0Q0)
else
OQQQCOC0Q0(OO0O0OC0Q0,O00O0OC0Q0);
if not OOCOQ00OQ0 then
Exit;
end;
else
Assert(False);
end;
OOCOQ00OQ0:=True;
finally
OQC00OC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.O0OO0OC0Q0(const OOOO0OC0Q0:TBytes;const OQOO0OC0Q0:string);
var
OCOO0OC0Q0:OQOCCQOOQ0;
O0QO0OC0Q0:string;
OOQO0OC0Q0:TBytes;
OQQO0OC0Q0:TBytes;
OCQO0OC0Q0:TSymmetricAlgorithm;
begin
SetLength(OOQO0OC0Q0,0);
SetLength(OQQO0OC0Q0,0);
OCOO0OC0Q0:=OQOCCQOOQ0.Create;
try
if not OCOO0OC0Q0.OOO0QQOOQ0(OCQCCCOOQ0,OOOO0OC0Q0)then
Exit;
O0QO0OC0Q0:=OCOO0OC0Q0['EncryptionAlgorithm']['Algorithm'].OCOOOQOOQ0;
OQQO0OC0Q0:=OCOO0OC0Q0['EncryptedData'].OQOOOQOOQ0;
OOQO0OC0Q0:=OCOO0OC0Q0['EncryptionAlgorithm']['Parameters'].O0OOOQOOQ0;
OCQO0OC0Q0:=OQCCO00OQ0.OQOO000OQ0(O0QO0OC0Q0,OOQO0OC0Q0,OQOO0OC0Q0);
if OCQO0OC0Q0=nil then
Exit;
OCQO0OC0Q0.CreateDecryptor.TransformBlock(OQQO0OC0Q0,0,Length(OQQO0OC0Q0));
O0C00OC0Q0(OQQO0OC0Q0);
finally
OCOO0OC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.O0CO0OC0Q0(const OOCO0OC0Q0:TBytes;const OQCO0OC0Q0:string);
var
OCCO0OC0Q0:OO000COCQ0;
O00QCOC0Q0,OO0QCOC0Q0:TBytes;
OQ0QCOC0Q0:string;
OC0QCOC0Q0:integer;
O0OQCOC0Q0:TSymmetricAlgorithm;
OOOQCOC0Q0:OCCCCOQOQ0;
OQOQCOC0Q0,OCOQCOC0Q0:TBytes;
begin
OCCO0OC0Q0:=OO000COCQ0.Create(OOCO0OC0Q0);
try
OC0QCOC0Q0:=OCCO0OC0Q0.OO00OCOCQ0;
if OC0QCOC0Q0<>IETF_MAGIC_VAL then
Exit;
OCCO0OC0Q0.OO00OCOCQ0;
SetLength(OO0QCOC0Q0,0);
SetLength(O00QCOC0Q0,0);
O00QCOC0Q0:=OCCO0OC0Q0.OCO0OCOCQ0;
OQ0QCOC0Q0:=Encoding.Default.GetString(O00QCOC0Q0);
if OQ0QCOC0Q0=IETF_RSA then
OC0OCQC0Q0:=OOOQQOQOQ0
else
if OQ0QCOC0Q0=IETF_DSA then
OC0OCQC0Q0:=O0OQQOQOQ0
else
Exit;
O00QCOC0Q0:=OCCO0OC0Q0.OCO0OCOCQ0;
OQ0QCOC0Q0:=Encoding.Default.GetString(O00QCOC0Q0);
OOOQCOC0Q0:=OOOQ0C0OQ0.OOCC0C0OQ0(STripleDES_cbc);
if OQ0QCOC0Q0=STripleDES_cbc then begin
SetLength(OCOQCOC0Q0,OOOQ0C0OQ0.OCOC0C0OQ0(OOOQCOC0Q0));
FillChar(OCOQCOC0Q0[0],Length(OCOQCOC0Q0),0);
SetLength(OQOQCOC0Q0,0);
OQOQCOC0Q0:=OQCCO00OQ0.OCQ0O00OQ0(O00OCOQOQ0,OQCO0OC0Q0,nil,OOOQ0C0OQ0.OOOC0C0OQ0(OOOQCOC0Q0),1,True);
O0OQCOC0Q0:=OOOQ0C0OQ0.OQOQ0C0OQ0(OOOQCOC0Q0,OQOQCOC0Q0,OCOQCOC0Q0);
FillChar(OQOQCOC0Q0[0],Length(OQOQCOC0Q0),0);
OO0QCOC0Q0:=OCCO0OC0Q0.OCO0OCOCQ0;
O0OQCOC0Q0.CreateDecryptor.TransformBlock(OO0QCOC0Q0,0,Length(OO0QCOC0Q0));
end
else
if OQ0QCOC0Q0=SNone then
OO0QCOC0Q0:=OCCO0OC0Q0.OCO0OCOCQ0
else
Exit;
finally
OCCO0OC0Q0.Free;
end;
OCCO0OC0Q0:=OO000COCQ0.Create(OO0QCOC0Q0);
try
OCCO0OC0Q0.OO00OCOCQ0;
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
OCOCC0C0Q0.OCCCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OCOCC0C0Q0.OOQCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OCOCC0C0Q0.O000OO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OCOCC0C0Q0.O0CCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OCOCC0C0Q0.OCQCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OCOCC0C0Q0.OQQCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OCC0QQC0Q0;
end;
O0OQQOQOQ0:begin
OCCO0OC0Q0.OO00OCOCQ0;
OQOCC0C0Q0.OOOCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OQOCC0C0Q0.O0OCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OQOCC0C0Q0.OQOCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OQOCC0C0Q0.OCOCOO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
OQOCC0C0Q0.OC0COO0OQ0:=OCCO0OC0Q0.OQ000COCQ0;
end;
OQOQQOQOQ0:
raise EScError.Create(seWrongDataFormat);
else
Assert(False);
end;
finally
OCCO0OC0Q0.Free;
end;
OOCOQ00OQ0:=True;
end;
procedure OO0OCQC0Q0.O0QQCOC0Q0(const OOQQCOC0Q0:TBytes);
begin
OOOC0OC0Q0(OOQQCOC0Q0);
end;
procedure OO0OCQC0Q0.OQQQCOC0Q0(const OCQQCOC0Q0,O0CQCOC0Q0:TBytes);
var
OOCQCOC0Q0:OQOCCQOOQ0;
OQCQCOC0Q0:OOO0QCOOQ0;
OCCQCOC0Q0:string;
begin
OOCQCOC0Q0:=OQOCCQOOQ0.Create;
try
OC0OCQC0Q0:=OQOQQOQOQ0;
if not OOCQCOC0Q0.OOO0QQOOQ0(O0QO0COOQ0,OCQQCOC0Q0)then
Exit;
OQCQCOC0Q0:=OOCQCOC0Q0['Params'].OCC0OQOOQ0;
if not OQCQCOC0Q0.OOOOOQOOQ0 then
OOQCCOC0Q0(OQCQCOC0Q0)
else
if Length(O0CQCOC0Q0)>0 then
OOQCCOC0Q0(O0CQCOC0Q0)
else
raise EScError.Create(seUnknownECParametersFormat);
if not(O0QCC0C0Q0.OQCO0O0OQ0 is OO0QCO0OQ0)then
raise EScError.Create(seUnknownECParametersFormat);
OCCQCOC0Q0:=OQ0COCOOQ0(OOCQCOC0Q0['PrivateKey'].OQOOOQOOQ0);
O0QCC0C0Q0.O00QCO0OQ0:=TBigInteger.Create(OCCQCOC0Q0,16);
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
O0QCC0C0Q0.OCCO0O0OQ0:=O0QCC0C0Q0.OQCO0O0OQ0.OOQC0O0OQ0(OO0QCO0OQ0(O0QCC0C0Q0.OQCO0O0OQ0).OQOQCO0OQ0,O0QCC0C0Q0.O00QCO0OQ0);
OOCOQ00OQ0:=True;
finally
OOCQCOC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.O00CCOC0Q0(const OO0CCOC0Q0:TBytes;OQ0CCOC0Q0:OQOCO00OQ0);
var
OC0CCOC0Q0:OQOCCQOOQ0;
O0OCCOC0Q0:TBytes;
begin
OC0CCOC0Q0:=OQOCCQOOQ0.Create;
try
OC0OCQC0Q0:=OQOQQOQOQ0;
if not OC0CCOC0Q0.OOO0QQOOQ0(OCOO0COOQ0,OO0CCOC0Q0)then
Exit;
SetLength(O0OCCOC0Q0,0);
O0OCCOC0Q0:=OC0CCOC0Q0.OQQ0QQOOQ0.OQOOOQOOQ0;
if Length(O0OCCOC0Q0)<>32 then
Exit;
O0QCC0C0Q0.OOCO0O0OQ0:=OQOOQOQOQ0;
O0QCC0C0Q0.OQCO0O0OQ0:=OCOCO00OQ0.Create;
OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).O0QCO00OQ0:=OQ0CCOC0Q0;
O0QCC0C0Q0.O00QCO0OQ0:=T32BytesField.Create(O0OCCOC0Q0);
O0QCC0C0Q0.OCCO0O0OQ0:=OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).OOQCO00OQ0(T32BytesField(O0QCC0C0Q0.O00QCO0OQ0));
OOCOQ00OQ0:=True;
finally
OC0CCOC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OOOCCOC0Q0(const OQOCCOC0Q0:TBytes;OCOCCOC0Q0:OQOCO00OQ0);
var
O0QCCOC0Q0:OQOCCQOOQ0;
begin
O0QCC0C0Q0.OOCO0O0OQ0:=OQOOQOQOQ0;
O0QCC0C0Q0.OQCO0O0OQ0:=OCOCO00OQ0.Create;
OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).O0QCO00OQ0:=OCOCCOC0Q0;
if Length(OQOCCOC0Q0)=0 then
Exit;
O0QCCOC0Q0:=OQOCCQOOQ0.Create;
try
if not O0QCCOC0Q0.OOO0QQOOQ0(O00O0COOQ0,OQOCCOC0Q0)then
raise EScError.Create(seUnknownECParametersFormat);
case O0QCCOC0Q0['Parameters'].OQQOOQOOQ0 of
1:
OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).O0QCO00OQ0:=OC0CO00OQ0;
2:
OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).O0QCO00OQ0:=O0OCO00OQ0;
else
raise EScError.Create(seUnknownECParametersFormat);
end;
finally
O0QCCOC0Q0.Free;
end;
end;
function OO0OCQC0Q0.O0Q0COC0Q0:TBytes;
var
OOQ0COC0Q0:OQOCCQOOQ0;
begin
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
OOQ0COC0Q0:=OQOCCQOOQ0.Create;
try
if not OOQ0COC0Q0.OOO0QQOOQ0(O00O0COOQ0)then
raise EScError.Create(seUnsupportedECParameters);
case OCOCO00OQ0(O0QCC0C0Q0.OQCO0O0OQ0).O0QCO00OQ0 of
OC0CO00OQ0:
OOQ0COC0Q0['Parameters'].OQQOOQOOQ0:=1;
O0OCO00OQ0:
OOQ0COC0Q0['Parameters'].OQQOOQOOQ0:=2;
else
raise EScError.Create(seUnsupportedECParameters);
end;
Result:=OOQ0COC0Q0.O0O0QQOOQ0;
finally
OOQ0COC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OOQCCOC0Q0(const OQQCCOC0Q0:TBytes);
var
OCQCCOC0Q0:OQOCCQOOQ0;
begin
OCQCCOC0Q0:=OQOCCQOOQ0.Create;
try
if not OCQCCOC0Q0.OOO0QQOOQ0(OO0O0COOQ0,OQQCCOC0Q0)then
raise EScError.Create(seUnknownECParametersFormat);
OOQCCOC0Q0(OCQCCOC0Q0.OQQ0QQOOQ0.OCC0OQOOQ0);
finally
OCQCCOC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OOQCCOC0Q0(O0CCCOC0Q0:OOO0QCOOQ0);
var
OOCCCOC0Q0,OQCCCOC0Q0:OOO0QCOOQ0;
OCCCCOC0Q0,O000COC0Q0:OOO0QCOOQ0;
OO00COC0Q0:OO0QCO0OQ0;
OQ00COC0Q0:TBytes;
OC00COC0Q0:string;
O0O0COC0Q0,OOO0COC0Q0,OQO0COC0Q0,OCO0COC0Q0:integer;
begin
Assert(O0QCC0C0Q0.OQCO0O0OQ0=nil);
if SameText(O0CCCOC0Q0.OO0Q0QOOQ0,'Specified')then begin
OOCCCOC0Q0:=O0CCCOC0Q0['FieldID'];
OCCCCOC0Q0:=OOCCCOC0Q0['Params'];
if OOCCCOC0Q0['FieldType'].O0COOQOOQ0=OID_PRIME_FIELD then begin
if not SameText(OCCCCOC0Q0.OO0Q0QOOQ0,'PrimeP')then
raise EScError.Create(seUnknownECParametersFormat);
OO00COC0Q0:=OOCQQO0OQ0.Create;
O0QCC0C0Q0.OQCO0O0OQ0:=OO00COC0Q0;
OC00COC0Q0:=OQ0COCOOQ0(OCCCCOC0Q0.OQOOOQOOQ0);
OO00COC0Q0.OQ0QCO0OQ0:=TBigInteger.Create(OC00COC0Q0,16);
end
else
if OOCCCOC0Q0['FieldType'].O0COOQOOQ0=OID_CHARACTERISTIC_TWO_FIELD then begin
if not SameText(OCCCCOC0Q0.OO0Q0QOOQ0,'CharacteristicTwo')then
raise EScError.Create(seUnknownECParametersFormat);
OO00COC0Q0:=OCQ0QO0OQ0.Create;
O0QCC0C0Q0.OQCO0O0OQ0:=OO00COC0Q0;
O0O0COC0Q0:=OCCCCOC0Q0['M'].OQQOOQOOQ0;
OO00COC0Q0.OQ0QCO0OQ0:=TBigInteger.Create(1);
OO00COC0Q0.OQ0QCO0OQ0.SetBit(O0O0COC0Q0);
O000COC0Q0:=OCCCCOC0Q0['Params'].OCC0OQOOQ0;
if SameText(O000COC0Q0.OO0Q0QOOQ0,'Trinomial')then begin
OOO0COC0Q0:=O000COC0Q0.OQQOOQOOQ0;
OO00COC0Q0.OQ0QCO0OQ0.SetBit(OOO0COC0Q0);
end
else
if SameText(O000COC0Q0.OO0Q0QOOQ0,'Pentanomial')then begin
OOO0COC0Q0:=O000COC0Q0['k1'].OQQOOQOOQ0;
OO00COC0Q0.OQ0QCO0OQ0.SetBit(OOO0COC0Q0);
OQO0COC0Q0:=O000COC0Q0['k2'].OQQOOQOOQ0;
OO00COC0Q0.OQ0QCO0OQ0.SetBit(OQO0COC0Q0);
OCO0COC0Q0:=O000COC0Q0['k3'].OQQOOQOOQ0;
OO00COC0Q0.OQ0QCO0OQ0.SetBit(OCO0COC0Q0);
end
else
raise EScError.Create(seUnknownECParametersFormat);
end
else
raise EScError.Create(seUnknownECParametersFormat);
OO00COC0Q0.O0QQ0O0OQ0:=OO00COC0Q0.OQ0QCO0OQ0.BitCount shr 3;
if(OO00COC0Q0.OQ0QCO0OQ0.BitCount and 7)>0 then
Inc(OO00COC0Q0.O0QQ0O0OQ0);
OQCCCOC0Q0:=O0CCCOC0Q0['Curve'];
OC00COC0Q0:=OQ0COCOOQ0(OQCCCOC0Q0['A'].OQOOOQOOQ0);
OO00COC0Q0.OC0QCO0OQ0:=TBigInteger.Create(OC00COC0Q0,16);
OC00COC0Q0:=OQ0COCOOQ0(OQCCCOC0Q0['B'].OQOOOQOOQ0);
OO00COC0Q0.O0OQCO0OQ0:=TBigInteger.Create(OC00COC0Q0,16);
OO00COC0Q0.OCOQCO0OQ0:=OQCCCOC0Q0['Seed'].OQOOOQOOQ0;
OC00COC0Q0:=OQ0COCOOQ0(O0CCCOC0Q0['Order'].OQOOOQOOQ0);
OO00COC0Q0.OOOQCO0OQ0:=TBigInteger.Create(OC00COC0Q0,16);
OO00COC0Q0.O0QQCO0OQ0:=O0CCCOC0Q0['Cofactor'].OQQOOQOOQ0;
OO00COC0Q0.OCQCCO0OQ0;
SetLength(OQ00COC0Q0,0);
OQ00COC0Q0:=O0CCCOC0Q0['Base'].OQOOOQOOQ0;
OO00COC0Q0.OQOQCO0OQ0:=OOOO0O0OQ0(OO00COC0Q0.O0CC0O0OQ0(OQ00COC0Q0,0,Length(OQ00COC0Q0)));
end
else
if SameText(O0CCCOC0Q0.OO0Q0QOOQ0,'Named')then begin
O0QCC0C0Q0.OOCO0O0OQ0:=OCQOC0Q0Q0.OOQCQ0Q0Q0(O0CCCOC0Q0.O0COOQOOQ0);
O0QCC0C0Q0.OQCO0O0OQ0:=OQ00Q0Q0Q0[O0QCC0C0Q0.OOCO0O0OQ0].CryptographyClass.Create(OQ00Q0Q0Q0[O0QCC0C0Q0.OOCO0O0OQ0]);
end
else
raise EScError.Create(seUnknownECParametersFormat);
end;
function OO0OCQC0Q0.OQQ0COC0Q0:TBytes;
var
OCQ0COC0Q0:OQOCCQOOQ0;
O0C0COC0Q0,OOC0COC0Q0,OQC0COC0Q0:OOO0QCOOQ0;
OCC0COC0Q0,O00OCOC0Q0:OOO0QCOOQ0;
OO0OCOC0Q0:OO0QCO0OQ0;
OQ0OCOC0Q0:TIntArr;
OC0OCOC0Q0:string;
begin
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
OCQ0COC0Q0:=OQOCCQOOQ0.Create;
try
if not OCQ0COC0Q0.OOO0QQOOQ0(OO0O0COOQ0)then
raise EScError.Create(seUnknownECParametersFormat);
if not O0QCC0C0Q0.OQCO0O0OQ0.OCOQ0O0OQ0 then begin
OO0OCOC0Q0:=OO0QCO0OQ0(O0QCC0C0Q0.OQCO0O0OQ0);
OCQ0COC0Q0.OQQ0QQOOQ0.O00OOQOOQ0('Specified');
O0C0COC0Q0:=OCQ0COC0Q0['Specified'];
O0C0COC0Q0['Version'].OQQOOQOOQ0:=1;
OOC0COC0Q0:=O0C0COC0Q0['FieldID'];
if IsClass(O0QCC0C0Q0.OQCO0O0OQ0,OOCQQO0OQ0)then begin
OOC0COC0Q0['FieldType'].O0COOQOOQ0:=OID_PRIME_FIELD;
OOC0COC0Q0['Params'].O00OOQOOQ0('PrimeP');
OOC0COC0Q0['PrimeP'].OQOOOQOOQ0:=OO0OCOC0Q0.OQQQ0O0OQ0(OO0OCOC0Q0.OQ0QCO0OQ0);
end
else
if IsClass(O0QCC0C0Q0.OQCO0O0OQ0,OCQ0QO0OQ0)then begin
OOC0COC0Q0['FieldType'].O0COOQOOQ0:=OID_CHARACTERISTIC_TWO_FIELD;
OOC0COC0Q0['Params'].O00OOQOOQ0('CharacteristicTwo');
OCC0COC0Q0:=OOC0COC0Q0['Params'];
SetLength(OQ0OCOC0Q0,0);
OQ0OCOC0Q0:=OO0OCOC0Q0.OQ0QCO0OQ0.GetSetBitsArray;
OCC0COC0Q0['M'].OQQOOQOOQ0:=OQ0OCOC0Q0[0];
if Length(OQ0OCOC0Q0)=3 then begin
OCC0COC0Q0['Basis'].O0COOQOOQ0:=OID_CHARACTERISTIC_TWO_BASIS_2;
OCC0COC0Q0['Params'].O00OOQOOQ0('Trinomial');
O00OCOC0Q0:=OCC0COC0Q0['Trinomial'];
O00OCOC0Q0.OQQOOQOOQ0:=OQ0OCOC0Q0[1];
end
else
if Length(OQ0OCOC0Q0)=5 then begin
OCC0COC0Q0['Basis'].O0COOQOOQ0:=OID_CHARACTERISTIC_TWO_BASIS_3;
OCC0COC0Q0['Params'].O00OOQOOQ0('Pentanomial');
O00OCOC0Q0:=OCC0COC0Q0['Pentanomial'];
O00OCOC0Q0['k1'].OQQOOQOOQ0:=OQ0OCOC0Q0[3];
O00OCOC0Q0['k2'].OQQOOQOOQ0:=OQ0OCOC0Q0[2];
O00OCOC0Q0['k3'].OQQOOQOOQ0:=OQ0OCOC0Q0[1];
end
else
raise EScError.Create(seUnsupportedECParameters);
end
else
if IsClass(O0QCC0C0Q0.OQCO0O0OQ0,OCOCO00OQ0)then begin
raise EScError.Create(seUnsupportedECParameters);
end
else
raise EScError.Create(seUnsupportedECParameters);
OQC0COC0Q0:=O0C0COC0Q0['Curve'];
OC0OCOC0Q0:=OO0OCOC0Q0.OC0QCO0OQ0.ToString(16);
OQC0COC0Q0['A'].OQOOOQOOQ0:=OCOCOCOOQ0(OC0OCOC0Q0);
OC0OCOC0Q0:=OO0OCOC0Q0.O0OQCO0OQ0.ToString(16);
OQC0COC0Q0['B'].OQOOOQOOQ0:=OCOCOCOOQ0(OC0OCOC0Q0);
if Length(OO0OCOC0Q0.OCOQCO0OQ0)>0 then
OQC0COC0Q0['Seed'].OQOOOQOOQ0:=OO0OCOC0Q0.OCOQCO0OQ0;
OC0OCOC0Q0:=OO0OCOC0Q0.OOOQCO0OQ0.ToString(16);
O0C0COC0Q0['Order'].OQOOOQOOQ0:=OCOCOCOOQ0(OC0OCOC0Q0);
O0C0COC0Q0['Cofactor'].OQQOOQOOQ0:=OO0OCOC0Q0.O0QQCO0OQ0;
O0C0COC0Q0['Base'].OQOOOQOOQ0:=OO0OCOC0Q0.O0000O0OQ0(OO0OCOC0Q0.OQOQCO0OQ0);
end
else begin
OCQ0COC0Q0.OQQ0QQOOQ0.O00OOQOOQ0('Named');
OCQ0COC0Q0['Named'].O0COOQOOQ0:=OCQOC0Q0Q0.OCQCQ0Q0Q0(O0QCC0C0Q0.OOCO0O0OQ0);
end;
Result:=OCQ0COC0Q0.O0O0QQOOQ0;
finally
OCQ0COC0Q0.Free;
end;
end;
function OO0OCQC0Q0.O0OOCOC0Q0(OOOOCOC0Q0:boolean):TBytes;
var
OQOOCOC0Q0:OQOCCQOOQ0;
begin
Assert(OOCOQ00OQ0=True);
OQOOCOC0Q0:=OQOCCQOOQ0.Create;
try
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
if OOOOCOC0Q0 then begin
if not OQOOCOC0Q0.OOO0QQOOQ0(OQ0O0COOQ0)then
raise EScError.Create(seWrongDataFormat);
end
else begin
if not OQOOCOC0Q0.OOO0QQOOQ0(OC0O0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQOOCOC0Q0['Version'].OQQOOQOOQ0:=0;
OQOOCOC0Q0['D'].OCQOOQOOQ0:=OCOCC0C0Q0.OOQCOO0OQ0.GetBytes;
OQOOCOC0Q0['P'].OCQOOQOOQ0:=OCOCC0C0Q0.OQQCOO0OQ0.GetBytes;
OQOOCOC0Q0['Q'].OCQOOQOOQ0:=OCOCC0C0Q0.OCQCOO0OQ0.GetBytes;
OQOOCOC0Q0['U'].OCQOOQOOQ0:=OCOCC0C0Q0.O0CCOO0OQ0.GetBytes;
OQOOCOC0Q0['DP'].OCQOOQOOQ0:=OCOCC0C0Q0.OOCCOO0OQ0.GetBytes;
OQOOCOC0Q0['DQ'].OCQOOQOOQ0:=OCOCC0C0Q0.OQCCOO0OQ0.GetBytes;
end;
OQOOCOC0Q0['PubMod'].OCQOOQOOQ0:=OCOCC0C0Q0.O000OO0OQ0.GetBytes;
OQOOCOC0Q0['PubExp'].OCQOOQOOQ0:=OCOCC0C0Q0.OCCCOO0OQ0.GetBytes;
end;
O0OQQOQOQ0:begin
if OOOOCOC0Q0 then begin
if not OQOOCOC0Q0.OOO0QQOOQ0(O0OO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
end
else begin
if not OQOOCOC0Q0.OOO0QQOOQ0(OOOO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQOOCOC0Q0['Version'].OQQOOQOOQ0:=0;
OQOOCOC0Q0['X'].OCQOOQOOQ0:=OQOCC0C0Q0.OC0COO0OQ0.GetBytes;
end;
OQOOCOC0Q0['P'].OCQOOQOOQ0:=OQOCC0C0Q0.OOOCOO0OQ0.GetBytes;
OQOOCOC0Q0['Q'].OCQOOQOOQ0:=OQOCC0C0Q0.OQOCOO0OQ0.GetBytes;
OQOOCOC0Q0['G'].OCQOOQOOQ0:=OQOCC0C0Q0.O0OCOO0OQ0.GetBytes;
OQOOCOC0Q0['Y'].OCQOOQOOQ0:=OQOCC0C0Q0.OCOCOO0OQ0.GetBytes;
end;
OQOQQOQOQ0:begin
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
if OOOOCOC0Q0 then begin
if not OQOOCOC0Q0.OOO0QQOOQ0(OQOO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
if IsClass(O0QCC0C0Q0.OQCO0O0OQ0,OCOCO00OQ0)then begin
OQOOCOC0Q0['Algorithm']['Algorithm'].O0COOQOOQ0:=OID_X25519_PUBLICKEY;
OQOOCOC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0:=O0Q0COC0Q0;
OQOOCOC0Q0['SubjectPublicKey'].OQOOOQOOQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0000O0OQ0(O0QCC0C0Q0.OCCO0O0OQ0);
end
else begin
OQOOCOC0Q0['Algorithm']['Algorithm'].O0COOQOOQ0:=OID_EC_PUBLIC_KEY;
OQOOCOC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0:=OQQ0COC0Q0;
OQOOCOC0Q0['SubjectPublicKey'].OQOOOQOOQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0000O0OQ0(O0QCC0C0Q0.OCCO0O0OQ0);
end;
end
else begin
if IsClass(O0QCC0C0Q0.OQCO0O0OQ0,OCOCO00OQ0)then begin
if not OQOOCOC0Q0.OOO0QQOOQ0(OCOO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQOOCOC0Q0.OQQ0QQOOQ0.OQOOOQOOQ0:=T32BytesField(O0QCC0C0Q0.O00QCO0OQ0).GetBytes;
end
else begin
if not OQOOCOC0Q0.OOO0QQOOQ0(O0QO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQOOCOC0Q0['Version'].OQQOOQOOQ0:=1;
OQOOCOC0Q0['PrivateKey'].OQOOOQOOQ0:=O0QCC0C0Q0.OQCO0O0OQ0.OQQQ0O0OQ0(O0QCC0C0Q0.O00QCO0OQ0 as TBigInteger);
OQOOCOC0Q0['Params'].O0OOOQOOQ0:=OQQ0COC0Q0;
OQOOCOC0Q0['PublicKey'].OQOOOQOOQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0000O0OQ0(O0QCC0C0Q0.OCCO0O0OQ0);
end;
end;
end;
else
Assert(False);
end;
Result:=OQOOCOC0Q0.O0O0QQOOQ0;
finally
OQOOCOC0Q0.Free;
end;
end;
function OO0OCQC0Q0.OOQOCOC0Q0:TBytes;
var
OQQOCOC0Q0:OQOCCQOOQ0;
OCQOCOC0Q0:OOO0QCOOQ0;
begin
Assert(OOCOQ00OQ0=True);
OQQOCOC0Q0:=OQOCCQOOQ0.Create;
try
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
if not OQQOCOC0Q0.OOO0QQOOQ0(OOQO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQQOCOC0Q0['Version'].OQQOOQOOQ0:=0;
OQQOCOC0Q0['PrivateKey']['Version'].OQQOOQOOQ0:=0;
OQQOCOC0Q0['PubMod'].OCQOOQOOQ0:=OCOCC0C0Q0.O000OO0OQ0.GetBytes;
OQQOCOC0Q0['PubExp'].OCQOOQOOQ0:=OCOCC0C0Q0.OCCCOO0OQ0.GetBytes;
OQQOCOC0Q0['D'].OCQOOQOOQ0:=OCOCC0C0Q0.OOQCOO0OQ0.GetBytes;
OQQOCOC0Q0['P'].OCQOOQOOQ0:=OCOCC0C0Q0.OQQCOO0OQ0.GetBytes;
OQQOCOC0Q0['Q'].OCQOOQOOQ0:=OCOCC0C0Q0.OCQCOO0OQ0.GetBytes;
OQQOCOC0Q0['U'].OCQOOQOOQ0:=OCOCC0C0Q0.O0CCOO0OQ0.GetBytes;
OQQOCOC0Q0['DP'].OCQOOQOOQ0:=OCOCC0C0Q0.OOCCOO0OQ0.GetBytes;
OQQOCOC0Q0['DQ'].OCQOOQOOQ0:=OCOCC0C0Q0.OQCCOO0OQ0.GetBytes;
end;
O0OQQOQOQ0:begin
if not OQQOCOC0Q0.OOO0QQOOQ0(OQQO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQQOCOC0Q0['Version'].OQQOOQOOQ0:=0;
OQQOCOC0Q0['P'].OCQOOQOOQ0:=OQOCC0C0Q0.OOOCOO0OQ0.GetBytes;
OQQOCOC0Q0['Q'].OCQOOQOOQ0:=OQOCC0C0Q0.OQOCOO0OQ0.GetBytes;
OQQOCOC0Q0['G'].OCQOOQOOQ0:=OQOCC0C0Q0.O0OCOO0OQ0.GetBytes;
OQQOCOC0Q0['X'].OCQOOQOOQ0:=OQOCC0C0Q0.OC0COO0OQ0.GetBytes;
end;
OQOQQOQOQ0:begin
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
if IsClass(O0QCC0C0Q0.OQCO0O0OQ0,OCOCO00OQ0)then begin
if not OQQOCOC0Q0.OOO0QQOOQ0(OCQO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQQOCOC0Q0['Version'].OQQOOQOOQ0:=0;
OQQOCOC0Q0['PrivateKeyPoint'].OQOOOQOOQ0:=T32BytesField(O0QCC0C0Q0.O00QCO0OQ0).GetBytes;
end
else begin
if not OQQOCOC0Q0.OOO0QQOOQ0(O0CO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OQQOCOC0Q0['Version'].OQQOOQOOQ0:=0;
OQQOCOC0Q0['PrivateKeyAlgorithm']['Parameters'].O0OOOQOOQ0:=OQQ0COC0Q0;
OCQOCOC0Q0:=OQQOCOC0Q0['PrivateKey'];
OCQOCOC0Q0['Version'].OQQOOQOOQ0:=1;
OCQOCOC0Q0['PrivateKey'].OQOOOQOOQ0:=O0QCC0C0Q0.OQCO0O0OQ0.OQQQ0O0OQ0(O0QCC0C0Q0.O00QCO0OQ0 as TBigInteger);
OCQOCOC0Q0['PublicKey'].OQOOOQOOQ0:=O0QCC0C0Q0.OQCO0O0OQ0.O0000O0OQ0(O0QCC0C0Q0.OCCO0O0OQ0);
end;
end;
else
Assert(False);
end;
Result:=OQQOCOC0Q0.O0O0QQOOQ0;
finally
OQQOCOC0Q0.Free;
end;
end;
function OO0OCQC0Q0.O0COCOC0Q0(const OOCOCOC0Q0:string;OQCOCOC0Q0:OCCCCOQOQ0):TBytes;
var
OCCOCOC0Q0:OQOCCQOOQ0;
O00QQOC0Q0:TBytes;
OO0QQOC0Q0:TBytes;
OQ0QQOC0Q0,OC0QQOC0Q0,O0OQQOC0Q0:integer;
OOOQQOC0Q0,OQOQQOC0Q0:TBytes;
OCOQQOC0Q0:Word;
O0QQQOC0Q0:string;
OOQQQOC0Q0:TSymmetricAlgorithm;
begin
O00QQOC0Q0:=OOQOCOC0Q0;
O0QQQOC0Q0:=OOOQ0C0OQ0.OCCQCC0OQ0(OQCOCOC0Q0);
OQ0QQOC0Q0:=Length(O00QQOC0Q0);
O0OQQOC0Q0:=OOOQ0C0OQ0.OCOC0C0OQ0(OQCOCOC0Q0);
OC0QQOC0Q0:=OQ0QQOC0Q0 mod O0OQQOC0Q0;
if OC0QQOC0Q0>0 then begin
OC0QQOC0Q0:=O0OQQOC0Q0-OC0QQOC0Q0;
if OC0QQOC0Q0>0 then begin
SetLength(O00QQOC0Q0,OQ0QQOC0Q0+OC0QQOC0Q0);
System.FillChar(O00QQOC0Q0[OQ0QQOC0Q0],OC0QQOC0Q0,OC0QQOC0Q0);
end;
end;
if O0OOQCQ0Q0=nil then
raise Exception.Create(SInternalError);
OCOQQOC0Q0:=2048;
SetLength(OOOQQOC0Q0,O0OQQOC0Q0);
O0OOQCQ0Q0.Random(OOOQQOC0Q0,0,Length(OOOQQOC0Q0));
SetLength(OQOQQOC0Q0,O0OQQOC0Q0);
O0OOQCQ0Q0.Random(OQOQQOC0Q0,0,Length(OQOQQOC0Q0));
OO0QQOC0Q0:=OQCCO00OQ0.OCQOO00OQ0(OOCOCOC0Q0,OOOQQOC0Q0,OOOQ0C0OQ0.OOOC0C0OQ0(OQCOCOC0Q0),OCOQQOC0Q0);
OOQQQOC0Q0:=OOOQ0C0OQ0.OQOQ0C0OQ0(OQCOCOC0Q0,OO0QQOC0Q0,OQOQQOC0Q0);
FillChar(OO0QQOC0Q0[0],Length(OO0QQOC0Q0),0);
OOQQQOC0Q0.CreateEncryptor.TransformBlock(O00QQOC0Q0,0,Length(O00QQOC0Q0));
OCCOCOC0Q0:=OQOCCQOOQ0.Create;
try
if not OCCOCOC0Q0.OOO0QQOOQ0(OOCO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
OCCOCOC0Q0['Algo'].O0COOQOOQ0:=O0QQQOC0Q0;
OCCOCOC0Q0['Iters'].OQQOOQOOQ0:=OCOQQOC0Q0;
OCCOCOC0Q0['Salt'].OQOOOQOOQ0:=OOOQQOC0Q0;
OCCOCOC0Q0['IV'].OQOOOQOOQ0:=OQOQQOC0Q0;
OCCOCOC0Q0['EncryptedData'].OQOOOQOOQ0:=O00QQOC0Q0;
Result:=OCCOCOC0Q0.O0O0QQOOQ0;
finally
OCCOCOC0Q0.Free;
end;
end;
function OO0OCQC0Q0.OQQQQOC0Q0(const OCQQQOC0Q0:string):TBytes;
var
O0CQQOC0Q0:OOO00COCQ0;
OOCQQOC0Q0:integer;
OQCQQOC0Q0:TBytes;
OCCQQOC0Q0:TSymmetricAlgorithm;
O00CQOC0Q0:OCCCCOQOQ0;
OO0CQOC0Q0,OQ0CQOC0Q0,OC0CQOC0Q0:TBytes;
begin
O0CQQOC0Q0:=OOO00COCQ0.Create;
try
O0CQQOC0Q0.OOCQ0COCQ0(0);
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
O0CQQOC0Q0.OQO00COCQ0(OCOCC0C0Q0.OCCCOO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OCOCC0C0Q0.OOQCOO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OCOCC0C0Q0.O000OO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OCOCC0C0Q0.O0CCOO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OCOCC0C0Q0.OCQCOO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OCOCC0C0Q0.OQQCOO0OQ0);
end;
O0OQQOQOQ0:begin
O0CQQOC0Q0.OOCQ0COCQ0(0);
O0CQQOC0Q0.OQO00COCQ0(OQOCC0C0Q0.OOOCOO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OQOCC0C0Q0.O0OCOO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OQOCC0C0Q0.OQOCOO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OQOCC0C0Q0.OCOCOO0OQ0);
O0CQQOC0Q0.OQO00COCQ0(OQOCC0C0Q0.OC0COO0OQ0);
end;
OQOQQOQOQ0:
raise EScError.Create(seNotCompatibleFormatWithECKey);
else
Assert(False);
end;
O00CQOC0Q0:=OC0CCOQOQ0;
OOCQQOC0Q0:=0;
if OCQQQOC0Q0<>'' then begin
OOCQQOC0Q0:=O0CQQOC0Q0.O0000COCQ0 mod OOOQ0C0OQ0.OCOC0C0OQ0(O00CQOC0Q0);
if OOCQQOC0Q0>0 then begin
OOCQQOC0Q0:=OOOQ0C0OQ0.OCOC0C0OQ0(O00CQOC0Q0)-OOCQQOC0Q0;
if OOCQQOC0Q0>0 then begin
SetLength(OQCQQOC0Q0,OOCQQOC0Q0);
System.FillChar(OQCQQOC0Q0[0],OOCQQOC0Q0,OOCQQOC0Q0);
O0CQQOC0Q0.OQ0Q0COCQ0(OQCQQOC0Q0);
end;
end;
end;
SetLength(OC0CQOC0Q0,0);
OC0CQOC0Q0:=O0CQQOC0Q0.OQCOOCOCQ0;
PutIntBE(Length(OC0CQOC0Q0)-OOCQQOC0Q0-4,TValueArr(OC0CQOC0Q0),0);
if OCQQQOC0Q0<>'' then begin
SetLength(OQ0CQOC0Q0,OOOQ0C0OQ0.OCOC0C0OQ0(O00CQOC0Q0));
FillChar(OQ0CQOC0Q0[0],Length(OQ0CQOC0Q0),0);
SetLength(OO0CQOC0Q0,0);
OO0CQOC0Q0:=OQCCO00OQ0.OCQ0O00OQ0(O00OCOQOQ0,OCQQQOC0Q0,nil,OOOQ0C0OQ0.OOOC0C0OQ0(O00CQOC0Q0),1,True);
OCCQQOC0Q0:=OOOQ0C0OQ0.OQOQ0C0OQ0(O00CQOC0Q0,OO0CQOC0Q0,OQ0CQOC0Q0);
FillChar(OO0CQOC0Q0[0],Length(OO0CQOC0Q0),0);
OCCQQOC0Q0.CreateEncryptor.TransformBlock(OC0CQOC0Q0,0,Length(OC0CQOC0Q0));
end;
O0CQQOC0Q0.OOCOOCOCQ0;
O0CQQOC0Q0.OOCQ0COCQ0(integer(IETF_MAGIC_VAL));
O0CQQOC0Q0.OOCQ0COCQ0(0);
case OC0OCQC0Q0 of
OOOQQOQOQ0:
O0CQQOC0Q0.OO0C0COCQ0(IETF_RSA);
O0OQQOQOQ0:
O0CQQOC0Q0.OO0C0COCQ0(IETF_DSA);
OQOQQOQOQ0:
raise EScError.Create(seNotCompatibleFormatWithECKey);
else
Assert(False);
end;
if OCQQQOC0Q0='' then
O0CQQOC0Q0.OO0C0COCQ0(SNone)
else
O0CQQOC0Q0.OO0C0COCQ0(STripleDES_cbc);
O0CQQOC0Q0.OQOC0COCQ0(OC0CQOC0Q0);
Result:=O0CQQOC0Q0.OQCOOCOCQ0;
PutIntBE(Length(Result),TValueArr(Result),4);
finally
O0CQQOC0Q0.Free;
end;
end;
function OO0OCQC0Q0.O0OCQOC0Q0:TBytes;
begin
Result:=OCOOCOC0Q0;
end;
function OO0OCQC0Q0.OCOOCOC0Q0:TBytes;
var
O0QOCOC0Q0:OOO00COCQ0;
begin
O0QOCOC0Q0:=OOO00COCQ0.Create;
try
O0QOCOC0Q0.OO0C0COCQ0(OOOQ0C0OQ0.OO000C0OQ0(OC0OCQC0Q0,O0QCC0C0Q0.OOCO0O0OQ0));
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
O0QOCOC0Q0.OQQC0COCQ0(OCOCC0C0Q0.OCCCOO0OQ0.GetBytes);
O0QOCOC0Q0.OQQC0COCQ0(OCOCC0C0Q0.O000OO0OQ0.GetBytes);
end;
O0OQQOQOQ0:begin
O0QOCOC0Q0.OQQC0COCQ0(OQOCC0C0Q0.OOOCOO0OQ0.GetBytes);
O0QOCOC0Q0.OQQC0COCQ0(OQOCC0C0Q0.OQOCOO0OQ0.GetBytes);
O0QOCOC0Q0.OQQC0COCQ0(OQOCC0C0Q0.O0OCOO0OQ0.GetBytes);
O0QOCOC0Q0.OQQC0COCQ0(OQOCC0C0Q0.OCOCOO0OQ0.GetBytes);
end;
OQOQQOQOQ0:begin
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
if not IsClass(O0QCC0C0Q0.OQCO0O0OQ0,OCOCO00OQ0)then
O0QOCOC0Q0.OO0C0COCQ0(OCQOC0Q0Q0.OCCCQ0Q0Q0(O0QCC0C0Q0.OOCO0O0OQ0));
O0QOCOC0Q0.OQOC0COCQ0(O0QCC0C0Q0.OQCO0O0OQ0.O0000O0OQ0(O0QCC0C0Q0.OCCO0O0OQ0));
end;
else
Assert(False);
end;
Result:=O0QOCOC0Q0.OQCOOCOCQ0;
finally
O0QOCOC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OC0Q0OC0Q0(O0OQ0OC0Q0:TStream;const OOOQ0OC0Q0:TBytes;const OQOQ0OC0Q0:string);
var
OCOQ0OC0Q0:string;
O0QQ0OC0Q0:TBytes;
begin
OCOQ0OC0Q0:=OOOQ0C0OQ0.OO000C0OQ0(OC0OCQC0Q0,O0QCC0C0Q0.OOCO0O0OQ0)+' ';
O0OQ0OC0Q0.WriteBuffer(Encoding.Default.GetBytes(OCOQ0OC0Q0)[0],Length(OCOQ0OC0Q0));
Assert(Length(OOOQ0OC0Q0)>0);
O0QQ0OC0Q0:=TBase64.Encode(OOOQ0OC0Q0);
O0OQ0OC0Q0.WriteBuffer(O0QQ0OC0Q0[0],Length(O0QQ0OC0Q0));
OCOQ0OC0Q0:=' '+OQOQ0OC0Q0+#10;
O0OQ0OC0Q0.WriteBuffer(Encoding.Default.GetBytes(OCOQ0OC0Q0)[0],Length(OCOQ0OC0Q0));
end;
const
O0Q0OQQ0Q0=$6;
OOQ0OQQ0Q0=$7;
OQQ0OQQ0Q0=$2000;
OCQ0OQQ0Q0=$A000;
O0C0OQQ0Q0=$200;
OOC0OQQ0Q0=$400;
OQC0OQQ0Q0=(OQQ0OQQ0Q0 or OOC0OQQ0Q0);
OCC0OQQ0Q0=(OQQ0OQQ0Q0 or O0C0OQQ0Q0);
O00OOQQ0Q0=(OCQ0OQQ0Q0 or OOC0OQQ0Q0);
type
OO0OOQQ0Q0=record
OQ0OOQQ0Q0:byte;
OC0OOQQ0Q0:byte;
O0OOOQQ0Q0:word;
OOOOOQQ0Q0:cardinal;
end;
function OO0OCQC0Q0.OQ00QOC0Q0(OC00QOC0Q0:cardinal):OO00OO0OQ0;
var
O0O0QOC0Q0,OOO0QOC0Q0,OQO0QOC0Q0:cardinal;
begin
O0O0QOC0Q0:=8;
OOO0QOC0Q0:=12;
with Result do begin
OQ00OO0OQ0:=4;
OC00OO0OQ0:=OC00QOC0Q0 shr 3;
O0O0OO0OQ0:=OC00QOC0Q0 shr 4;
OOO0OO0OQ0:=OC00QOC0Q0 shr 4;
OQO0OO0OQ0:=OC00QOC0Q0 shr 4;
OCO0OO0OQ0:=OC00QOC0Q0 shr 4;
O0Q0OO0OQ0:=OC00QOC0Q0 shr 4;
OOQ0OO0OQ0:=OC00QOC0Q0 shr 3;
OQ0OOO0OQ0:=O0O0QOC0Q0+OOO0QOC0Q0+OC00OO0OQ0+O0O0OO0OQ0+OOO0OO0OQ0+OQO0OO0OQ0+OCO0OO0OQ0+O0Q0OO0OQ0+OOQ0OO0OQ0;
OC0OOO0OQ0:=O0O0QOC0Q0+OOO0QOC0Q0+OC00OO0OQ0;
OQO0QOC0Q0:=O0O0QOC0Q0;
OQQ0OO0OQ0:=OQO0QOC0Q0+8;
OCQ0OO0OQ0:=OQO0QOC0Q0+OOO0QOC0Q0;
O0C0OO0OQ0:=OCQ0OO0OQ0+OC00OO0OQ0;
OOC0OO0OQ0:=O0C0OO0OQ0+O0O0OO0OQ0;
OQC0OO0OQ0:=OOC0OO0OQ0+OOO0OO0OQ0;
OCC0OO0OQ0:=OQC0OO0OQ0+OQO0OO0OQ0;
O00OOO0OQ0:=OCC0OO0OQ0+OCO0OO0OQ0;
OO0OOO0OQ0:=O00OOO0OQ0+O0Q0OO0OQ0;
end;
end;
function OO0OCQC0Q0.OCO0QOC0Q0(O0Q0QOC0Q0:cardinal):O0OOOO0OQ0;
var
OOQ0QOC0Q0,OQQ0QOC0Q0,OCQ0QOC0Q0:cardinal;
begin
OOQ0QOC0Q0:=8;
OQQ0QOC0Q0:=8;
with Result do begin
OOOOOO0OQ0:=O0Q0QOC0Q0 shr 3;
OQOOOO0OQ0:=20;
OCOOOO0OQ0:=O0Q0QOC0Q0 shr 3;
O0QOOO0OQ0:=20;
OOQOOO0OQ0:=O0Q0QOC0Q0 shr 3;
OQQOOO0OQ0:=4;
OCQOOO0OQ0:=20;
O0OQ0O0OQ0:=OOQ0QOC0Q0+OQQ0QOC0Q0+OOOOOO0OQ0+OQOOOO0OQ0+OCOOOO0OQ0+O0QOOO0OQ0+OQQOOO0OQ0+OCQOOO0OQ0;
OOOQ0O0OQ0:=OOQ0QOC0Q0+OQQ0QOC0Q0+OOOOOO0OQ0+OQOOOO0OQ0+OCOOOO0OQ0+OOQOOO0OQ0+OQQOOO0OQ0+OCQOOO0OQ0;
OCQ0QOC0Q0:=OOQ0QOC0Q0;
O0COOO0OQ0:=OCQ0QOC0Q0+OQQ0QOC0Q0;
OOCOOO0OQ0:=O0COOO0OQ0+OOOOOO0OQ0;
OQCOOO0OQ0:=OOCOOO0OQ0+OQOOOO0OQ0;
OCCOOO0OQ0:=OQCOOO0OQ0+OCOOOO0OQ0;
O00Q0O0OQ0:=OCCOOO0OQ0+O0QOOO0OQ0;
OO0Q0O0OQ0:=OCCOOO0OQ0+OOQOOO0OQ0;
OQ0Q0O0OQ0:=O00Q0O0OQ0+OQQOOO0OQ0;
OC0Q0O0OQ0:=OO0Q0O0OQ0+OQQOOO0OQ0;
end;
end;
procedure OO0OCQC0Q0.OOOCQOC0Q0(const OQOCQOC0Q0:TBytes);
procedure OCOCQOC0Q0(O0QCQOC0Q0:integer;OOQCQOC0Q0:Boolean);
var
OQQCQOC0Q0:OO00OO0OQ0;
begin
OQQCQOC0Q0:=OQ00QOC0Q0(O0QCQOC0Q0);
OCOCC0C0Q0.O000OO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQQCQOC0Q0.OCQ0OO0OQ0,OQQCQOC0Q0.OC00OO0OQ0));
OCOCC0C0Q0.OCCCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQQCQOC0Q0.OQQ0OO0OQ0,OQQCQOC0Q0.OQ00OO0OQ0));
if OOQCQOC0Q0 then begin
OCOCC0C0Q0.OQQCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQQCQOC0Q0.O0C0OO0OQ0,OQQCQOC0Q0.O0O0OO0OQ0));
OCOCC0C0Q0.OCQCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQQCQOC0Q0.OOC0OO0OQ0,OQQCQOC0Q0.OOO0OO0OQ0));
OCOCC0C0Q0.O0CCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQQCQOC0Q0.O00OOO0OQ0,OQQCQOC0Q0.O0Q0OO0OQ0));
OCOCC0C0Q0.OOQCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQQCQOC0Q0.OO0OOO0OQ0,OQQCQOC0Q0.OOQ0OO0OQ0));
OCC0QQC0Q0;
end
else begin
FreeAndNil(OCOCC0C0Q0.OOQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OQQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.OCQCOO0OQ0);
FreeAndNil(OCOCC0C0Q0.O0CCOO0OQ0);
end;
end;
procedure OCQCQOC0Q0(O0CCQOC0Q0:integer;OOCCQOC0Q0:Boolean);
var
OQCCQOC0Q0:O0OOOO0OQ0;
begin
OQCCQOC0Q0:=OCO0QOC0Q0(O0CCQOC0Q0);
OQOCC0C0Q0.OOOCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQCCQOC0Q0.O0COOO0OQ0,OQCCQOC0Q0.OOOOOO0OQ0));
OQOCC0C0Q0.OQOCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQCCQOC0Q0.OOCOOO0OQ0,OQCCQOC0Q0.OQOOOO0OQ0));
OQOCC0C0Q0.O0OCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQCCQOC0Q0.OQCOOO0OQ0,OQCCQOC0Q0.OCOOOO0OQ0));
if OOCCQOC0Q0 then begin
OQOCC0C0Q0.OC0COO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQCCQOC0Q0.OCCOOO0OQ0,OQCCQOC0Q0.O0QOOO0OQ0));
OQC0QQC0Q0;
end
else begin
OQOCC0C0Q0.OCOCOO0OQ0:=TBigInteger.Create(TBigInteger.GetBigIntegerLE(OQOCQOC0Q0,OQCCQOC0Q0.OCCOOO0OQ0,OQCCQOC0Q0.OOQOOO0OQ0));
FreeAndNil(OQOCC0C0Q0.OC0COO0OQ0);
end;
end;
var
OCCCQOC0Q0:OO0OOQQ0Q0;
O000QOC0Q0:cardinal;
OO00QOC0Q0:cardinal;
begin
if Length(OQOCQOC0Q0)<16 then
OOQOCQC0Q0;
OCCCQOC0Q0.OQ0OOQQ0Q0:=OQOCQOC0Q0[0];
OCCCQOC0Q0.OC0OOQQ0Q0:=OQOCQOC0Q0[1];
OCCCQOC0Q0.O0OOOQQ0Q0:=BitConverter.ToInt16(OQOCQOC0Q0,2);
OCCCQOC0Q0.OOOOOQQ0Q0:=BitConverter.ToInt32(OQOCQOC0Q0,4);
if(OCCCQOC0Q0.OQ0OOQQ0Q0<>O0Q0OQQ0Q0)and(OCCCQOC0Q0.OQ0OOQQ0Q0<>OOQ0OQQ0Q0)then
raise EScError.Create(seWrongDataFormat);
O000QOC0Q0:=BitConverter.ToUInt32(OQOCQOC0Q0,8);
OO00QOC0Q0:=BitConverter.ToUInt32(OQOCQOC0Q0,12);
if(OCCCQOC0Q0.OOOOOQQ0Q0=OQC0OQQ0Q0)or(OCCCQOC0Q0.OOOOOQQ0Q0=O00OOQQ0Q0)then begin
if((OCCCQOC0Q0.OQ0OOQQ0Q0=O0Q0OQQ0Q0)and(O000QOC0Q0=$31415352))or
((OCCCQOC0Q0.OQ0OOQQ0Q0=OOQ0OQQ0Q0)and(O000QOC0Q0=$32415352))then
OC0OCQC0Q0:=OOOQQOQOQ0
else
OOQOCQC0Q0;
end
else
if OCCCQOC0Q0.OOOOOQQ0Q0=OCC0OQQ0Q0 then begin
if((OCCCQOC0Q0.OQ0OOQQ0Q0=O0Q0OQQ0Q0)and(O000QOC0Q0=$31535344))or
((OCCCQOC0Q0.OQ0OOQQ0Q0=OOQ0OQQ0Q0)and(O000QOC0Q0=$32535344))then
OC0OCQC0Q0:=O0OQQOQOQ0
else
OOQOCQC0Q0;
end
else
raise EScError.Create(seWrongDataFormat);
case OC0OCQC0Q0 of
OOOQQOQOQ0:
OCOCQOC0Q0(OO00QOC0Q0,OCCCQOC0Q0.OQ0OOQQ0Q0=OOQ0OQQ0Q0);
O0OQQOQOQ0:
OCQCQOC0Q0(OO00QOC0Q0,OCCCQOC0Q0.OQ0OOQQ0Q0=OOQ0OQQ0Q0);
OQOQQOQOQ0:
raise EScError.Create(seWrongDataFormat);
else
Assert(False);
end;
OOCOQ00OQ0:=True;
end;
{$IFDEF MSWINDOWS}
procedure OQOOOQQ0Q0(var OCOOOQQ0Q0:TBytes;O0QOOQQ0Q0,OOQOOQQ0Q0:integer;const OQQOOQQ0Q0:TBytes);
begin
Buffer.BlockCopy(OQQOOQQ0Q0,0,OCOOOQQ0Q0,O0QOOQQ0Q0,Length(OQQOOQQ0Q0));
if OOQOOQQ0Q0>Length(OQQOOQQ0Q0)then
FillChar(OCOOOQQ0Q0[O0QOOQQ0Q0+Length(OQQOOQQ0Q0)],OOQOOQQ0Q0-Length(OQQOOQQ0Q0),0);
end;
function OO0OCQC0Q0.OQQOQOC0Q0:TBytes;
var
OCQOQOC0Q0:TBytes;
O0COQOC0Q0:cardinal;
OOCOQOC0Q0:integer;
OQCOQOC0Q0:Byte;
OCCOQOC0Q0:OO00OO0OQ0;
begin
if not OC0COCC0Q0 then
raise EScError.Create(seKeyNotReady);
O0COQOC0Q0:=OOCQC0C0Q0;
OCCOQOC0Q0:=OQ00QOC0Q0(O0COQOC0Q0);
if OOCCQ0C0Q0 then begin
OQCOQOC0Q0:=OOQ0OQQ0Q0;
OOCOQOC0Q0:=20+(9*(O0COQOC0Q0 shr 4));
OCQOQOC0Q0:=Encoding.Default.GetBytes('RSA2');
end
else begin
OQCOQOC0Q0:=O0Q0OQQ0Q0;
OOCOQOC0Q0:=20+(O0COQOC0Q0 shr 3);
OCQOQOC0Q0:=Encoding.Default.GetBytes('RSA1');
end;
SetLength(Result,OOCOQOC0Q0);
Result[0]:=OQCOQOC0Q0;
Result[1]:=2;
Result[2]:=0;
Result[3]:=0;
PutIntLE(O00OOQQ0Q0,Result,4);
Buffer.BlockCopy(OCQOQOC0Q0,0,Result,8,4);
PutIntLE(O0COQOC0Q0,Result,12);
if Length(OCOCC0C0Q0.OCCCOO0OQ0.GetBytes)>4 then
raise EScError.Create(seLargeExpLength);
OQOOOQQ0Q0(Result,OCCOQOC0Q0.OCQ0OO0OQ0,OCCOQOC0Q0.OC00OO0OQ0,OCOCC0C0Q0.O000OO0OQ0.GetBytesLE);
OQOOOQQ0Q0(Result,OCCOQOC0Q0.OQQ0OO0OQ0,OCCOQOC0Q0.OQ00OO0OQ0,OCOCC0C0Q0.OCCCOO0OQ0.GetBytesLE);
if OOCCQ0C0Q0 then begin
OQOOOQQ0Q0(Result,OCCOQOC0Q0.O0C0OO0OQ0,OCCOQOC0Q0.O0O0OO0OQ0,OCOCC0C0Q0.OQQCOO0OQ0.GetBytesLE);
OQOOOQQ0Q0(Result,OCCOQOC0Q0.OOC0OO0OQ0,OCCOQOC0Q0.OOO0OO0OQ0,OCOCC0C0Q0.OCQCOO0OQ0.GetBytesLE);
OQOOOQQ0Q0(Result,OCCOQOC0Q0.OQC0OO0OQ0,OCCOQOC0Q0.OQO0OO0OQ0,OCOCC0C0Q0.OOCCOO0OQ0.GetBytesLE);
OQOOOQQ0Q0(Result,OCCOQOC0Q0.OCC0OO0OQ0,OCCOQOC0Q0.OCO0OO0OQ0,OCOCC0C0Q0.OQCCOO0OQ0.GetBytesLE);
OQOOOQQ0Q0(Result,OCCOQOC0Q0.O00OOO0OQ0,OCCOQOC0Q0.O0Q0OO0OQ0,OCOCC0C0Q0.O0CCOO0OQ0.GetBytesLE);
OQOOOQQ0Q0(Result,OCCOQOC0Q0.OO0OOO0OQ0,OCCOQOC0Q0.OOQ0OO0OQ0,OCOCC0C0Q0.OOQCOO0OQ0.GetBytesLE);
end;
end;
function OO0OCQC0Q0.O00QO0C0Q0:TBytes;
var
OO0QO0C0Q0:TBytes;
OQ0QO0C0Q0:cardinal;
OC0QO0C0Q0:integer;
O0OQO0C0Q0:Byte;
OOOQO0C0Q0:O0OOOO0OQ0;
begin
if not OC0COCC0Q0 then
raise EScError.Create(seKeyNotReady);
OQ0QO0C0Q0:=OOCQC0C0Q0;
OOOQO0C0Q0:=OCO0QOC0Q0(OQ0QO0C0Q0);
if OOCCQ0C0Q0 then begin
O0OQO0C0Q0:=OOQ0OQQ0Q0;
OC0QO0C0Q0:=OOOQO0C0Q0.O0OQ0O0OQ0;
OO0QO0C0Q0:=Encoding.Default.GetBytes('DSS2');
end
else begin
O0OQO0C0Q0:=O0Q0OQQ0Q0;
OC0QO0C0Q0:=OOOQO0C0Q0.OOOQ0O0OQ0;
OO0QO0C0Q0:=Encoding.Default.GetBytes('DSS1');
end;
SetLength(Result,OC0QO0C0Q0);
Result[0]:=O0OQO0C0Q0;
Result[1]:=2;
Result[2]:=0;
Result[3]:=0;
PutIntLE(OCC0OQQ0Q0,Result,4);
Buffer.BlockCopy(OO0QO0C0Q0,0,Result,8,4);
PutIntLE(OQ0QO0C0Q0,Result,12);
OQOOOQQ0Q0(Result,OOOQO0C0Q0.O0COOO0OQ0,OOOQO0C0Q0.OOOOOO0OQ0,OQOCC0C0Q0.OOOCOO0OQ0.GetBytesLE);
OQOOOQQ0Q0(Result,OOOQO0C0Q0.OOCOOO0OQ0,OOOQO0C0Q0.OQOOOO0OQ0,OQOCC0C0Q0.OQOCOO0OQ0.GetBytesLE);
OQOOOQQ0Q0(Result,OOOQO0C0Q0.OQCOOO0OQ0,OOOQO0C0Q0.OCOOOO0OQ0,OQOCC0C0Q0.O0OCOO0OQ0.GetBytesLE);
if OOCCQ0C0Q0 then begin
OQOOOQQ0Q0(Result,OOOQO0C0Q0.OCCOOO0OQ0,OOOQO0C0Q0.O0QOOO0OQ0,OQOCC0C0Q0.OC0COO0OQ0.GetBytesLE);
PutIntLE($FFFFFFFF,Result,OOOQO0C0Q0.O00Q0O0OQ0);
FillChar(Result[OOOQO0C0Q0.OQ0Q0O0OQ0],OOOQO0C0Q0.OCQOOO0OQ0,0);
end
else begin
OQOOOQQ0Q0(Result,OOOQO0C0Q0.OCCOOO0OQ0,OOOQO0C0Q0.OOQOOO0OQ0,OQOCC0C0Q0.OCOCOO0OQ0.GetBytesLE);
PutIntLE($FFFFFFFF,Result,OOOQO0C0Q0.OO0Q0O0OQ0);
FillChar(Result[OOOQO0C0Q0.OC0Q0O0OQ0],OOOQO0C0Q0.OCQOOO0OQ0,0);
end;
end;
{$ENDIF MSWINDOWS}
procedure OO0OCQC0Q0.OOQOC0C0Q0(const OCQOOQC0Q0:string;const OQQOC0C0Q0:boolean;const OCQOC0C0Q0:string;
const O0COC0C0Q0:OCCCCOQOQ0=OC0CCOQOQ0;const OOCOC0C0Q0:OCQQC00OQ0=OOOQC00OQ0;const OQCOC0C0Q0:string='');
var
OOCOOQC0Q0:TFileStream;
begin
OOCOOQC0Q0:=TFileStream.Create(OCQOOQC0Q0,fmCreate);
try
OOQOC0C0Q0(OOCOOQC0Q0,OQQOC0C0Q0,OCQOC0C0Q0,O0COC0C0Q0,OOCOC0C0Q0,OQCOC0C0Q0);
finally
OOCOOQC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OOQOC0C0Q0(OOCOOQC0Q0:TStream;const OQQOC0C0Q0:boolean;const OCQOC0C0Q0:string;
const O0COC0C0Q0:OCCCCOQOQ0=OC0CCOQOQ0;const OOCOC0C0Q0:OCQQC00OQ0=OOOQC00OQ0;const OQCOC0C0Q0:string='');
var
OCCOC0C0Q0,O00QQ0C0Q0:string;
OO0QQ0C0Q0:TBytes;
OQ0QQ0C0Q0:integer;
begin
if not OC0COCC0Q0 then
raise EScError.Create(seKeyNotReady);
if OQQOC0C0Q0 then begin
if not(OOCOC0C0Q0 in[OOOQC00OQ0,OOQQC00OQ0,OQQQC00OQ0])then
raise EScError.Create(seNotCompatibleFormatWithPublicKeyOnly);
if OCQOC0C0Q0<>'' then
raise EScError.Create(seNotCompatibleFormatWithPassphrase);
end
else
if not OOCCQ0C0Q0 then
raise EScError.Create(seKeyNotPrivate);
if(OCQOC0C0Q0<>'')and(OOCOC0C0Q0 in[OQOQC00OQ0,OCOQC00OQ0])then
raise EScError.Create(seNotCompatibleFormatWithPassphrase);
if(OQCOC0C0Q0<>'')and(OOCOC0C0Q0<>OOQQC00OQ0)and not OQQOC0C0Q0 then
raise EScError.Create(seNotCompatibleFormatWithComment);
SetLength(OO0QQ0C0Q0,0);
case OOCOC0C0Q0 of
OOOQC00OQ0,OQQQC00OQ0:begin
if OQQOC0C0Q0 then begin
if OOCOC0C0Q0=OQQQC00OQ0 then begin
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
OCCOC0C0Q0:=PKCS1_RSA_PUB_HEADER;
O00QQ0C0Q0:=PKCS1_RSA_PUB_FOOTER;
end;
O0OQQOQOQ0:begin
OCCOC0C0Q0:=PKCS1_DSA_PUB_HEADER;
O00QQ0C0Q0:=PKCS1_DSA_PUB_FOOTER;
end;
OQOQQOQOQ0:begin
OCCOC0C0Q0:=PKCS1_PUB_HEADER;
O00QQ0C0Q0:=PKCS1_PUB_FOOTER;
end;
else
Assert(False);
end;
OO0QQ0C0Q0:=O0OOCOC0Q0(True);
end
else begin
OO0QQ0C0Q0:=OCOOCOC0Q0;
OC0Q0OC0Q0(OOCOOQC0Q0,OO0QQ0C0Q0,OQCOC0C0Q0);
Exit;
end;
end
else begin
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
OCCOC0C0Q0:=PKCS1_RSA_PRIV_HEADER;
O00QQ0C0Q0:=PKCS1_RSA_PRIV_FOOTER;
end;
O0OQQOQOQ0:begin
OCCOC0C0Q0:=PKCS1_DSA_PRIV_HEADER;
O00QQ0C0Q0:=PKCS1_DSA_PRIV_FOOTER;
end;
OQOQQOQOQ0:begin
OCCOC0C0Q0:=EC_PRIV_HEADER;
O00QQ0C0Q0:=EC_PRIV_FOOTER;
end;
else
Assert(False);
end;
OO0QQ0C0Q0:=O0OOCOC0Q0(False);
end;
end;
OQOQC00OQ0,OCOQC00OQ0:begin
OCCOC0C0Q0:=PKCS8_HEADER;
O00QQ0C0Q0:=PKCS8_FOOTER;
OO0QQ0C0Q0:=OOQOCOC0Q0;
end;
O0QQC00OQ0:begin
OCCOC0C0Q0:=PKCS8_ENC_HEADER;
O00QQ0C0Q0:=PKCS8_ENC_FOOTER;
OO0QQ0C0Q0:=O0COCOC0Q0(OCQOC0C0Q0,O0COC0C0Q0);
end;
OOQQC00OQ0:begin
if OQQOC0C0Q0 then begin
OCCOC0C0Q0:=IETF_PUB_HEADER;
O00QQ0C0Q0:=IETF_PUB_FOOTER;
end
else begin
if OC0OCQC0Q0=OQOQQOQOQ0 then
raise EScError.Create(seNotCompatibleFormatWithECKey);
OCCOC0C0Q0:=IETF_PRIV_HEADER;
O00QQ0C0Q0:=IETF_PRIV_FOOTER;
end;
if OQQOC0C0Q0 then
OO0QQ0C0Q0:=O0OCQOC0Q0
else begin
if(OCQOC0C0Q0<>'')and(O0COC0C0Q0<>OC0CCOQOQ0)then
raise EScError.Create(seCipherNotSupported);
OO0QQ0C0Q0:=OQQQQOC0Q0(OCQOC0C0Q0);
end;
end;
else
Assert(False);
end;
Assert(Length(OO0QQ0C0Q0)>0);
if OOCOC0C0Q0=OQOQC00OQ0 then begin
OOCOOQC0Q0.WriteBuffer(OO0QQ0C0Q0[0],Length(OO0QQ0C0Q0));
end
else begin
O00QQ0QOQ0.OOOQQ0QOQ0(OOCOOQC0Q0,OCCOC0C0Q0);
if(OOCOC0C0Q0 in[OOOQC00OQ0,OQQQC00OQ0])and not OQQOC0C0Q0 and(OCQOC0C0Q0<>'')then
O00OOOC0Q0(OOCOOQC0Q0,OCQOC0C0Q0,O0COC0C0Q0,OO0QQ0C0Q0);
if(OOCOC0C0Q0=OOQQC00OQ0)and not OQQOC0C0Q0 then
OQ0QQ0C0Q0:=70
else
OQ0QQ0C0Q0:=O00OQCQ0Q0;
if OQCOC0C0Q0<>'' then
O0CCOQQ0Q0(OOCOOQC0Q0,Encoding.Default.GetBytes('Comment: '+OQCOC0C0Q0),OQ0QQ0C0Q0,True);
O0CCOQQ0Q0(OOCOOQC0Q0,TBase64.Encode(OO0QQ0C0Q0),OQ0QQ0C0Q0,False);
O00QQ0QOQ0.OOOQQ0QOQ0(OOCOOQC0Q0,O00QQ0C0Q0);
end;
end;
procedure OO0OCQC0Q0.OQQ0C0C0Q0(const OCQ0C0C0Q0:TBytes);
begin
OC0COCC0Q0:=False;
OOOCQOC0Q0(OCQ0C0C0Q0);
end;
procedure OO0OCQC0Q0.O0O0C0C0Q0(const OOO0C0C0Q0:TBytes;
const OQO0C0C0Q0:O00CC00OQ0;const OCO0C0C0Q0:OCOQQOQOQ0;const O0Q0C0C0Q0:boolean);
begin
OC0COCC0Q0:=False;
case OQO0C0C0Q0 of
OCCQC00OQ0:
OOOCQOC0Q0(OOO0C0C0Q0);
O0CQC00OQ0:
OQCQ0OC0Q0(OOO0C0C0Q0,OCO0C0C0Q0,O0Q0C0C0Q0);
OOCQC00OQ0:
O0C00OC0Q0(OOO0C0C0Q0);
{$IFNDEF MSWINDOWS}
OQCQC00OQ0:
O0C0QOC0Q0(OOO0C0C0Q0,O0Q0C0C0Q0);
{$ENDIF}
else
raise EScError.Create(seWrongDataFormat);
end;
OQQOCQC0Q0;
end;
function OO0OCQC0Q0.OOQ0C0C0Q0:TBytes;
begin
if not OC0COCC0Q0 then
raise EScError.Create(seKeyNotReady);
SetLength(Result,0);
{$IFDEF MSWINDOWS}
case OC0OCQC0Q0 of
OOOQQOQOQ0:
Result:=OQQOQOC0Q0;
O0OQQOQOQ0:
Result:=O00QO0C0Q0;
OQOQQOQOQ0:
raise EScError.Create(seNotCompatibleFormatWithECKey);
else
Assert(False);
end;
{$ELSE}
Result:=O0OOCOC0Q0(not OOCCQ0C0Q0);
{$ENDIF}
end;
class function OO0OCQC0Q0.OQOQO0C0Q0(const OCOQO0C0Q0:TBytes;O0QQO0C0Q0:integer;OOQQO0C0Q0:OC0OCOQOQ0):TBytes;
var
OQQQO0C0Q0:THashAlgorithm;
OCQQO0C0Q0,O0CQO0C0Q0,OOCQO0C0Q0,OQCQO0C0Q0:integer;
OCCQO0C0Q0,O00CO0C0Q0:TBytes;
begin
Result:=nil;
OQQQO0C0Q0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OOQQO0C0Q0);
try
OOCQO0C0Q0:=Length(OCOQO0C0Q0);
SetLength(OCCQO0C0Q0,OOCQO0C0Q0+4);
Move(OCOQO0C0Q0[0],OCCQO0C0Q0[0],OOCQO0C0Q0);
SetLength(O00CO0C0Q0,0);
O0CQO0C0Q0:=OQQQO0C0Q0.HashSize;
OCQQO0C0Q0:=0;
OQCQO0C0Q0:=0;
while OCQQO0C0Q0<O0QQO0C0Q0 do begin
PutIntBE(OQCQO0C0Q0,TValueArr(OCCQO0C0Q0),OOCQO0C0Q0);
O00CO0C0Q0:=OQQQO0C0Q0.ComputeHash(OCCQO0C0Q0);
if Result=nil then
Result:=O00CO0C0Q0
else begin
SetLength(Result,OCQQO0C0Q0+O0CQO0C0Q0);
Move(O00CO0C0Q0[0],Result[OCQQO0C0Q0],O0CQO0C0Q0);
end;
Inc(OCQQO0C0Q0,O0CQO0C0Q0);
Inc(OQCQO0C0Q0);
end;
SetLength(Result,O0QQO0C0Q0);
finally
OQQQO0C0Q0.Free;
end;
end;
function OO0OCQC0Q0.OO0CO0C0Q0(const OQ0CO0C0Q0:TBytes;OC0CO0C0Q0:O0QQOOOOQ0):TBytes;
var
O0OCO0C0Q0,OOOCO0C0Q0:integer;
OQOCO0C0Q0,OCOCO0C0Q0,O0QCO0C0Q0:integer;
OOQCO0C0Q0:TBytes;
OQQCO0C0Q0,OCQCO0C0Q0:TBytes;
O0CCO0C0Q0,OOCCO0C0Q0,OQCCO0C0Q0,OCCCO0C0Q0:TBytes;
O000O0C0Q0:integer;
begin
if O0OOQCQ0Q0=nil then
raise Exception.Create(SInternalError);
OQOCO0C0Q0:=O0CQC0C0Q0;
case OC0CO0C0Q0 of
O0OQOOOOQ0:begin
O0OCO0C0Q0:=Length(OQ0CO0C0Q0);
OOOCO0C0Q0:=OQOCO0C0Q0-O0OCO0C0Q0;
if OOOCO0C0Q0<11 then
raise EScError.CreateFmt(SErrorEncryptingData,[SMessageTooLong],seErrorEncryptingData);
SetLength(Result,OQOCO0C0Q0);
Result[0]:=0;
Result[1]:=2;
Result[OOOCO0C0Q0-1]:=0;
Move(OQ0CO0C0Q0[0],Result[OOOCO0C0Q0],O0OCO0C0Q0);
O0OOQCQ0Q0.Random(@Result[2],OOOCO0C0Q0-3);
for O000O0C0Q0:=2 to OOOCO0C0Q0-2 do
while Result[O000O0C0Q0]=0 do
O0OOQCQ0Q0.Random(@Result[O000O0C0Q0],1);
end;
OOOQOOOOQ0:begin
O0OCO0C0Q0:=Length(OQ0CO0C0Q0);
OOOCO0C0Q0:=OQOCO0C0Q0-O0OCO0C0Q0;
if OOOCO0C0Q0<(2+2*OOOQ0C0OQ0.OOQC0C0OQ0(OOOOCQC0Q0.OQQ0OOOOQ0))then
raise EScError.CreateFmt(SErrorEncryptingData,[SMessageTooLong],seErrorEncryptingData);
SetLength(OOQCO0C0Q0,0);
OOQCO0C0Q0:=OOOOCQC0Q0.O0Q0OOOOQ0;
OCOCO0C0Q0:=Length(OOQCO0C0Q0);
O0QCO0C0Q0:=OQOCO0C0Q0-OCOCO0C0Q0-1;
SetLength(OCCCO0C0Q0,O0QCO0C0Q0);
Move(OOQCO0C0Q0[0],OCCCO0C0Q0[0],OCOCO0C0Q0);
FillChar(OCCCO0C0Q0[OCOCO0C0Q0],O0QCO0C0Q0-O0OCO0C0Q0-OCOCO0C0Q0-1,0);
OCCCO0C0Q0[O0QCO0C0Q0-O0OCO0C0Q0-1]:=1;
Move(OQ0CO0C0Q0[0],OCCCO0C0Q0[O0QCO0C0Q0-O0OCO0C0Q0],O0OCO0C0Q0);
SetLength(OQCCO0C0Q0,OCOCO0C0Q0);
O0OOQCQ0Q0.Random(@OQCCO0C0Q0[0],OCOCO0C0Q0);
SetLength(OOCCO0C0Q0,0);
OOCCO0C0Q0:=OQOQO0C0Q0(OQCCO0C0Q0,O0QCO0C0Q0,OOOOCQC0Q0.OCQ0OOOOQ0);
SetLength(OCQCO0C0Q0,O0QCO0C0Q0);
for O000O0C0Q0:=0 to O0QCO0C0Q0-1 do
OCQCO0C0Q0[O000O0C0Q0]:=OCCCO0C0Q0[O000O0C0Q0]xor OOCCO0C0Q0[O000O0C0Q0];
SetLength(O0CCO0C0Q0,0);
O0CCO0C0Q0:=OQOQO0C0Q0(OCQCO0C0Q0,OCOCO0C0Q0,OOOOCQC0Q0.OCQ0OOOOQ0);
SetLength(OQQCO0C0Q0,OCOCO0C0Q0);
for O000O0C0Q0:=0 to OCOCO0C0Q0-1 do
OQQCO0C0Q0[O000O0C0Q0]:=OQCCO0C0Q0[O000O0C0Q0]xor O0CCO0C0Q0[O000O0C0Q0];
SetLength(Result,OQOCO0C0Q0);
Result[0]:=0;
Move(OQQCO0C0Q0[0],Result[1],OCOCO0C0Q0);
Move(OCQCO0C0Q0[0],Result[1+OCOCO0C0Q0],O0QCO0C0Q0);
end;
OCOQOOOOQ0:begin
O0OCO0C0Q0:=Length(OQ0CO0C0Q0);
if O0OCO0C0Q0<>OQOCO0C0Q0 then
raise EScError.CreateFmt(SErrorEncryptingData,[SInvalidLength],seErrorEncryptingData);
Result:=OQ0CO0C0Q0;
end;
else
raise EScError.Create(seInvalidInputArgs);
end;
end;
function OO0OCQC0Q0.OO00O0C0Q0(const OQ00O0C0Q0:TBytes;OC00O0C0Q0:OC0OCOQOQ0;O0O0O0C0Q0:O0QQOOOOQ0):TBytes;
var
OOO0O0C0Q0,OQO0O0C0Q0:integer;
OCO0O0C0Q0,O0Q0O0C0Q0,OOQ0O0C0Q0:integer;
OQQ0O0C0Q0:integer;
OCQ0O0C0Q0:THashAlgorithm;
O0C0O0C0Q0:integer;
OOC0O0C0Q0:PByteArray;
OQC0O0C0Q0,OCC0O0C0Q0:TBytes;
O00OO0C0Q0:TBytes;
OO0OO0C0Q0,OQ0OO0C0Q0,OC0OO0C0Q0:TBytes;
O0OOO0C0Q0:byte;
OOOOO0C0Q0:integer;
begin
if O0OOQCQ0Q0=nil then
raise Exception.Create(SInternalError);
OCO0O0C0Q0:=O0CQC0C0Q0;
O0Q0O0C0Q0:=Length(OQ00O0C0Q0);
case O0O0O0C0Q0 of
OC0QOOOOQ0:begin
if OC00O0C0Q0=OQQ0COQOQ0 then
OQC0O0C0Q0:=OQ00O0C0Q0
else begin
OO0QOOC0Q0(OC00O0C0Q0,OOC0O0C0Q0,O0C0O0C0Q0);
SetLength(OQC0O0C0Q0,O0C0O0C0Q0+O0Q0O0C0Q0);
if OOC0O0C0Q0<>nil then
Move(OOC0O0C0Q0^,OQC0O0C0Q0[0],O0C0O0C0Q0);
Move(OQ00O0C0Q0[0],OQC0O0C0Q0[O0C0O0C0Q0],O0Q0O0C0Q0);
end;
OOO0O0C0Q0:=Length(OQC0O0C0Q0);
OQO0O0C0Q0:=OCO0O0C0Q0-OOO0O0C0Q0;
if OQO0O0C0Q0<11 then
raise EScError.CreateFmt(SErrorEncryptingData,[SMessageTooLong],seErrorEncryptingData);
SetLength(Result,OCO0O0C0Q0);
Result[0]:=0;
Result[1]:=1;
Result[OQO0O0C0Q0-1]:=0;
FillChar(Result[2],OQO0O0C0Q0-3,$FF);
Move(OQC0O0C0Q0[0],Result[OQO0O0C0Q0],OOO0O0C0Q0);
end;
OQOQOOOOQ0:begin
OQQ0O0C0Q0:=OCOCC0C0Q0.O000OO0OQ0.BitCount-1;
if OCO0O0C0Q0<O0Q0O0C0Q0+O0OOCQC0Q0.O0CCOOOOQ0+2 then
raise EScError.CreateFmt(SErrorEncryptingData,[SInvalidSaltLength],seErrorEncryptingData);
if O0OOCQC0Q0.O0CCOOOOQ0>0 then begin
SetLength(OQ0OO0C0Q0,O0OOCQC0Q0.O0CCOOOOQ0);
O0OOQCQ0Q0.Random(@OQ0OO0C0Q0[0],O0OOCQC0Q0.O0CCOOOOQ0);
end;
SetLength(OQC0O0C0Q0,O0Q0O0C0Q0+O0OOCQC0Q0.O0CCOOOOQ0+8);
FillChar(OQC0O0C0Q0[0],8,0);
Move(OQ00O0C0Q0[0],OQC0O0C0Q0[8],O0Q0O0C0Q0);
if O0OOCQC0Q0.O0CCOOOOQ0>0 then
Move(OQ0OO0C0Q0[0],OQC0O0C0Q0[8+O0Q0O0C0Q0],O0OOCQC0Q0.O0CCOOOOQ0);
SetLength(OCC0O0C0Q0,0);
OCQ0O0C0Q0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OC00O0C0Q0);
try
OCC0O0C0Q0:=OCQ0O0C0Q0.ComputeHash(OQC0O0C0Q0);
finally
OCQ0O0C0Q0.Free;
end;
OQO0O0C0Q0:=OCO0O0C0Q0-O0OOCQC0Q0.O0CCOOOOQ0-O0Q0O0C0Q0-2;
OOQ0O0C0Q0:=OQO0O0C0Q0+O0OOCQC0Q0.O0CCOOOOQ0+1;
SetLength(OC0OO0C0Q0,OOQ0O0C0Q0);
FillChar(OC0OO0C0Q0[0],OQO0O0C0Q0,0);
OC0OO0C0Q0[OQO0O0C0Q0]:=1;
if O0OOCQC0Q0.O0CCOOOOQ0>0 then
Move(OQ0OO0C0Q0[0],OC0OO0C0Q0[OQO0O0C0Q0+1],O0OOCQC0Q0.O0CCOOOOQ0);
SetLength(OO0OO0C0Q0,0);
OO0OO0C0Q0:=OQOQO0C0Q0(OCC0O0C0Q0,OOQ0O0C0Q0,O0OOCQC0Q0.OCQCOOOOQ0);
SetLength(O00OO0C0Q0,OOQ0O0C0Q0);
for OOOOO0C0Q0:=0 to OOQ0O0C0Q0-1 do
O00OO0C0Q0[OOOOO0C0Q0]:=OC0OO0C0Q0[OOOOO0C0Q0]xor OO0OO0C0Q0[OOOOO0C0Q0];
for OOOOO0C0Q0:=0 to(OCO0O0C0Q0*8-OQQ0O0C0Q0)-1 do begin
O0OOO0C0Q0:=$7F shr OOOOO0C0Q0;
O00OO0C0Q0[0]:=O00OO0C0Q0[0]and O0OOO0C0Q0;
end;
SetLength(Result,OCO0O0C0Q0);
Move(O00OO0C0Q0[0],Result[0],OOQ0O0C0Q0);
Move(OCC0O0C0Q0[0],Result[OOQ0O0C0Q0],O0Q0O0C0Q0);
Result[OCO0O0C0Q0-1]:=$bc;
end;
else
raise EScError.Create(seInvalidInputArgs);
end;
end;
function OO0OCQC0Q0.OQOOO0C0Q0(const OCOOO0C0Q0,O0QOO0C0Q0:TBytes;OOQOO0C0Q0:OC0OCOQOQ0;OQQOO0C0Q0:O0QQOOOOQ0):boolean;
var
OCQOO0C0Q0:integer;
O0COO0C0Q0:THashAlgorithm;
OOCOO0C0Q0:integer;
OQCOO0C0Q0:PByteArray;
OCCOO0C0Q0,O00Q00C0Q0,OO0Q00C0Q0:TBytes;
OQ0Q00C0Q0:TBytes;
OC0Q00C0Q0,O0OQ00C0Q0:TBytes;
OOOQ00C0Q0,OQOQ00C0Q0,OCOQ00C0Q0:integer;
O0QQ00C0Q0:integer;
OOQQ00C0Q0:byte;
OQQQ00C0Q0:integer;
begin
Result:=False;
OOOQ00C0Q0:=Length(OCOOO0C0Q0);
OCQOO0C0Q0:=Length(O0QOO0C0Q0);
case OQQOO0C0Q0 of
OC0QOOOOQ0:begin
if(OCQOO0C0Q0<=11)or(O0QOO0C0Q0[0]<>0)or(O0QOO0C0Q0[1]<>1)then
raise EScError.Create(seIPCorruptData);
OQQQ00C0Q0:=2;
while OQQQ00C0Q0<OCQOO0C0Q0 do begin
if O0QOO0C0Q0[OQQQ00C0Q0]=0 then
break;
if O0QOO0C0Q0[OQQQ00C0Q0]<>$FF then
raise EScError.Create(seIPCorruptData);
Inc(OQQQ00C0Q0);
end;
if OQQQ00C0Q0=OCQOO0C0Q0 then
raise EScError.Create(seIPCorruptData);
Inc(OQQQ00C0Q0);
OO0QOOC0Q0(OOQOO0C0Q0,OQCOO0C0Q0,OOCOO0C0Q0);
if(OCQOO0C0Q0-OQQQ00C0Q0)<>(OOCOO0C0Q0+OOOQ00C0Q0)then
Exit
else begin
if OQCOO0C0Q0<>nil then
if MemCompare(OQCOO0C0Q0,@O0QOO0C0Q0[OQQQ00C0Q0],OOCOO0C0Q0)<>0 then
Exit;
if MemCompare(@OCOOO0C0Q0[0],@O0QOO0C0Q0[OQQQ00C0Q0+OOCOO0C0Q0],OOOQ00C0Q0)<>0 then
Exit;
end;
Result:=True;
end;
OQOQOOOOQ0:begin
O0QQ00C0Q0:=OCOCC0C0Q0.O000OO0OQ0.BitCount-1;
if OCQOO0C0Q0<OOOQ00C0Q0+O0OOCQC0Q0.O0CCOOOOQ0+2 then
raise EScError.Create(seIPCorruptData);
if O0QOO0C0Q0[OCQOO0C0Q0-1]<>$bc then
Exit;
OQOQ00C0Q0:=OCQOO0C0Q0-OOOQ00C0Q0-1;
SetLength(OQ0Q00C0Q0,OQOQ00C0Q0);
Move(O0QOO0C0Q0[0],OQ0Q00C0Q0[0],OQOQ00C0Q0);
SetLength(O00Q00C0Q0,OOOQ00C0Q0);
Move(O0QOO0C0Q0[OQOQ00C0Q0],O00Q00C0Q0[0],OOOQ00C0Q0);
for OQQQ00C0Q0:=0 to(OCQOO0C0Q0*8-O0QQ00C0Q0)-1 do begin
OOQQ00C0Q0:=128 shr OQQQ00C0Q0;
if(OQ0Q00C0Q0[0]and OOQQ00C0Q0)<>0 then
Exit;
end;
SetLength(OC0Q00C0Q0,0);
OC0Q00C0Q0:=OQOQO0C0Q0(O00Q00C0Q0,OQOQ00C0Q0,O0OOCQC0Q0.OCQCOOOOQ0);
SetLength(O0OQ00C0Q0,OQOQ00C0Q0);
for OQQQ00C0Q0:=0 to OQOQ00C0Q0-1 do
O0OQ00C0Q0[OQQQ00C0Q0]:=OQ0Q00C0Q0[OQQQ00C0Q0]xor OC0Q00C0Q0[OQQQ00C0Q0];
for OQQQ00C0Q0:=0 to(OCQOO0C0Q0*8-O0QQ00C0Q0)-1 do begin
OOQQ00C0Q0:=$7F shr OQQQ00C0Q0;
O0OQ00C0Q0[0]:=O0OQ00C0Q0[0]and OOQQ00C0Q0;
end;
OCOQ00C0Q0:=OCQOO0C0Q0-OOOQ00C0Q0-O0OOCQC0Q0.O0CCOOOOQ0-2;
for OQQQ00C0Q0:=0 to OCOQ00C0Q0-1 do begin
if O0OQ00C0Q0[OQQQ00C0Q0]<>0 then
Exit;
end;
if O0OQ00C0Q0[OCOQ00C0Q0]<>1 then
Exit;
SetLength(OCCOO0C0Q0,OOOQ00C0Q0+O0OOCQC0Q0.O0CCOOOOQ0+8);
FillChar(OCCOO0C0Q0[0],8,0);
Move(OCOOO0C0Q0[0],OCCOO0C0Q0[8],OOOQ00C0Q0);
if O0OOCQC0Q0.O0CCOOOOQ0>0 then
Move(O0OQ00C0Q0[OCOQ00C0Q0+1],OCCOO0C0Q0[8+OOOQ00C0Q0],O0OOCQC0Q0.O0CCOOOOQ0);
SetLength(OO0Q00C0Q0,0);
O0COO0C0Q0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OOQOO0C0Q0);
try
OO0Q00C0Q0:=O0COO0C0Q0.ComputeHash(OCCOO0C0Q0);
finally
O0COO0C0Q0.Free;
end;
if MemCompare(@O00Q00C0Q0[0],@OO0Q00C0Q0[0],OOOQ00C0Q0)<>0 then
Exit;
Result:=True;
end;
OCOQOOOOQ0:begin
Result:=(Length(OCOOO0C0Q0)=OCQOO0C0Q0)and(MemCompare(@OCOOO0C0Q0[0],@O0QOO0C0Q0[0],OCQOO0C0Q0)=0);
end;
else
raise EScError.Create(seInvalidInputArgs);
end;
end;
function OO0OCQC0Q0.OCQQ00C0Q0(const O0CQ00C0Q0:TBytes;OOCQ00C0Q0:O0QQOOOOQ0):TBytes;
var
OQCQ00C0Q0:integer;
OCCQ00C0Q0:TBytes;
O00C00C0Q0,OO0C00C0Q0:TBytes;
OQ0C00C0Q0,OC0C00C0Q0,O0OC00C0Q0,OOOC00C0Q0:TBytes;
OQOC00C0Q0,OCOC00C0Q0:integer;
O0QC00C0Q0:integer;
begin
OQCQ00C0Q0:=Length(O0CQ00C0Q0);
case OOCQ00C0Q0 of
O0OQOOOOQ0:begin
if(OQCQ00C0Q0<=11)or(O0CQ00C0Q0[0]<>0)or(O0CQ00C0Q0[1]<>2)then
raise EScError.Create(seIPCorruptData);
O0QC00C0Q0:=2;
while O0QC00C0Q0<OQCQ00C0Q0 do begin
if O0CQ00C0Q0[O0QC00C0Q0]=0 then
break;
Inc(O0QC00C0Q0);
end;
if O0QC00C0Q0=OQCQ00C0Q0 then
raise EScError.Create(seIPCorruptData);
Inc(O0QC00C0Q0);
SetLength(Result,OQCQ00C0Q0-O0QC00C0Q0);
Move(O0CQ00C0Q0[O0QC00C0Q0],Result[0],Length(Result));
end;
OOOQOOOOQ0:begin
if(OQCQ00C0Q0<=(2+2*OOOQ0C0OQ0.OOQC0C0OQ0(OOOOCQC0Q0.OQQ0OOOOQ0)))or
(O0CQ00C0Q0[0]<>0)then
raise EScError.Create(seIPCorruptData);
SetLength(OCCQ00C0Q0,0);
OCCQ00C0Q0:=OOOOCQC0Q0.O0Q0OOOOQ0;
OQOC00C0Q0:=Length(OCCQ00C0Q0);
OCOC00C0Q0:=OQCQ00C0Q0-OQOC00C0Q0-1;
SetLength(O00C00C0Q0,OQOC00C0Q0);
Move(O0CQ00C0Q0[1],O00C00C0Q0[0],OQOC00C0Q0);
SetLength(OO0C00C0Q0,OCOC00C0Q0);
Move(O0CQ00C0Q0[1+Length(O00C00C0Q0)],OO0C00C0Q0[0],OCOC00C0Q0);
SetLength(OQ0C00C0Q0,0);
OQ0C00C0Q0:=OQOQO0C0Q0(OO0C00C0Q0,OQOC00C0Q0,OOOOCQC0Q0.OCQ0OOOOQ0);
SetLength(O0OC00C0Q0,OQOC00C0Q0);
for O0QC00C0Q0:=0 to OQOC00C0Q0-1 do
O0OC00C0Q0[O0QC00C0Q0]:=O00C00C0Q0[O0QC00C0Q0]xor OQ0C00C0Q0[O0QC00C0Q0];
SetLength(OC0C00C0Q0,0);
OC0C00C0Q0:=OQOQO0C0Q0(O0OC00C0Q0,OCOC00C0Q0,OOOOCQC0Q0.OCQ0OOOOQ0);
SetLength(OOOC00C0Q0,OCOC00C0Q0);
for O0QC00C0Q0:=0 to OCOC00C0Q0-1 do
OOOC00C0Q0[O0QC00C0Q0]:=OO0C00C0Q0[O0QC00C0Q0]xor OC0C00C0Q0[O0QC00C0Q0];
if(OQOC00C0Q0>=OCOC00C0Q0)or(MemCompare(@OCCQ00C0Q0[0],@OOOC00C0Q0[0],OQOC00C0Q0)<>0)then
raise EScError.Create(seIPCorruptData);
O0QC00C0Q0:=OQOC00C0Q0;
while O0QC00C0Q0<OCOC00C0Q0 do begin
if OOOC00C0Q0[O0QC00C0Q0]=1 then
break;
if OOOC00C0Q0[O0QC00C0Q0]<>0 then
raise EScError.Create(seIPCorruptData);
Inc(O0QC00C0Q0);
end;
if O0QC00C0Q0=OCOC00C0Q0 then
raise EScError.Create(seIPCorruptData);
Inc(O0QC00C0Q0);
SetLength(Result,OCOC00C0Q0-O0QC00C0Q0);
Move(OOOC00C0Q0[O0QC00C0Q0],Result[0],Length(Result));
end;
OCOQOOOOQ0:begin
Result:=O0CQ00C0Q0;
end;
else
raise EScError.Create(seInvalidInputArgs);
end;
end;
function OO0OCQC0Q0.OOOOQQC0Q0(const OQOOQQC0Q0:TBytes):TBytes;
var
OCOOQQC0Q0,O0QOQQC0Q0,OOQOQQC0Q0,OQQOQQC0Q0,OCQOQQC0Q0,O0COQQC0Q0:TBigInteger;
begin
OCQOQQC0Q0:=nil;
O0QOQQC0Q0:=nil;
OOQOQQC0Q0:=nil;
OQQOQQC0Q0:=nil;
OCOOQQC0Q0:=TBigInteger.Create(OQOOQQC0Q0);
try
O0QOQQC0Q0:=OCOOQQC0Q0.ModPow(OCOCC0C0Q0.OOCCOO0OQ0,OCOCC0C0Q0.OQQCOO0OQ0);
OOQOQQC0Q0:=OCOOQQC0Q0.ModPow(OCOCC0C0Q0.OQCCOO0OQ0,OCOCC0C0Q0.OCQCOO0OQ0);
OQQOQQC0Q0:=O0QOQQC0Q0.Minus(OOQOQQC0Q0);
if OQQOQQC0Q0.IsNegative then begin
O0COQQC0Q0:=OQQOQQC0Q0;
OQQOQQC0Q0:=OQQOQQC0Q0.Add(OCOCC0C0Q0.OQQCOO0OQ0);
O0COQQC0Q0.Free;
end;
OCQOQQC0Q0:=OCOCC0C0Q0.O0CCOO0OQ0.Mul(OQQOQQC0Q0);
O0COQQC0Q0:=OCQOQQC0Q0;
OCQOQQC0Q0:=OCQOQQC0Q0.Mod_(OCOCC0C0Q0.OQQCOO0OQ0);
O0COQQC0Q0.Free;
O0COQQC0Q0:=OCQOQQC0Q0;
OCQOQQC0Q0:=OCQOQQC0Q0.Mul(OCOCC0C0Q0.OCQCOO0OQ0);
O0COQQC0Q0.Free;
O0COQQC0Q0:=OCQOQQC0Q0;
OCQOQQC0Q0:=OCQOQQC0Q0.Add(OOQOQQC0Q0);
O0COQQC0Q0.Free;
Result:=OCQOQQC0Q0.GetBytes(O0CQC0C0Q0);
finally
OCOOQQC0Q0.Free;
OCQOQQC0Q0.Free;
O0QOQQC0Q0.Free;
OOQOQQC0Q0.Free;
OQQOQQC0Q0.Free;
end;
end;
function OO0OCQC0Q0.OOCOQQC0Q0(const OQCOQQC0Q0:TBytes):TBytes;
var
OCCOQQC0Q0,O00QOOC0Q0:TBigInteger;
begin
O00QOOC0Q0:=nil;
OCCOQQC0Q0:=TBigInteger.Create(OQCOQQC0Q0);
try
O00QOOC0Q0:=OCCOQQC0Q0.ModPow(OCOCC0C0Q0.OCCCOO0OQ0,OCOCC0C0Q0.O000OO0OQ0);
Result:=O00QOOC0Q0.GetBytes(O0CQC0C0Q0);
finally
OCCOQQC0Q0.Free;
O00QOOC0Q0.Free;
end;
end;
procedure OO0OCQC0Q0.OO0QOOC0Q0(const OQ0QOOC0Q0:OC0OCOQOQ0;out OC0QOOC0Q0:PByteArray;out O0OQOOC0Q0:integer);
begin
case OQ0QOOC0Q0 of
OQQ0COQOQ0:begin
O0OQOOC0Q0:=0;
OC0QOOC0Q0:=nil;
end;
OQ0OCOQOQ0:begin
O0OQOOC0Q0:=Length(MD2_ASN_ID);
OC0QOOC0Q0:=@MD2_ASN_ID;
end;
OO0OCOQOQ0:begin
O0OQOOC0Q0:=Length(MD4_ASN_ID);
OC0QOOC0Q0:=@MD4_ASN_ID;
end;
O00OCOQOQ0:begin
O0OQOOC0Q0:=Length(MD5_ASN_ID);
OC0QOOC0Q0:=@MD5_ASN_ID;
end;
OCQ0COQOQ0:begin
O0OQOOC0Q0:=Length(SHA1_ASN_ID);
OC0QOOC0Q0:=@SHA1_ASN_ID;
end;
O0C0COQOQ0:begin
O0OQOOC0Q0:=Length(SHA256_ASN_ID);
OC0QOOC0Q0:=@SHA256_ASN_ID;
end;
OOC0COQOQ0:begin
O0OQOOC0Q0:=Length(SHA512_ASN_ID);
OC0QOOC0Q0:=@SHA512_ASN_ID;
end;
OQC0COQOQ0:begin
O0OQOOC0Q0:=Length(SHA224_ASN_ID);
OC0QOOC0Q0:=@SHA224_ASN_ID;
end;
OCC0COQOQ0:begin
O0OQOOC0Q0:=Length(SHA384_ASN_ID);
OC0QOOC0Q0:=@SHA384_ASN_ID;
end;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
function OO0OCQC0Q0.OOQC00C0Q0(const OQQC00C0Q0:TBytes):TBytes;
var
OCQC00C0Q0,O0CC00C0Q0,OOCC00C0Q0,OQCC00C0Q0,OCCC00C0Q0:TBigInteger;
O00000C0Q0,OO0000C0Q0:TBytes;
begin
O0CC00C0Q0:=nil;
OOCC00C0Q0:=nil;
OQCC00C0Q0:=nil;
OCQC00C0Q0:=TBigInteger.Create(OQQC00C0Q0);
try
O0CC00C0Q0:=OQOCC0C0Q0.OCOCOO0OQ0.Mod_(OQOCC0C0Q0.OQOCOO0OQ0);
OQCC00C0Q0:=OQOCC0C0Q0.OC0COO0OQ0.Mul(O0CC00C0Q0);
OCCC00C0Q0:=OQCC00C0Q0;
OQCC00C0Q0:=OCQC00C0Q0.Add(OQCC00C0Q0);
OCCC00C0Q0.Free;
OOCC00C0Q0:=OQOCC0C0Q0.OC0COO0OQ0.ModInverse(OQOCC0C0Q0.OQOCOO0OQ0);
OCCC00C0Q0:=OOCC00C0Q0;
OOCC00C0Q0:=OOCC00C0Q0.Mul(OQCC00C0Q0);
OCCC00C0Q0.Free;
OCCC00C0Q0:=OOCC00C0Q0;
OOCC00C0Q0:=OOCC00C0Q0.Mod_(OQOCC0C0Q0.OQOCOO0OQ0);
OCCC00C0Q0.Free;
O00000C0Q0:=O0CC00C0Q0.GetBytes;
OO0000C0Q0:=OOCC00C0Q0.GetBytes;
SetLength(Result,Length(OQQC00C0Q0)*2);
Move(O00000C0Q0[0],Result[Length(OQQC00C0Q0)-Length(O00000C0Q0)],Length(O00000C0Q0));
Move(OO0000C0Q0[0],Result[Length(OQQC00C0Q0)*2-Length(OO0000C0Q0)],Length(OO0000C0Q0));
finally
OCQC00C0Q0.Free;
O0CC00C0Q0.Free;
OOCC00C0Q0.Free;
OQCC00C0Q0.Free;
end;
end;
function OO0OCQC0Q0.OQ0000C0Q0(const OC0000C0Q0,O0O000C0Q0:TBytes):boolean;
var
OOO000C0Q0,OQO000C0Q0,OCO000C0Q0,O0Q000C0Q0,OOQ000C0Q0,OQQ000C0Q0,OCQ000C0Q0,O0C000C0Q0:TBigInteger;
OOC000C0Q0,OQC000C0Q0:TBytes;
begin
OQO000C0Q0:=nil;
OCO000C0Q0:=nil;
O0Q000C0Q0:=nil;
OOQ000C0Q0:=nil;
OQQ000C0Q0:=nil;
OCQ000C0Q0:=nil;
OOO000C0Q0:=TBigInteger.Create(OC0000C0Q0);
try
SetLength(OOC000C0Q0,Length(O0O000C0Q0)div 2);
SetLength(OQC000C0Q0,Length(O0O000C0Q0)div 2);
Move(O0O000C0Q0[0],OOC000C0Q0[0],Length(OOC000C0Q0));
Move(O0O000C0Q0[Length(OOC000C0Q0)],OQC000C0Q0[0],Length(OQC000C0Q0));
OQO000C0Q0:=TBigInteger.Create(OOC000C0Q0);
OCO000C0Q0:=TBigInteger.Create(OQC000C0Q0);
O0Q000C0Q0:=OCO000C0Q0.ModInverse(OQOCC0C0Q0.OQOCOO0OQ0);
OOQ000C0Q0:=OOO000C0Q0.Mul(O0Q000C0Q0);
O0C000C0Q0:=OOQ000C0Q0;
OOQ000C0Q0:=OOQ000C0Q0.Mod_(OQOCC0C0Q0.OQOCOO0OQ0);
O0C000C0Q0.Free;
OQQ000C0Q0:=OQO000C0Q0.Mul(O0Q000C0Q0);
O0C000C0Q0:=OQQ000C0Q0;
OQQ000C0Q0:=OQQ000C0Q0.Mod_(OQOCC0C0Q0.OQOCOO0OQ0);
O0C000C0Q0.Free;
O0C000C0Q0:=OOQ000C0Q0;
OOQ000C0Q0:=OQOCC0C0Q0.O0OCOO0OQ0.modPow(OOQ000C0Q0,OQOCC0C0Q0.OOOCOO0OQ0);
O0C000C0Q0.Free;
O0C000C0Q0:=OQQ000C0Q0;
OQQ000C0Q0:=OQOCC0C0Q0.OCOCOO0OQ0.modPow(OQQ000C0Q0,OQOCC0C0Q0.OOOCOO0OQ0);
O0C000C0Q0.Free;
OCQ000C0Q0:=OOQ000C0Q0.Mul(OQQ000C0Q0);
O0C000C0Q0:=OCQ000C0Q0;
OCQ000C0Q0:=OCQ000C0Q0.Mod_(OQOCC0C0Q0.OOOCOO0OQ0);
O0C000C0Q0.Free;
O0C000C0Q0:=OCQ000C0Q0;
OCQ000C0Q0:=OCQ000C0Q0.Mod_(OQOCC0C0Q0.OQOCOO0OQ0);
O0C000C0Q0.Free;
Result:=OCQ000C0Q0.Equal(OQO000C0Q0);
finally
OOO000C0Q0.Free;
OQO000C0Q0.Free;
OCO000C0Q0.Free;
O0Q000C0Q0.Free;
OOQ000C0Q0.Free;
OQQ000C0Q0.Free;
OCQ000C0Q0.Free;
end;
end;
function OO0OCQC0Q0.OCC000C0Q0(const O00O00C0Q0:TBytes;OO0O00C0Q0:OC0OCOQOQ0;OQ0O00C0Q0:O0QQOOOOQ0):TBytes;
var
OC0O00C0Q0:TBytes;
begin
if not(OQ0O00C0Q0 in[OC0QOOOOQ0,OQOQOOOOQ0])then
raise EScError.Create(seImproperPaddingMode);
OC0O00C0Q0:=OO00O0C0Q0(O00O00C0Q0,OO0O00C0Q0,OQ0O00C0Q0);
Result:=OOOOQQC0Q0(OC0O00C0Q0);
if not O0OO00C0Q0(O00O00C0Q0,Result,OO0O00C0Q0,OQ0O00C0Q0)then
raise EScError.Create(seErrorSigningData);
end;
function OO0OCQC0Q0.O0OO00C0Q0(const OOOO00C0Q0,OQOO00C0Q0:TBytes;OCOO00C0Q0:OC0OCOQOQ0;O0QO00C0Q0:O0QQOOOOQ0):boolean;
var
OOQO00C0Q0:TBytes;
begin
if not(O0QO00C0Q0 in[OC0QOOOOQ0,OQOQOOOOQ0])then
raise EScError.Create(seImproperPaddingMode);
OOQO00C0Q0:=OOCOQQC0Q0(OQOO00C0Q0);
try
Result:=OQOOO0C0Q0(OOOO00C0Q0,OOQO00C0Q0,OCOO00C0Q0,O0QO00C0Q0);
except
Result:=False;
end;
end;
function OO0OCQC0Q0.OQQO00C0Q0(const OCQO00C0Q0:TBytes):TBytes;
begin
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
Result:=O0QCC0C0Q0.OQCO0O0OQ0.OQ000O0OQ0(OCQO00C0Q0,O0QCC0C0Q0.O00QCO0OQ0,O0QCC0C0Q0.OCCO0O0OQ0);
end;
function OO0OCQC0Q0.O0CO00C0Q0(const OOCO00C0Q0,OQCO00C0Q0:TBytes):boolean;
begin
Assert(O0QCC0C0Q0.OQCO0O0OQ0<>nil);
Result:=O0QCC0C0Q0.OQCO0O0OQ0.OQO00O0OQ0(OOCO00C0Q0,OQCO00C0Q0,O0QCC0C0Q0.OCCO0O0OQ0);
end;
function OO0OCQC0Q0.OOCQQ0C0Q0(const OQCOOQC0Q0:TBytes;OCCOOQC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;O00Q0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):TBytes;
var
OQCQQ0C0Q0:THashAlgorithm;
OCCQQ0C0Q0:TBytes;
begin
if OCCOOQC0Q0=OQQ0COQOQ0 then
OCCQQ0C0Q0:=OQCOOQC0Q0
else begin
OQCQQ0C0Q0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OCCOOQC0Q0);
try
OCCQQ0C0Q0:=OQCQQ0C0Q0.ComputeHash(OQCOOQC0Q0);
finally
OQCQQ0C0Q0.Free;
end;
end;
Result:=O00CQ0C0Q0(OCCQQ0C0Q0,OCCOOQC0Q0,O00Q0QC0Q0);
end;
function OO0OCQC0Q0.O00CQ0C0Q0(const OC000O0OQ0:TBytes;OO0Q0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQ0Q0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):TBytes;
begin
OCQQOCC0Q0;
if not OOCCQ0C0Q0 then
raise EScError.Create(seCannotSignData);
OCO0OCOOQ0(OCQOQ00OQ0);
try
case OC0OCQC0Q0 of
OOOQQOQOQ0:
Result:=OCC000C0Q0(OC000O0OQ0,OO0Q0QC0Q0,OQ0Q0QC0Q0);
O0OQQOQOQ0:
Result:=OOQC00C0Q0(OC000O0OQ0);
OQOQQOQOQ0:
Result:=OQQO00C0Q0(OC000O0OQ0);
else
Assert(False);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function OO0OCQC0Q0.OO0CQ0C0Q0(const OC0Q0QC0Q0,O0OQ0QC0Q0:TBytes;OOOQ0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQOQ0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):boolean;
var
OQ0CQ0C0Q0:THashAlgorithm;
OC0CQ0C0Q0:TBytes;
begin
if OOOQ0QC0Q0=OQQ0COQOQ0 then
OC0CQ0C0Q0:=OC0Q0QC0Q0
else begin
OQ0CQ0C0Q0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OOOQ0QC0Q0);
try
OC0CQ0C0Q0:=OQ0CQ0C0Q0.ComputeHash(OC0Q0QC0Q0);
finally
OQ0CQ0C0Q0.Free;
end;
end;
Result:=O0OCQ0C0Q0(OC0CQ0C0Q0,O0OQ0QC0Q0,OOOQ0QC0Q0,OQOQ0QC0Q0);
end;
function OO0OCQC0Q0.O0OCQ0C0Q0(const OCOQ0QC0Q0,O0QQ0QC0Q0:TBytes;OOQQ0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQQQ0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):boolean;
begin
OCQQOCC0Q0;
OCO0OCOOQ0(OCQOQ00OQ0);
try
case OC0OCQC0Q0 of
OOOQQOQOQ0:
Result:=O0OO00C0Q0(OCOQ0QC0Q0,O0QQ0QC0Q0,OOQQ0QC0Q0,OQQQ0QC0Q0);
O0OQQOQOQ0:
Result:=OQ0000C0Q0(OCOQ0QC0Q0,O0QQ0QC0Q0);
OQOQQOQOQ0:
Result:=O0CO00C0Q0(OCOQ0QC0Q0,O0QQ0QC0Q0);
else
Result:=False;
Assert(False);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function OO0OCQC0Q0.OOOCQ0C0Q0(const OCQQ0QC0Q0:TBytes;OQOCQ0C0Q0:O0QQOOOOQ0=O0OQOOOOQ0):TBytes;
var
OCOCQ0C0Q0:TBytes;
begin
OCQQOCC0Q0;
if OC0OCQC0Q0=O0OQQOQOQ0 then
raise EScError.Create(seDSACannotEncrypt);
if OC0OCQC0Q0=OQOQQOQOQ0 then
raise EScError.Create(seECCannotEncrypt);
if not(OQOCQ0C0Q0 in[OCOQOOOOQ0,O0OQOOOOQ0,OOOQOOOOQ0])then
raise EScError.Create(seImproperPaddingMode);
OCO0OCOOQ0(OCQOQ00OQ0);
try
OCOCQ0C0Q0:=OO0CO0C0Q0(OCQQ0QC0Q0,OQOCQ0C0Q0);
Result:=OOCOQQC0Q0(OCOCQ0C0Q0);
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function OO0OCQC0Q0.O0QCQ0C0Q0(const O0CQ0QC0Q0:TBytes;OOQCQ0C0Q0:O0QQOOOOQ0=O0OQOOOOQ0):TBytes;
var
OQQCQ0C0Q0:TBytes;
begin
OCQQOCC0Q0;
if OC0OCQC0Q0=O0OQQOQOQ0 then
raise EScError.Create(seDSACannotEncrypt);
if OC0OCQC0Q0=OQOQQOQOQ0 then
raise EScError.Create(seECCannotEncrypt);
if not OOCCQ0C0Q0 then
raise EScError.Create(seCannotDecryptData);
if not(OOQCQ0C0Q0 in[OCOQOOOOQ0,O0OQOOOOQ0,OOOQOOOOQ0])then
raise EScError.Create(seImproperPaddingMode);
if Length(O0CQ0QC0Q0)<>O0CQC0C0Q0 then
raise EScError.CreateFmt(SErrorEncryptingData,[SInvalidLength],seErrorEncryptingData);
OCO0OCOOQ0(OCQOQ00OQ0);
try
OQQCQ0C0Q0:=OOOOQQC0Q0(O0CQ0QC0Q0);
Result:=OCQQ00C0Q0(OQQCQ0C0Q0,OOQCQ0C0Q0);
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function OO0OCQC0Q0.OCCQC0C0Q0:TBytes;
begin
OCQQOCC0Q0;
Result:=OCOOCOC0Q0;
end;
procedure OO0OCQC0Q0.O00CC0C0Q0(const OO0CC0C0Q0:TBytes);
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
OC0COCC0Q0:=False;
OOOC0OC0Q0(OO0CC0C0Q0);
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
OQOQOCC0Q0;
end;
function OO0OCQC0Q0.OCQQC0C0Q0:OCOQQOQOQ0;
begin
Result:=OC0OCQC0Q0;
end;
function OO0OCQC0Q0.O0CQC0C0Q0:integer;
begin
if not OC0COCC0Q0 then
Result:=0
else
case OC0OCQC0Q0 of
OOOQQOQOQ0:
Result:=((OCOCC0C0Q0.O000OO0OQ0.BitCount+7)shr 3);
O0OQQOQOQ0:
Result:=((OQOCC0C0Q0.OOOCOO0OQ0.BitCount+7)shr 3);
OQOQQOQOQ0:
Result:=O0QCC0C0Q0.OQCO0O0OQ0.O0QQ0O0OQ0;
else
Result:=0;
Assert(False);
end;
end;
function OO0OCQC0Q0.OOCQC0C0Q0:integer;
begin
if not OC0COCC0Q0 then
Result:=0
else
case OC0OCQC0Q0 of
OOOQQOQOQ0:
Result:=((OCOCC0C0Q0.O000OO0OQ0.BitCount+7)shr 3)shl 3;
O0OQQOQOQ0:
Result:=((OQOCC0C0Q0.OOOCOO0OQ0.BitCount+7)shr 3)shl 3;
OQOQQOQOQ0:
Result:=O0QCC0C0Q0.OQCO0O0OQ0.OCQ00O0OQ0;
else
Result:=0;
Assert(False);
end;
end;
function OO0OCQC0Q0.OQCQC0C0Q0:boolean;
begin
if not OC0COCC0Q0 then
Result:=False
else
case OC0OCQC0Q0 of
OOOQQOQOQ0:begin
Result:=OCOCC0C0Q0.OOQCOO0OQ0<>nil;
if Result then begin
Assert(OCOCC0C0Q0.OQQCOO0OQ0<>nil);
Assert(OCOCC0C0Q0.OCQCOO0OQ0<>nil);
Assert(OCOCC0C0Q0.O0CCOO0OQ0<>nil);
Assert(OCOCC0C0Q0.OOCCOO0OQ0<>nil);
Assert(OCOCC0C0Q0.OQCCOO0OQ0<>nil);
end;
end;
O0OQQOQOQ0:begin
Result:=OQOCC0C0Q0.OC0COO0OQ0<>nil;
end;
OQOQQOQOQ0:begin
Result:=O0QCC0C0Q0.O00QCO0OQ0<>nil;
end;
else
Result:=False;
Assert(False);
end;
end;
procedure OO0OCQC0Q0.OQ0CC0C0Q0(OC0CC0C0Q0:OOQQOOOOQ0);
begin
O0OOCQC0Q0.O00COOOOQ0(OC0CC0C0Q0);
end;
procedure OO0OCQC0Q0.O0OCC0C0Q0(OOOCC0C0Q0:OOCCOOOOQ0);
begin
OOOOCQC0Q0.OOO0OOOOQ0(OOOCC0C0Q0);
end;
procedure OO0OCQC0Q0.OC0QOCC0Q0(O0OQOCC0Q0:OOOCOCC0Q0);
var
OOCCC0C0Q0:integer;
begin
if OQQOQ00OQ0<>O0OQOCC0Q0 then
if OQ0OCQC0Q0<>nil then begin
for OOCCC0C0Q0:=0 to OQ0OCQC0Q0.Count-1 do begin
if IsClass(TObject(OQ0OCQC0Q0[OOCCC0C0Q0]),TScCertificate)then
raise EScError.Create(seCertStorageCannotBeChanged);
end;
end;
inherited;
end;
function OO0OCQC0Q0.OQOOCQC0Q0:OC0C0CC0Q0;
begin
Result:=OC0C0CC0Q0(OQ0COCC0Q0);
end;
procedure OO0OCQC0Q0.OCOOCQC0Q0(O0QOCQC0Q0:OC0C0CC0Q0);
begin
OQ0COCC0Q0:=O0QOCQC0Q0;
end;
constructor OOQOQ00OQ0.Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);
begin
inherited Create;
OOCOQ00OQ0:=False;
OCQOQ00OQ0:=TCriticalSection.Create;
OQQOQ00OQ0:=OQCQOCC0Q0;
if OQQOQ00OQ0<>nil then
OQQOQ00OQ0.O0QCOCC0Q0.AddObject('',Self);
end;
destructor OOQOQ00OQ0.Destroy;
begin
OOQQOCC0Q0;
OQ0COCC0Q0:=nil;
OCQOQ00OQ0.Free;
inherited;
end;
procedure OOQOQ00OQ0.OOQQOCC0Q0;
begin
end;
procedure OOQOQ00OQ0.OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);
begin
end;
procedure OOQOQ00OQ0.Assign(OOOC0O0OQ0:TPersistent);
begin
if IsClass(OOOC0O0OQ0,ClassType)then begin
OC0COCC0Q0:=False;
OCOQOCC0Q0(OOQOQ00OQ0(OOOC0O0OQ0));
OQOQOCC0Q0;
end
else
inherited Assign(OOOC0O0OQ0);
end;
function OOQOQ00OQ0.Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;
begin
Result:=IsClass(OO0COCC0Q0,ClassType);
end;
function OOQOQ00OQ0.OQQQOCC0Q0:OOQOQ00OQ0;
begin
Result:=O0OCOCC0Q0(ClassType).Create(nil);
Result.O0COQ00OQ0:=O0COQ00OQ0;
Result.OCOQOCC0Q0(Self);
end;
procedure OOQOQ00OQ0.OCQQOCC0Q0;
begin
OC0COCC0Q0:=True;
if not OC0COCC0Q0 then
raise EScError.CreateFmt(SObjNotReady,[ClassName],seObjNotReady);
end;
procedure OOQOQ00OQ0.OCCOQ00OQ0(const O00QOCC0Q0:boolean);
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OOCOQ00OQ0<>O00QOCC0Q0 then begin
if O00QOCC0Q0 then begin
if OQQOQ00OQ0=nil then
raise EScError.Create(seStorageNoSet)
else begin
OQQOQ00OQ0.OCCCOCC0Q0(Self);
if not OOCOQ00OQ0 then
raise EScError.Create(seStorageNoSet);
end;
end
else begin
OOQQOCC0Q0;
OOCOQ00OQ0:=False;
end;
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
procedure OOQOQ00OQ0.OQOQOCC0Q0;
begin
if not OQCOQ00OQ0 and OC0COCC0Q0 and(OQ0COCC0Q0<>nil)and(O0CQOCC0Q0<>'')then
OQ0COCC0Q0.OOCCOCC0Q0(Self);
end;
procedure OOQOQ00OQ0.OO0QOCC0Q0(const OQ0QOCC0Q0:string);
begin
if O0COQ00OQ0<>OQ0QOCC0Q0 then begin
if OQQOQ00OQ0<>nil then
OQQOQ00OQ0.O00OOCC0Q0(Self,OQ0QOCC0Q0);
O0COQ00OQ0:=OQ0QOCC0Q0;
end;
end;
procedure OOQOQ00OQ0.OC0QOCC0Q0(O0OQOCC0Q0:OOOCOCC0Q0);
var
OOOQOCC0Q0:integer;
begin
if OQQOQ00OQ0<>O0OQOCC0Q0 then begin
if O0OQOCC0Q0<>nil then
O0OQOCC0Q0.OC0Q0CC0Q0(Self)
else begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OQQOQ00OQ0<>nil then begin
OCO0OCOOQ0(OQQOQ00OQ0.OCOCOCC0Q0);
try
OOOQOCC0Q0:=OQQOQ00OQ0.OQOQ0CC0Q0(Self);
if OOOQOCC0Q0>-1 then
OQQOQ00OQ0.O0QCOCC0Q0.Objects[OOOQOCC0Q0]:=nil;
finally
OOQ0OCOOQ0(OQQOQ00OQ0.OCOCOCC0Q0);
end;
end;
OQQOQ00OQ0:=nil;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
end;
end;
constructor OOOCOCC0Q0.Create(OO0Q0CC0Q0:O0OCC00OQ0);
begin
inherited Create;
OQOCOCC0Q0:=OO0Q0CC0Q0;
OCOCOCC0Q0:=TCriticalSection.Create;
O0QCOCC0Q0:=TStringList.Create;
end;
destructor OOOCOCC0Q0.Destroy;
begin
OQQCOCC0Q0;
O0QCOCC0Q0.Free;
OCOCOCC0Q0.Free;
inherited;
end;
procedure OOOCOCC0Q0.OQQCOCC0Q0;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
try
while O0QCOCC0Q0.Count>0 do begin
{$IFNDEF AUTOREFCOUNT}
O0QCOCC0Q0.Objects[O0QCOCC0Q0.Count-1].Free;
{$ELSE}
O0QCOCC0Q0.Objects[O0QCOCC0Q0.Count-1]:=nil;
{$ENDIF}
O0QCOCC0Q0.Delete(O0QCOCC0Q0.Count-1);
end;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
function OOOCOCC0Q0.OOQCOCC0Q0:integer;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
try
Result:=O0QCOCC0Q0.Count;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
procedure OOOCOCC0Q0.OC0Q0CC0Q0(O0OQ0CC0Q0:OOQOQ00OQ0);
var
OOOQ0CC0Q0:integer;
begin
if not IsClass(O0OQ0CC0Q0,OCQCOCC0Q0)then
raise EScError.CreateFmt(SInvalidObjectClass,[OCQCOCC0Q0.ClassName,O0OQ0CC0Q0.ClassName],seInvalidObjectClass);
OCO0OCOOQ0(OCOCOCC0Q0);
try
OOQ0OCC0Q0(O0OQ0CC0Q0.O0CQOCC0Q0);
O0OQ0CC0Q0.OC0COCC0Q0:=True;
OOCCOCC0Q0(O0OQ0CC0Q0);
OCO0OCOOQ0(O0OQ0CC0Q0.OCQOQ00OQ0);
try
if O0OQ0CC0Q0.OQQOQ00OQ0<>nil then begin
OCO0OCOOQ0(O0OQ0CC0Q0.OQQOQ00OQ0.OCOCOCC0Q0);
try
OOOQ0CC0Q0:=O0OQ0CC0Q0.OQQOQ00OQ0.OQOQ0CC0Q0(O0OQ0CC0Q0);
if OOOQ0CC0Q0>-1 then
O0OQ0CC0Q0.OQQOQ00OQ0.O0QCOCC0Q0.Objects[OOOQ0CC0Q0]:=O0OQ0CC0Q0.OQQQOCC0Q0;
finally
OOQ0OCOOQ0(O0OQ0CC0Q0.OQQOQ00OQ0.OCOCOCC0Q0);
end;
end;
O0OQ0CC0Q0.OQQOQ00OQ0:=Self;
finally
OOQ0OCOOQ0(O0OQ0CC0Q0.OCQOQ00OQ0);
end;
O0QCOCC0Q0.AddObject(O0OQ0CC0Q0.O0CQOCC0Q0,O0OQ0CC0Q0);
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
procedure OOOCOCC0Q0.OOQ0OCC0Q0(const OQQ0OCC0Q0:string);
begin
if(OQQ0OCC0Q0='')and(OQOCOCC0Q0<>nil)then
raise EScError.Create(seObjNameMissing);
if O0OOOCC0Q0(OQQ0OCC0Q0)<>nil then
raise EScError.Create(seDuplicateObjName);
end;
function OOOCOCC0Q0.OCQ0OCC0Q0(O0C0OCC0Q0:integer):OOQOQ00OQ0;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
try
Result:=OOQOQ00OQ0(O0QCOCC0Q0.Objects[O0C0OCC0Q0]);
if Result=nil then begin
Result:=OCQCOCC0Q0.Create(nil);
Result.OQQOQ00OQ0:=Self;
Result.O0COQ00OQ0:=O0QCOCC0Q0[O0C0OCC0Q0];
O0QCOCC0Q0.Objects[O0C0OCC0Q0]:=Result;
OCCCOCC0Q0(Result);
end
else
Result.OQQOQ00OQ0:=Self;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
procedure OOOCOCC0Q0.OOC0OCC0Q0(OQC0OCC0Q0:integer;OCC0OCC0Q0:OOQOQ00OQ0);
begin
if not IsClass(OCC0OCC0Q0,OCQCOCC0Q0)then
raise EScError.CreateFmt(SInvalidObjectClass,[OCQCOCC0Q0.ClassName,OCC0OCC0Q0.ClassName],seInvalidObjectClass);
OCQ0OCC0Q0(OQC0OCC0Q0).Assign(OCC0OCC0Q0);
end;
procedure OOOCOCC0Q0.O00OOCC0Q0(OO0OOCC0Q0:OOQOQ00OQ0;const OQ0OOCC0Q0:string);
var
OC0OOCC0Q0:integer;
begin
if OO0OOCC0Q0=nil then
raise EScError.Create(seInvalidInputArgs);
OCO0OCOOQ0(OCOCOCC0Q0);
try
OOQ0OCC0Q0(OQ0OOCC0Q0);
OC0OOCC0Q0:=O0QCOCC0Q0.IndexOfObject(OO0OOCC0Q0);
if OC0OOCC0Q0<0 then begin
if OO0OOCC0Q0.OC0COCC0Q0 then begin
OO0OOCC0Q0.O0COQ00OQ0:=OQ0OOCC0Q0;
OOCCOCC0Q0(OO0OOCC0Q0);
end;
O0QCOCC0Q0.AddObject(OQ0OOCC0Q0,OO0OOCC0Q0);
end
else begin
if OO0OOCC0Q0.O0COQ00OQ0<>'' then begin
if OO0OOCC0Q0.OC0COCC0Q0 then
OQO0OCC0Q0(OO0OOCC0Q0,OQ0OOCC0Q0)
else
OC00OCC0Q0(OO0OOCC0Q0,OQ0OOCC0Q0);
end
else
if OO0OOCC0Q0.OC0COCC0Q0 then begin
OO0OOCC0Q0.O0COQ00OQ0:=OQ0OOCC0Q0;
OOCCOCC0Q0(OO0OOCC0Q0);
end;
O0QCOCC0Q0[OC0OOCC0Q0]:=OQ0OOCC0Q0;
end;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
function OOOCOCC0Q0.O0OOOCC0Q0(const OOOOOCC0Q0:string):OOQOQ00OQ0;
var
OQOOOCC0Q0:integer;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
try
OQOOOCC0Q0:=O0QCOCC0Q0.IndexOf(OOOOOCC0Q0);
if OQOOOCC0Q0>=0 then
Result:=OCQ0OCC0Q0(OQOOOCC0Q0)
else
Result:=nil;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
function OOOCOCC0Q0.OCOOOCC0Q0(const O0QOOCC0Q0:string):OOQOQ00OQ0;
begin
Result:=O0OOOCC0Q0(O0QOOCC0Q0);
if Result=nil then
raise EScError.CreateFmt(SObjNameNotFound,[O0QOOCC0Q0],seObjectNotFound);
end;
procedure OOOCOCC0Q0.OOQOOCC0Q0(OQQOOCC0Q0:TStrings);
var
OCQOOCC0Q0:integer;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
OQQOOCC0Q0.BeginUpdate;
try
OQQOOCC0Q0.Clear;
for OCQOOCC0Q0:=0 to O0QCOCC0Q0.Count-1 do
OQQOOCC0Q0.Add(O0QCOCC0Q0[OCQOOCC0Q0]);
finally
OQQOOCC0Q0.EndUpdate;
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
function OOOCOCC0Q0.OQOQ0CC0Q0(OCOQ0CC0Q0:OOQOQ00OQ0):integer;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
try
Result:=O0QCOCC0Q0.IndexOfObject(OCOQ0CC0Q0);
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
procedure OOOCOCC0Q0.O0QQ0CC0Q0(OOQQ0CC0Q0:OOQOQ00OQ0);
var
OQQQ0CC0Q0:integer;
begin
if OOQQ0CC0Q0=nil then
Exit;
OCO0OCOOQ0(OCOCOCC0Q0);
try
OQQQ0CC0Q0:=O0QCOCC0Q0.IndexOfObject(OOQQ0CC0Q0);
if OQQQ0CC0Q0>-1 then begin
OO00OCC0Q0(OOQQ0CC0Q0);
O0QCOCC0Q0.Delete(OQQQ0CC0Q0);
end;
OOQQ0CC0Q0.OQQOQ00OQ0:=nil;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
procedure OOOCOCC0Q0.OCQQ0CC0Q0;
var
O0CQ0CC0Q0:OOQOQ00OQ0;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
try
while O0QCOCC0Q0.Count>0 do begin
O0CQ0CC0Q0:=OCQ0OCC0Q0(O0QCOCC0Q0.Count-1);
O0QQ0CC0Q0(O0CQ0CC0Q0);
O0CQ0CC0Q0.Free;
end;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
procedure OOOCOCC0Q0.OOCQ0CC0Q0;
var
OQCQ0CC0Q0:TStringList;
OCCQ0CC0Q0:integer;
begin
if(OQOCOCC0Q0=nil)or IsClass(OQOCOCC0Q0,OOO0Q0C0Q0)then
Exit;
OQQCOCC0Q0;
OQCQ0CC0Q0:=TStringList.Create;
try
OQOCOCC0Q0.OCCOC00OQ0(OCQCOCC0Q0,OQCQ0CC0Q0);
OCO0OCOOQ0(OCOCOCC0Q0);
try
for OCCQ0CC0Q0:=0 to OQCQ0CC0Q0.Count-1 do
O0QCOCC0Q0.AddObject(OQCQ0CC0Q0[OCCQ0CC0Q0],OQCQ0CC0Q0.Objects[OCCQ0CC0Q0]);
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
finally
OQCQ0CC0Q0.Free;
end;
end;
function OOOCOCC0Q0.O0COOCC0Q0(OOCOOCC0Q0:OOQOQ00OQ0):boolean;
var
OQCOOCC0Q0:integer;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
try
for OQCOOCC0Q0:=0 to O0QCOCC0Q0.Count-1 do begin
if OCQ0OCC0Q0(OQCOOCC0Q0).Equals(OOCOOCC0Q0)then begin
Result:=True;
Exit;
end;
end;
Result:=False;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
procedure OOOCOCC0Q0.OOCCOCC0Q0(OQCCOCC0Q0:OOQOQ00OQ0);
begin
if(OQOCOCC0Q0<>nil)and(OQCCOCC0Q0<>nil)then
OQOCOCC0Q0.OCC0C00OQ0(OQCCOCC0Q0);
end;
procedure OOOCOCC0Q0.OCCCOCC0Q0(O000OCC0Q0:OOQOQ00OQ0);
begin
if(OQOCOCC0Q0<>nil)and(O000OCC0Q0<>nil)then
OQOCOCC0Q0.OCQ0C00OQ0(O000OCC0Q0);
end;
procedure OOOCOCC0Q0.OO00OCC0Q0(OQ00OCC0Q0:OOQOQ00OQ0);
begin
if(OQOCOCC0Q0<>nil)and(OQ00OCC0Q0<>nil)then
OQOCOCC0Q0.OC0OC00OQ0(OQ00OCC0Q0);
end;
procedure OOOCOCC0Q0.OC00OCC0Q0(O0O0OCC0Q0:OOQOQ00OQ0;const OOO0OCC0Q0:string);
begin
if(OQOCOCC0Q0<>nil)and(O0O0OCC0Q0<>nil)then
OQOCOCC0Q0.OCOOC00OQ0(O0O0OCC0Q0,OOO0OCC0Q0,False);
end;
procedure OOOCOCC0Q0.OQO0OCC0Q0(OCO0OCC0Q0:OOQOQ00OQ0;const O0Q0OCC0Q0:string);
begin
if(OQOCOCC0Q0<>nil)and(OCO0OCC0Q0<>nil)then
OQOCOCC0Q0.OCOOC00OQ0(OCO0OCC0Q0,O0Q0OCC0Q0,True);
end;
procedure OOOCOCC0Q0.O00C0CC0Q0;
begin
if OQOCOCC0Q0<>nil then
OQOCOCC0Q0.OQOQQ00OQ0;
end;
function OC0C0CC0Q0.O0OC0CC0Q0(OOOC0CC0Q0:integer):OO0OCQC0Q0;
begin
Result:=OO0OCQC0Q0(OCQ0OCC0Q0(OOOC0CC0Q0));
end;
procedure OC0C0CC0Q0.OQOC0CC0Q0(OCOC0CC0Q0:integer;O0QC0CC0Q0:OO0OCQC0Q0);
begin
OOC0OCC0Q0(OCOC0CC0Q0,O0QC0CC0Q0);
end;
procedure OC0C0CC0Q0.OOQC0CC0Q0(const OQQC0CC0Q0:string);
begin
OOQ0OCC0Q0(OQQC0CC0Q0);
end;
function OC0C0CC0Q0.OCQC0CC0Q0(const O0CC0CC0Q0:string):OO0OCQC0Q0;
begin
Result:=OO0OCQC0Q0(O0OOOCC0Q0(O0CC0CC0Q0));
end;
function OC0C0CC0Q0.OOCC0CC0Q0(const OQCC0CC0Q0:string):OO0OCQC0Q0;
begin
Result:=OO0OCQC0Q0(OCOOOCC0Q0(OQCC0CC0Q0));
end;
procedure OC0C0CC0Q0.OCCC0CC0Q0(O0000CC0Q0:TStrings);
begin
OOQOOCC0Q0(O0000CC0Q0);
end;
function OC0C0CC0Q0.OCQCOCC0Q0:O0OCOCC0Q0;
begin
Result:=OO0OCQC0Q0;
end;
function OC0C0CC0Q0.O0CCOCC0Q0:string;
begin
Result:='key';
end;
constructor O0OCC00OQ0.Create(OC00Q00OQ0:TComponent);
begin
inherited;
OQ00C00OQ0:=True;
OOOCC00OQ0:=TCriticalSection.Create;
end;
destructor O0OCC00OQ0.Destroy;
begin
OOQ0C00OQ0;
OOOCC00OQ0.Free;
inherited;
end;
procedure O0OCC00OQ0.OOQ0C00OQ0;
begin
OCO0OCOOQ0(OOOCC00OQ0);
try
FreeAndNil(OQOCC00OQ0);
FreeAndNil(OCOCC00OQ0);
FreeAndNil(O0QCC00OQ0);
FreeAndNil(OOQCC00OQ0);
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
function O0OCC00OQ0.OOO0C00OQ0:OC0C0CC0Q0;
begin
OCO0OCOOQ0(OOOCC00OQ0);
try
if OQOCC00OQ0=nil then begin
OQOCC00OQ0:=OC0C0CC0Q0.Create(Self);
OQOCC00OQ0.OOCQ0CC0Q0;
end;
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
Result:=OQOCC00OQ0;
end;
function O0OCC00OQ0.OQO0C00OQ0:OQ000CC0Q0;
begin
OCO0OCOOQ0(OOOCC00OQ0);
try
if OCOCC00OQ0=nil then begin
OCOCC00OQ0:=OQ000CC0Q0.Create(Self);
OCOCC00OQ0.OOCQ0CC0Q0;
end;
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
Result:=OCOCC00OQ0;
end;
function O0OCC00OQ0.OCO0C00OQ0:OO0O0CC0Q0;
begin
OCO0OCOOQ0(OOOCC00OQ0);
try
if O0QCC00OQ0=nil then begin
O0QCC00OQ0:=OO0O0CC0Q0.Create(Self);
O0QCC00OQ0.OOCQ0CC0Q0;
end;
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
Result:=O0QCC00OQ0;
end;
function O0OCC00OQ0.O0Q0C00OQ0:OC0QCCC0Q0;
begin
OCO0OCOOQ0(OOOCC00OQ0);
try
if OOQCC00OQ0=nil then begin
OOQCC00OQ0:=OC0QCCC0Q0.Create(Self);
OOQCC00OQ0.OOCQ0CC0Q0;
end;
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
Result:=OOQCC00OQ0;
end;
procedure O0OCC00OQ0.OQQ0C00OQ0;
begin
if OO00C00OQ0 then
raise EScError.Create(seChangingReadOnlyStorage);
end;
procedure O0OCC00OQ0.OCQ0C00OQ0(O0C0C00OQ0:OOQOQ00OQ0);
begin
OCO0OCOOQ0(OOOCC00OQ0);
try
OOC0C00OQ0(O0C0C00OQ0);
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
procedure O0OCC00OQ0.OCC0C00OQ0(O00OC00OQ0:OOQOQ00OQ0);
begin
OQQ0C00OQ0;
OCO0OCOOQ0(OOOCC00OQ0);
try
OO0OC00OQ0(O00OC00OQ0);
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
procedure O0OCC00OQ0.OC0OC00OQ0(O0OOC00OQ0:OOQOQ00OQ0);
begin
OQQ0C00OQ0;
OCO0OCOOQ0(OOOCC00OQ0);
try
OOOOC00OQ0(O0OOC00OQ0);
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
procedure O0OCC00OQ0.OCOOC00OQ0(O0QOC00OQ0:OOQOQ00OQ0;const OOQOC00OQ0:string;OQQOC00OQ0:boolean=True);
begin
OQQ0C00OQ0;
OCO0OCOOQ0(OOOCC00OQ0);
try
OCQOC00OQ0(O0QOC00OQ0,OOQOC00OQ0,OQQOC00OQ0);
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
procedure O0OCC00OQ0.OCCOC00OQ0(const O00QQ00OQ0:O0OCOCC0Q0;OO0QQ00OQ0:TStrings);
begin
OCO0OCOOQ0(OOOCC00OQ0);
try
OO0QQ00OQ0.BeginUpdate;
try
OO0QQ00OQ0.Clear;
OQ0QQ00OQ0(O00QQ00OQ0,OO0QQ00OQ0);
finally
OO0QQ00OQ0.EndUpdate;
end;
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
procedure O0OCC00OQ0.DeleteStorage;
begin
OQQ0C00OQ0;
OCO0OCOOQ0(OOOCC00OQ0);
try
OOOQQ00OQ0;
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
procedure O0OCC00OQ0.OQOQQ00OQ0;
begin
OQQ0C00OQ0;
end;
procedure O0OCC00OQ0.OC00C00OQ0(const O0O0C00OQ0:Boolean);
begin
if O0O0C00OQ0<>OO00C00OQ0 then begin
OO00C00OQ0:=O0O0C00OQ0;
OOQ0C00OQ0;
end;
end;
class function O0OCC00OQ0.OQQCC00OQ0(const OCQCC00OQ0:OCCCCOQOQ0;const O0CCC00OQ0:string):TSymmetricAlgorithm;
var
OOCCC00OQ0:THash_SHA1;
OQCCC00OQ0,OCCCC00OQ0:TBytes;
O000C00OQ0:integer;
begin
OOCCC00OQ0:=THash_SHA1.Create;
try
OQCCC00OQ0:=OOCCC00OQ0.ComputeHash(Encoding.Default.GetBytes(O0CCC00OQ0));
finally
OOCCC00OQ0.Free;
end;
O000C00OQ0:=OOOQ0C0OQ0.OOOC0C0OQ0(OCQCC00OQ0);
if O000C00OQ0<>Length(OQCCC00OQ0)then
SetLength(OQCCC00OQ0,O000C00OQ0);
SetLength(OCCCC00OQ0,OOOQ0C0OQ0.OCOC0C0OQ0(OCQCC00OQ0));
Result:=OOOQ0C0OQ0.OQOQ0C0OQ0(OCQCC00OQ0,OQCCC00OQ0,OCCCC00OQ0);
FillChar(OQCCC00OQ0[0],Length(OQCCC00OQ0),0);
end;
class procedure O0OCC00OQ0.OCOQQ00OQ0(O0QQQ00OQ0:TStream;OOQQQ00OQ0:OOQOQ00OQ0;const OQQQQ00OQ0:OCCCCOQOQ0;const OCQQQ00OQ0:string);
var
O0CQQ00OQ0:THash_SHA1;
OOCQQ00OQ0,OQCQQ00OQ0:TBytes;
OCCQQ00OQ0:TSymmetricAlgorithm;
O00CQ00OQ0:string;
OO0CQ00OQ0,OQ0CQ00OQ0:integer;
OC0CQ00OQ0:OO000COCQ0;
O0OCQ00OQ0:Int64;
begin
if(O0QQQ00OQ0.Size-O0QQQ00OQ0.Position)<=4 then
raise EScError.Create(seWrongDataFormat);
if OOQQQ00OQ0.OQCOQ00OQ0 then
Exit;
OOQQQ00OQ0.OQCOQ00OQ0:=True;
try
if IsClass(OOQQQ00OQ0,TScCertificate)then begin
TScCertificate(OOQQQ00OQ0).ImportFrom(O0QQQ00OQ0,OCQQQ00OQ0);
end
else
if IsClass(OOQQQ00OQ0,OC000QC0Q0)then begin
OC000QC0Q0(OOQQQ00OQ0).OCCCCQC0Q0(O0QQQ00OQ0,OCQQQ00OQ0);
end
else begin
O0OCQ00OQ0:=O0QQQ00OQ0.Position;
SetLength(OOCQQ00OQ0,O0QQQ00OQ0.Size-O0QQQ00OQ0.Position);
O0QQQ00OQ0.Read(OOCQQ00OQ0[0],Length(OOCQQ00OQ0));
O00CQ00OQ0:=Encoding.Default.GetString(OOCQQ00OQ0,0,4);
if((O00CQ00OQ0<>('SBE'+O0COQCQ0Q0))and(O00CQ00OQ0<>('SBP'+O0COQCQ0Q0))and
(O00CQ00OQ0<>('SBE'+OOCOQCQ0Q0))and(O00CQ00OQ0<>('SBP'+OOCOQCQ0Q0)))then begin
if IsClass(OOQQQ00OQ0,OO0OCQC0Q0)then begin
O0QQQ00OQ0.Position:=O0OCQ00OQ0;
OO0OCQC0Q0(OOQQQ00OQ0).OQC0C0C0Q0(O0QQQ00OQ0,OCQQQ00OQ0);
Exit;
end
else
raise EScError.Create(seWrongDataFormat);
end;
O0CQQ00OQ0:=THash_SHA1.Create;
try
OO0CQ00OQ0:=O0CQQ00OQ0.HashSize;
OOCQQ00OQ0:=TBase64.Decode(OOCQQ00OQ0,4,Length(OOCQQ00OQ0)-4);
if(Length(OOCQQ00OQ0)<=(4+OO0CQ00OQ0))then
raise EScError.Create(seWrongDataFormat);
SetLength(OQCQQ00OQ0,0);
OQ0CQ00OQ0:=Length(OOCQQ00OQ0)-OO0CQ00OQ0;
if O00CQ00OQ0[4]=O0COQCQ0Q0 then begin
OQCQQ00OQ0:=O0CQQ00OQ0.ComputeHash(TValueArr(OOCQQ00OQ0),0,OQ0CQ00OQ0);
if MemCompare(@OOCQQ00OQ0[OQ0CQ00OQ0],@OQCQQ00OQ0[0],OO0CQ00OQ0)<>0 then
raise EScError.Create(seWrongDataFormat);
end;
if(Length(OCQQQ00OQ0)>0)and(O00CQ00OQ0[3]='E')then begin
OCCQQ00OQ0:=OQQCC00OQ0(OQQQQ00OQ0,OCQQQ00OQ0);
OCCQQ00OQ0.CreateDecryptor.TransformBlock(OOCQQ00OQ0,0,OQ0CQ00OQ0);
end;
if O00CQ00OQ0[4]=OOCOQCQ0Q0 then begin
OQCQQ00OQ0:=O0CQQ00OQ0.ComputeHash(TValueArr(OOCQQ00OQ0),0,OQ0CQ00OQ0);
if MemCompare(@OOCQQ00OQ0[OQ0CQ00OQ0],@OQCQQ00OQ0[0],OO0CQ00OQ0)<>0 then
raise EScError.Create(seWrongDataFormat);
end;
SetLength(OOCQQ00OQ0,OQ0CQ00OQ0);
finally
O0CQQ00OQ0.Free;
end;
if IsClass(OOQQQ00OQ0,OO0OCQC0Q0)then begin
OOQQQ00OQ0.OC0COCC0Q0:=False;
OC0CQ00OQ0:=OO000COCQ0.Create(OOCQQ00OQ0);
try
if OC0CQ00OQ0.O0O0OCOCQ0<>OQOOQCQ0Q0 then
raise EScError.Create(seWrongDataFormat);
if OC0CQ00OQ0.OQO0OCOCQ0 then
OO0OCQC0Q0(OOQQQ00OQ0).O0CO0OC0Q0(OC0CQ00OQ0.OCC0OCOCQ0,'')
else
OO0OCQC0Q0(OOQQQ00OQ0).O0QQCOC0Q0(OC0CQ00OQ0.OCC0OCOCQ0);
OO0OCQC0Q0(OOQQQ00OQ0).OQQOCQC0Q0;
finally
OC0CQ00OQ0.Free;
end;
end
else
if IsClass(OOQQQ00OQ0,O00O0CQ0Q0)then
O00O0CQ0Q0(OOQQQ00OQ0).OC0CCCQ0Q0(OOCQQ00OQ0)
else
raise EScError.Create(seInvalidInputArgs);
end;
finally
OOQQQ00OQ0.OQCOQ00OQ0:=False;
end;
end;
class procedure O0OCC00OQ0.OOOCQ00OQ0(OQOCQ00OQ0:TStream;OCOCQ00OQ0:OOQOQ00OQ0;const O0QCQ00OQ0:OCCCCOQOQ0;const OOQCQ00OQ0:string);
var
OQQCQ00OQ0:THash_SHA1;
OCQCQ00OQ0:TSymmetricAlgorithm;
O0CCQ00OQ0,OOCCQ00OQ0,OQCCQ00OQ0:TBytes;
OCCCQ00OQ0,O000Q00OQ0:integer;
OO00Q00OQ0:TBytes;
begin
if not OCOCQ00OQ0.OC0COCC0Q0 then
raise EScError.CreateFmt(SObjNotReady,[OCOCQ00OQ0.ClassName],seObjNotReady);
if IsClass(OCOCQ00OQ0,OO0OCQC0Q0)then begin
if OO0OCQC0Q0(OCOCQ00OQ0).OOCCQ0C0Q0 then
OO0OCQC0Q0(OCOCQ00OQ0).OOQOC0C0Q0(OQOCQ00OQ0,False,OOQCQ00OQ0,O0QCQ00OQ0,O0QQC00OQ0)
else
OO0OCQC0Q0(OCOCQ00OQ0).OOQOC0C0Q0(OQOCQ00OQ0,True,'',O0QCQ00OQ0,OQQQC00OQ0);
end
else
if IsClass(OCOCQ00OQ0,TScCertificate)then begin
TScCertificate(OCOCQ00OQ0).ExportTo(OQOCQ00OQ0,OQ0CC00OQ0);
end
else
if IsClass(OCOCQ00OQ0,OC000QC0Q0)then begin
OC000QC0Q0(OCOCQ00OQ0).O000CQC0Q0(OQOCQ00OQ0,OQ0CC00OQ0);
end
else
if IsClass(OCOCQ00OQ0,O00O0CQ0Q0)then begin
SetLength(O0CCQ00OQ0,0);
OOCCQ00OQ0:=O00O0CQ0Q0(OCOCQ00OQ0).OCQCCCQ0Q0;
OQQCQ00OQ0:=THash_SHA1.Create;
try
O0CCQ00OQ0:=OQQCQ00OQ0.ComputeHash(OOCCQ00OQ0);
finally
OQQCQ00OQ0.Free;
end;
OCCCQ00OQ0:=Length(O0CCQ00OQ0);
O000Q00OQ0:=Length(OOCCQ00OQ0);
SetLength(OO00Q00OQ0,0);
if Length(OOQCQ00OQ0)>0 then begin
OCQCQ00OQ0:=OQQCC00OQ0(O0QCQ00OQ0,OOQCQ00OQ0);
OCQCQ00OQ0.CreateEncryptor.TransformBlock(OOCCQ00OQ0,0,O000Q00OQ0);
OO00Q00OQ0:=Encoding.Default.GetBytes('SBE'+OOCOQCQ0Q0);
end
else
OO00Q00OQ0:=Encoding.Default.GetBytes('SBP'+OOCOQCQ0Q0);
SetLength(OOCCQ00OQ0,O000Q00OQ0+OCCCQ00OQ0);
Buffer.BlockCopy(O0CCQ00OQ0,0,OOCCQ00OQ0,O000Q00OQ0,OCCCQ00OQ0);
OOCCQ00OQ0:=TBase64.Encode(OOCCQ00OQ0);
SetLength(OQCCQ00OQ0,Length(OO00Q00OQ0)+Length(OOCCQ00OQ0));
Buffer.BlockCopy(OO00Q00OQ0,0,OQCCQ00OQ0,0,Length(OO00Q00OQ0));
Buffer.BlockCopy(OOCCQ00OQ0,0,OQCCQ00OQ0,Length(OO00Q00OQ0),Length(OOCCQ00OQ0));
O0CCOQQ0Q0(OQOCQ00OQ0,OQCCQ00OQ0,64,False);
end
else
raise EScError.Create(seInvalidInputArgs);
end;
procedure O0OCC00OQ0.OOO0Q00OQ0(const OQO0Q00OQ0:string;const OCO0Q00OQ0:string='');
var
O0Q0Q00OQ0:TFileStream;
begin
O0Q0Q00OQ0:=TFileStream.Create(OQO0Q00OQ0,fmOpenRead);
try
OOO0Q00OQ0(O0Q0Q00OQ0,OCO0Q00OQ0);
finally
O0Q0Q00OQ0.Free;
end;
end;
procedure O0OCC00OQ0.OOO0Q00OQ0(O0Q0Q00OQ0:TStream;const OCO0Q00OQ0:string='');
var
OOQ0Q00OQ0:OOOCCCC0Q0;
begin
OOQ0Q00OQ0:=OOOCCCC0Q0.Create;
try
OOQ0Q00OQ0.O00QQCC0Q0(O0Q0Q00OQ0,OCO0Q00OQ0);
OOO0Q00OQ0(OOQ0Q00OQ0);
finally
OOQ0Q00OQ0.Free;
end;
end;
procedure O0OCC00OQ0.OOO0Q00OQ0(OOQ0Q00OQ0:OOOCCCC0Q0);
procedure OQQ0Q00OQ0(OCQ0Q00OQ0:TCRList;O0C0Q00OQ0:O0OCOCC0Q0);
var
OOC0Q00OQ0:OOQQQCQ0Q0;
OQC0Q00OQ0:OOOCOCC0Q0;
OCC0Q00OQ0:string;
O00OQ00OQ0,OO0OQ00OQ0:integer;
begin
if O0C0Q00OQ0=OO0OCQC0Q0 then
OQC0Q00OQ0:=OOO0C00OQ0
else
if O0C0Q00OQ0=TScCertificate then
OQC0Q00OQ0:=OCO0C00OQ0
else
if O0C0Q00OQ0=OC000QC0Q0 then
OQC0Q00OQ0:=O0Q0C00OQ0
else
raise Exception.Create(SInternalError);
for O00OQ00OQ0:=0 to OCQ0Q00OQ0.Count-1 do begin
OOC0Q00OQ0:=OOQQQCQ0Q0(OCQ0Q00OQ0[O00OQ00OQ0]);
if OOC0Q00OQ0.O00CQCQ0Q0=nil then
Continue;
if OQC0Q00OQ0.O0COOCC0Q0(OOC0Q00OQ0.O00CQCQ0Q0)then
Continue;
if OOC0Q00OQ0.OO0CQCQ0Q0<>'' then
OCC0Q00OQ0:=OOC0Q00OQ0.OO0CQCQ0Q0
else
OCC0Q00OQ0:=OQC0Q00OQ0.O0CCOCC0Q0+'0';
OO0OQ00OQ0:=0;
while OQC0Q00OQ0.O0OOOCC0Q0(OCC0Q00OQ0)<>nil do begin
Inc(OO0OQ00OQ0);
OCC0Q00OQ0:=OQC0Q00OQ0.O0CCOCC0Q0+IntToStr(OO0OQ00OQ0);
end;
OOC0Q00OQ0.O00CQCQ0Q0.O0CQOCC0Q0:=Trim(OCC0Q00OQ0);
OQC0Q00OQ0.OC0Q0CC0Q0(OOC0Q00OQ0.O00CQCQ0Q0);
OOC0Q00OQ0.OQQQQCQ0Q0:=nil;
end;
end;
begin
OQQ0Q00OQ0(OOQ0Q00OQ0.OQCCQCC0Q0,OO0OCQC0Q0);
OQQ0Q00OQ0(OOQ0Q00OQ0.OCCCQCC0Q0,TScCertificate);
OQQ0Q00OQ0(OOQ0Q00OQ0.O000QCC0Q0,OC000QC0Q0);
end;
procedure OOO0Q0C0Q0.OOC0C00OQ0(OQC0C00OQ0:OOQOQ00OQ0);
begin
raise EScError.Create(seObjectNotFound);
end;
procedure OOO0Q0C0Q0.OO0OC00OQ0(OQ0OC00OQ0:OOQOQ00OQ0);
begin
end;
procedure OOO0Q0C0Q0.OOOOC00OQ0(OQOOC00OQ0:OOQOQ00OQ0);
begin
end;
procedure OOO0Q0C0Q0.OCQOC00OQ0(O0COC00OQ0:OOQOQ00OQ0;const OOCOC00OQ0:string;OQCOC00OQ0:boolean);
begin
end;
procedure OOO0Q0C0Q0.OQ0QQ00OQ0(const OC0QQ00OQ0:O0OCOCC0Q0;O0OQQ00OQ0:TStrings);
begin
end;
procedure OOO0Q0C0Q0.OOOQQ00OQ0;
begin
OQ0OQ00OQ0.OCQQ0CC0Q0;
OC0OQ00OQ0.OCQQ0CC0Q0;
O0OOQ00OQ0.OCQQ0CC0Q0;
OOOOQ00OQ0.OCQQ0CC0Q0;
end;
constructor OQO0Q0C0Q0.Create(OC00Q00OQ0:TComponent);
begin
inherited;
O0Q0Q0C0Q0:=OC0CCOQOQ0;
OOQ0Q0C0Q0:=OOOQOO0OQ0;
OQQ0Q0C0Q0:=OQOQOO0OQ0;
OCQ0Q0C0Q0:=OCOQOO0OQ0;
O0C0Q0C0Q0:=O0QQOO0OQ0;
OOC0Q0C0Q0:=OOQQOO0OQ0;
end;
procedure OQO0Q0C0Q0.AssignTo(OQOQOCQ0Q0:TPersistent);
begin
if IsClass(OQOQOCQ0Q0,OQO0Q0C0Q0)then begin
OQO0Q0C0Q0(OQOQOCQ0Q0).OO00C00OQ0:=OO00C00OQ0;
OQO0Q0C0Q0(OQOQOCQ0Q0).O0Q0Q0C0Q0:=O0Q0Q0C0Q0;
OQO0Q0C0Q0(OQOQOCQ0Q0).OCO0Q0C0Q0:=OCO0Q0C0Q0;
OQO0Q0C0Q0(OQOQOCQ0Q0).OQCOOCQ0Q0:=OQCOOCQ0Q0;
OQO0Q0C0Q0(OQOQOCQ0Q0).OCCOOCQ0Q0:=OCCOOCQ0Q0;
OQO0Q0C0Q0(OQOQOCQ0Q0).O00Q0CQ0Q0:=O00Q0CQ0Q0;
OQO0Q0C0Q0(OQOQOCQ0Q0).OO0Q0CQ0Q0:=OO0Q0CQ0Q0;
OQO0Q0C0Q0(OQOQOCQ0Q0).OQ0Q0CQ0Q0:=OQ0Q0CQ0Q0;
end
else
inherited;
end;
procedure OQO0Q0C0Q0.DefineProperties(O0QQOCQ0Q0:TFiler);
begin
inherited DefineProperties(O0QQOCQ0Q0);
O0QQOCQ0Q0.DefineProperty('Path',OOQQOCQ0Q0,OCQQOCQ0Q0,OOQ0Q0C0Q0<>OOOQOO0OQ0);
O0QQOCQ0Q0.DefineProperty('KeyExt',OOCQOCQ0Q0,OCCQOCQ0Q0,OQQ0Q0C0Q0<>OQOQOO0OQ0);
O0QQOCQ0Q0.DefineProperty('UserExt',OO0COCQ0Q0,OC0COCQ0Q0,OCQ0Q0C0Q0<>OCOQOO0OQ0);
O0QQOCQ0Q0.DefineProperty('CertificateExt',OOOCOCQ0Q0,OCOCOCQ0Q0,O0C0Q0C0Q0<>O0QQOO0OQ0);
O0QQOCQ0Q0.DefineProperty('CRLExt',OOQCOCQ0Q0,OCQCOCQ0Q0,OOC0Q0C0Q0<>OOQQOO0OQ0);
end;
procedure OQO0Q0C0Q0.OOQQOCQ0Q0(OQQQOCQ0Q0:TReader);
begin
OOQ0Q0C0Q0:=OQQQOCQ0Q0.ReadString;
end;
procedure OQO0Q0C0Q0.OCQQOCQ0Q0(O0CQOCQ0Q0:TWriter);
begin
O0CQOCQ0Q0.WriteString(OOQ0Q0C0Q0);
end;
procedure OQO0Q0C0Q0.OOCQOCQ0Q0(OQCQOCQ0Q0:TReader);
begin
OQQ0Q0C0Q0:=OQCQOCQ0Q0.ReadString;
end;
procedure OQO0Q0C0Q0.OCCQOCQ0Q0(O00COCQ0Q0:TWriter);
begin
O00COCQ0Q0.WriteString(OQQ0Q0C0Q0);
end;
procedure OQO0Q0C0Q0.OO0COCQ0Q0(OQ0COCQ0Q0:TReader);
begin
OCQ0Q0C0Q0:=OQ0COCQ0Q0.ReadString;
end;
procedure OQO0Q0C0Q0.OC0COCQ0Q0(O0OCOCQ0Q0:TWriter);
begin
O0OCOCQ0Q0.WriteString(OCQ0Q0C0Q0);
end;
procedure OQO0Q0C0Q0.OOOCOCQ0Q0(OQOCOCQ0Q0:TReader);
begin
O0C0Q0C0Q0:=OQOCOCQ0Q0.ReadString;
end;
procedure OQO0Q0C0Q0.OCOCOCQ0Q0(O0QCOCQ0Q0:TWriter);
begin
O0QCOCQ0Q0.WriteString(O0C0Q0C0Q0);
end;
procedure OQO0Q0C0Q0.OOQCOCQ0Q0(OQQCOCQ0Q0:TReader);
begin
OOC0Q0C0Q0:=OQQCOCQ0Q0.ReadString;
end;
procedure OQO0Q0C0Q0.OCQCOCQ0Q0(O0CCOCQ0Q0:TWriter);
begin
O0CCOCQ0Q0.WriteString(OOC0Q0C0Q0);
end;
function OQO0Q0C0Q0.OOQOQ0C0Q0(OQQOQ0C0Q0:O0OCOCC0Q0):string;
begin
if OQQOQ0C0Q0=OO0OCQC0Q0 then
Result:=OQQ0Q0C0Q0
else
if OQQOQ0C0Q0=O00O0CQ0Q0 then
Result:=OCQ0Q0C0Q0
else
if OQQOQ0C0Q0=TScCertificate then
Result:=O0C0Q0C0Q0
else
if OQQOQ0C0Q0=OC000QC0Q0 then
Result:=OOC0Q0C0Q0
else
Assert(False);
end;
procedure OQO0Q0C0Q0.OCQOQ0C0Q0(O0COQ0C0Q0:OOQOQ00OQ0;out OOCOQ0C0Q0,OQCOQ0C0Q0:string);
begin
OOCOQ0C0Q0:=O0COQ0C0Q0.O0CQOCC0Q0;
OQCOQ0C0Q0:=OOQOQ0C0Q0(O0OCOCC0Q0(O0COQ0C0Q0.ClassType));
end;
function OQO0Q0C0Q0.OCCOQ0C0Q0(O00QOCQ0Q0:OOQOQ00OQ0;OO0QOCQ0Q0:boolean=False):string;
var
OQ0QOCQ0Q0,OC0QOCQ0Q0,O0OQOCQ0Q0:string;
begin
OCQOQ0C0Q0(O00QOCQ0Q0,OC0QOCQ0Q0,O0OQOCQ0Q0);
if OC0QOCQ0Q0='' then
raise EScError.Create(seNullName);
OQ0QOCQ0Q0:=O0QOQ0C0Q0;
if OO0QOCQ0Q0 then
if not ForceDirectories(OQ0QOCQ0Q0)then
RaiseLastOSError;
Assert(O0OQOCQ0Q0<>'');
Result:=IncludeTrailingBackslash(OQ0QOCQ0Q0)+OC0QOCQ0Q0+'.'+O0OQOCQ0Q0;
end;
procedure OQO0Q0C0Q0.OOC0C00OQ0(OQC0C00OQ0:OOQOQ00OQ0);
var
OOCCOCQ0Q0:TFileStream;
begin
OOCCOCQ0Q0:=nil;
try
try
OOCCOCQ0Q0:=TFileStream.Create(OCCOQ0C0Q0(OQC0C00OQ0),fmOpenRead);
except
on e:EFOpenError do
raise EScError.Create(seObjectNotFound);
end;
if OOCCOCQ0Q0.Size=0 then
raise EScError.Create(seObjectNotFound);
OCOQQ00OQ0(OOCCOCQ0Q0,OQC0C00OQ0,O0COOCQ0Q0,OOCOOCQ0Q0);
finally
OOCCOCQ0Q0.Free;
end;
end;
procedure OQO0Q0C0Q0.OO0OC00OQ0(OQ0OC00OQ0:OOQOQ00OQ0);
var
OQCCOCQ0Q0:TFileStream;
begin
OQCCOCQ0Q0:=TFileStream.Create(OCCOQ0C0Q0(OQ0OC00OQ0,True),fmCreate);
try
OOOCQ00OQ0(OQCCOCQ0Q0,OQ0OC00OQ0,O0COOCQ0Q0,OOCOOCQ0Q0);
finally
OQCCOCQ0Q0.Free;
end;
end;
procedure OQO0Q0C0Q0.OQ0QQ00OQ0(const OC0QQ00OQ0:O0OCOCC0Q0;O0OQQ00OQ0:TStrings);
{$IFDEF FPC}
const
faVolumeId=$00000008;
{$ENDIF}
var
OOO0OCQ0Q0:TSearchRec;
OQO0OCQ0Q0:string;
OCO0OCQ0Q0,O0Q0OCQ0Q0:string;
OOQ0OCQ0Q0:string;
begin
OQO0OCQ0Q0:=O0QOQ0C0Q0;
if(OQO0OCQ0Q0<>'')and not DirectoryExists(OQO0OCQ0Q0)then
Exit;
O0Q0OCQ0Q0:='.'+OOQOQ0C0Q0(OC0QQ00OQ0);
OCO0OCQ0Q0:='*'+O0Q0OCQ0Q0;
try
if FindFirst(IncludeTrailingBackslash(ExpandFileName(IncludeTrailingBackslash(OQO0OCQ0Q0)))+OCO0OCQ0Q0,faAnyFile,OOO0OCQ0Q0)=0 then
repeat
if(OOO0OCQ0Q0.Name<>'.')and
(OOO0OCQ0Q0.Attr and faVolumeId<>faVolumeId)and
(OOO0OCQ0Q0.Attr and faDirectory<>faDirectory)then
if LowerCase(ExtractFileExt(OOO0OCQ0Q0.Name))=O0Q0OCQ0Q0 then begin
OOQ0OCQ0Q0:=ChangeFileExt(OOO0OCQ0Q0.Name,'');
if O0OQQ00OQ0.IndexOf(OOQ0OCQ0Q0)<0 then
O0OQQ00OQ0.Add(OOQ0OCQ0Q0);
end;
until FindNext(OOO0OCQ0Q0)<>0;
finally
FindClose(OOO0OCQ0Q0);
end;
end;
procedure OQO0Q0C0Q0.OQC0Q0C0Q0(const OCC0Q0C0Q0:string);
begin
if OCC0Q0C0Q0<>OOQ0Q0C0Q0 then begin
OOQ0Q0C0Q0:=Trim(OCC0Q0C0Q0);
OOQ0C00OQ0;
end;
end;
procedure OQO0Q0C0Q0.O00OQ0C0Q0(const OO0OQ0C0Q0:string);
begin
if OO0OQ0C0Q0<>OQQ0Q0C0Q0 then begin
OQQ0Q0C0Q0:=Trim(OO0OQ0C0Q0);
OOQ0C00OQ0;
end;
end;
procedure OQO0Q0C0Q0.OQ0OQ0C0Q0(const OC0OQ0C0Q0:string);
begin
if OC0OQ0C0Q0<>OCQ0Q0C0Q0 then begin
OCQ0Q0C0Q0:=Trim(OC0OQ0C0Q0);
OOQ0C00OQ0;
end;
end;
procedure OQO0Q0C0Q0.O0OOQ0C0Q0(const OOOOQ0C0Q0:string);
begin
if OOOOQ0C0Q0<>O0C0Q0C0Q0 then begin
O0C0Q0C0Q0:=Trim(OOOOQ0C0Q0);
OOQ0C00OQ0;
end;
end;
procedure OQO0Q0C0Q0.OQOOQ0C0Q0(const OCOOQ0C0Q0:string);
begin
if OCOOQ0C0Q0<>OOC0Q0C0Q0 then begin
OOC0Q0C0Q0:=Trim(OCOOQ0C0Q0);
OOQ0C00OQ0;
end;
end;
function OQO0Q0C0Q0.O0QOQ0C0Q0:string;
begin
Result:=OOQ0Q0C0Q0;
if
(Result<>'')and(Result[1]='.')and
(OC0OQCQ0Q0<>'')
then
Result:=IncludeTrailingBackslash(OC0OQCQ0Q0)+Result;
end;
procedure OQO0Q0C0Q0.OOOOC00OQ0(OQOOC00OQ0:OOQOQ00OQ0);
var
OCCCOCQ0Q0:string;
begin
OCCCOCQ0Q0:=OCCOQ0C0Q0(OQOOC00OQ0);
if FileExists(OCCCOCQ0Q0)then
if not DeleteFile(OCCCOCQ0Q0)then
RaiseLastOSError;
end;
procedure OQO0Q0C0Q0.OCQOC00OQ0(O0COC00OQ0:OOQOQ00OQ0;const OOCOC00OQ0:string;OQCOC00OQ0:boolean);
var
O000OCQ0Q0:string;
OO00OCQ0Q0,OQ00OCQ0Q0:string;
OC00OCQ0Q0,O0O0OCQ0Q0:string;
begin
OCQOQ0C0Q0(O0COC00OQ0,OO00OCQ0Q0,OQ00OCQ0Q0);
if(OO00OCQ0Q0='')or(OOCOC00OQ0='')then
raise EScError.Create(seNullName);
Assert(OQ00OCQ0Q0<>'');
O000OCQ0Q0:=IncludeTrailingBackslash(O0QOQ0C0Q0);
OC00OCQ0Q0:=O000OCQ0Q0+OO00OCQ0Q0+'.'+OQ00OCQ0Q0;
if not FileExists(OC00OCQ0Q0)then begin
if OQCOC00OQ0 then
raise EScError.Create(seObjectNotFound)
else
Exit;
end;
O0O0OCQ0Q0:=O000OCQ0Q0+OOCOC00OQ0+'.'+OQ00OCQ0Q0;
if FileExists(O0O0OCQ0Q0)then
raise EScError.CreateFmt(SObjectAlreadyExists,[OOCOC00OQ0],seObjectAlreadyExists);
RenameFile(OC00OCQ0Q0,O0O0OCQ0Q0);
end;
procedure OQO0Q0C0Q0.OQC0OCQ0Q0(const OCC0OCQ0Q0:string);
var
O00OOCQ0Q0:TStringList;
OO0OOCQ0Q0,OQ0OOCQ0Q0:string;
procedure OC0OOCQ0Q0(O0OOOCQ0Q0:OOQOQ00OQ0);
var
OOOOOCQ0Q0,OQOOOCQ0Q0:string;
OCOOOCQ0Q0:string;
begin
OCQ0C00OQ0(O0OOOCQ0Q0);
OCQOQ0C0Q0(O0OOOCQ0Q0,OOOOOCQ0Q0,OQOOOCQ0Q0);
OCOOOCQ0Q0:=OO0OOCQ0Q0+OOOOOCQ0Q0+'.'+OQOOOCQ0Q0;
if FileExists(OQ0OOCQ0Q0)then
if not DeleteFile(OQ0OOCQ0Q0)then
RaiseLastOSError;
RenameFile(OCOOOCQ0Q0,OQ0OOCQ0Q0);
OCO0Q0C0Q0:=OCC0OCQ0Q0;
try
OCC0C00OQ0(O0OOOCQ0Q0);
except
DeleteFile(OCOOOCQ0Q0);
RenameFile(OQ0OOCQ0Q0,OCOOOCQ0Q0);
raise;
end;
end;
var
O0QOOCQ0Q0:OO0OCQC0Q0;
OOQOOCQ0Q0:O00O0CQ0Q0;
OQQOOCQ0Q0:string;
OCQOOCQ0Q0:integer;
begin
OQQ0C00OQ0;
if OCO0Q0C0Q0=OCC0OCQ0Q0 then
Exit;
OCO0OCOOQ0(OOOCC00OQ0);
try
O0QOOCQ0Q0:=nil;
OOQOOCQ0Q0:=nil;
O00OOCQ0Q0:=TStringList.Create;
try
OQQOOCQ0Q0:=OCO0Q0C0Q0;
OO0OOCQ0Q0:=IncludeTrailingBackslash(O0QOQ0C0Q0);
try
OQ0OOCQ0Q0:=OO0OOCQ0Q0+OO0QOQQ0Q0+'.obj';
OCQOOCQ0Q0:=0;
while FileExists(OQ0OOCQ0Q0)do begin
Inc(OCQOOCQ0Q0);
OQ0OOCQ0Q0:=OO0OOCQ0Q0+OO0QOQQ0Q0+IntToStr(OCQOOCQ0Q0)+'.obj';
end;
try
O0QOOCQ0Q0:=OO0OCQC0Q0.Create(nil);
OCCOC00OQ0(OO0OCQC0Q0,O00OOCQ0Q0);
for OCQOOCQ0Q0:=0 to O00OOCQ0Q0.Count-1 do begin
OCO0Q0C0Q0:=OQQOOCQ0Q0;
O0QOOCQ0Q0.OQCCQ0C0Q0:=O00OOCQ0Q0[OCQOOCQ0Q0];
OC0OOCQ0Q0(O0QOOCQ0Q0);
end;
OOQOOCQ0Q0:=O00O0CQ0Q0.Create(nil);
OCCOC00OQ0(O00O0CQ0Q0,O00OOCQ0Q0);
for OCQOOCQ0Q0:=0 to O00OOCQ0Q0.Count-1 do begin
OCO0Q0C0Q0:=OQQOOCQ0Q0;
OOQOOCQ0Q0.O000CCQ0Q0:=O00OOCQ0Q0[OCQOOCQ0Q0];
OC0OOCQ0Q0(OOQOOCQ0Q0);
end;
finally
DeleteFile(OQ0OOCQ0Q0);
end;
except
OCO0Q0C0Q0:=OQQOOCQ0Q0;
raise;
end;
OCO0Q0C0Q0:=OCC0OCQ0Q0;
finally
O00OOCQ0Q0.Free;
O0QOOCQ0Q0.Free;
OOQOOCQ0Q0.Free;
end;
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
procedure OQO0Q0C0Q0.OOOQQ00OQ0;
var
OQQ0OCQ0Q0:TStringList;
OCQ0OCQ0Q0:string;
O0C0OCQ0Q0,OOC0OCQ0Q0:integer;
begin
OCQ0OCQ0Q0:=IncludeTrailingBackslash(O0QOQ0C0Q0);
OQQ0OCQ0Q0:=TStringList.Create;
try
for OOC0OCQ0Q0:=Low(OQOQOQQ0Q0)to High(OQOQOQQ0Q0)do begin
OCCOC00OQ0(OQOQOQQ0Q0[OOC0OCQ0Q0],OQQ0OCQ0Q0);
for O0C0OCQ0Q0:=0 to OQQ0OCQ0Q0.Count-1 do
DeleteFile(OCQ0OCQ0Q0+OQQ0OCQ0Q0[O0C0OCQ0Q0]+'.'+OOQOQ0C0Q0(OQOQOQQ0Q0[OOC0OCQ0Q0]));
end;
finally
OQQ0OCQ0Q0.Free;
end;
RemoveDir(O0QOQ0C0Q0);
OOQ0C00OQ0;
end;
{$IFDEF MSWINDOWS}
constructor OC0Q0CQ0Q0.Create(OC00Q00OQ0:TComponent);
begin
inherited;
OQOQ0CQ0Q0:=OQCOQCQ0Q0;
O0OQ0CQ0Q0:=OC0CCOQOQ0;
OCOQ0CQ0Q0:=TRegistry.Create;
end;
destructor OC0Q0CQ0Q0.Destroy;
begin
OCOQ0CQ0Q0.Free;
inherited;
end;
procedure OC0Q0CQ0Q0.AssignTo(OQOQOCQ0Q0:TPersistent);
begin
if IsClass(OQOQOCQ0Q0,OC0Q0CQ0Q0)then begin
OC0Q0CQ0Q0(OQOQOCQ0Q0).OO00C00OQ0:=OO00C00OQ0;
OC0Q0CQ0Q0(OQOQOCQ0Q0).O0OQ0CQ0Q0:=O0OQ0CQ0Q0;
OC0Q0CQ0Q0(OQOQOCQ0Q0).OOOQ0CQ0Q0:=OOOQ0CQ0Q0;
OC0Q0CQ0Q0(OQOQOCQ0Q0).OCQ00CQ0Q0:=OCQ00CQ0Q0;
OC0Q0CQ0Q0(OQOQOCQ0Q0).OQQ00CQ0Q0:=OQQ00CQ0Q0;
end
else
inherited;
end;
procedure OC0Q0CQ0Q0.DefineProperties(O0QQOCQ0Q0:TFiler);
begin
inherited DefineProperties(O0QQOCQ0Q0);
O0QQOCQ0Q0.DefineProperty('KeyPath',OCCQ0CQ0Q0,OO0C0CQ0Q0,OQQ00CQ0Q0<>OQCOQCQ0Q0);
end;
procedure OC0Q0CQ0Q0.OCCQ0CQ0Q0(O00C0CQ0Q0:TReader);
begin
OQOQ0CQ0Q0:=O00C0CQ0Q0.ReadString;
end;
procedure OC0Q0CQ0Q0.OO0C0CQ0Q0(OQ0C0CQ0Q0:TWriter);
begin
OQ0C0CQ0Q0.WriteString(OQOQ0CQ0Q0);
end;
function OC0Q0CQ0Q0.OC0C0CQ0Q0(O0OC0CQ0Q0:O0OCOCC0Q0):string;
begin
if O0OC0CQ0Q0=OO0OCQC0Q0 then
Result:=OQOQ0CQ0Q0+OQ0QOQQ0Q0
else
if O0OC0CQ0Q0=O00O0CQ0Q0 then
Result:=OQOQ0CQ0Q0+OC0QOQQ0Q0
else
if O0OC0CQ0Q0=TScCertificate then
Result:=OQOQ0CQ0Q0+O0OQOQQ0Q0
else
if O0OC0CQ0Q0=OC000QC0Q0 then
Result:=OQOQ0CQ0Q0+OOOQOQQ0Q0
else
Assert(False);
end;
procedure OC0Q0CQ0Q0.OOOC0CQ0Q0(OQOC0CQ0Q0:OOQOQ00OQ0;out OCOC0CQ0Q0,O0QC0CQ0Q0:string);
begin
O0QC0CQ0Q0:=OQOC0CQ0Q0.O0CQOCC0Q0;
OCOC0CQ0Q0:=OC0C0CQ0Q0(O0OCOCC0Q0(OQOC0CQ0Q0.ClassType));
end;
procedure OC0Q0CQ0Q0.OOC0C00OQ0(OQC0C00OQ0:OOQOQ00OQ0);
var
OOQC0CQ0Q0,OQQC0CQ0Q0:string;
OCQC0CQ0Q0:TBytes;
OOCCOCQ0Q0:TMemoryStream;
begin
OOOC0CQ0Q0(OQC0C00OQ0,OOQC0CQ0Q0,OQQC0CQ0Q0);
if not OCOQ0CQ0Q0.OpenKeyReadOnly(OOQC0CQ0Q0)then
raise EScError.Create(seKeyPathNotFound);
try
if OCOQ0CQ0Q0.ValueExists(OQQC0CQ0Q0)then begin
if OCOQ0CQ0Q0.GetDataType(OQQC0CQ0Q0)=rdString then
OCQC0CQ0Q0:=Encoding.Default.GetBytes(OCOQ0CQ0Q0.ReadString(OQQC0CQ0Q0))
else begin
SetLength(OCQC0CQ0Q0,OCOQ0CQ0Q0.GetDataSize(OQQC0CQ0Q0));
if Length(OCQC0CQ0Q0)>0 then
OCOQ0CQ0Q0.ReadBinaryData(OQQC0CQ0Q0,OCQC0CQ0Q0[0],Length(OCQC0CQ0Q0));
end;
OOCCOCQ0Q0:=TMemoryStream.Create;
try
OOCCOCQ0Q0.WriteBuffer(OCQC0CQ0Q0[0],Length(OCQC0CQ0Q0));
OOCCOCQ0Q0.Position:=0;
OCOQQ00OQ0(OOCCOCQ0Q0,OQC0C00OQ0,O0Q00CQ0Q0,OOQ00CQ0Q0);
finally
OOCCOCQ0Q0.Free;
end;
end
else
raise EScError.Create(seObjectNotFound);
finally
OCOQ0CQ0Q0.CloseKey;
end;
end;
procedure OC0Q0CQ0Q0.OO0OC00OQ0(OQ0OC00OQ0:OOQOQ00OQ0);
var
O0CC0CQ0Q0,OOCC0CQ0Q0:string;
OQCC0CQ0Q0:TBytes;
OQCCOCQ0Q0:TMemoryStream;
begin
OOOC0CQ0Q0(OQ0OC00OQ0,O0CC0CQ0Q0,OOCC0CQ0Q0);
OQCCOCQ0Q0:=TMemoryStream.Create;
try
OOOCQ00OQ0(OQCCOCQ0Q0,OQ0OC00OQ0,O0Q00CQ0Q0,OOQ00CQ0Q0);
OQCCOCQ0Q0.Position:=0;
SetLength(OQCC0CQ0Q0,OQCCOCQ0Q0.Size);
OQCCOCQ0Q0.ReadBuffer(OQCC0CQ0Q0[0],Length(OQCC0CQ0Q0));
finally
OQCCOCQ0Q0.Free;
end;
OCOQ0CQ0Q0.Access:=KEY_ALL_ACCESS;
Win32Check(OCOQ0CQ0Q0.OpenKey(O0CC0CQ0Q0,True));
try
OCOQ0CQ0Q0.WriteBinaryData(OOCC0CQ0Q0,OQCC0CQ0Q0[0],Length(OQCC0CQ0Q0));
finally
OCOQ0CQ0Q0.CloseKey;
end;
end;
procedure OC0Q0CQ0Q0.OOOOC00OQ0(OQOOC00OQ0:OOQOQ00OQ0);
var
OCCC0CQ0Q0,O0000CQ0Q0:string;
begin
OOOC0CQ0Q0(OQOOC00OQ0,OCCC0CQ0Q0,O0000CQ0Q0);
OCOQ0CQ0Q0.Access:=KEY_ALL_ACCESS;
if OCOQ0CQ0Q0.OpenKey(OCCC0CQ0Q0,False)then begin
OCOQ0CQ0Q0.DeleteValue(O0000CQ0Q0);
OCOQ0CQ0Q0.CloseKey;
end;
end;
procedure OC0Q0CQ0Q0.OCQOC00OQ0(O0COC00OQ0:OOQOQ00OQ0;const OOCOC00OQ0:string;OQCOC00OQ0:boolean);
var
OO00OCQ0Q0,OO000CQ0Q0:string;
begin
OOOC0CQ0Q0(O0COC00OQ0,OO000CQ0Q0,OO00OCQ0Q0);
if(OO00OCQ0Q0='')or(OOCOC00OQ0='')then
raise EScError.Create(seNullName);
OCOQ0CQ0Q0.Access:=KEY_ALL_ACCESS;
if not OCOQ0CQ0Q0.OpenKey(OO000CQ0Q0,False)then begin
if OQCOC00OQ0 then
raise EScError.Create(seKeyPathNotFound)
else
Exit;
end;
try
if not OCOQ0CQ0Q0.ValueExists(OO00OCQ0Q0)then begin
if OQCOC00OQ0 then
raise EScError.Create(seObjectNotFound)
else
Exit;
end;
if OCOQ0CQ0Q0.ValueExists(OOCOC00OQ0)then
raise EScError.CreateFmt(SObjectAlreadyExists,[OOCOC00OQ0],seObjectAlreadyExists);
OCOQ0CQ0Q0.RenameValue(OO00OCQ0Q0,OOCOC00OQ0);
finally
OCOQ0CQ0Q0.CloseKey;
end;
end;
procedure OC0Q0CQ0Q0.OC000CQ0Q0(const OCC0OCQ0Q0:string);
var
O0O00CQ0Q0:TRegistry;
O00OOCQ0Q0:TStringList;
OOO00CQ0Q0:string;
procedure OC0OOCQ0Q0(O0OOOCQ0Q0:OOQOQ00OQ0);
var
OQO00CQ0Q0,OCO00CQ0Q0:string;
begin
OCQ0C00OQ0(O0OOOCQ0Q0);
OOOC0CQ0Q0(O0OOOCQ0Q0,OQO00CQ0Q0,OCO00CQ0Q0);
if O0O00CQ0Q0.ValueExists(OOO00CQ0Q0)then
O0O00CQ0Q0.DeleteValue(OOO00CQ0Q0);
O0O00CQ0Q0.RenameValue(OCO00CQ0Q0,OOO00CQ0Q0);
OOOQ0CQ0Q0:=OCC0OCQ0Q0;
try
OCC0C00OQ0(O0OOOCQ0Q0);
except
O0O00CQ0Q0.DeleteValue(OCO00CQ0Q0);
O0O00CQ0Q0.RenameValue(OOO00CQ0Q0,OCO00CQ0Q0);
raise;
end;
end;
var
O0QOOCQ0Q0:OO0OCQC0Q0;
OOQOOCQ0Q0:O00O0CQ0Q0;
OQQOOCQ0Q0:string;
OCQOOCQ0Q0:integer;
begin
OQQ0C00OQ0;
if OOOQ0CQ0Q0=OCC0OCQ0Q0 then
Exit;
OCO0OCOOQ0(OOOCC00OQ0);
try
O0QOOCQ0Q0:=nil;
OOQOOCQ0Q0:=nil;
O00OOCQ0Q0:=TStringList.Create;
try
OQQOOCQ0Q0:=OOOQ0CQ0Q0;
try
O0QOOCQ0Q0:=OO0OCQC0Q0.Create(nil);
OCCOC00OQ0(OO0OCQC0Q0,O00OOCQ0Q0);
if O00OOCQ0Q0.Count>0 then begin
O0O00CQ0Q0:=TRegistry.Create;
try
O0O00CQ0Q0.RootKey:=OCOQ0CQ0Q0.RootKey;
O0O00CQ0Q0.Access:=KEY_ALL_ACCESS;
if not O0O00CQ0Q0.OpenKey(OQOQ0CQ0Q0+OQ0QOQQ0Q0,False)then
raise EScError.Create(seKeyPathNotFound);
OOO00CQ0Q0:=OO0QOQQ0Q0;
OCQOOCQ0Q0:=0;
while O0O00CQ0Q0.ValueExists(OOO00CQ0Q0)do begin
Inc(OCQOOCQ0Q0);
OOO00CQ0Q0:=OO0QOQQ0Q0+IntToStr(OCQOOCQ0Q0);
end;
try
for OCQOOCQ0Q0:=0 to O00OOCQ0Q0.Count-1 do begin
OOOQ0CQ0Q0:=OQQOOCQ0Q0;
O0QOOCQ0Q0.OQCCQ0C0Q0:=O00OOCQ0Q0[OCQOOCQ0Q0];
OC0OOCQ0Q0(O0QOOCQ0Q0);
end;
finally
O0O00CQ0Q0.DeleteValue(OOO00CQ0Q0);
end;
finally
O0O00CQ0Q0.Free;
end;
end;
OOQOOCQ0Q0:=O00O0CQ0Q0.Create(nil);
OCCOC00OQ0(O00O0CQ0Q0,O00OOCQ0Q0);
if O00OOCQ0Q0.Count>0 then begin
O0O00CQ0Q0:=TRegistry.Create;
try
O0O00CQ0Q0.RootKey:=OCOQ0CQ0Q0.RootKey;
O0O00CQ0Q0.Access:=KEY_ALL_ACCESS;
if not O0O00CQ0Q0.OpenKey(OQOQ0CQ0Q0+OC0QOQQ0Q0,False)then
raise EScError.Create(seKeyPathNotFound);
OOO00CQ0Q0:=OO0QOQQ0Q0;
OCQOOCQ0Q0:=0;
while O0O00CQ0Q0.ValueExists(OOO00CQ0Q0)do begin
Inc(OCQOOCQ0Q0);
OOO00CQ0Q0:=OO0QOQQ0Q0+IntToStr(OCQOOCQ0Q0);
end;
try
for OCQOOCQ0Q0:=0 to O00OOCQ0Q0.Count-1 do begin
OOOQ0CQ0Q0:=OQQOOCQ0Q0;
OOQOOCQ0Q0.O000CCQ0Q0:=O00OOCQ0Q0[OCQOOCQ0Q0];
OC0OOCQ0Q0(OOQOOCQ0Q0);
end;
finally
O0O00CQ0Q0.DeleteValue(OOO00CQ0Q0);
end;
finally
O0O00CQ0Q0.Free;
end;
end;
except
OOOQ0CQ0Q0:=OQQOOCQ0Q0;
raise;
end;
OOOQ0CQ0Q0:=OCC0OCQ0Q0;
finally
O00OOCQ0Q0.Free;
O0QOOCQ0Q0.Free;
OOQOOCQ0Q0.Free;
end;
finally
OOQ0OCOOQ0(OOOCC00OQ0);
end;
end;
procedure OC0Q0CQ0Q0.OQ0QQ00OQ0(const OC0QQ00OQ0:O0OCOCC0Q0;O0OQQ00OQ0:TStrings);
var
OQ000CQ0Q0:string;
begin
try
OQ000CQ0Q0:=OC0C0CQ0Q0(OC0QQ00OQ0);
if OCOQ0CQ0Q0.OpenKeyReadOnly(OQ000CQ0Q0)then
OCOQ0CQ0Q0.GetValueNames(O0OQQ00OQ0);
finally
OCOQ0CQ0Q0.CloseKey;
end;
end;
procedure OC0Q0CQ0Q0.O0QQ0CQ0Q0(const OOQQ0CQ0Q0:string);
begin
if OOQQ0CQ0Q0<>OQOQ0CQ0Q0 then begin
OQOQ0CQ0Q0:=Trim(OOQQ0CQ0Q0);
OOQ0C00OQ0;
end;
end;
procedure OC0Q0CQ0Q0.OQQQ0CQ0Q0(const OCQQ0CQ0Q0:NativeUint);
begin
if OCQQ0CQ0Q0<>OCOQ0CQ0Q0.RootKey then begin
OCOQ0CQ0Q0.RootKey:=OCQQ0CQ0Q0;
OOQ0C00OQ0;
end;
end;
function OC0Q0CQ0Q0.O0CQ0CQ0Q0:NativeUint;
begin
Result:=OCOQ0CQ0Q0.RootKey;
end;
procedure OC0Q0CQ0Q0.OOOQQ00OQ0;
var
OOC0OCQ0Q0:integer;
begin
for OOC0OCQ0Q0:=Low(OQOQOQQ0Q0)to High(OQOQOQQ0Q0)do
OCOQ0CQ0Q0.DeleteKey(OC0C0CQ0Q0(OQOQOQQ0Q0[OOC0OCQ0Q0]));
OOQ0C00OQ0;
end;
{$ENDIF}
constructor O00O0CQ0Q0.Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);
begin
inherited Create(OQCQOCC0Q0);
O0OO0CQ0Q0:=[O00QO0QOQ0,OO0QO0QOQ0,OQ0QO0QOQ0,OC0QO0QOQ0];
OC0O0CQ0Q0:='';
OOOO0CQ0Q0:=[];
end;
destructor O00O0CQ0Q0.Destroy;
begin
O0QO0CQ0Q0.Free;
inherited;
OCO0CCQ0Q0:='';
end;
function O00O0CQ0Q0.Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;
var
OCCCCCQ0Q0:O00O0CQ0Q0;
begin
Result:=IsClass(OO0COCC0Q0,O00O0CQ0Q0);
if not Result then
Exit;
OCCCCCQ0Q0:=O00O0CQ0Q0(OO0COCC0Q0);
Result:=O000CCQ0Q0=OCCCCCQ0Q0.O000CCQ0Q0;
end;
procedure O00O0CQ0Q0.OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);
begin
if not IsClass(O0QQOCC0Q0,O00O0CQ0Q0)then
raise EScError.CreateFmt(SInvalidObjectClass,[O00O0CQ0Q0.ClassName,O0QQOCC0Q0.ClassName],seInvalidObjectClass);
OOOO0CQ0Q0:=O00O0CQ0Q0(O0QQOCC0Q0).OOOO0CQ0Q0;
OO0O0CQ0Q0:=O00O0CQ0Q0(O0QQOCC0Q0).OO0O0CQ0Q0;
OQ0O0CQ0Q0:=O00O0CQ0Q0(O0QQOCC0Q0).OQ0O0CQ0Q0;
O0OO0CQ0Q0:=O00O0CQ0Q0(O0QQOCC0Q0).O0OO0CQ0Q0;
OC0O0CQ0Q0:=O00O0CQ0Q0(O0QQOCC0Q0).OC0O0CQ0Q0;
OQOO0CQ0Q0:=O00O0CQ0Q0(O0QQOCC0Q0).OQOO0CQ0Q0;
OCOO0CQ0Q0:=O00O0CQ0Q0(O0QQOCC0Q0).OCOO0CQ0Q0;
OQQQCCQ0Q0;
if O0QO0CQ0Q0<>nil then
O0QO0CQ0Q0.Assign(O00O0CQ0Q0(O0QQOCC0Q0).O0Q0CCQ0Q0);
O000CCQ0Q0:=O00O0CQ0Q0(O0QQOCC0Q0).O000CCQ0Q0;
end;
procedure O00O0CQ0Q0.OO0QOCC0Q0(const OQ0QOCC0Q0:string);
begin
if O0COQ00OQ0<>OQ0QOCC0Q0 then begin
inherited;
OOCOQ00OQ0:=True;
OQOQOCC0Q0;
end;
end;
procedure O00O0CQ0Q0.O0CO0CQ0Q0(const OOCO0CQ0Q0:string);
begin
if OO0O0CQ0Q0<>OOCO0CQ0Q0 then begin
OO0O0CQ0Q0:=OOCO0CQ0Q0;
OQOQOCC0Q0;
end;
end;
procedure O00O0CQ0Q0.OQCO0CQ0Q0(const OCCO0CQ0Q0:string);
begin
if OQ0O0CQ0Q0<>OCCO0CQ0Q0 then begin
OQ0O0CQ0Q0:=OCCO0CQ0Q0;
OQOQOCC0Q0;
end;
end;
procedure O00O0CQ0Q0.O00QCCQ0Q0(const OO0QCCQ0Q0:string);
begin
if OC0O0CQ0Q0<>OO0QCCQ0Q0 then begin
OC0O0CQ0Q0:=OO0QCCQ0Q0;
OQOQOCC0Q0;
end;
end;
procedure O00O0CQ0Q0.OQ0QCCQ0Q0(const OC0QCCQ0Q0:TScSSHChannelPermissions);
begin
if O0OO0CQ0Q0<>OC0QCCQ0Q0 then begin
O0OO0CQ0Q0:=OC0QCCQ0Q0;
OQOQOCC0Q0;
end;
end;
procedure O00O0CQ0Q0.O0OQCCQ0Q0(const OOOQCCQ0Q0:string);
var
OQOQCCQ0Q0:THash_SHA1;
begin
if OQOO0CQ0Q0<>OOOQCCQ0Q0 then begin
if Length(OQOO0CQ0Q0)>0 then
FillChar(OQOO0CQ0Q0[1],Length(OQOO0CQ0Q0)*sizeof(Char),0);
if Length(OCOO0CQ0Q0)>0 then
FillChar(OCOO0CQ0Q0[1],Length(OCOO0CQ0Q0)*sizeof(Char),0);
OQOO0CQ0Q0:=OOOQCCQ0Q0;
if OOOQCCQ0Q0<>'' then begin
OQOQCCQ0Q0:=THash_SHA1.Create;
try
OCOO0CQ0Q0:=OQ0COCOOQ0(OQOQCCQ0Q0.ComputeHash(Encoding.UTF8.GetBytes(OOOQCCQ0Q0)));
finally
OQOQCCQ0Q0.Free;
end;
end
else
OCOO0CQ0Q0:='';
OQOQOCC0Q0;
end;
end;
procedure O00O0CQ0Q0.OQQQCCQ0Q0;
begin
if(O0C00CQ0Q0 in OOOO0CQ0Q0)and(O0QO0CQ0Q0=nil)then begin
O0QO0CQ0Q0:=OO0OCQC0Q0.Create(nil);
O0QO0CQ0Q0.OOQCC0C0Q0(Self);
end
else
if not(O0C00CQ0Q0 in OOOO0CQ0Q0)and(O0QO0CQ0Q0<>nil)then
FreeAndNil(O0QO0CQ0Q0);
end;
procedure O00O0CQ0Q0.OCOQCCQ0Q0(const O0QQCCQ0Q0:TScUserAuthentications);
begin
if OOOO0CQ0Q0<>O0QQCCQ0Q0 then begin
OOOO0CQ0Q0:=O0QQCCQ0Q0;
OQQQCCQ0Q0;
OQOQOCC0Q0;
end;
end;
procedure O00O0CQ0Q0.OOQQCCQ0Q0(O0QC0CC0Q0:OO0OCQC0Q0);
begin
if O0QO0CQ0Q0<>O0QC0CC0Q0 then begin
if O0QO0CQ0Q0=nil then
raise EScError.Create(seKeyAuthNotSupported);
O0QO0CQ0Q0.Assign(O0QC0CC0Q0);
OQOQOCC0Q0;
end;
end;
procedure O00O0CQ0Q0.OCQQCCQ0Q0(const O0CQCCQ0Q0:TBytes);
var
OOCQCCQ0Q0:OO000COCQ0;
OQCQCCQ0Q0:byte;
begin
O0Q0CCQ0Q0.OC0COCC0Q0:=False;
OOCQCCQ0Q0:=OO000COCQ0.Create(O0CQCCQ0Q0);
try
OQCQCCQ0Q0:=OOCQCCQ0Q0.O0O0OCOCQ0;
if(OQCQCCQ0Q0<>OQOOQCQ0Q0)and(OQCQCCQ0Q0<>OCOOQCQ0Q0)then
raise EScError.Create(seWrongDataFormat);
if OOCQCCQ0Q0.OQO0OCOCQ0 then begin
if OQCQCCQ0Q0=OCOOQCQ0Q0 then
O0Q0CCQ0Q0.O0C00OC0Q0(OOCQCCQ0Q0.OCC0OCOCQ0)
else
O0Q0CCQ0Q0.O0CO0OC0Q0(OOCQCCQ0Q0.OCC0OCOCQ0,'');
end
else
O0Q0CCQ0Q0.O0QQCOC0Q0(OOCQCCQ0Q0.OCC0OCOCQ0);
finally
OOCQCCQ0Q0.Free;
end;
O0Q0CCQ0Q0.OQQOCQC0Q0;
end;
function O00O0CQ0Q0.OCCQCCQ0Q0:TBytes;
var
O00CCCQ0Q0:OOO00COCQ0;
OO0CCCQ0Q0:TBytes;
OQ0CCCQ0Q0:byte;
begin
if not O0Q0CCQ0Q0.OC0COCC0Q0 then
raise EScError.Create(seKeyNotReady);
OQ0CCCQ0Q0:=OQOOQCQ0Q0;
if O0Q0CCQ0Q0.OOCCQ0C0Q0 then begin
if O0Q0CCQ0Q0.OCQCQ0C0Q0=OQOQQOQOQ0 then begin
OQ0CCCQ0Q0:=OCOOQCQ0Q0;
OO0CCCQ0Q0:=O0Q0CCQ0Q0.OOQOCOC0Q0;
end
else
OO0CCCQ0Q0:=O0Q0CCQ0Q0.OQQQQOC0Q0('');
end
else
OO0CCCQ0Q0:=O0Q0CCQ0Q0.O0OCQOC0Q0;
O00CCCQ0Q0:=OOO00COCQ0.Create;
try
O00CCCQ0Q0.OOQQ0COCQ0(OQ0CCCQ0Q0);
O00CCCQ0Q0.OCOQ0COCQ0(O0Q0CCQ0Q0.OOCCQ0C0Q0);
O00CCCQ0Q0.OQ0Q0COCQ0(OO0CCCQ0Q0);
Result:=O00CCCQ0Q0.OQCOOCOCQ0;
finally
O00CCCQ0Q0.Free;
end;
end;
procedure O00O0CQ0Q0.OC0CCCQ0Q0(const O0OCCCQ0Q0:TBytes);
var
OOOCCCQ0Q0:OO000COCQ0;
OQOCCCQ0Q0:byte;
OCOCCCQ0Q0:TBytes;
O0QCCCQ0Q0:string;
OOQCCCQ0Q0:O0OQO0QOQ0;
OQQCCCQ0Q0:integer;
begin
SetLength(OCOCCCQ0Q0,0);
OOCOQ00OQ0:=False;
OOOCCCQ0Q0:=OO000COCQ0.Create(O0OCCCQ0Q0);
try
OQOCCCQ0Q0:=OOOCCCQ0Q0.O0O0OCOCQ0;
if not(OQOCCCQ0Q0 in[O0QOQCQ0Q0,OOQOQCQ0Q0,OQQOQCQ0Q0,OCQOQCQ0Q0])then
raise EScError.Create(seWrongDataFormat);
if O0COQ00OQ0<>string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OOOCCCQ0Q0.OCO0OCOCQ0))then
raise EScError.Create(seWrongDataFormat);
OOOO0CQ0Q0:=[];
if OOOCCCQ0Q0.OQO0OCOCQ0 then
Include(OOOO0CQ0Q0,O0C00CQ0Q0);
if OOOCCCQ0Q0.OQO0OCOCQ0 then
Include(OOOO0CQ0Q0,OOC00CQ0Q0);
if OOOCCCQ0Q0.OQO0OCOCQ0 then
Include(OOOO0CQ0Q0,OQC00CQ0Q0);
OQQQCCQ0Q0;
if OQOCCCQ0Q0>=OOQOQCQ0Q0 then
OO0O0CQ0Q0:=string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OOOCCCQ0Q0.OCO0OCOCQ0));
if OQOCCCQ0Q0>=OQQOQCQ0Q0 then
OQ0O0CQ0Q0:=string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OOOCCCQ0Q0.OCO0OCOCQ0));
OCO0CCQ0Q0:=string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OOOCCCQ0Q0.OCO0OCOCQ0));
if OQOCCCQ0Q0>=OOQOQCQ0Q0 then
OCOO0CQ0Q0:=string(Encoding.Default.GetString(OOOCCCQ0Q0.OCO0OCOCQ0));
if OOOCCCQ0Q0.OQO0OCOCQ0 then begin
OCOCCCQ0Q0:=OOOCCCQ0Q0.OCO0OCOCQ0;
if O0C00CQ0Q0 in OOO0CCQ0Q0 then
OCQQCCQ0Q0(OCOCCCQ0Q0);
end;
OC0O0CQ0Q0:='';
O0OO0CQ0Q0:=[O00QO0QOQ0,OO0QO0QOQ0,OQ0QO0QOQ0,OC0QO0QOQ0];
while OOOCCCQ0Q0.OC0OOCOCQ0>0 do begin
try
O0QCCCQ0Q0:=string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OOOCCCQ0Q0.OCO0OCOCQ0));
if SameText(O0QCCCQ0Q0,OCCOQCQ0Q0)then begin
O0OO0CQ0Q0:=[];
OQQCCCQ0Q0:=OOOCCCQ0Q0.OO00OCOCQ0;
for OOQCCCQ0Q0:=Low(O0OQO0QOQ0)to High(O0OQO0QOQ0)do begin
if(OCOQOQQ0Q0[OOQCCCQ0Q0]and OQQCCCQ0Q0)<>0 then
Include(O0OO0CQ0Q0,OOQCCCQ0Q0);
end;
end
else
if SameText(O0QCCCQ0Q0,O00QOQQ0Q0)then
OC0O0CQ0Q0:=string(Encoding.UTF8.{$IFNDEF NEXTGEN}GetWideString{$ELSE}GetString{$ENDIF}(OOOCCCQ0Q0.OCO0OCOCQ0))
except
end;
end;
OOCOQ00OQ0:=True;
finally
OOOCCCQ0Q0.Free;
end;
end;
function O00O0CQ0Q0.OCQCCCQ0Q0:TBytes;
var
O0CCCCQ0Q0:OOO00COCQ0;
OOCCCCQ0Q0:O0OQO0QOQ0;
OQCCCCQ0Q0:integer;
begin
SetLength(Result,0);
O0CCCCQ0Q0:=OOO00COCQ0.Create;
try
O0CCCCQ0Q0.OOQQ0COCQ0(OCQOQCQ0Q0);
O0CCCCQ0Q0.OC0C0COCQ0(WideString(O0COQ00OQ0));
O0CCCCQ0Q0.OCOQ0COCQ0(O0C00CQ0Q0 in OOOO0CQ0Q0);
O0CCCCQ0Q0.OCOQ0COCQ0(OOC00CQ0Q0 in OOOO0CQ0Q0);
O0CCCCQ0Q0.OCOQ0COCQ0(OQC00CQ0Q0 in OOOO0CQ0Q0);
O0CCCCQ0Q0.OC0C0COCQ0(WideString(OO0O0CQ0Q0));
O0CCCCQ0Q0.OC0C0COCQ0(WideString(OQ0O0CQ0Q0));
if(OQQOQ00OQ0<>nil)and(OQQOQ00OQ0.OQ0C0CC0Q0<>nil)and not OQQOQ00OQ0.OQ0C0CC0Q0.OCOOQ00OQ0 then
O0CCCCQ0Q0.OO0C0COCQ0('')
else
O0CCCCQ0Q0.OC0C0COCQ0(WideString(OQOO0CQ0Q0));
O0CCCCQ0Q0.OO0C0COCQ0(OCOO0CQ0Q0);
if(O0C00CQ0Q0 in OOOO0CQ0Q0)and O0Q0CCQ0Q0.OC0COCC0Q0 then begin
O0CCCCQ0Q0.OCOQ0COCQ0(True);
O0CCCCQ0Q0.OQOC0COCQ0(OCCQCCQ0Q0);
end
else
O0CCCCQ0Q0.OCOQ0COCQ0(False);
OQCCCCQ0Q0:=0;
for OOCCCCQ0Q0:=Low(O0OQO0QOQ0)to High(O0OQO0QOQ0)do begin
if OOCCCCQ0Q0 in O0OO0CQ0Q0 then
Inc(OQCCCCQ0Q0,OCOQOQQ0Q0[OOCCCCQ0Q0]);
end;
O0CCCCQ0Q0.OC0C0COCQ0(WideString(OCCOQCQ0Q0));
O0CCCCQ0Q0.OOCQ0COCQ0(OQCCCCQ0Q0);
O0CCCCQ0Q0.OC0C0COCQ0(WideString(O00QOQQ0Q0));
O0CCCCQ0Q0.OC0C0COCQ0(WideString(OC0O0CQ0Q0));
Result:=O0CCCCQ0Q0.OQCOOCOCQ0;
finally
O0CCCCQ0Q0.Free;
end;
end;
function O00O0CQ0Q0.OOQO0CQ0Q0:OQ000CC0Q0;
begin
Result:=OQ000CC0Q0(OQ0COCC0Q0);
end;
procedure O00O0CQ0Q0.OQQO0CQ0Q0(OCQO0CQ0Q0:OQ000CC0Q0);
begin
OQ0COCC0Q0:=OCQO0CQ0Q0;
end;
function OQ000CC0Q0.OC000CC0Q0(O0O00CC0Q0:integer):O00O0CQ0Q0;
begin
Result:=O00O0CQ0Q0(OCQ0OCC0Q0(O0O00CC0Q0));
end;
procedure OQ000CC0Q0.OOO00CC0Q0(OQO00CC0Q0:integer;OCO00CC0Q0:O00O0CQ0Q0);
begin
OOC0OCC0Q0(OQO00CC0Q0,OCO00CC0Q0);
end;
procedure OQ000CC0Q0.O0Q00CC0Q0(const OOQ00CC0Q0:string);
begin
OOQ0OCC0Q0(OOQ00CC0Q0);
end;
function OQ000CC0Q0.OQQ00CC0Q0(const OCQ00CC0Q0:string):O00O0CQ0Q0;
begin
Result:=O00O0CQ0Q0(O0OOOCC0Q0(OCQ00CC0Q0));
end;
function OQ000CC0Q0.O0C00CC0Q0(const OOC00CC0Q0:string):O00O0CQ0Q0;
begin
Result:=O00O0CQ0Q0(OCOOOCC0Q0(OOC00CC0Q0));
end;
procedure OQ000CC0Q0.OQC00CC0Q0(OCC00CC0Q0:TStrings);
begin
OOQOOCC0Q0(OCC00CC0Q0);
end;
function OQ000CC0Q0.OCQCOCC0Q0:O0OCOCC0Q0;
begin
Result:=O00O0CQ0Q0;
end;
function OQ000CC0Q0.O0CCOCC0Q0:string;
begin
Result:='usr';
end;
constructor TScCertificate.Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);
begin
inherited Create(OQCQOCC0Q0);
OQC0QCC0Q0:=-1;
end;
procedure TScCertificate.OOQQOCC0Q0;
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
OO0COQC0Q0(nil,nil);
O0Q0QCC0Q0:=nil;
FreeAndNil(OQ00QCC0Q0);
FreeAndNil(OOO0QCC0Q0);
FreeAndNil(OQO0QCC0Q0);
FreeAndNil(OCO0QCC0Q0);
FreeAndNil(OCQ0QCC0Q0);
FreeAndNil(OOQ0QCC0Q0);
FreeAndNil(OQQ0QCC0Q0);
OQC0QCC0Q0:=-1;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function TScCertificate.GetRawData:TBytes;
begin
Result:=OC00QCC0Q0;
end;
procedure TScCertificate.OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);
begin
if not IsClass(O0QQOCC0Q0,TScCertificate)then
raise EScError.CreateFmt(SInvalidObjectClass,[TScCertificate.ClassName,O0QQOCC0Q0.ClassName],seInvalidObjectClass);
SetRawData(nil,nil,TScCertificate(O0QQOCC0Q0).OC00QCC0Q0);
OOCOQ00OQ0:=O0QQOCC0Q0.OOCOQ00OQ0;
end;
class function TScCertificate.OQ0OQCC0Q0(const OC0OQCC0Q0,O0OOQCC0Q0:string):string;
var
OOOOQCC0Q0,OQOOQCC0Q0:integer;
OCOOQCC0Q0,O0QOQCC0Q0:string;
begin
Result:='';
OCOOQCC0Q0:='-----BEGIN '+O0OOQCC0Q0+'-----';
OOOOQCC0Q0:=Pos(OCOOQCC0Q0,OC0OQCC0Q0);
if OOOOQCC0Q0=0 then
Exit;
O0QOQCC0Q0:='-----END '+O0OOQCC0Q0+'-----';
OQOOQCC0Q0:=PosEx(O0QOQCC0Q0,OC0OQCC0Q0,OOOOQCC0Q0);
if OQOOQCC0Q0=0 then
Exit;
OOOOQCC0Q0:=OOOOQCC0Q0+Length(OCOOQCC0Q0);
Result:=Trim(Copy(OC0OQCC0Q0,OOOOQCC0Q0,OQOOQCC0Q0-OOOOQCC0Q0));
end;
procedure TScCertificate.OO0COQC0Q0(OQ0COQC0Q0:IntPtr;OC0COQC0Q0:OCC0CCQ0Q0);
begin
if Assigned(O0O0QCC0Q0)and Assigned(OOC0QCC0Q0)then
OOC0QCC0Q0(O0O0QCC0Q0);
O0O0QCC0Q0:=OQ0COQC0Q0;
OOC0QCC0Q0:=OC0COQC0Q0;
end;
procedure TScCertificate.SetRawData(OCC0OQC0Q0:IntPtr;O00OOQC0Q0:OCC0CCQ0Q0;const OO0OOQC0Q0:TBytes);
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
OC0COCC0Q0:=False;
O0O0QCC0Q0:=OCC0OQC0Q0;
OOC0QCC0Q0:=O00OOQC0Q0;
OC00QCC0Q0:=OO0OOQC0Q0;
Assert(OQ00QCC0Q0=nil);
OQ00QCC0Q0:=OQOCCQOOQ0.Create;
if(OC00QCC0Q0=nil)or not OQ00QCC0Q0.OOO0QQOOQ0(OQC00COOQ0,OC00QCC0Q0)then
raise EScError.Create(seWrongCertContext);
OOCOQ00OQ0:=True;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
class procedure TScCertificate.OOOCOQC0Q0(OQOCOQC0Q0:OCQC0OOOQ0;
out OCOCOQC0Q0:OC0OCOQOQ0;out O0QCOQC0Q0:O0QQOOOOQ0);
begin
O0QCOQC0Q0:=OQOCOQC0Q0.O0000OOOQ0;
if O0QCOQC0Q0=OQOQOOOOQ0 then
OCOCOQC0Q0:=OQOCOQC0Q0.OO000OOOQ0.OQQCOOOOQ0
else
OCOCOQC0Q0:=OQOCOQC0Q0.OCCC0OOOQ0;
end;
function TScCertificate.OOQCOQC0Q0(OQQCOQC0Q0:TScCertificate):boolean;
var
OCQCOQC0Q0,O0CCOQC0Q0:TBytes;
OOCCOQC0Q0:OC0OCOQOQ0;
OQCCOQC0Q0:O0QQOOOOQ0;
begin
Assert(OQQCOQC0Q0<>nil);
OOOCOQC0Q0(OOOQOQC0Q0,OOCCOQC0Q0,OQCCOQC0Q0);
OQQCOQC0Q0.Key.OC00Q0C0Q0.O00COOOOQ0(OOOQOQC0Q0.OO000OOOQ0);
OCQCOQC0Q0:=OQ00QCC0Q0['TBSCertificate'].O0OOOQOOQ0;
O0CCOQC0Q0:=OQ00QCC0Q0['SignatureValue'].OQOOOQOOQ0;
Result:=OQQCOQC0Q0.Key.OO0CQ0C0Q0(OCQCOQC0Q0,O0CCOQC0Q0,OOCCOQC0Q0,OQCCOQC0Q0);
end;
function TScCertificate.OCCCOQC0Q0(O000OQC0Q0,OO00OQC0Q0:OQ0O00OOQ0):boolean;
var
OQ00OQC0Q0:string;
OC00OQC0Q0:boolean;
O0O0OQC0Q0,OOO0OQC0Q0:integer;
begin
Result:=False;
if(O000OQC0Q0=nil)or(OO00OQC0Q0=nil)then
Exit;
for OOO0OQC0Q0:=0 to OO00OQC0Q0.OQCO00OOQ0.OOQC00QOQ0-1 do
if OO00OQC0Q0.OQCO00OOQ0[OOO0OQC0Q0].OOQ000OOQ0=OID_CE_CERTIFICATE_ANY_POLICY then begin
Result:=True;
Exit;
end;
for O0O0OQC0Q0:=0 to O000OQC0Q0.OQCO00OOQ0.OOQC00QOQ0-1 do begin
OQ00OQC0Q0:=O000OQC0Q0.OQCO00OOQ0[O0O0OQC0Q0].OOQ000OOQ0;
OC00OQC0Q0:=False;
for OOO0OQC0Q0:=0 to OO00OQC0Q0.OQCO00OOQ0.OOQC00QOQ0-1 do begin
if OQ00OQC0Q0=OO00OQC0Q0.OQCO00OOQ0[OOO0OQC0Q0].OOQ000OOQ0 then begin
OC00OQC0Q0:=True;
break;
end;
end;
if not OC00OQC0Q0 then
Exit;
end;
Result:=True;
end;
procedure TScCertificate.OQC0OQC0Q0;
begin
if O0Q0QCC0Q0=nil then
O0Q0QCC0Q0:=OQQQQ0OOQ0(Extensions.O0OOOC0OQ0(OQQQQ0OOQ0));
end;
procedure TScCertificate.VerifyCertificateChain(OOCQ0QC0Q0:OQQ0CCQ0Q0;
OQCQ0QC0Q0:TScCertificate;var OCCQ0QC0Q0:TScCertificateStatusSet);
var
O00C0QC0Q0:TDateTime;
OO0C0QC0Q0:OO00O0OOQ0;
OQ0C0QC0Q0:TClass;
OC0C0QC0Q0:OQ0O00OOQ0;
O0OC0QC0Q0:boolean;
OOOC0QC0Q0:OC0OCOQOQ0;
OQOC0QC0Q0:O0QQOOOOQ0;
OCOC0QC0Q0:integer;
begin
O00C0QC0Q0:=Now;
if(O00C0QC0Q0<OC0QOQC0Q0)or(O00C0QC0Q0>OQ0QOQC0Q0)then
Include(OCCQ0QC0Q0,csExpired);
if OQCQ0QC0Q0=nil then begin
if O00COQC0Q0 then begin
Exclude(OCCQ0QC0Q0,csUntrustedRoot);
Exit;
end;
end
else begin
if not IssuerName.Equals(OQCQ0QC0Q0.SubjectName)then
Include(OCCQ0QC0Q0,csIssuerNotEqualSubject);
OC0C0QC0Q0:=OQ0O00OOQ0(Extensions.O0OOOC0OQ0(OQ0O00OOQ0));
if(OC0C0QC0Q0<>nil)and not OC0C0QC0Q0.OOC0O0OOQ0 then
OC0C0QC0Q0:=nil;
O0OC0QC0Q0:=False;
for OCOC0QC0Q0:=0 to OQCQ0QC0Q0.Extensions.OOQC00QOQ0-1 do begin
OO0C0QC0Q0:=OQCQ0QC0Q0.Extensions[OCOC0QC0Q0];
if IsClass(OO0C0QC0Q0,OCC0O0OOQ0)then begin
O0OC0QC0Q0:=True;
if not OCC0O0OOQ0(OO0C0QC0Q0).OCOOO0OOQ0 then
Include(OCCQ0QC0Q0,csInvalidBasicConstraints);
end
else
if IsClass(OO0C0QC0Q0,O0OQ00OOQ0)then begin
if not(OCCOO0OOQ0 in O0OQ00OOQ0(OO0C0QC0Q0).OQ0C00OOQ0)then
Include(OCCQ0QC0Q0,csInvalidKeyUsage);
end
else
if IsClass(OO0C0QC0Q0,OQ0O00OOQ0)then begin
if(OC0C0QC0Q0<>nil)and not OCCCOQC0Q0(OC0C0QC0Q0,OQ0O00OOQ0(OO0C0QC0Q0))then
Include(OCCQ0QC0Q0,csInvalidPolicies);
OC0C0QC0Q0:=nil;
end;
end;
if not O0OC0QC0Q0 then
Include(OCCQ0QC0Q0,csInvalidBasicConstraints);
if OC0C0QC0Q0<>nil then
if not OQCQ0QC0Q0.O00COQC0Q0 and not OQCQ0QC0Q0.IssuerName.Equals(OQCQ0QC0Q0.SubjectName)then
Include(OCCQ0QC0Q0,csInvalidPolicies);
if not OOQCOQC0Q0(OQCQ0QC0Q0)then
Include(OCCQ0QC0Q0,csInvalidSignature);
end;
if Key.OCQCQ0C0Q0=OOOQQOQOQ0 then begin
OOOCOQC0Q0(OOOQOQC0Q0,OOOC0QC0Q0,OQOC0QC0Q0);
if OOOC0QC0Q0 in[OQQ0COQOQ0,OCQ0COQOQ0,O00OCOQOQ0,OO0OCOQOQ0,OQ0OCOQOQ0]then
Include(OCCQ0QC0Q0,csInsecureSignature);
end;
if Assigned(OOCQ0QC0Q0)then
VerifyCRLRevocation(OOCQ0QC0Q0,OQCQ0QC0Q0,OCCQ0QC0Q0);
for OCOC0QC0Q0:=0 to Extensions.OOQC00QOQ0-1 do begin
OO0C0QC0Q0:=Extensions[OCOC0QC0Q0];
OQ0C0QC0Q0:=OO0C0QC0Q0.ClassType;
if OO0C0QC0Q0.OOC0O0OOQ0 and
((OQ0C0QC0Q0<>OCC0O0OOQ0)and
(OQ0C0QC0Q0<>O0OQ00OOQ0)and
(OQ0C0QC0Q0<>OC0C00OOQ0)and
(OQ0C0QC0Q0<>OOQCC0OOQ0)and
(OQ0C0QC0Q0<>OQ0O00OOQ0)and
(OQ0C0QC0Q0<>OQQQQ0OOQ0))
then
Include(OCCQ0QC0Q0,csUnknownCriticalExtension);
end;
end;
procedure TScCertificate.VerifyCRLRevocation(O0QC0QC0Q0:OQQ0CCQ0Q0;
OOQC0QC0Q0:TScCertificate;var OQQC0QC0Q0:TScCertificateStatusSet);
var
OCQC0QC0Q0,O0CC0QC0Q0:O0OCQ0OOQ0;
OOCC0QC0Q0,OQCC0QC0Q0:OCQ0C0OOQ0;
OCCC0QC0Q0:OC000QC0Q0;
O0000QC0Q0:OQQ0C0OOQ0;
OO000QC0Q0,OQ000QC0Q0:integer;
begin
if not Assigned(O0QC0QC0Q0)then
raise EScError.Create(seInvalidInputArgs);
OQC0OQC0Q0;
if O0Q0QCC0Q0=nil then
Exit;
OCQC0QC0Q0:=O0OCQ0OOQ0(Extensions.O0OOOC0OQ0(O0OCQ0OOQ0));
O0C0QCC0Q0:=OQQ0C0OOQ0(-1);
for OO000QC0Q0:=0 to O0Q0QCC0Q0.OC0CQ0OOQ0.OOQC00QOQ0-1 do begin
O0C0QCC0Q0:=OQQ0C0OOQ0(-1);
OOCC0QC0Q0:=O0Q0QCC0Q0.OC0CQ0OOQ0[OO000QC0Q0];
if OOCC0QC0Q0.O00QQ0OOQ0.OOQC00QOQ0=0 then
Continue;
OCCC0QC0Q0:=nil;
try
O0QC0QC0Q0(Self,OOCC0QC0Q0.O00QQ0OOQ0,False,OCCC0QC0Q0);
except
Include(OQQC0QC0Q0,csCRLNotFound);
Continue;
end;
if OCCC0QC0Q0=nil then begin
Include(OQQC0QC0Q0,csCRLNotFound);
Continue;
end;
if Now>OCCC0QC0Q0.O0C0CQC0Q0 then begin
try
O0QC0QC0Q0(Self,OOCC0QC0Q0.O00QQ0OOQ0,True,OCCC0QC0Q0);
except
Include(OQQC0QC0Q0,csCRLNotFound);
Continue;
end;
end;
if OCCC0QC0Q0=nil then begin
Include(OQQC0QC0Q0,csCRLNotFound);
Continue;
end;
if not OCCC0QC0Q0.OO0QCQC0Q0(Self,OOCC0QC0Q0)then
Include(OQQC0QC0Q0,csCRLIsNotValid);
if(OCQC0QC0Q0<>nil)and(OCQC0QC0Q0.OC0CQ0OOQ0.OOQC00QOQ0>OO000QC0Q0)then begin
OQCC0QC0Q0:=OCQC0QC0Q0.OC0CQ0OOQ0[OO000QC0Q0];
if OQCC0QC0Q0.O00QQ0OOQ0.OOQC00QOQ0=0 then begin
Include(OQQC0QC0Q0,csCRLIsNotValid);
Continue;
end;
OQO0OQC0Q0(O0QC0QC0Q0,OQCC0QC0Q0.O00QQ0OOQ0,OCCC0QC0Q0,OOQC0QC0Q0,OQQC0QC0Q0);
end;
O0CC0QC0Q0:=O0OCQ0OOQ0(OCCC0QC0Q0.OOC0CQC0Q0.O0OOOC0OQ0(O0OCQ0OOQ0));
if O0CC0QC0Q0<>nil then begin
for OQ000QC0Q0:=0 to O0CC0QC0Q0.OC0CQ0OOQ0.OOQC00QOQ0-1 do begin
OQCC0QC0Q0:=O0CC0QC0Q0.OC0CQ0OOQ0[OQ000QC0Q0];
if OQCC0QC0Q0.O00QQ0OOQ0.OOQC00QOQ0=0 then begin
Include(OQQC0QC0Q0,csCRLIsNotValid);
Continue;
end;
OQO0OQC0Q0(O0QC0QC0Q0,OQCC0QC0Q0.O00QQ0OOQ0,OCCC0QC0Q0,OOQC0QC0Q0,OQQC0QC0Q0);
end;
end;
if OOQC0QC0Q0<>nil then
OCCC0QC0Q0.OCQCCQC0Q0(OOQC0QC0Q0,OQQC0QC0Q0);
if OCCC0QC0Q0.O00CCQC0Q0(Self,O0000QC0Q0)then
if O0C0QCC0Q0<>O0Q0C0OOQ0 then
O0C0QCC0Q0:=O0000QC0Q0;
if(O0C0QCC0Q0<>OQQ0C0OOQ0(-1))and(O0C0QCC0Q0<>O0Q0C0OOQ0)then begin
Include(OQQC0QC0Q0,csCertificateIsRevoked);
Exit;
end;
end;
end;
procedure TScCertificate.OQO0OQC0Q0(OCO0OQC0Q0:OQQ0CCQ0Q0;
O0Q0OQC0Q0:OCCQO0OOQ0;OOQ0OQC0Q0:OC000QC0Q0;OQQ0OQC0Q0:TScCertificate;
var OCQ0OQC0Q0:TScCertificateStatusSet);
var
O0C0OQC0Q0:OC000QC0Q0;
OOC0OQC0Q0:OQQ0C0OOQ0;
begin
if(OOQ0OQC0Q0=nil)or not Assigned(OCO0OQC0Q0)then
raise EScError.Create(seInvalidInputArgs);
O0C0OQC0Q0:=nil;
try
OCO0OQC0Q0(Self,O0Q0OQC0Q0,False,O0C0OQC0Q0);
except
Exit;
end;
if O0C0OQC0Q0=nil then
Exit;
if Now>O0C0OQC0Q0.O0C0CQC0Q0 then begin
try
OCO0OQC0Q0(Self,O0Q0OQC0Q0,True,O0C0OQC0Q0);
except
Include(OCQ0OQC0Q0,csCRLNotFound);
Exit;
end;
end;
if O0C0OQC0Q0=nil then begin
Include(OCQ0OQC0Q0,csCRLNotFound);
Exit;
end;
if Now>O0C0OQC0Q0.O0C0CQC0Q0 then
Include(OCQ0OQC0Q0,csCRLIsNotValid);
if not OOQ0OQC0Q0.OO0QCQC0Q0(O0C0OQC0Q0)then
Include(OCQ0OQC0Q0,csCRLIsNotValid);
if OQQ0OQC0Q0<>nil then
O0C0OQC0Q0.OCQCCQC0Q0(OQQ0OQC0Q0,OCQ0OQC0Q0);
if O0C0OQC0Q0.O00CCQC0Q0(Self,OOC0OQC0Q0)then
if O0C0QCC0Q0<>O0Q0C0OOQ0 then
O0C0QCC0Q0:=OOC0OQC0Q0;
end;
procedure TScCertificate.ImportFrom(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string='');
var
OC0QQCC0Q0:TFileStream;
begin
OC0QQCC0Q0:=TFileStream.Create(OO0QQCC0Q0,fmOpenRead);
try
ImportFrom(OC0QQCC0Q0,OQ0QQCC0Q0);
finally
OC0QQCC0Q0.Free;
end;
end;
procedure TScCertificate.ImportFrom(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string='');
var
OCOOOQC0Q0,O0QOOQC0Q0:TBytes;
OOQOOQC0Q0,OQQOOQC0Q0:string;
begin
SetLength(OCOOOQC0Q0,OC0QQCC0Q0.Size-OC0QQCC0Q0.Position);
if Length(OCOOOQC0Q0)>0 then
OC0QQCC0Q0.Read(OCOOOQC0Q0[0],Length(OCOOOQC0Q0));
OOQOOQC0Q0:=Encoding.ANSI.GetString(OCOOOQC0Q0);
OQQOOQC0Q0:=OQ0OQCC0Q0(OOQOOQC0Q0,'CERTIFICATE');
if OQQOOQC0Q0='' then
OQQOOQC0Q0:=OQ0OQCC0Q0(OOQOOQC0Q0,'X509 CERTIFICATE');
if OQQOOQC0Q0='' then
OQQOOQC0Q0:=OQ0OQCC0Q0(OOQOOQC0Q0,'TRUSTED CERTIFICATE');
if OQQOOQC0Q0<>'' then
O0QOOQC0Q0:=TBase64.Decode(Encoding.Default.GetBytes(OQQOOQC0Q0))
else
O0QOOQC0Q0:=OCOOOQC0Q0;
SetRawData(nil,nil,O0QOOQC0Q0);
OQOQOCC0Q0;
end;
procedure TScCertificate.ExportTo(const OCQOOQC0Q0:string;const O0COOQC0Q0:OC0CC00OQ0=OQ0CC00OQ0);
var
OOCOOQC0Q0:TFileStream;
begin
OOCOOQC0Q0:=TFileStream.Create(OCQOOQC0Q0,fmCreate);
try
ExportTo(OOCOOQC0Q0,O0COOQC0Q0);
finally
OOCOOQC0Q0.Free;
end;
end;
procedure TScCertificate.ExportTo(OOCOOQC0Q0:TStream;const O0COOQC0Q0:OC0CC00OQ0=OQ0CC00OQ0);
begin
if not OC0COCC0Q0 then
raise EScError.Create(seCertificateNotReady);
if O0COOQC0Q0=OQ0CC00OQ0 then begin
O00QQ0QOQ0.OOOQQ0QOQ0(OOCOOQC0Q0,CERT_HEADER);
O0CCOQQ0Q0(OOCOOQC0Q0,TBase64.Encode(OC00QCC0Q0),64,False);
O00QQ0QOQ0.OOOQQ0QOQ0(OOCOOQC0Q0,CERT_FOOTER);
end
else
OOCOOQC0Q0.WriteBuffer(OC00QCC0Q0[0],Length(OC00QCC0Q0));
end;
function TScCertificate.Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;
var
OQ0OOQC0Q0:TScCertificate;
begin
Result:=IsClass(OO0COCC0Q0,TScCertificate);
if not Result then
Exit;
OQ0OOQC0Q0:=TScCertificate(OO0COCC0Q0);
OCQQOCC0Q0;
OQ0OOQC0Q0.OCQQOCC0Q0;
Result:=Length(OC00QCC0Q0)=Length(OQ0OOQC0Q0.OC00QCC0Q0);
if Result then begin
Result:=MemCompare(@OC00QCC0Q0[0],@OQ0OOQC0Q0.OC00QCC0Q0[0],Length(OC00QCC0Q0))=0;
if Result then
Result:=OQ0OOQC0Q0.Key.OOCCQ0C0Q0=Key.OOCCQ0C0Q0;
end;
end;
function TScCertificate.Sign(const OQCOOQC0Q0:TBytes;OCCOOQC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;O00Q0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):TBytes;
begin
OCQQOCC0Q0;
Result:=Key.OOCQQ0C0Q0(OQCOOQC0Q0,OCCOOQC0Q0,O00Q0QC0Q0);
end;
function TScCertificate.SignHash(const OC000O0OQ0:TBytes;OO0Q0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQ0Q0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):TBytes;
begin
OCQQOCC0Q0;
Result:=Key.O00CQ0C0Q0(OC000O0OQ0,OO0Q0QC0Q0,OQ0Q0QC0Q0);
end;
function TScCertificate.VerifySign(const OC0Q0QC0Q0,O0OQ0QC0Q0:TBytes;OOOQ0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQOQ0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):boolean;
begin
OCQQOCC0Q0;
Result:=Key.OO0CQ0C0Q0(OC0Q0QC0Q0,O0OQ0QC0Q0,OOOQ0QC0Q0,OQOQ0QC0Q0);
end;
function TScCertificate.VerifyHashSign(const OCOQ0QC0Q0,O0QQ0QC0Q0:TBytes;OOQQ0QC0Q0:OC0OCOQOQ0=OCQ0COQOQ0;OQQQ0QC0Q0:O0QQOOOOQ0=OC0QOOOOQ0):boolean;
begin
OCQQOCC0Q0;
Result:=Key.O0OCQ0C0Q0(OCOQ0QC0Q0,O0QQ0QC0Q0,OOQQ0QC0Q0,OQQQ0QC0Q0);
end;
function TScCertificate.Encrypt(const OCQQ0QC0Q0:TBytes):TBytes;
begin
OCQQOCC0Q0;
Result:=Key.OOOCQ0C0Q0(OCQQ0QC0Q0);
end;
function TScCertificate.Decrypt(const O0CQ0QC0Q0:TBytes):TBytes;
begin
OCQQOCC0Q0;
Result:=Key.O0QCQ0C0Q0(O0CQ0QC0Q0);
end;
procedure TScCertificate.GetFingerprint(const OC0OOQC0Q0:OC0OCOQOQ0;out O0OOOQC0Q0:TBytes);
var
OOOOOQC0Q0:THashAlgorithm;
begin
OCQQOCC0Q0;
OOOOOQC0Q0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OC0OOQC0Q0);
try
O0OOOQC0Q0:=OOOOOQC0Q0.ComputeHash(OC00QCC0Q0);
finally
OOOOOQC0Q0.Free;
end;
end;
procedure TScCertificate.GetFingerprint(const OC0OOQC0Q0:OC0OCOQOQ0;out O0OOOQC0Q0:string);
var
OQOOOQC0Q0:TBytes;
begin
GetFingerprint(OC0OOQC0Q0,OQOOOQC0Q0);
O0OOOQC0Q0:=OQ0COCOOQ0(OQOOOQC0Q0,':');
end;
procedure TScCertificate.OCQOQCC0Q0;
begin
OCQQOCC0Q0;
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OOO0QCC0Q0=nil then begin
OOO0QCC0Q0:=OOOCQOOOQ0.Create;
O0QOOC0OQ0.OOQOOC0OQ0(OOO0QCC0Q0,OQ00QCC0Q0['Issuer']);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
procedure TScCertificate.O0COQCC0Q0;
begin
OCQQOCC0Q0;
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OQO0QCC0Q0=nil then begin
OQO0QCC0Q0:=OOOCQOOOQ0.Create;
O0QOOC0OQ0.OOQOOC0OQ0(OQO0QCC0Q0,OQ00QCC0Q0['Subject']);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function TScCertificate.O00QOQC0Q0:OOOCQOOOQ0;
begin
OCQOQCC0Q0;
Result:=OOO0QCC0Q0;
end;
function TScCertificate.OO0QOQC0Q0:OOOCQOOOQ0;
begin
O0COQCC0Q0;
Result:=OQO0QCC0Q0;
end;
class function TScCertificate.OOCOQCC0Q0(OQCOQCC0Q0:OOOCQOOOQ0):string;
var
OCCOQCC0Q0:integer;
begin
if OQCOQCC0Q0.OOOOQOOOQ0=0 then begin
Result:='';
Exit;
end;
OCCOQCC0Q0:=OQCOQCC0Q0.OQC0QOOOQ0(OID_COMMON_NAME);
if OCCOQCC0Q0<0 then begin
OCCOQCC0Q0:=OQCOQCC0Q0.OQC0QOOOQ0(OID_ORGANIZATIONAL_UNIT_NAME);
if OCCOQCC0Q0<0 then begin
OCCOQCC0Q0:=OQCOQCC0Q0.OQC0QOOOQ0(OID_ORGANIZATION_NAME);
if OCCOQCC0Q0<0 then begin
OCCOQCC0Q0:=OQCOQCC0Q0.OQC0QOOOQ0(OID_RSA_emailAddr);
if OCCOQCC0Q0<0 then
OCCOQCC0Q0:=0;
end;
end;
end;
Result:=OQCOQCC0Q0.OOQOQOOOQ0[OCCOQCC0Q0];
end;
function TScCertificate.OOQOQCC0Q0:string;
begin
OCQOQCC0Q0;
Result:=OOCOQCC0Q0(OOO0QCC0Q0);
end;
function TScCertificate.OQQOQCC0Q0:string;
begin
O0COQCC0Q0;
Result:=OOCOQCC0Q0(OQO0QCC0Q0);
end;
function TScCertificate.OQ0QOQC0Q0:TDateTime;
begin
OCQQOCC0Q0;
Result:=OQ00QCC0Q0['NotAfter'].OOCOOQOOQ0;
end;
function TScCertificate.OC0QOQC0Q0:TDateTime;
begin
OCQQOCC0Q0;
Result:=OQ00QCC0Q0['NotBefore'].OOCOOQOOQ0;
end;
function TScCertificate.O0OQOQC0Q0:string;
begin
OCQQOCC0Q0;
Result:=OQ00QCC0Q0['SerialNumber'].OCOOOQOOQ0;
end;
function TScCertificate.OOOQOQC0Q0:OCQC0OOOQ0;
begin
OCQQOCC0Q0;
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OCQ0QCC0Q0=nil then begin
OCQ0QCC0Q0:=OCQC0OOOQ0.Create;
O0QOOC0OQ0.OOQOOC0OQ0(OCQ0QCC0Q0,OQ00QCC0Q0['Signature']);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
Result:=OCQ0QCC0Q0;
end;
function TScCertificate.OQOQOQC0Q0:TBytes;
begin
OCQQOCC0Q0;
Result:=OQ00QCC0Q0['SignatureValue'].OQOOOQOOQ0;
end;
function TScCertificate.OCOQOQC0Q0:integer;
begin
OCQQOCC0Q0;
Result:=OQ00QCC0Q0['Version'].OQQOOQOOQ0+1;
end;
procedure TScCertificate.O0QQOQC0Q0;
begin
OCQQOCC0Q0;
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OCO0QCC0Q0=nil then begin
OCO0QCC0Q0:=OQQ0OC0OQ0.Create;
O0QOOC0OQ0.OOQOOC0OQ0(OCO0QCC0Q0,OQ00QCC0Q0['Extensions']);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function TScCertificate.OOQQOQC0Q0:OQQ0OC0OQ0;
begin
O0QQOQC0Q0;
Result:=OCO0QCC0Q0;
end;
function TScCertificate.OQQQOQC0Q0:string;
var
OCQQOQC0Q0:OO00O0OOQ0;
O0CQOQC0Q0:integer;
begin
O0QQOQC0Q0;
Result:='';
for O0CQOQC0Q0:=0 to OCO0QCC0Q0.OOQC00QOQ0-1 do begin
OCQQOQC0Q0:=OCO0QCC0Q0[O0CQOQC0Q0];
if IsClass(OCQQOQC0Q0,OCOC00OOQ0)then begin
Result:=OCOC00OOQ0(OCQQOQC0Q0).OOQC00OOQ0;
Exit;
end;
end;
end;
function TScCertificate.OOCQOQC0Q0:OO0OCQC0Q0;
var
OQCQOQC0Q0:string;
OCCQOQC0Q0:OOO0QCOOQ0;
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
OCQQOCC0Q0;
if(OOQ0QCC0Q0<>nil)and not OOQ0QCC0Q0.OC0COCC0Q0 then begin
FreeAndNil(OOQ0QCC0Q0);
FreeAndNil(OQQ0QCC0Q0);
end;
if OOQ0QCC0Q0=nil then begin
OOQ0QCC0Q0:=OO0OCQC0Q0.Create(nil);
OQQ0QCC0Q0:=OO0OCQC0Q0.Create(nil);
OOQ0QCC0Q0.OOQCC0C0Q0(Self);
OCCQOQC0Q0:=OQ00QCC0Q0['SubjectPublicKeyInfo'];
OQCQOQC0Q0:=OCCQOQC0Q0['Algorithm']['Algorithm'].O0COOQOOQ0;
if(OQCQOQC0Q0=OID_RSA_ENCRYPTION)or(OQCQOQC0Q0=OID_PKCS1)then
OOQ0QCC0Q0.O0O0C0C0Q0(OCCQOQC0Q0['SubjectPublicKey'].OQOOOQOOQ0,O0CQC00OQ0,OOOQQOQOQ0,True)
else
if OQCQOQC0Q0=OID_DSA_ENCRYPTION then
OOQ0QCC0Q0.O00OQOC0Q0(OCCQOQC0Q0['SubjectPublicKey'].OQOOOQOOQ0,OCCQOQC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0)
else
if OQCQOQC0Q0=OID_EC_PUBLIC_KEY then
OOQ0QCC0Q0.O0OOQOC0Q0(OCCQOQC0Q0['SubjectPublicKey'].OQOOOQOOQ0,OCCQOQC0Q0['Algorithm']['Parameters'].O0OOOQOOQ0)
else
if OQCQOQC0Q0=OID_X25519 then
OOQ0QCC0Q0.OCOOQOC0Q0(OCCQOQC0Q0['SubjectPublicKey'].OQOOOQOOQ0,OC0CO00OQ0)
else
if OQCQOQC0Q0=OID_Ed25519 then
OOQ0QCC0Q0.OCOOQOC0Q0(OCCQOQC0Q0['SubjectPublicKey'].OQOOOQOOQ0,O0OCO00OQ0)
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
OQQ0QCC0Q0.Assign(OOQ0QCC0Q0);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
Result:=OOQ0QCC0Q0;
end;
function TScCertificate.O00COQC0Q0:boolean;
begin
OCQQOCC0Q0;
if OQC0QCC0Q0=-1 then begin
try
if IssuerName.Equals(SubjectName)and OOQCOQC0Q0(Self)then
OQC0QCC0Q0:=1
else
OQC0QCC0Q0:=0;
except
OQC0QCC0Q0:=0;
end;
end;
Result:=OQC0QCC0Q0=1;
end;
procedure TScCertificate.O0OCOQC0Q0;
begin
if OOQ0QCC0Q0<>nil then begin
try
Assert(OQQ0QCC0Q0<>nil);
if not OOQ0QCC0Q0.OOCCQ0C0Q0 then
raise EScError.Create(seCertKeyCannotBeChanged);
if not OOQ0QCC0Q0.Equals(OQQ0QCC0Q0)then
raise EScError.Create(seCertKeyCannotBeChanged);
if not OQQ0QCC0Q0.OOCCQ0C0Q0 then
OQQ0QCC0Q0.OCOQOCC0Q0(OOQ0QCC0Q0);
except
OOQ0QCC0Q0.OCOQOCC0Q0(OQQ0QCC0Q0);
raise;
end;
end;
end;
function TScCertificate.OCC0QCC0Q0:OO0O0CC0Q0;
begin
Result:=OO0O0CC0Q0(OQ0COCC0Q0);
end;
procedure TScCertificate.O00OQCC0Q0(OO0OQCC0Q0:OO0O0CC0Q0);
begin
OQ0COCC0Q0:=OO0OQCC0Q0;
end;
function OO0O0CC0Q0.OQ0O0CC0Q0(OC0O0CC0Q0:integer):TScCertificate;
begin
Result:=TScCertificate(OCQ0OCC0Q0(OC0O0CC0Q0));
end;
procedure OO0O0CC0Q0.O0OO0CC0Q0(OOOO0CC0Q0:integer;OQOO0CC0Q0:TScCertificate);
begin
OOC0OCC0Q0(OOOO0CC0Q0,OQOO0CC0Q0);
end;
procedure OO0O0CC0Q0.OCOO0CC0Q0(const O0QO0CC0Q0:string);
begin
OOQ0OCC0Q0(O0QO0CC0Q0);
end;
function OO0O0CC0Q0.OOQO0CC0Q0(const OQQO0CC0Q0:string):TScCertificate;
begin
Result:=TScCertificate(O0OOOCC0Q0(OQQO0CC0Q0));
end;
function OO0O0CC0Q0.OCQO0CC0Q0(const O0CO0CC0Q0:string):TScCertificate;
begin
Result:=TScCertificate(OCOOOCC0Q0(O0CO0CC0Q0));
end;
procedure OO0O0CC0Q0.OOCO0CC0Q0(OQCO0CC0Q0:TStrings);
begin
OOQOOCC0Q0(OQCO0CC0Q0);
end;
function OO0O0CC0Q0.OCCO0CC0Q0(O00QCCC0Q0:OOOCQOOOQ0):TScCertificate;
var
OO0QCCC0Q0:integer;
begin
OCO0OCOOQ0(OCOCOCC0Q0);
try
for OO0QCCC0Q0:=0 to O0QCOCC0Q0.Count-1 do begin
Result:=OQ0QCCC0Q0[OO0QCCC0Q0];
if O00QCCC0Q0.Equals(Result.SubjectName)then
Exit;
end;
Result:=nil;
finally
OOQ0OCOOQ0(OCOCOCC0Q0);
end;
end;
function OO0O0CC0Q0.OCQCOCC0Q0:O0OCOCC0Q0;
begin
Result:=TScCertificate;
end;
function OO0O0CC0Q0.O0CCOCC0Q0:string;
begin
Result:='crt';
end;
class procedure TScCertificateChain.VerifyChain(OO0OCCQ0Q0:OQQ0CCQ0Q0;
OQ0OCCQ0Q0:TCRList;out OC0OCCQ0Q0:TScCertificateStatusSet);
var
O0OOCCQ0Q0:integer;
begin
OC0OCCQ0Q0:=[csUntrustedRoot];
if OQ0OCCQ0Q0.Count=0 then
Exit;
for O0OOCCQ0Q0:=0 to OQ0OCCQ0Q0.Count-2 do
TScCertificate(OQ0OCCQ0Q0[O0OOCCQ0Q0]).VerifyCertificateChain(OO0OCCQ0Q0,TScCertificate(OQ0OCCQ0Q0[O0OOCCQ0Q0+1]),OC0OCCQ0Q0);
TScCertificate(OQ0OCCQ0Q0[OQ0OCCQ0Q0.Count-1]).VerifyCertificateChain(OO0OCCQ0Q0,nil,OC0OCCQ0Q0);
end;
constructor OOOOCCQ0Q0.Create;
begin
inherited Create;
O0QOCCQ0Q0:=OQQ0OC0OQ0.Create;
end;
destructor OOOOCCQ0Q0.Destroy;
begin
O0QOCCQ0Q0.Free;
inherited;
end;
function OOOOCCQ0Q0.OQQOCCQ0Q0:OQQ0OC0OQ0;
var
OCQOCCQ0Q0:OQOCCQOOQ0;
begin
if Length(OOQOCCQ0Q0)>0 then begin
OCQOCCQ0Q0:=OQOCCQOOQ0.Create;
try
if not OCQOCCQ0Q0.OOO0QQOOQ0(OC0OCCOOQ0,OOQOCCQ0Q0)then
raise EScError.Create(seWrongDataFormat);
O0QOOC0OQ0.OOQOOC0OQ0(O0QOCCQ0Q0,OCQOCCQ0Q0.OQQ0QQOOQ0);
SetLength(OOQOCCQ0Q0,0);
finally
OCQOCCQ0Q0.Free;
end;
end;
Result:=O0QOCCQ0Q0;
end;
function OOOOCCQ0Q0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OOOOCCQ0Q0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure OOOOCCQ0Q0.OCQOO0QOQ0(OOOC0O0OQ0:OQOOO0QOQ0);
var
OQCOCCQ0Q0:OOOOCCQ0Q0;
begin
if(OOOC0O0OQ0=nil)or not IsClass(OOOC0O0OQ0,OOOOCCQ0Q0)then
OCOOO0QOQ0(OOOC0O0OQ0);
if Self<>OOOC0O0OQ0 then begin
OQCOCCQ0Q0:=OOOOCCQ0Q0(OOOC0O0OQ0);
OQOOCCQ0Q0:=OQCOCCQ0Q0.OQOOCCQ0Q0;
OCOOCCQ0Q0:=OQCOCCQ0Q0.OCOOCCQ0Q0;
O0QOCCQ0Q0.OQQQ00QOQ0(OQCOCCQ0Q0.O0QOCCQ0Q0);
end;
end;
function OQ0QQCQ0Q0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OOOOCCQ0Q0;
end;
function OQ0QQCQ0Q0.OC0QQCQ0Q0(O0OQQCQ0Q0:integer):OOOOCCQ0Q0;
begin
Result:=TObject(OQQC00QOQ0[O0OQQCQ0Q0])as OOOOCCQ0Q0;
end;
procedure OQ0QQCQ0Q0.OOOQQCQ0Q0(OQOQQCQ0Q0:integer;OCOQQCQ0Q0:OOOOCCQ0Q0);
begin
OQQC00QOQ0[OQOQQCQ0Q0]:=OCOQQCQ0Q0;
end;
constructor OC000QC0Q0.Create(OQCQOCC0Q0:OOOCOCC0Q0=nil);
begin
inherited Create(OQCQOCC0Q0);
end;
procedure OC000QC0Q0.OOQQOCC0Q0;
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
FreeAndNil(OCO00QC0Q0);
FreeAndNil(O0Q00QC0Q0);
FreeAndNil(OOQ00QC0Q0);
FreeAndNil(OQQ00QC0Q0);
FreeAndNil(O0O00QC0Q0);
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
procedure OC000QC0Q0.OCOQOCC0Q0(O0QQOCC0Q0:OOQOQ00OQ0);
begin
if not IsClass(O0QQOCC0Q0,OC000QC0Q0)then
raise EScError.CreateFmt(SInvalidObjectClass,[OC000QC0Q0.ClassName,O0QQOCC0Q0.ClassName],seInvalidObjectClass);
OCO0OCOOQ0(OCQOQ00OQ0);
try
Assert(O0O00QC0Q0=nil);
OOO00QC0Q0:=OC000QC0Q0(O0QQOCC0Q0).OOO00QC0Q0;
OCO00QC0Q0:=OCQC0OOOQ0.Create;
OCO00QC0Q0.OCQOO0QOQ0(OC000QC0Q0(O0QQOCC0Q0).OCO00QC0Q0);
O0Q00QC0Q0:=OOOCQOOOQ0.Create;
O0Q00QC0Q0.OCQOO0QOQ0(OC000QC0Q0(O0QQOCC0Q0).O0Q00QC0Q0);
OQO00QC0Q0:=True;
O0O00QC0Q0:=OQOCCQOOQ0.Create;
if(OOO00QC0Q0=nil)or not O0O00QC0Q0.OOO0QQOOQ0(OQ0OCCOOQ0,OOO00QC0Q0)then
raise EScError.Create(seWrongCRLContext);
OOCOQ00OQ0:=O0QQOCC0Q0.OOCOQ00OQ0;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function OC000QC0Q0.Equals(OO0COCC0Q0:OOQOQ00OQ0):boolean;
var
O00QCQC0Q0:OC000QC0Q0;
begin
Result:=IsClass(OO0COCC0Q0,OC000QC0Q0);
if not Result then
Exit;
O00QCQC0Q0:=OC000QC0Q0(OO0COCC0Q0);
OCQQOCC0Q0;
O00QCQC0Q0.OCQQOCC0Q0;
Result:=Length(OOO00QC0Q0)=Length(O00QCQC0Q0.OOO00QC0Q0);
if Result then
Result:=MemCompare(@OOO00QC0Q0[0],@O00QCQC0Q0.OOO00QC0Q0[0],Length(OOO00QC0Q0))=0;
end;
function OC000QC0Q0.OO0QCQC0Q0(OQ0QCQC0Q0:TScCertificate;OC0QCQC0Q0:OCQ0C0OOQ0):boolean;
var
O0OQCQC0Q0,OOOQCQC0Q0:OO0QO0OOQ0;
OQOQCQC0Q0:OQOOQ0OOQ0;
OCOQCQC0Q0:OCC0O0OOQ0;
O0QQCQC0Q0:boolean;
OOQQCQC0Q0,OQQQCQC0Q0,OCQQCQC0Q0:integer;
begin
if(OQ0QCQC0Q0=nil)or(OC0QCQC0Q0=nil)then
raise EScError.Create(seInvalidInputArgs);
OCOO0QC0Q0;
Result:=False;
OQOQCQC0Q0:=OQOOQ0OOQ0(OOQ00QC0Q0.O0OOOC0OQ0(OQOOQ0OOQ0));
if OQOQCQC0Q0=nil then begin
if not OQ0QCQC0Q0.IssuerName.Equals(O0Q00QC0Q0)then
Exit;
Result:=True;
Exit;
end;
if OQOQCQC0Q0.O00QOC0OQ0 and(OC0QCQC0Q0.OQ0QQ0OOQ0.OOQC00QOQ0>0)then begin
if not OC0QCQC0Q0.OQ0QQ0OOQ0[0].OQCQO0OOQ0.Equals(O0Q00QC0Q0)then
Exit;
end
else
if not OQ0QCQC0Q0.IssuerName.Equals(O0Q00QC0Q0)then
Exit;
if OQOQCQC0Q0.OO0QOC0OQ0 then begin
OCOQCQC0Q0:=OCC0O0OOQ0(OQ0QCQC0Q0.Extensions.O0OOOC0OQ0(OCC0O0OOQ0));
if(OCOQCQC0Q0<>nil)and OCOQCQC0Q0.OCOOO0OOQ0 then
Exit;
end;
if OQOQCQC0Q0.OQ0QOC0OQ0 then begin
OCOQCQC0Q0:=OCC0O0OOQ0(OQ0QCQC0Q0.Extensions.O0OOOC0OQ0(OCC0O0OOQ0));
if(OCOQCQC0Q0=nil)or not OCOQCQC0Q0.OCOOO0OOQ0 then
Exit;
end;
if OQOQCQC0Q0.OC0QOC0OQ0 then
Exit;
O0QQCQC0Q0:=False;
for OOQQCQC0Q0:=0 to OQOQCQC0Q0.OQCOQ0OOQ0.OOQC00QOQ0-1 do begin
OOOQCQC0Q0:=OQOQCQC0Q0.OQCOQ0OOQ0[OOQQCQC0Q0];
for OQQQCQC0Q0:=0 to OQ0QCQC0Q0.O0Q0QCC0Q0.OC0CQ0OOQ0.OOQC00QOQ0-1 do begin
OC0QCQC0Q0:=OQ0QCQC0Q0.O0Q0QCC0Q0.OC0CQ0OOQ0[OOQQCQC0Q0];
if OC0QCQC0Q0.O00QQ0OOQ0.OOQC00QOQ0>0 then begin
for OCQQCQC0Q0:=0 to OC0QCQC0Q0.O00QQ0OOQ0.OOQC00QOQ0-1 do begin
O0OQCQC0Q0:=OC0QCQC0Q0.O00QQ0OOQ0[OCQQCQC0Q0];
if SameText(OOOQCQC0Q0.OOCQO0OOQ0,O0OQCQC0Q0.OOCQO0OOQ0)then begin
O0QQCQC0Q0:=True;
break;
end;
end;
end
else
for OCQQCQC0Q0:=0 to OC0QCQC0Q0.OQ0QQ0OOQ0.OOQC00QOQ0-1 do begin
O0OQCQC0Q0:=OC0QCQC0Q0.OQ0QQ0OOQ0[OCQQCQC0Q0];
if SameText(OOOQCQC0Q0.OOCQO0OOQ0,O0OQCQC0Q0.OOCQO0OOQ0)then begin
O0QQCQC0Q0:=True;
break;
end;
end;
if O0QQCQC0Q0 then
break;
end;
if O0QQCQC0Q0 then
break;
end;
if not O0QQCQC0Q0 and(OQOQCQC0Q0.OQCOQ0OOQ0.OOQC00QOQ0>0)then
Exit;
Result:=True;
end;
function OC000QC0Q0.OO0QCQC0Q0(O0CQCQC0Q0:OC000QC0Q0):boolean;
var
OQOQCQC0Q0,OOCQCQC0Q0:OQOOQ0OOQ0;
OQCQCQC0Q0,OCCQCQC0Q0:OQQC00OOQ0;
begin
if O0CQCQC0Q0=nil then
raise EScError.Create(seInvalidInputArgs);
OCOO0QC0Q0;
O0CQCQC0Q0.OCOO0QC0Q0;
Result:=False;
if not O0Q00QC0Q0.Equals(O0CQCQC0Q0.O0Q00QC0Q0)then
Exit;
OQOQCQC0Q0:=OQOOQ0OOQ0(OOQ00QC0Q0.O0OOOC0OQ0(OQOOQ0OOQ0));
OOCQCQC0Q0:=OQOOQ0OOQ0(O0CQCQC0Q0.OOQ00QC0Q0.O0OOOC0OQ0(OQOOQ0OOQ0));
if(OQOQCQC0Q0<>nil)or(OOCQCQC0Q0<>nil)then begin
if(OQOQCQC0Q0=nil)or(OOCQCQC0Q0=nil)then
Exit;
if not OQOQCQC0Q0.OQCOQ0OOQ0.Equals(OOCQCQC0Q0.OQCOQ0OOQ0)or
(OQOQCQC0Q0.OCCOQ0OOQ0<>OOCQCQC0Q0.OCCOQ0OOQ0)or
(OQOQCQC0Q0.OO0QOC0OQ0<>OOCQCQC0Q0.OO0QOC0OQ0)or
(OQOQCQC0Q0.OQ0QOC0OQ0<>OOCQCQC0Q0.OQ0QOC0OQ0)or
(OQOQCQC0Q0.O00QOC0OQ0<>OOCQCQC0Q0.O00QOC0OQ0)or
(OQOQCQC0Q0.OC0QOC0OQ0<>OOCQCQC0Q0.OC0QOC0OQ0)
then
Exit;
end;
OQCQCQC0Q0:=OQQC00OOQ0(OOQ00QC0Q0.O0OOOC0OQ0(OQQC00OOQ0));
OCCQCQC0Q0:=OQQC00OOQ0(O0CQCQC0Q0.OOQ00QC0Q0.O0OOOC0OQ0(OQQC00OOQ0));
if(OQCQCQC0Q0<>nil)or(OCCQCQC0Q0<>nil)then begin
if(OQCQCQC0Q0=nil)or(OCCQCQC0Q0=nil)then
Exit;
if not SameText(OQCQCQC0Q0.O00000OOQ0,OCCQCQC0Q0.O00000OOQ0)or
not SameText(OQCQCQC0Q0.OO0000OOQ0,OCCQCQC0Q0.OO0000OOQ0)or
not OQCQCQC0Q0.OQ0000OOQ0.Equals(OCCQCQC0Q0.OQ0000OOQ0)
then
Exit;
end;
Result:=True;
end;
function OC000QC0Q0.O00CCQC0Q0(OO0CCQC0Q0:TScCertificate;out OQ0CCQC0Q0:OQQ0C0OOQ0):boolean;
var
OC0CCQC0Q0:OOOOCCQ0Q0;
O0OCCQC0Q0,OOOCCQC0Q0:OQQQOC0OQ0;
OQOCCQC0Q0:string;
OCOCCQC0Q0:O0OQOC0OQ0;
O0QCCQC0Q0,OOQCCQC0Q0:OOO0QCOOQ0;
OQQCCQC0Q0:integer;
begin
if OO0CCQC0Q0=nil then
raise EScError.Create(seInvalidInputArgs);
OCQQOCC0Q0;
Result:=False;
OQOCCQC0Q0:=OO0CCQC0Q0.SerialNumber;
OQ0CCQC0Q0:=OOQ0C0OOQ0;
if OQQ00QC0Q0<>nil then begin
O0OCCQC0Q0:=nil;
for OQQCCQC0Q0:=0 to OQQ00QC0Q0.OOQC00QOQ0-1 do begin
OC0CCQC0Q0:=OQQ00QC0Q0[OQQCCQC0Q0];
OOOCCQC0Q0:=OQQQOC0OQ0(OC0CCQC0Q0.OO0QQCQ0Q0.O0OOOC0OQ0(OQQQOC0OQ0));
if OOOCCQC0Q0<>nil then
O0OCCQC0Q0:=OOOCCQC0Q0;
if SameText(OC0CCQC0Q0.OCCOCCQ0Q0,OQOCCQC0Q0)then
if O0OCCQC0Q0<>nil then
Result:=O0OCCQC0Q0.O0CQOC0OQ0.OOQCO0OOQ0(OO0CCQC0Q0.IssuerName)
else
Result:=True;
if Result then begin
OCOCCQC0Q0:=O0OQOC0OQ0(OC0CCQC0Q0.OO0QQCQ0Q0.O0OOOC0OQ0(O0OQOC0OQ0));
if OCOCCQC0Q0<>nil then
OQ0CCQC0Q0:=OCOCCQC0Q0.OQOQOC0OQ0;
Break;
end;
end;
end
else begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OQO00QC0Q0 then begin
if not O0O00QC0Q0.OOO0QQOOQ0(OO0OCCOOQ0,OOO00QC0Q0)then
raise EScError.Create(seWrongCRLContext);
OQO00QC0Q0:=False;
end;
O0QCCQC0Q0:=O0O00QC0Q0['RevokedCertificates'];
for OQQCCQC0Q0:=0 to O0QCCQC0Q0.OC0Q0QOOQ0-1 do begin
OOQCCQC0Q0:=O0QCCQC0Q0.OQ0Q0QOOQ0[OQQCCQC0Q0];
if SameText(OOQCCQC0Q0['UserCertificate'].OCOOOQOOQ0,OQOCCQC0Q0)then begin
Result:=True;
Break;
end;
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
end;
function OC000QC0Q0.OQCO0QC0Q0(OQQCOQC0Q0:TScCertificate):boolean;
var
OCQCOQC0Q0,O0CCOQC0Q0:TBytes;
OOCCOQC0Q0:OC0OCOQOQ0;
OQCCOQC0Q0:O0QQOOOOQ0;
begin
if OQQCOQC0Q0=nil then
raise EScError.Create(seInvalidInputArgs);
TScCertificate.OOOCOQC0Q0(OCO00QC0Q0,OOCCOQC0Q0,OQCCOQC0Q0);
OQQCOQC0Q0.Key.OC00Q0C0Q0.O00COOOOQ0(OCO00QC0Q0.OO000OOOQ0);
OCQCOQC0Q0:=O0O00QC0Q0['TBSCertList'].O0OOOQOOQ0;
O0CCOQC0Q0:=O0O00QC0Q0['SignatureValue'].OQOOOQOOQ0;
Result:=OQQCOQC0Q0.Key.OO0CQ0C0Q0(OCQCOQC0Q0,O0CCOQC0Q0,OOCCOQC0Q0,OQCCOQC0Q0);
end;
procedure OC000QC0Q0.OCQCCQC0Q0(O0CCCQC0Q0:TScCertificate;var OOCCCQC0Q0:TScCertificateStatusSet);
var
OQCCCQC0Q0:OO00O0OOQ0;
begin
if O0CCCQC0Q0=nil then
raise EScError.Create(seInvalidInputArgs);
OCQQOCC0Q0;
if not O0Q00QC0Q0.Equals(O0CCCQC0Q0.SubjectName)then
Include(OOCCCQC0Q0,csIssuerNotEqualSubject);
OQCCCQC0Q0:=O0CCCQC0Q0.Extensions.O0OOOC0OQ0(O0OQ00OOQ0);
if OQCCCQC0Q0<>nil then
if not(O00Q00OOQ0 in O0OQ00OOQ0(OQCCCQC0Q0).OQ0C00OOQ0)then
Include(OOCCCQC0Q0,csInvalidKeyUsage);
if not OQCO0QC0Q0(O0CCCQC0Q0)then
Include(OOCCCQC0Q0,csInvalidSignature);
end;
procedure OC000QC0Q0.OCCCCQC0Q0(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string='');
var
OC0QQCC0Q0:TFileStream;
begin
OC0QQCC0Q0:=TFileStream.Create(OO0QQCC0Q0,fmOpenRead);
try
OCCCCQC0Q0(OC0QQCC0Q0,OQ0QQCC0Q0);
finally
OC0QQCC0Q0.Free;
end;
end;
procedure OC000QC0Q0.OCCCCQC0Q0(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string='');
var
OCOOOQC0Q0,O0QOOQC0Q0:TBytes;
OOQOOQC0Q0,OQQOOQC0Q0:string;
begin
SetLength(OCOOOQC0Q0,OC0QQCC0Q0.Size-OC0QQCC0Q0.Position);
if Length(OCOOOQC0Q0)>0 then
OC0QQCC0Q0.Read(OCOOOQC0Q0[0],Length(OCOOOQC0Q0));
OOQOOQC0Q0:=Encoding.ANSI.GetString(OCOOOQC0Q0);
OQQOOQC0Q0:=TScCertificate.OQ0OQCC0Q0(OOQOOQC0Q0,'X509 CRL');
if OQQOOQC0Q0='' then
OQQOOQC0Q0:=TScCertificate.OQ0OQCC0Q0(OOQOOQC0Q0,'CRL');
if OQQOOQC0Q0<>'' then
O0QOOQC0Q0:=TBase64.Decode(Encoding.Default.GetBytes(OQQOOQC0Q0))
else
O0QOOQC0Q0:=OCOOOQC0Q0;
OCCO0QC0Q0(O0QOOQC0Q0);
OQOQOCC0Q0;
end;
procedure OC000QC0Q0.OCCO0QC0Q0(const OO0OOQC0Q0:TBytes);
begin
OCO0OCOOQ0(OCQOQ00OQ0);
try
OC0COCC0Q0:=False;
OOO00QC0Q0:=OO0OOQC0Q0;
OQO00QC0Q0:=True;
Assert(O0O00QC0Q0=nil);
O0O00QC0Q0:=OQOCCQOOQ0.Create;
if(OOO00QC0Q0=nil)or not O0O00QC0Q0.OOO0QQOOQ0(OQ0OCCOOQ0,OOO00QC0Q0)then
raise EScError.Create(seWrongCRLContext);
OCO00QC0Q0:=OCQC0OOOQ0.Create;
O0QOOC0OQ0.OOQOOC0OQ0(OCO00QC0Q0,O0O00QC0Q0['SignatureAlgorithm']);
O0Q00QC0Q0:=OOOCQOOOQ0.Create;
O0QOOC0OQ0.OOQOOC0OQ0(O0Q00QC0Q0,O0O00QC0Q0['Issuer']);
OOCOQ00OQ0:=True;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
procedure OC000QC0Q0.O000CQC0Q0(const OCQOOQC0Q0:string;const O0COOQC0Q0:OC0CC00OQ0=OQ0CC00OQ0);
var
OOCOOQC0Q0:TFileStream;
begin
OOCOOQC0Q0:=TFileStream.Create(OCQOOQC0Q0,fmCreate);
try
O000CQC0Q0(OOCOOQC0Q0,O0COOQC0Q0);
finally
OOCOOQC0Q0.Free;
end;
end;
procedure OC000QC0Q0.O000CQC0Q0(OOCOOQC0Q0:TStream;const O0COOQC0Q0:OC0CC00OQ0=OQ0CC00OQ0);
begin
if not OC0COCC0Q0 then
raise EScError.Create(seCRLNotReady);
if O0COOQC0Q0=OQ0CC00OQ0 then begin
O00QQ0QOQ0.OOOQQ0QOQ0(OOCOOQC0Q0,CRL_HEADER);
O0CCOQQ0Q0(OOCOOQC0Q0,TBase64.Encode(OOO00QC0Q0),64,False);
O00QQ0QOQ0.OOOQQ0QOQ0(OOCOOQC0Q0,CRL_FOOTER);
end
else
OOCOOQC0Q0.WriteBuffer(OOO00QC0Q0[0],Length(OOO00QC0Q0));
end;
function OC000QC0Q0.OQC00QC0Q0:integer;
begin
OCQQOCC0Q0;
Result:=O0O00QC0Q0['Version'].OQQOOQOOQ0+1;
end;
function OC000QC0Q0.OCC00QC0Q0:TBytes;
begin
OCQQOCC0Q0;
Result:=O0O00QC0Q0['SignatureValue'].OQOOOQOOQ0;
end;
function OC000QC0Q0.O00O0QC0Q0:OCQC0OOOQ0;
begin
OCQQOCC0Q0;
Result:=OCO00QC0Q0;
end;
function OC000QC0Q0.OO0O0QC0Q0:string;
begin
OCQQOCC0Q0;
Result:=TScCertificate.OOCOQCC0Q0(O0Q00QC0Q0);
end;
function OC000QC0Q0.OQ0O0QC0Q0:OOOCQOOOQ0;
begin
OCQQOCC0Q0;
Result:=O0Q00QC0Q0;
end;
function OC000QC0Q0.OC0O0QC0Q0:TDateTime;
begin
OCQQOCC0Q0;
Result:=O0O00QC0Q0['ThisUpdate'].OOCOOQOOQ0;
end;
function OC000QC0Q0.O0OO0QC0Q0:TDateTime;
begin
OCQQOCC0Q0;
Result:=O0O00QC0Q0['NextUpdate'].OOCOOQOOQ0;
end;
procedure OC000QC0Q0.OCOO0QC0Q0;
begin
OCQQOCC0Q0;
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OOQ00QC0Q0=nil then begin
OOQ00QC0Q0:=OQQ0OC0OQ0.Create;
O0QOOC0OQ0.OOQOOC0OQ0(OOQ00QC0Q0,O0O00QC0Q0['CrlExtensions']);
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function OC000QC0Q0.OOOO0QC0Q0:OQQ0OC0OQ0;
begin
OCOO0QC0Q0;
Result:=OOQ00QC0Q0;
end;
procedure OC000QC0Q0.O0QO0QC0Q0;
var
OOQO0QC0Q0,OQQO0QC0Q0:OOO0QCOOQ0;
OCQO0QC0Q0:OOOOCCQ0Q0;
O0CO0QC0Q0:OQ0QQCQ0Q0;
OOCO0QC0Q0:integer;
begin
OCQQOCC0Q0;
OCO0OCOOQ0(OCQOQ00OQ0);
try
if OQO00QC0Q0 then begin
if not O0O00QC0Q0.OOO0QQOOQ0(OO0OCCOOQ0,OOO00QC0Q0)then
raise EScError.Create(seWrongCRLContext);
OQO00QC0Q0:=False;
end;
if OQQ00QC0Q0=nil then begin
OOQO0QC0Q0:=O0O00QC0Q0['RevokedCertificates'];
O0CO0QC0Q0:=OQ0QQCQ0Q0.Create;
for OOCO0QC0Q0:=0 to OOQO0QC0Q0.OC0Q0QOOQ0-1 do begin
OCQO0QC0Q0:=OOOOCCQ0Q0.Create;
O0CO0QC0Q0.OOCQ00QOQ0(OCQO0QC0Q0);
OQQO0QC0Q0:=OOQO0QC0Q0.OQ0Q0QOOQ0[OOCO0QC0Q0];
OCQO0QC0Q0.OQOOCCQ0Q0:=OQQO0QC0Q0['UserCertificate'].OCOOOQOOQ0;
OCQO0QC0Q0.OCOOCCQ0Q0:=OQQO0QC0Q0['RevocationDate'].OOCOOQOOQ0;
OCQO0QC0Q0.OOQOCCQ0Q0:=OQQO0QC0Q0['CrlEntryExtensions'].O0OOOQOOQ0;
end;
OQQ00QC0Q0:=O0CO0QC0Q0;
end;
finally
OOQ0OCOOQ0(OCQOQ00OQ0);
end;
end;
function OC000QC0Q0.OQOO0QC0Q0:OQ0QQCQ0Q0;
begin
O0QO0QC0Q0;
Result:=OQQ00QC0Q0;
end;
function OC000QC0Q0.OCQ00QC0Q0:OC0QCCC0Q0;
begin
Result:=OC0QCCC0Q0(OQ0COCC0Q0);
end;
procedure OC000QC0Q0.O0C00QC0Q0(OOC00QC0Q0:OC0QCCC0Q0);
begin
OQ0COCC0Q0:=OOC00QC0Q0;
end;
class function OC000QC0Q0.OO00CQC0Q0(const OQ00CQC0Q0:string):OC000QC0Q0;
var
OC00CQC0Q0:TCRHttpWebRequest;
O0O0CQC0Q0:TCRHttpWebResponse;
OOO0CQC0Q0:TMemoryStream;
begin
O0O0CQC0Q0:=nil;
OC00CQC0Q0:=TCRHttpWebRequest.Create(OQ00CQC0Q0);
try
O0O0CQC0Q0:=OC00CQC0Q0.GetResponse;
OOO0CQC0Q0:=TMemoryStream.Create;
try
O0O0CQC0Q0.ReadToStream(OOO0CQC0Q0);
OOO0CQC0Q0.Position:=0;
Result:=OC000QC0Q0.Create(nil);
try
Result.OCC0CQC0Q0:=OC0QCCC0Q0.OOQQCCC0Q0(OQ00CQC0Q0);
Result.OCCCCQC0Q0(OOO0CQC0Q0);
except
Result.Free;
raise;
end;
finally
OOO0CQC0Q0.Free;
end;
finally
OC00CQC0Q0.Free;
O0O0CQC0Q0.Free;
end;
end;
class function OC0QCCC0Q0.OOQQCCC0Q0(const OQQQCCC0Q0:string):string;
var
OCQQCCC0Q0:THash_SHA1;
begin
OCQQCCC0Q0:=THash_SHA1.Create;
try
Result:=OQ0COCOOQ0(OCQQCCC0Q0.ComputeHash(Encoding.UTF8.GetBytes(OQQQCCC0Q0)));
finally
OCQQCCC0Q0.Free;
end;
end;
function OC0QCCC0Q0.O0OQCCC0Q0(OOOQCCC0Q0:integer):OC000QC0Q0;
begin
Result:=OC000QC0Q0(OCQ0OCC0Q0(OOOQCCC0Q0));
end;
procedure OC0QCCC0Q0.OQOQCCC0Q0(OCOQCCC0Q0:integer;O0QQCCC0Q0:OC000QC0Q0);
begin
OOC0OCC0Q0(OCOQCCC0Q0,O0QQCCC0Q0);
end;
procedure OC0QCCC0Q0.O0CQCCC0Q0(const OOCQCCC0Q0:string);
begin
OOQ0OCC0Q0(OOCQCCC0Q0);
end;
function OC0QCCC0Q0.OQCQCCC0Q0(const OCCQCCC0Q0:string):OC000QC0Q0;
begin
Result:=OC000QC0Q0(O0OOOCC0Q0(OCCQCCC0Q0));
end;
function OC0QCCC0Q0.O00CCCC0Q0(const OO0CCCC0Q0:string):OC000QC0Q0;
begin
Result:=OC000QC0Q0(OCOOOCC0Q0(OO0CCCC0Q0));
end;
procedure OC0QCCC0Q0.OQ0CCCC0Q0(OC0CCCC0Q0:TStrings);
begin
OOQOOCC0Q0(OC0CCCC0Q0);
end;
function OC0QCCC0Q0.OCQCOCC0Q0:O0OCOCC0Q0;
begin
Result:=OC000QC0Q0;
end;
function OC0QCCC0Q0.O0CCOCC0Q0:string;
begin
Result:='crl';
end;
destructor OOQQQCQ0Q0.Destroy;
begin
OQQQQCQ0Q0.Free;
inherited;
end;
constructor OOOCCCC0Q0.Create;
begin
inherited;
OQOCCCC0Q0:=TCRList.Create;
OCOCCCC0Q0:=TCRList.Create;
O0QCCCC0Q0:=TCRList.Create;
OOQCCCC0Q0:=TCRList.Create;
end;
destructor OOOCCCC0Q0.Destroy;
begin
OQ0OCCC0Q0;
OQOCCCC0Q0.Free;
OCOCCCC0Q0.Free;
O0QCCCC0Q0.Free;
OOQCCCC0Q0.Free;
inherited;
end;
procedure OOOCCCC0Q0.OQ0OCCC0Q0;
procedure OC0OCCC0Q0(O0OOCCC0Q0:TCRList);
begin
while O0OOCCC0Q0.Count>0 do begin
{$IFNDEF AUTOREFCOUNT}
TObject(O0OOCCC0Q0[O0OOCCC0Q0.Count-1]).Free;
{$ELSE}
O0OOCCC0Q0[O0OOCCC0Q0.Count-1]:=nil;
{$ENDIF}
O0OOCCC0Q0.Delete(O0OOCCC0Q0.Count-1);
end;
end;
begin
OC0OCCC0Q0(OQOCCCC0Q0);
OC0OCCC0Q0(OCOCCCC0Q0);
OC0OCCC0Q0(O0QCCCC0Q0);
OC0OCCC0Q0(OOQCCCC0Q0);
end;
class function OOOCCCC0Q0.OOOOCCC0Q0(OQOOCCC0Q0:TStream):string;
const
OCOOCCC0Q0:array[0..10]of byte=
($A1,$F8,$4E,$36,0,0,0,6,0,0,0);
O0QOCCC0Q0:array[0..15]of byte=
(192,52,216,49,28,2,206,248,81,240,20,75,129,237,75,242);
var
OOQOCCC0Q0,OQQOCCC0Q0:integer;
OCQOCCC0Q0,O0COCCC0Q0,OOCOCCC0Q0,OQCOCCC0Q0:TBytes;
OCCOCCC0Q0:TSymmetricAlgorithm;
begin
if OQOOCCC0Q0.Size<46 then
raise EScError.Create(sePKCS12DataBroken);
SetLength(OCQOCCC0Q0,13);
OQOOCCC0Q0.Read(OCQOCCC0Q0[0],13);
if MemCompare(@OCQOCCC0Q0[0],@OCOOCCC0Q0[0],3)<>0 then
raise EScError.Create(sePKCS12DataBroken);
if MemCompare(@OCQOCCC0Q0[4],@OCOOCCC0Q0[4],7)<>0 then
raise EScError.Create(sePKCS12DataBroken);
if(OCQOCCC0Q0[3]<>$36)and(OCQOCCC0Q0[3]<>$37)then
raise EScError.Create(sePKCS12DataBroken);
if(OCQOCCC0Q0[11]=33)and(OCQOCCC0Q0[12]=6)then begin
SetLength(O0COCCC0Q0,16);
SetLength(OOCOCCC0Q0,16);
SetLength(OQCOCCC0Q0,16);
OQOOCCC0Q0.Read(O0COCCC0Q0[0],16);
OQOOCCC0Q0.Read(OQCOCCC0Q0[0],16);
Move(O0QOCCC0Q0[0],OOCOCCC0Q0[0],16);
OCCOCCC0Q0:=TCipher_Rijndael.Create;
OCCOCCC0Q0.Mode:=cmCBC;
OCCOCCC0Q0.Key:=O0COCCC0Q0;
OCCOCCC0Q0.IV:=OOCOCCC0Q0;
OCCOCCC0Q0.CreateDecryptor.TransformBlock(OQCOCCC0Q0,0,Length(OQCOCCC0Q0));
Result:=Encoding.Default.GetString(OQCOCCC0Q0);
end
else
if(OCQOCCC0Q0[11]=65)and(OCQOCCC0Q0[12]=53)then begin
SetLength(O0COCCC0Q0,16);
SetLength(OQCOCCC0Q0,48);
OQOOCCC0Q0.Read(O0COCCC0Q0[0],16);
OQOOCCC0Q0.Read(OQCOCCC0Q0[0],48);
O0COCCC0Q0:=OCOCOCOOQ0(Encoding.Default.GetString(O0COCCC0Q0));
OQCOCCC0Q0:=OCOCOCOOQ0(Encoding.Default.GetString(OQCOCCC0Q0));
OCCOCCC0Q0:=TCipher_1DES.Create;
OCCOCCC0Q0.Mode:=cmCBC;
OCCOCCC0Q0.Key:=O0COCCC0Q0;
OCCOCCC0Q0.CreateDecryptor.TransformBlock(OQCOCCC0Q0,0,Length(OQCOCCC0Q0));
OQQOCCC0Q0:=OQCOCCC0Q0[Length(OQCOCCC0Q0)-1];
if OQQOCCC0Q0>8 then
raise EScError.Create(sePKCS12DataBroken);
for OOQOCCC0Q0:=1 to OQQOCCC0Q0 do
if OQCOCCC0Q0[Length(OQCOCCC0Q0)-OOQOCCC0Q0]<>OQQOCCC0Q0 then
raise EScError.Create(sePKCS12DataBroken);
Result:=Encoding.Default.GetString(OQCOCCC0Q0,0,Length(OQCOCCC0Q0)-OQQOCCC0Q0);
end
else
raise EScError.Create(sePKCS12DataBroken);
if OQOOCCC0Q0.Position=OQOOCCC0Q0.Size then
raise EScError.Create(sePKCS12DataBroken);
end;
procedure OOOCCCC0Q0.O00QQCC0Q0(const OO0QQCC0Q0:string;const OQ0QQCC0Q0:string='');
var
OC0QQCC0Q0:TFileStream;
begin
OC0QQCC0Q0:=TFileStream.Create(OO0QQCC0Q0,fmOpenRead);
try
O00QQCC0Q0(OC0QQCC0Q0,OQ0QQCC0Q0);
finally
OC0QQCC0Q0.Free;
end;
end;
procedure OOOCCCC0Q0.O00QQCC0Q0(OC0QQCC0Q0:TStream;const OQ0QQCC0Q0:string='');
var
O0OQQCC0Q0:OQOCCQOOQ0;
OOOQQCC0Q0:OQOCCQOOQ0;
OQOQQCC0Q0,OCOQQCC0Q0:OOO0QCOOQ0;
O0QQQCC0Q0:OOO0QCOOQ0;
OOQQQCC0Q0,OQQQQCC0Q0:OOO0QCOOQ0;
OCQQQCC0Q0:string;
O0CQQCC0Q0:string;
OOCQQCC0Q0,OQCQQCC0Q0,OCCQQCC0Q0,O00CQCC0Q0:TBytes;
OO0CQCC0Q0:TBytes;
OQ0CQCC0Q0:OQOQ0OOOQ0;
OC0CQCC0Q0:TSymmetricAlgorithm;
O0OCQCC0Q0:integer;
OOOCQCC0Q0:OC0OCOQOQ0;
OQOCQCC0Q0:THashAlgorithm;
OCOCQCC0Q0:IHashTransform;
O0QCQCC0Q0,OOQCQCC0Q0:OOQQQCQ0Q0;
OQQCQCC0Q0,OCQCQCC0Q0:integer;
begin
OQ0OCCC0Q0;
OQ0CQCC0Q0:=nil;
OOOQQCC0Q0:=nil;
O0OQQCC0Q0:=OQOCCQOOQ0.Create;
try
if OC0QQCC0Q0.Position=OC0QQCC0Q0.Size then
OC0QQCC0Q0.Position:=0;
if not O0OQQCC0Q0.OOO0QQOOQ0(OOQOCCOOQ0,OC0QQCC0Q0)then
raise EScError.Create(seWrongPKCS12Context);
if O0OQQCC0Q0['Version'].OQQOOQOOQ0<>3 then
raise EScError.Create(seWrongPKCS12Context);
OQOQQCC0Q0:=O0OQQCC0Q0['AuthSafe'];
O0CQQCC0Q0:=OQOQQCC0Q0['ContentType'].OCOOOQOOQ0;
if O0CQQCC0Q0=OID_DATA_TYPE then
OO0CQCC0Q0:=OQOQQCC0Q0['Content'].OQOOOQOOQ0
else
raise EScError.Create(seWrongPKCS12Context);
O0QQQCC0Q0:=O0OQQCC0Q0['MacData'];
SetLength(OOCQQCC0Q0,0);
SetLength(OQCQQCC0Q0,0);
if not O0QQQCC0Q0.OOOOOQOOQ0 then begin
OCQQQCC0Q0:=O0QQQCC0Q0['DigestAlgorithm']['Algorithm'].OCOOOQOOQ0;
OOCQQCC0Q0:=O0QQQCC0Q0['MacSalt'].OQOOOQOOQ0;
OQCQQCC0Q0:=O0QQQCC0Q0['Digest'].OQOOOQOOQ0;
if O0QQQCC0Q0['Iters'].OOOOOQOOQ0 then
O0OCQCC0Q0:=1
else
O0OCQCC0Q0:=O0QQQCC0Q0['Iters'].OQQOOQOOQ0;
end
else begin
OCQQQCC0Q0:='';
O0OCQCC0Q0:=0;
end;
if not O0OQQCC0Q0.OOO0QQOOQ0(OQQOCCOOQ0,OO0CQCC0Q0)then
raise EScError.Create(seWrongPKCS12Context);
{$IFNDEF VER10P}
SetLength(OO0CQCC0Q0,0);
SetLength(OCCQQCC0Q0,0);
SetLength(O00CQCC0Q0,0);
{$ENDIF}
OCOQQCC0Q0:=O0OQQCC0Q0['AuthSafes'];
if OCQQQCC0Q0<>'' then begin
OOOCQCC0Q0:=OOOQ0C0OQ0.OC0QCC0OQ0(OCQQQCC0Q0);
OQOCQCC0Q0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OOOCQCC0Q0);
O00CQCC0Q0:=OQCCO00OQ0.OOQQ000OQ0(OOOCQCC0Q0,OQ0QQCC0Q0,OOCQQCC0Q0,O0CQOO0OQ0,O0OCQCC0Q0,OQOCQCC0Q0.GetHashSize);
OCOCQCC0Q0:=THMAC.Create(OQOCQCC0Q0,O00CQCC0Q0);
OCCQQCC0Q0:=OCOCQCC0Q0.ComputeHash(OCOQQCC0Q0.O0OOOQOOQ0);
if(Length(OQCQQCC0Q0)<>Length(OCCQQCC0Q0))or
(MemCompare(@OQCQQCC0Q0[0],@OCCQQCC0Q0[0],Length(OCCQQCC0Q0))<>0)then
raise EScError.Create(sePKCS12DataBroken);
end;
for OQQCQCC0Q0:=0 to OCOQQCC0Q0.OC0Q0QOOQ0-1 do begin
OOQQQCC0Q0:=OCOQQCC0Q0.OQ0Q0QOOQ0[OQQCQCC0Q0];
O0CQQCC0Q0:=OOQQQCC0Q0['ContentType'].OCOOOQOOQ0;
if O0CQQCC0Q0=OID_DATA_TYPE then begin
OO0CQCC0Q0:=OOQQQCC0Q0['Content'].OQOOOQOOQ0;
end
else
if O0CQQCC0Q0=OID_ENCRYPTED_DATA_TYPE then begin
if OOOQQCC0Q0=nil then
OOOQQCC0Q0:=OQOCCQOOQ0.Create;
if not OOOQQCC0Q0.OOO0QQOOQ0(OCQOCCOOQ0,OOQQQCC0Q0['Content'].OQOOOQOOQ0)then
raise EScError.Create(seWrongPKCS12Context);
OQQQQCC0Q0:=OOOQQCC0Q0['EncryptedContentInfo'];
if OQ0CQCC0Q0=nil then
OQ0CQCC0Q0:=OQOQ0OOOQ0.Create;
O0QOOC0OQ0.OOQOOC0OQ0(OQ0CQCC0Q0,OQQQQCC0Q0['ContentEncryptionAlgorithm']);
OC0CQCC0Q0:=OQCCO00OQ0.OQOO000OQ0(OQ0CQCC0Q0.OOQC0OOOQ0.OOCOOOOOQ0,
OQ0CQCC0Q0.OQQC0OOOQ0,OQ0QQCC0Q0);
if OC0CQCC0Q0=nil then
raise EScError.Create(seWrongPKCS12Context);
O0CQQCC0Q0:=OQQQQCC0Q0['ContentType'].OCOOOQOOQ0;
OO0CQCC0Q0:=OQQQQCC0Q0['EncryptedContent'].OQOOOQOOQ0;
OC0CQCC0Q0.CreateDecryptor.TransformBlock(OO0CQCC0Q0,0,Length(OO0CQCC0Q0));
end
else
raise EScError.Create(seWrongPKCS12Context);
O0CCCCC0Q0(OO0CQCC0Q0,OQ0QQCC0Q0);
end;
finally
O0OQQCC0Q0.Free;
OOOQQCC0Q0.Free;
OQ0CQCC0Q0.Free;
end;
for OQQCQCC0Q0:=0 to OCOCCCC0Q0.Count-1 do begin
OOQCQCC0Q0:=OOQQQCQ0Q0(OCOCCCC0Q0[OQQCQCC0Q0]);
for OCQCQCC0Q0:=0 to OQOCCCC0Q0.Count-1 do begin
O0QCQCC0Q0:=OOQQQCQ0Q0(OQOCCCC0Q0[OCQCQCC0Q0]);
if(Length(OOQCQCC0Q0.O0CQQCQ0Q0)=Length(O0QCQCC0Q0.O0CQQCQ0Q0))and
(MemCompare(@OOQCQCC0Q0.O0CQQCQ0Q0[0],@O0QCQCC0Q0.O0CQQCQ0Q0[0],Length(OOQCQCC0Q0.O0CQQCQ0Q0))=0)then begin
(OOQCQCC0Q0.O00CQCQ0Q0 as TScCertificate).Key.Assign(O0QCQCC0Q0.O00CQCQ0Q0);
break;
end;
end;
end;
end;
procedure OOOCCCC0Q0.O0CCCCC0Q0(const OOCCCCC0Q0:TBytes;const OQCCCCC0Q0:string);
var
OCCCCCC0Q0:OQOCCQOOQ0;
O000CCC0Q0:OQOCCQOOQ0;
OO00CCC0Q0,OQ00CCC0Q0:OOO0QCOOQ0;
OC00CCC0Q0,O0O0CCC0Q0,OOO0CCC0Q0:OOO0QCOOQ0;
OQO0CCC0Q0,OCO0CCC0Q0,O0Q0CCC0Q0:string;
OOQ0CCC0Q0:TBytes;
OQQ0CCC0Q0:OOQQQCQ0Q0;
OCQ0CCC0Q0:OO0OCQC0Q0;
O0C0CCC0Q0:TScCertificate;
OOC0CCC0Q0:OC000QC0Q0;
OQC0CCC0Q0,OCC0CCC0Q0:integer;
begin
SetLength(OOQ0CCC0Q0,0);
O000CCC0Q0:=nil;
OCCCCCC0Q0:=OQOCCQOOQ0.Create;
try
if not OCCCCCC0Q0.OOO0QQOOQ0(O0COCCOOQ0,OOCCCCC0Q0)then
raise EScError.Create(seWrongPKCS12Context);
OO00CCC0Q0:=OCCCCCC0Q0['SafeBags'];
for OQC0CCC0Q0:=0 to OO00CCC0Q0.OC0Q0QOOQ0-1 do begin
OQ00CCC0Q0:=OO00CCC0Q0.OQ0Q0QOOQ0[OQC0CCC0Q0];
OQO0CCC0Q0:=OQ00CCC0Q0['BagID'].OCOOOQOOQ0;
OOQ0CCC0Q0:=OQ00CCC0Q0['BagValue'].OQOOOQOOQ0;
OC00CCC0Q0:=OQ00CCC0Q0['BagAttributes'];
OQQ0CCC0Q0:=OOQQQCQ0Q0.Create;
try
for OCC0CCC0Q0:=0 to OC00CCC0Q0.OC0Q0QOOQ0-1 do begin
O0O0CCC0Q0:=OC00CCC0Q0.OQ0Q0QOOQ0[OCC0CCC0Q0];
OCO0CCC0Q0:=O0O0CCC0Q0['AttrId'].OCOOOQOOQ0;
OOO0CCC0Q0:=O0O0CCC0Q0['AttrValues'];
if OOO0CCC0Q0.OC0Q0QOOQ0>0 then begin
if OCO0CCC0Q0=OID_PKCS12_ATTR_FriendlyName then
OQQ0CCC0Q0.OCQQQCQ0Q0:=OOO0CCC0Q0.OQ0Q0QOOQ0[0]['AttrValue'].OCOOOQOOQ0
else
if OCO0CCC0Q0=OID_PKCS12_ATTR_LocalKeyID then
OQQ0CCC0Q0.O0CQQCQ0Q0:=OOO0CCC0Q0.OQ0Q0QOOQ0[0]['AttrValue'].OQOOOQOOQ0;
end;
end;
if OQO0CCC0Q0=OID_KEY_BAG then begin
OCQ0CCC0Q0:=OO0OCQC0Q0.Create;
OQQ0CCC0Q0.OQQQQCQ0Q0:=OCQ0CCC0Q0;
OCQ0CCC0Q0.O0C00OC0Q0(OOQ0CCC0Q0);
OCQ0CCC0Q0.OQQOCQC0Q0;
OQOCCCC0Q0.Add(OQQ0CCC0Q0);
end
else
if OQO0CCC0Q0=OID_PKCS8_ENC_KEY_BAG then begin
OCQ0CCC0Q0:=OO0OCQC0Q0.Create;
OQQ0CCC0Q0.OQQQQCQ0Q0:=OCQ0CCC0Q0;
OCQ0CCC0Q0.O0OO0OC0Q0(OOQ0CCC0Q0,OQCCCCC0Q0);
OCQ0CCC0Q0.OQQOCQC0Q0;
OQOCCCC0Q0.Add(OQQ0CCC0Q0);
end
else
if OQO0CCC0Q0=OID_CERT_BAG then begin
if O000CCC0Q0=nil then
O000CCC0Q0:=OQOCCQOOQ0.Create;
if not O000CCC0Q0.OOO0QQOOQ0(OOCOCCOOQ0,OOQ0CCC0Q0)then
raise EScError.Create(seWrongPKCS12Context);
O0C0CCC0Q0:=TScCertificate.Create;
OQQ0CCC0Q0.OQQQQCQ0Q0:=O0C0CCC0Q0;
O0Q0CCC0Q0:=O000CCC0Q0['TypeID'].OCOOOQOOQ0;
if O0Q0CCC0Q0=OID_X509_CERTIFICATE_BAG_TYPE then
O0C0CCC0Q0.SetRawData(nil,nil,O000CCC0Q0['Value'].OQOOOQOOQ0)
else
if O0Q0CCC0Q0=OID_SDSI_CERTIFICATE_BAG_TYPE then
O0C0CCC0Q0.SetRawData(nil,nil,TBase64.Decode(O000CCC0Q0['Value'].OQOOOQOOQ0))
else
raise EScError.Create(seWrongPKCS12Context);
OCOCCCC0Q0.Add(OQQ0CCC0Q0);
end
else
if OQO0CCC0Q0=OID_CRL_BAG then begin
if O000CCC0Q0=nil then
O000CCC0Q0:=OQOCCQOOQ0.Create;
if not O000CCC0Q0.OOO0QQOOQ0(OOCOCCOOQ0,OOQ0CCC0Q0)then
raise EScError.Create(seWrongPKCS12Context);
OOC0CCC0Q0:=OC000QC0Q0.Create;
OQQ0CCC0Q0.OQQQQCQ0Q0:=OOC0CCC0Q0;
O0Q0CCC0Q0:=O000CCC0Q0['TypeID'].OCOOOQOOQ0;
if O0Q0CCC0Q0=OID_X509CRL_BAG_TYPE then
OOC0CCC0Q0.OCCO0QC0Q0(O000CCC0Q0['Value'].OQOOOQOOQ0)
else
raise EScError.Create(seWrongPKCS12Context);
O0QCCCC0Q0.Add(OQQ0CCC0Q0);
end
else
if OQO0CCC0Q0=OID_SECRET_BAG then begin
if O000CCC0Q0=nil then
O000CCC0Q0:=OQOCCQOOQ0.Create;
if not O000CCC0Q0.OOO0QQOOQ0(OOCOCCOOQ0,OOQ0CCC0Q0)then
raise EScError.Create(seWrongPKCS12Context);
OQQ0CCC0Q0.OOCQQCQ0Q0:=O000CCC0Q0['TypeID'].OCOOOQOOQ0;
OQQ0CCC0Q0.OQCQQCQ0Q0:=O000CCC0Q0['Value'].OQOOOQOOQ0;
OOQCCCC0Q0.Add(OQQ0CCC0Q0);
end
else
if OQO0CCC0Q0=OID_SAFE_CONTENTS_BAG then begin
FreeAndNil(OQQ0CCC0Q0);
O0CCCCC0Q0(OOQ0CCC0Q0,OQCCCCC0Q0);
end;
except
OQQ0CCC0Q0.Free;
raise;
end;
end;
finally
OCCCCCC0Q0.Free;
O000CCC0Q0.Free;
end;
end;
class procedure OOOCQCQ0Q0.OQOCQCQ0Q0(OCOCQCQ0Q0:OO0OCQC0Q0;const O0QCQCQ0Q0:TBytes);
begin
OCOCQCQ0Q0.O00CC0C0Q0(O0QCQCQ0Q0);
end;
class function OOOCQCQ0Q0.OOQCQCQ0Q0(OQQCQCQ0Q0:OO0OCQC0Q0):TBytes;
begin
Result:=OQQCQCQ0Q0.OCCQC0C0Q0;
end;
class procedure OOOCQCQ0Q0.OCQCQCQ0Q0(O0CCQCQ0Q0:OO0OCQC0Q0;const OOCCQCQ0Q0:O0QCOO0OQ0);
begin
O0CCQCQ0Q0.OOQQOCC0Q0;
O0CCQCQ0Q0.OCOCC0C0Q0:=OOCCQCQ0Q0;
O0CCQCQ0Q0.OC0OCQC0Q0:=OOOQQOQOQ0;
O0CCQCQ0Q0.OOCOQ00OQ0:=True;
end;
class procedure OOOCQCQ0Q0.OQCCQCQ0Q0(OCCCQCQ0Q0:OO0OCQC0Q0;const OOO0C0C0Q0:TBytes;
const OQO0C0C0Q0:O00CC00OQ0;const OCO0C0C0Q0:OCOQQOQOQ0;const O0Q0C0C0Q0:boolean);
begin
OCCCQCQ0Q0.O0O0C0C0Q0(OOO0C0C0Q0,OQO0C0C0Q0,OCO0C0C0Q0,O0Q0C0C0Q0);
end;
class function OOOCQCQ0Q0.O000QCQ0Q0(OO00QCQ0Q0:OO0OCQC0Q0):TBytes;
begin
Result:=OO00QCQ0Q0.OOQ0C0C0Q0;
end;
class procedure OOOCQCQ0Q0.OQ00QCQ0Q0(OC00QCQ0Q0:OO0OCQC0Q0;const OCQ0C0C0Q0:TBytes);
begin
OC00QCQ0Q0.OQQ0C0C0Q0(OCQ0C0C0Q0);
end;
class procedure O0O0QCQ0Q0.OOO0QCQ0Q0(OQO0QCQ0Q0:TScCertificate;OQ0COQC0Q0:IntPtr;OC0COQC0Q0:OCC0CCQ0Q0);
begin
OQO0QCQ0Q0.OO0COQC0Q0(OQ0COQC0Q0,OC0COQC0Q0);
end;
initialization
OC0OQCQ0Q0:=GetCurrentDir;
O0OOQCQ0Q0:=TScRandomLFSR.Create;
OOOOQCQ0Q0:=OQO0Q0C0Q0.Create(nil);
OQO0Q0C0Q0(OOOOQCQ0Q0).OQCOOCQ0Q0:=GetHomePath+PathDelim {$IFDEF IOS}+'Documents'+PathDelim{$ENDIF}+'CRL';
finalization
O0OOQCQ0Q0:=nil;
FreeAndNil(OOOOQCQ0Q0);
end.
