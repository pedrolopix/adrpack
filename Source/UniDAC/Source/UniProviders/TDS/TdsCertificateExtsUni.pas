//////////////////////////////////////////////////
//  SecureBridge Components
//  Copyright © 2007-2020 Devart. All right reserved.
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsCertificateExtsUni;
interface
uses
Classes,SysUtils,
CLRClasses,CRTypes,CRFunctions,
CRHashAlgorithm,
{$IFNDEF UNIDACPRO}
TdsSSLConsts,TdsUtils,
TdsASN1,TdsOids,TdsCertificateConsts;
{$ELSE}
TdsSSLConstsUni,TdsUtilsUni,
TdsASN1Uni,TdsOidsUni,TdsCertificateConstsUni;
{$ENDIF}
type
O0QQOOOOQ0=(OC0QOOOOQ0,O0OQOOOOQ0,OOOQOOOOQ0,OQOQOOOOQ0,OCOQOOOOQ0);
OOQQOOOOQ0=class
private
OQQQOOOOQ0:OC0OCOQOQ0;
OCQQOOOOQ0:string;
O0CQOOOOQ0:OC0OCOQOQ0;
OOCQOOOOQ0:integer;
OQCQOOOOQ0:integer;
public
constructor Create;
procedure O00COOOOQ0(OO0COOOOQ0:OOQQOOOOQ0);
procedure OQ0COOOOQ0;
function OC0COOOOQ0:TBytes;
procedure OOOCOOOOQ0(const OQOCOOOOQ0:TBytes);
property OQQCOOOOQ0:OC0OCOQOQ0 read OQQQOOOOQ0 write OQQQOOOOQ0;
property OCQCOOOOQ0:OC0OCOQOQ0 read O0CQOOOOQ0 write O0CQOOOOQ0;
property O0CCOOOOQ0:integer read OOCQOOOOQ0 write OOCQOOOOQ0;
end;
OOCCOOOOQ0=class
private
OQCCOOOOQ0:OC0OCOQOQ0;
OCCCOOOOQ0:string;
O000OOOOQ0:OC0OCOQOQ0;
OO00OOOOQ0:TBytes;
procedure OQ00OOOOQ0(OC00OOOOQ0:OC0OCOQOQ0);
public
constructor Create;
procedure OOO0OOOOQ0(OO0COOOOQ0:OOCCOOOOQ0);
function OQO0OOOOQ0:TBytes;
procedure OCO0OOOOQ0(const OQOCOOOOQ0:TBytes);
function O0Q0OOOOQ0:TBytes;
property OQQ0OOOOQ0:OC0OCOQOQ0 read OQCCOOOOQ0 write OQ00OOOOQ0;
property OCQ0OOOOQ0:OC0OCOQOQ0 read O000OOOOQ0 write O000OOOOQ0;
end;
O0C0OOOOQ0=class(OQOOO0QOQ0)
private
OOC0OOOOQ0:string;
OQC0OOOOQ0:string;
OCC0OOOOQ0:TNotifyEvent;
O00OOOOOQ0:TNotifyEvent;
procedure OO0OOOOOQ0(const OQ0OOOOOQ0:string);
function OC0OOOOOQ0:string;
procedure O0OOOOOOQ0(const OOOOOOOOQ0:string);
protected
OCOOOOOOQ0:boolean;
procedure O0QOOOOOQ0(OOQOOOOOQ0:boolean);
procedure OQQOOOOOQ0;
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create;overload;
constructor Create(const O0COOOOOQ0:string);overload;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
property OOCOOOOOQ0:string read OOC0OOOOQ0 write OO0OOOOOQ0;
property OQCOOOOOQ0:string read OC0OOOOOQ0 write O0OOOOOOQ0;
end;
OCCOOOOOQ0=class(OOCOO0QOQ0)
private
function O00Q0OOOQ0(OO0Q0OOOQ0:integer):O0C0OOOOQ0;
procedure OQ0Q0OOOQ0(OC0Q0OOOQ0:integer;O0OQ0OOOQ0:O0C0OOOOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property OOOQ0OOOQ0[Index:integer]:O0C0OOOOQ0 read O00Q0OOOQ0 write OQ0Q0OOOQ0;default;
end;
OQOQ0OOOQ0=class(OQOOO0QOQ0)
private
OCOQ0OOOQ0:O0C0OOOOQ0;
O0QQ0OOOQ0:TBytes;
procedure OOQQ0OOOQ0(OQQQ0OOOQ0:O0C0OOOOQ0);
procedure OCQQ0OOOQ0(const O0CQ0OOOQ0:TBytes);
protected
OOCQ0OOOQ0:boolean;
procedure OQCQ0OOOQ0(OOQOOOOOQ0:boolean);
procedure OCCQ0OOOQ0;
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure O00C0OOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
procedure O0OC0OOOQ0;virtual;
public
constructor Create;virtual;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
procedure OCOC0OOOQ0;
procedure O0QC0OOOQ0;
property OOQC0OOOQ0:O0C0OOOOQ0 read OCOQ0OOOQ0 write OOQQ0OOOQ0;
property OQQC0OOOQ0:TBytes read O0QQ0OOOQ0 write OCQQ0OOOQ0;
end;
OCQC0OOOQ0=class(OQOQ0OOOQ0)
private
O0CC0OOOQ0:OC0OCOQOQ0;
OOCC0OOOQ0:O0QQOOOOQ0;
OQCC0OOOQ0:OOQQOOOOQ0;
protected
procedure O0OC0OOOQ0;override;
public
constructor Create;override;
destructor Destroy;override;
property OCCC0OOOQ0:OC0OCOQOQ0 read O0CC0OOOQ0;
property O0000OOOQ0:O0QQOOOOQ0 read OOCC0OOOQ0;
property OO000OOOQ0:OOQQOOOOQ0 read OQCC0OOOQ0;
end;
OQ000OOOQ0=class(OOCOO0QOQ0)
private
function OC000OOOQ0(O0O00OOOQ0:integer):OQOQ0OOOQ0;
procedure OOO00OOOQ0(OQO00OOOQ0:integer;OCO00OOOQ0:OQOQ0OOOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property O0Q00OOOQ0[Index:integer]:OQOQ0OOOQ0 read OC000OOOQ0 write OOO00OOOQ0;default;
end;
OOQ00OOOQ0=class(OQOOO0QOQ0)
private
OQQ00OOOQ0:O0C0OOOOQ0;
OCQ00OOOQ0:OOQCQCOOQ0;
O0C00OOOQ0:TBytes;
procedure OOC00OOOQ0(OQQQ0OOOQ0:O0C0OOOOQ0);
function OQC00OOOQ0:string;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create(const OO0O0OOOQ0:string;const OQ0O0OOOQ0:TBytes;OC0O0OOOQ0:OOQCQCOOQ0);overload;
constructor Create(const OO0O0OOOQ0:string;const OQ0O0OOOQ0:string;OC0O0OOOQ0:OOQCQCOOQ0);overload;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
function Equals(OQOO0OOOQ0:OOQ00OOOQ0):boolean;reintroduce;
function OCOO0OOOQ0:TBytes;
property OOQO0OOOQ0:O0C0OOOOQ0 read OQQ00OOOQ0 write OOC00OOOQ0;
property OQQO0OOOQ0:OOQCQCOOQ0 read OCQ00OOOQ0;
property OCQO0OOOQ0:TBytes read O0C00OOOQ0;
property O0CO0OOOQ0:string read OQC00OOOQ0;
end;
OOCO0OOOQ0=class(OOCOO0QOQ0)
private
function OQCO0OOOQ0(OCCO0OOOQ0:integer):OOQ00OOOQ0;
procedure O00QCOOOQ0(OO0QCOOOQ0:integer;OQ0QCOOOQ0:OOQ00OOOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property OC0QCOOOQ0[Index:integer]:OOQ00OOOQ0 read OQCO0OOOQ0 write O00QCOOOQ0;default;
end;
O0OQCOOOQ0=class(OQOOO0QOQ0)
private
OOOQCOOOQ0:O0C0OOOOQ0;
OQOQCOOOQ0:OOCO0OOOQ0;
procedure OCOQCOOOQ0(OQQQ0OOOQ0:O0C0OOOOQ0);
function O0QQCOOOQ0:integer;
function OOQQCOOOQ0(OQQQCOOOQ0:integer):OOQ00OOOQ0;
procedure OCQQCOOOQ0(O0CQCOOOQ0:integer;OOCQCOOOQ0:OOQ00OOOQ0);
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OQCQCOOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
public
constructor Create;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
function OQOCCOOOQ0:TBytes;
procedure OOQCCOOOQ0(OQQCCOOOQ0:OOQ00OOOQ0);overload;
procedure OOQCCOOOQ0(const OCQCCOOOQ0:TBytes;O0CCCOOOQ0:OOQCQCOOQ0);overload;
procedure OOQCCOOOQ0(const OCQCCOOOQ0:string;O0CCCOOOQ0:OOQCQCOOQ0);overload;
procedure OOCCCOOOQ0;
procedure OQCCCOOOQ0(OCCCCOOOQ0:integer);
property O000COOOQ0:O0C0OOOOQ0 read OOOQCOOOQ0 write OCOQCOOOQ0;
property OO00COOOQ0:integer read O0QQCOOOQ0;
property OQ00COOOQ0[Index:integer]:OOQ00OOOQ0 read OOQQCOOOQ0 write OCQQCOOOQ0;
end;
OC00COOOQ0=class(OOCOO0QOQ0)
private
function O0O0COOOQ0(OCCO0OOOQ0:integer):O0OQCOOOQ0;
procedure OOO0COOOQ0(OO0QCOOOQ0:integer;OQ0QCOOOQ0:O0OQCOOOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
function OQO0COOOQ0:OQCOCCOOQ0;virtual;
procedure OCO0COOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
public
function OOQ0COOOQ0:TBytes;
property OCQ0COOOQ0[Index:integer]:O0OQCOOOQ0 read O0O0COOOQ0 write OOO0COOOQ0;default;
end;
O0C0COOOQ0=class(OQOOO0QOQ0)
private
OOC0COOOQ0:OOCO0OOOQ0;
function OQC0COOOQ0(OCC0COOOQ0:integer):OOQ00OOOQ0;
function O00OCOOOQ0(OO0OCOOOQ0:integer):string;
function OQ0OCOOOQ0(const OC0OCOOOQ0:string):string;
function O0OOCOOOQ0(OOOOCOOOQ0:integer):string;
function OQOOCOOOQ0:integer;
protected
function OCOOCOOOQ0(const O0QOCOOOQ0:string):integer;
procedure OCQOCOOOQ0(const O0COCOOOQ0:string);
procedure OQCOCOOOQ0(const OCCOCOOOQ0:integer);
procedure O00QQOOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
function O0QQQOOOQ0:TBytes;
function Equals(OOQQQOOOQ0:O0C0COOOQ0):boolean;reintroduce;
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property O00CQOOOQ0:integer read OQOOCOOOQ0;
property OO0CQOOOQ0[Index:integer]:OOQ00OOOQ0 read OQC0COOOQ0;default;
property OQ0CQOOOQ0[Index:integer]:string read O00OCOOOQ0;
property OC0CQOOOQ0[const OId:string]:string read OQ0OCOOOQ0;
property O0OCQOOOQ0[Index:integer]:string read O0OOCOOOQ0;
end;
OOOCQOOOQ0=class(OQOOO0QOQ0)
private
OQOCQOOOQ0:TCRObjectList;
function OCOCQOOOQ0(OCC0COOOQ0:integer):O0C0COOOQ0;
function O0QCQOOOQ0:integer;
function OOQCQOOOQ0(OO0OCOOOQ0:integer):string;
function O0CCQOOOQ0(const OC0OCOOOQ0:string):string;
function O000QOOOQ0(OOOOCOOOQ0:integer):string;
function OC00QOOOQ0:integer;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OQO0QOOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
procedure OOQ0QOOOQ0;
public
constructor Create;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
function OOC0QOOOQ0:TBytes;
function OQC0QOOOQ0(const O0QOCOOOQ0:string):integer;
function Equals(OOQQQOOOQ0:OOOCQOOOQ0):boolean;reintroduce;
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property OOOOQOOOQ0:integer read O0QCQOOOQ0;
property OQOOQOOOQ0[Index:integer]:O0C0COOOQ0 read OCOCQOOOQ0;default;
property OCOOQOOOQ0[Index:integer]:string read OOQCQOOOQ0;
property O0QOQOOOQ0[const OId:string]:string read O0CCQOOOQ0;
property OOQOQOOOQ0[Index:integer]:string read O000QOOOQ0;
property OQQOQOOOQ0:integer read OC00QOOOQ0;
end;
OCQOQOOOQ0=class(OOCOO0QOQ0)
private
function O0COQOOOQ0(OO0OCOOOQ0:integer):OOOCQOOOQ0;
procedure OOCOQOOOQ0(OQCOQOOOQ0:integer;OCCOQOOOQ0:OOOCQOOOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property O00QO0OOQ0[Index:integer]:OOOCQOOOQ0 read O0COQOOOQ0 write OOCOQOOOQ0;default;
end;
OO0QO0OOQ0=class(OQOOO0QOQ0)
private
OQ0QO0OOQ0:string;
OC0QO0OOQ0:string;
O0OQO0OOQ0:OOOCQOOOQ0;
procedure OOOQO0OOQ0(OQOQO0OOQ0:OOOCQOOOQ0);
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OCOQO0OOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
public
constructor Create;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
function Equals(OQQQO0OOQ0:OO0QO0OOQ0):boolean;reintroduce;overload;
function Equals(OCQQO0OOQ0:OOOCQOOOQ0):boolean;reintroduce;overload;
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property O0CQO0OOQ0:string read OQ0QO0OOQ0 write OQ0QO0OOQ0;
property OOCQO0OOQ0:string read OC0QO0OOQ0 write OC0QO0OOQ0;
property OQCQO0OOQ0:OOOCQOOOQ0 read O0OQO0OOQ0 write OOOQO0OOQ0;
end;
OCCQO0OOQ0=class(OOCOO0QOQ0)
private
function O00CO0OOQ0(OO0CO0OOQ0:integer):OO0QO0OOQ0;
procedure OQ0CO0OOQ0(OC0CO0OOQ0:integer;O0OCO0OOQ0:OO0QO0OOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
procedure OOOCO0OOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
public
function Equals(OOQQQOOOQ0:OCCQO0OOQ0):boolean;reintroduce;
function OOQCO0OOQ0(OQQCO0OOQ0:OOOCQOOOQ0):boolean;
function O0CCO0OOQ0(const OOCCO0OOQ0:string):OO0QO0OOQ0;
property OCCCO0OOQ0[Index:integer]:OO0QO0OOQ0 read O00CO0OOQ0 write OQ0CO0OOQ0;default;
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
end;
O000O0OOQ0=class of OO00O0OOQ0;
OO00O0OOQ0=class(OQOOO0QOQ0)
protected
OQ00O0OOQ0:O0C0OOOOQ0;
OC00O0OOQ0:boolean;
O0O0O0OOQ0:TBytes;
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);virtual;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);virtual;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
function ToString:string;{$IFDEF VER12P}override;{$ELSE}virtual;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property O0C0O0OOQ0:O0C0OOOOQ0 read OQ00O0OOQ0;
property OOC0O0OOQ0:boolean read OC00O0OOQ0;
property OQC0O0OOQ0:TBytes read O0O0O0OOQ0;
end;
OCC0O0OOQ0=class(OO00O0OOQ0)
private
O00OO0OOQ0:boolean;
OO0OO0OOQ0:boolean;
OQ0OO0OOQ0:integer;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
function ToString:string;override;
property OCOOO0OOQ0:boolean read O00OO0OOQ0 write O00OO0OOQ0;
property O0QOO0OOQ0:boolean read OO0OO0OOQ0 write OO0OO0OOQ0;
property OOQOO0OOQ0:integer read OQ0OO0OOQ0 write OQ0OO0OOQ0;
end;
OC0Q00OOQ0=(
OQQOO0OOQ0,
OCQOO0OOQ0,
O0COO0OOQ0,
OOCOO0OOQ0,
OQCOO0OOQ0,
OCCOO0OOQ0,
O00Q00OOQ0,
OO0Q00OOQ0,
OQ0Q00OOQ0
);
TScKeyUsageFlags=set of OC0Q00OOQ0;
O0OQ00OOQ0=class(OO00O0OOQ0)
private
OOOQ00OOQ0:TScKeyUsageFlags;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
function ToString:string;override;
property OQ0C00OOQ0:TScKeyUsageFlags read OOOQ00OOQ0 write OOOQ00OOQ0;
end;
OC0C00OOQ0=class(OO00O0OOQ0)
private
O0OC00OOQ0:OCCOOOOOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property OQOC00OOQ0:OCCOOOOOQ0 read O0OC00OOQ0;
end;
OCOC00OOQ0=class(OO00O0OOQ0)
private
O0QC00OOQ0:string;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
function ToString:string;override;
property OOQC00OOQ0:string read O0QC00OOQ0 write O0QC00OOQ0;
end;
OQQC00OOQ0=class(OO00O0OOQ0)
private
OCQC00OOQ0:string;
O0CC00OOQ0:string;
OOCC00OOQ0:OCCQO0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property O00000OOQ0:string read OCQC00OOQ0 write OCQC00OOQ0;
property OO0000OOQ0:string read O0CC00OOQ0 write O0CC00OOQ0;
property OQ0000OOQ0:OCCQO0OOQ0 read OOCC00OOQ0;
end;
OC0000OOQ0=record
O0O000OOQ0:string;
OOO000OOQ0:string;
OQO000OOQ0:string;
OCO000OOQ0:string;
end;
O0Q000OOQ0=class(OQOOO0QOQ0)
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
OOQ000OOQ0:string;
OQQ000OOQ0:array of OC0000OOQ0;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
end;
OCQ000OOQ0=class(OOCOO0QOQ0)
private
function O0C000OOQ0(OOC000OOQ0:integer):O0Q000OOQ0;
procedure OQC000OOQ0(OCC000OOQ0:integer;O00O00OOQ0:O0Q000OOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property OO0O00OOQ0[Index:integer]:O0Q000OOQ0 read O0C000OOQ0 write OQC000OOQ0;default;
end;
OQ0O00OOQ0=class(OO00O0OOQ0)
private
OC0O00OOQ0:OCQ000OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property OQCO00OOQ0:OCQ000OOQ0 read OC0O00OOQ0;
end;
OCCO00OOQ0=class(OQOOO0QOQ0)
private
O00QC0OOQ0:O0C0OOOOQ0;
OO0QC0OOQ0:O0C0OOOOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create;overload;
constructor Create(const OC0QC0OOQ0,O0OQC0OOQ0:string);overload;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
property OQOQC0OOQ0:O0C0OOOOQ0 read O00QC0OOQ0;
property OCOQC0OOQ0:O0C0OOOOQ0 read OO0QC0OOQ0;
end;
O0QQC0OOQ0=class(OOCOO0QOQ0)
private
function OOQQC0OOQ0(OQQQC0OOQ0:integer):OCCO00OOQ0;
procedure OCQQC0OOQ0(O0CQC0OOQ0:integer;OOCQC0OOQ0:OCCO00OOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property OQCQC0OOQ0[Index:integer]:OCCO00OOQ0 read OOQQC0OOQ0 write OCQQC0OOQ0;default;
end;
OCCQC0OOQ0=class(OO00O0OOQ0)
private
O00CC0OOQ0:O0QQC0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property O0OCC0OOQ0:O0QQC0OOQ0 read O00CC0OOQ0;
end;
OOOCC0OOQ0=class(OO00O0OOQ0)
private
OQOCC0OOQ0:OCCQO0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property O0QCC0OOQ0:OCCQO0OOQ0 read OQOCC0OOQ0;
end;
OOQCC0OOQ0=class(OOOCC0OOQ0)
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
end;
OQQCC0OOQ0=class(OOOCC0OOQ0)
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
end;
OCQCC0OOQ0=class(OO00O0OOQ0)
private
O0CCC0OOQ0:OC00COOOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property OCCCC0OOQ0:OC00COOOQ0 read O0CCC0OOQ0;
end;
OQQ0C0OOQ0=(
O000C0OOQ0,
OO00C0OOQ0,
OQ00C0OOQ0,
OC00C0OOQ0,
O0O0C0OOQ0,
OOO0C0OOQ0,
OQO0C0OOQ0,
OCO0C0OOQ0,
O0Q0C0OOQ0,
OOQ0C0OOQ0
);
TScCRLReasons=set of OQQ0C0OOQ0;
OCQ0C0OOQ0=class(OQOOO0QOQ0)
private
O0C0C0OOQ0:OCCQO0OOQ0;
OOC0C0OOQ0:TScCRLReasons;
OQC0C0OOQ0:OCCQO0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
class procedure OCC0C0OOQ0(O00OC0OOQ0:OOO0QCOOQ0;out OO0OC0OOQ0:TScCRLReasons);
class function OCQOC0OOQ0(const O0COC0OOQ0:TScCRLReasons):string;
public
constructor Create;overload;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
property O00QQ0OOQ0:OCCQO0OOQ0 read O0C0C0OOQ0;
property OO0QQ0OOQ0:TScCRLReasons read OOC0C0OOQ0;
property OQ0QQ0OOQ0:OCCQO0OOQ0 read OQC0C0OOQ0;
end;
OC0QQ0OOQ0=class(OOCOO0QOQ0)
private
function O0OQQ0OOQ0(OOOQQ0OOQ0:integer):OCQ0C0OOQ0;
procedure OQOQQ0OOQ0(OCOQQ0OOQ0:integer;O0QQQ0OOQ0:OCQ0C0OOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property OOQQQ0OOQ0[Index:integer]:OCQ0C0OOQ0 read O0OQQ0OOQ0 write OQOQQ0OOQ0;default;
end;
OQQQQ0OOQ0=class(OO00O0OOQ0)
private
OCQQQ0OOQ0:OC0QQ0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property OC0CQ0OOQ0:OC0QQ0OOQ0 read OCQQQ0OOQ0;
end;
O0OCQ0OOQ0=class(OQQQQ0OOQ0)
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
end;
OOOCQ0OOQ0=class(OQOOO0QOQ0)
private
OQOCQ0OOQ0:O0C0OOOOQ0;
OCOCQ0OOQ0:OO0QO0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
public
constructor Create;overload;
destructor Destroy;override;
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
property OQQCQ0OOQ0:O0C0OOOOQ0 read OQOCQ0OOQ0;
property OCQCQ0OOQ0:OO0QO0OOQ0 read OCOCQ0OOQ0;
end;
O0CCQ0OOQ0=class(OOCOO0QOQ0)
private
function OOCCQ0OOQ0(OQCCQ0OOQ0:integer):OOOCQ0OOQ0;
procedure OCCCQ0OOQ0(O000Q0OOQ0:integer;OO00Q0OOQ0:OOOCQ0OOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
property OQ00Q0OOQ0[Index:integer]:OOOCQ0OOQ0 read OOCCQ0OOQ0 write OCCCQ0OOQ0;default;
end;
OC00Q0OOQ0=class(OO00O0OOQ0)
private
O0O0Q0OOQ0:O0CCQ0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property OOQ0Q0OOQ0:O0CCQ0OOQ0 read O0O0Q0OOQ0;
end;
OQQ0Q0OOQ0=class(OO00O0OOQ0)
private
OCQ0Q0OOQ0:O0CCQ0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property OCC0Q0OOQ0:O0CCQ0OOQ0 read OCQ0Q0OOQ0;
end;
O00OQ0OOQ0=class(OO00O0OOQ0)
private
OO0OQ0OOQ0:string;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
function ToString:string;override;
property OQ0OQ0OOQ0:string read OO0OQ0OOQ0;
end;
OC0OQ0OOQ0=class(OO00O0OOQ0)
private
O0OOQ0OOQ0:string;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
function ToString:string;override;
property OOOOQ0OOQ0:string read O0OOQ0OOQ0;
end;
OQOOQ0OOQ0=class(OO00O0OOQ0)
private
OCOOQ0OOQ0:OCCQO0OOQ0;
O0QOQ0OOQ0:TScCRLReasons;
OOQOQ0OOQ0:boolean;
OQQOQ0OOQ0:boolean;
OCQOQ0OOQ0:boolean;
O0COQ0OOQ0:boolean;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property OQCOQ0OOQ0:OCCQO0OOQ0 read OCOOQ0OOQ0;
property OCCOQ0OOQ0:TScCRLReasons read O0QOQ0OOQ0;
property O00QOC0OQ0:boolean read OOQOQ0OOQ0;
property OO0QOC0OQ0:boolean read OQQOQ0OOQ0;
property OQ0QOC0OQ0:boolean read OCQOQ0OOQ0;
property OC0QOC0OQ0:boolean read O0COQ0OOQ0;
end;
O0OQOC0OQ0=class(OO00O0OOQ0)
private
OOOQOC0OQ0:OQQ0C0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
function ToString:string;override;
property OQOQOC0OQ0:OQQ0C0OOQ0 read OOOQOC0OQ0;
end;
OCOQOC0OQ0=class(OO00O0OOQ0)
private
O0QQOC0OQ0:TDateTime;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
function ToString:string;override;
property OOQQOC0OQ0:TDateTime read O0QQOC0OQ0;
end;
OQQQOC0OQ0=class(OO00O0OOQ0)
private
OCQQOC0OQ0:OCCQO0OOQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property O0CQOC0OQ0:OCCQO0OOQ0 read OCQQOC0OQ0;
end;
OOCQOC0OQ0=class(OQOOO0QOQ0)
private
OQCQOC0OQ0:integer;
OCCQOC0OQ0:TBytes;
O00COC0OQ0:TDateTime;
OO0COC0OQ0:OC0OCOQOQ0;
OQ0COC0OQ0:OCOQQOQOQ0;
OC0COC0OQ0:TBytes;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure O0OCOC0OQ0(const OOOCOC0OQ0:TBytes;OQOCOC0OQ0:integer);
public
procedure OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);override;
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property OOQCOC0OQ0:integer read OQCQOC0OQ0;
property OQQCOC0OQ0:TBytes read OCCQOC0OQ0;
property OCQCOC0OQ0:TDateTime read O00COC0OQ0;
property O0CCOC0OQ0:OC0OCOQOQ0 read OO0COC0OQ0;
property OOCCOC0OQ0:OCOQQOQOQ0 read OQ0COC0OQ0;
property OQCCOC0OQ0:TBytes read OC0COC0OQ0;
end;
OCCCOC0OQ0=class(OOCOO0QOQ0)
private
function O000OC0OQ0(OO00OC0OQ0:integer):OOCQOC0OQ0;
procedure OQ00OC0OQ0(OC00OC0OQ0:integer;O0O0OC0OQ0:OOCQOC0OQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
public
function ToString:string;{$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}
property OOO0OC0OQ0[Index:integer]:OOCQOC0OQ0 read O000OC0OQ0 write OQ00OC0OQ0;default;
end;
OQO0OC0OQ0=class(OO00O0OOQ0)
private
OCO0OC0OQ0:OCCCOC0OQ0;
protected
function OQQOO0QOQ0:OQOOO0QOQ0;override;
procedure OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);override;
public
constructor Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);override;
destructor Destroy;override;
function ToString:string;override;
property OOQ0OC0OQ0:OCCCOC0OQ0 read OCO0OC0OQ0;
end;
OQQ0OC0OQ0=class(OOCOO0QOQ0)
private
function OCQ0OC0OQ0(O0C0OC0OQ0:integer):OO00O0OOQ0;
procedure OOC0OC0OQ0(OQC0OC0OQ0:integer;OCC0OC0OQ0:OO00O0OOQ0);
protected
function OCOQ00QOQ0:O0COO0QOQ0;override;
procedure O00OOC0OQ0(OO0C0OOOQ0:OOO0QCOOQ0);
public
function O0OOOC0OQ0(OOOOOC0OQ0:O000O0OOQ0):OO00O0OOQ0;
property OCOOOC0OQ0[Index:integer]:OO00O0OOQ0 read OCQ0OC0OQ0 write OOC0OC0OQ0;default;
end;
O0QOOC0OQ0=class
public
class procedure OOQOOC0OQ0(OQQOOC0OQ0:OQOQ0OOOQ0;OO0C0OOOQ0:OOO0QCOOQ0);overload;
class procedure OOQOOC0OQ0(OQQOOC0OQ0:OOOCQOOOQ0;OO0C0OOOQ0:OOO0QCOOQ0);overload;
class procedure OOQOOC0OQ0(OQQOOC0OQ0:OC00COOOQ0;OO0C0OOOQ0:OOO0QCOOQ0);overload;
class procedure OOQOOC0OQ0(OQQOOC0OQ0:OQQ0OC0OQ0;OO0C0OOOQ0:OOO0QCOOQ0);overload;
class procedure OCQOOC0OQ0(O0COOC0OQ0:O0C0OOOOQ0;OOCOOC0OQ0:TNotifyEvent);
class procedure OQCOOC0OQ0(OCCOOC0OQ0:O0C0OOOOQ0;O00Q0C0OQ0:TNotifyEvent);
class procedure OO0Q0C0OQ0(OQ0Q0C0OQ0:O0C0OOOOQ0;OOQOOOOOQ0:boolean);overload;
class procedure OO0Q0C0OQ0(OC0Q0C0OQ0:OQOQ0OOOQ0;OOQOOOOOQ0:boolean);overload;
end;
implementation
uses
CRBase64,CRHash,CRDECUtil,CRCryptoTransformIntf,
CRHttp,
{$IFNDEF UNIDACPRO}
TdsReaderWriter,TdsAlgorithmSupport,TdsCipherSuites;
{$ELSE}
TdsReaderWriterUni,TdsAlgorithmSupportUni,TdsCipherSuitesUni;
{$ENDIF}
const
O0OQ0C0OQ0:array[OQQ0C0OOQ0]of string=(
'Key Compromise',
'CA Compromise',
'Affiliation Changed',
'Superseded',
'Cessation Of Operation',
'Certificate Hold',
'Privilege Withdrawn',
'AA Compromise',
'Remove From CRL',
'Unspecified'
);
constructor OOQQOOOOQ0.Create;
begin
inherited;
OQ0COOOOQ0;
end;
procedure OOQQOOOOQ0.OQ0COOOOQ0;
begin
OQQQOOOOQ0:=OCQ0COQOQ0;
OCQQOOOOQ0:=OID_RSA_MGF1;
O0CQOOOOQ0:=OCQ0COQOQ0;
OOCQOOOOQ0:=20;
OQCQOOOOQ0:=0;
end;
procedure OOQQOOOOQ0.O00COOOOQ0(OO0COOOOQ0:OOQQOOOOQ0);
begin
if OO0COOOOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQQOOOOQ0:=OO0COOOOQ0.OQQQOOOOQ0;
OCQQOOOOQ0:=OO0COOOOQ0.OCQQOOOOQ0;
O0CQOOOOQ0:=OO0COOOOQ0.O0CQOOOOQ0;
OOCQOOOOQ0:=OO0COOOOQ0.OOCQOOOOQ0;
OQCQOOOOQ0:=OO0COOOOQ0.OQCQOOOOQ0;
end;
procedure OOQQOOOOQ0.OOOCOOOOQ0(const OQOCOOOOQ0:TBytes);
var
OCOCOOOOQ0:OQOCCQOOQ0;
O0QCOOOOQ0:OOO0QCOOQ0;
OOQCOOOOQ0:string;
begin
if Length(OQOCOOOOQ0)=0 then
raise EScError.Create(seInvalidInputArgs);
OCOCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not OCOCOOOOQ0.OOO0QQOOQ0(OCCO0COOQ0,OQOCOOOOQ0)then
raise EScError.Create(seWrongDataFormat);
OOQCOOOOQ0:=OCOCOOOOQ0['HashAlgorithm']['Algorithm'].OCOOOQOOQ0;
if OOQCOOOOQ0<>'' then
OQQQOOOOQ0:=OOOQ0C0OQ0.OC0QCC0OQ0(OOQCOOOOQ0)
else
OQQQOOOOQ0:=OCQ0COQOQ0;
O0QCOOOOQ0:=OCOCOOOOQ0['MaskGenAlgorithm']['Algorithm'];
if not O0QCOOOOQ0.OOOOOQOOQ0 and(O0QCOOOOQ0.OCOOOQOOQ0<>OID_RSA_MGF1)then
raise EScError.Create(seUnknownMGFId);
OOQCOOOOQ0:=OCOCOOOOQ0['MaskGenAlgorithm']['Parameters']['Algorithm'].OCOOOQOOQ0;
if OOQCOOOOQ0<>'' then
O0CQOOOOQ0:=OOOQ0C0OQ0.OC0QCC0OQ0(OOQCOOOOQ0)
else
O0CQOOOOQ0:=OCQ0COQOQ0;
if not OCOCOOOOQ0['SaltLength'].OOOOOQOOQ0 then
OOCQOOOOQ0:=OCOCOOOOQ0['SaltLength'].OQQOOQOOQ0
else
OOCQOOOOQ0:=20;
OQCQOOOOQ0:=OCOCOOOOQ0['TrailerField'].OQQOOQOOQ0;
finally
OCOCOOOOQ0.Free;
end;
end;
function OOQQOOOOQ0.OC0COOOOQ0:TBytes;
var
O0OCOOOOQ0:OQOCCQOOQ0;
begin
O0OCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not O0OCOOOOQ0.OOO0QQOOQ0(OCCO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
if OQQQOOOOQ0<>OCQ0COQOQ0 then
O0OCOOOOQ0['HashAlgorithm']['Algorithm'].OCOOOQOOQ0:=OOOQ0C0OQ0.OOOQCC0OQ0(OQQQOOOOQ0);
if O0CQOOOOQ0<>OCQ0COQOQ0 then begin
O0OCOOOOQ0['MaskGenAlgorithm']['Algorithm'].OCOOOQOOQ0:=OCQQOOOOQ0;
O0OCOOOOQ0['MaskGenAlgorithm']['Parameters']['Algorithm'].OCOOOQOOQ0:=OOOQ0C0OQ0.OOOQCC0OQ0(O0CQOOOOQ0);
end;
if OOCQOOOOQ0<>20 then
O0OCOOOOQ0['SaltLength'].OQQOOQOOQ0:=OOCQOOOOQ0;
if OQCQOOOOQ0<>0 then
O0OCOOOOQ0['TrailerField'].OQQOOQOOQ0:=OQCQOOOOQ0;
Result:=O0OCOOOOQ0.O0O0QQOOQ0;
finally
O0OCOOOOQ0.Free;
end;
end;
constructor OOCCOOOOQ0.Create;
begin
inherited;
OQCCOOOOQ0:=OCQ0COQOQ0;
OCCCOOOOQ0:=OID_RSA_MGF1;
O000OOOOQ0:=OCQ0COQOQ0;
end;
procedure OOCCOOOOQ0.OOO0OOOOQ0(OO0COOOOQ0:OOCCOOOOQ0);
begin
if OO0COOOOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQCCOOOOQ0:=OO0COOOOQ0.OQCCOOOOQ0;
OCCCOOOOQ0:=OO0COOOOQ0.OCCCOOOOQ0;
O000OOOOQ0:=OO0COOOOQ0.O000OOOOQ0;
end;
procedure OOCCOOOOQ0.OCO0OOOOQ0(const OQOCOOOOQ0:TBytes);
var
OCOCOOOOQ0:OQOCCQOOQ0;
O0QCOOOOQ0:OOO0QCOOQ0;
OOQCOOOOQ0:string;
begin
if Length(OQOCOOOOQ0)=0 then
raise EScError.Create(seInvalidInputArgs);
OCOCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not OCOCOOOOQ0.OOO0QQOOQ0(OQCO0COOQ0,OQOCOOOOQ0)then
raise EScError.Create(seWrongDataFormat);
OOQCOOOOQ0:=OCOCOOOOQ0['HashAlgorithm']['Algorithm'].OCOOOQOOQ0;
if OOQCOOOOQ0<>'' then
OQCCOOOOQ0:=OOOQ0C0OQ0.OC0QCC0OQ0(OOQCOOOOQ0)
else
OQCCOOOOQ0:=OCQ0COQOQ0;
O0QCOOOOQ0:=OCOCOOOOQ0['MaskGenAlgorithm']['Algorithm'];
if not O0QCOOOOQ0.OOOOOQOOQ0 and(O0QCOOOOQ0.OCOOOQOOQ0<>OID_RSA_MGF1)then
raise EScError.Create(seUnknownMGFId);
OOQCOOOOQ0:=OCOCOOOOQ0['MaskGenAlgorithm']['Parameters']['Algorithm'].OCOOOQOOQ0;
if OOQCOOOOQ0<>'' then
O000OOOOQ0:=OOOQ0C0OQ0.OC0QCC0OQ0(OOQCOOOOQ0)
else
O000OOOOQ0:=OCQ0COQOQ0;
finally
OCOCOOOOQ0.Free;
end;
end;
function OOCCOOOOQ0.OQO0OOOOQ0:TBytes;
var
O0OCOOOOQ0:OQOCCQOOQ0;
begin
O0OCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not O0OCOOOOQ0.OOO0QQOOQ0(OQCO0COOQ0)then
raise EScError.Create(seWrongDataFormat);
if OQCCOOOOQ0<>OCQ0COQOQ0 then
O0OCOOOOQ0['HashAlgorithm']['Algorithm'].OCOOOQOOQ0:=OOOQ0C0OQ0.OOOQCC0OQ0(OQCCOOOOQ0);
if O000OOOOQ0<>OCQ0COQOQ0 then begin
O0OCOOOOQ0['MaskGenAlgorithm']['Algorithm'].OCOOOQOOQ0:=OCCCOOOOQ0;
O0OCOOOOQ0['MaskGenAlgorithm']['Parameters']['Algorithm'].OCOOOQOOQ0:=OOOQ0C0OQ0.OOOQCC0OQ0(O000OOOOQ0);
end;
Result:=O0OCOOOOQ0.O0O0QQOOQ0;
finally
O0OCOOOOQ0.Free;
end;
end;
function OOCCOOOOQ0.O0Q0OOOOQ0:TBytes;
var
OOQ0OOOOQ0:THashAlgorithm;
begin
if OO00OOOOQ0=nil then begin
OOQ0OOOOQ0:=OOOQ0C0OQ0.OOCQ0C0OQ0(OQCCOOOOQ0);
try
OO00OOOOQ0:=OOQ0OOOOQ0.ComputeHash(nil);
finally
OOQ0OOOOQ0.Free;
end;
end;
Result:=OO00OOOOQ0;
end;
procedure OOCCOOOOQ0.OQ00OOOOQ0(OC00OOOOQ0:OC0OCOQOQ0);
begin
if OQCCOOOOQ0<>OC00OOOOQ0 then begin
OQCCOOOOQ0:=OC00OOOOQ0;
OO00OOOOQ0:=nil;
end;
end;
constructor O0C0OOOOQ0.Create;
begin
inherited;
end;
constructor O0C0OOOOQ0.Create(const O0COOOOOQ0:string);
begin
inherited Create;
OO0OOOOOQ0(O0COOOOOQ0);
end;
procedure O0C0OOOOQ0.O0QOOOOOQ0(OOQOOOOOQ0:boolean);
begin
OCOOOOOOQ0:=OOQOOOOOQ0;
end;
procedure O0C0OOOOQ0.OQQOOOOOQ0;
begin
if OCOOOOOOQ0 then
raise EScError.Create(seChangingReadOnlyObject);
end;
function O0C0OOOOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=O0C0OOOOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure O0C0OOOOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,O0C0OOOOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
OQQOOOOOQ0;
if Self<>OO0COOOOQ0 then begin
if Assigned(OCC0OOOOQ0)then
OCC0OOOOQ0(Self);
OOC0OOOOQ0:=O0C0OOOOQ0(OO0COOOOQ0).OOC0OOOOQ0;
OQC0OOOOQ0:=O0C0OOOOQ0(OO0COOOOQ0).OQC0OOOOQ0;
if Assigned(O00OOOOOQ0)then
O00OOOOOQ0(Self);
end;
end;
procedure O0C0OOOOQ0.OO0OOOOOQ0(const OQ0OOOOOQ0:string);
begin
OQQOOOOOQ0;
if OOC0OOOOQ0<>OQ0OOOOOQ0 then begin
if Assigned(OCC0OOOOQ0)then
OCC0OOOOQ0(Self);
OOC0OOOOQ0:=OQ0OOOOOQ0;
if OQ0OOOOOQ0='' then
OQC0OOOOQ0:=''
else
OQC0OOOOQ0:=OOQOQQOOQ0(OQ0OOOOOQ0);
if Assigned(O00OOOOOQ0)then
O00OOOOOQ0(Self);
end;
end;
function O0C0OOOOQ0.OC0OOOOOQ0:string;
begin
if OQC0OOOOQ0<>'' then
Result:=OQC0OOOOQ0
else
Result:=OOC0OOOOQ0;
end;
procedure O0C0OOOOQ0.O0OOOOOOQ0(const OOOOOOOOQ0:string);
var
OQOOOOOOQ0:string;
begin
OQQOOOOOQ0;
if OQC0OOOOQ0<>OOOOOOOOQ0 then begin
if Assigned(OCC0OOOOQ0)then
OCC0OOOOQ0(Self);
OQC0OOOOQ0:=OOOOOOOOQ0;
OQOOOOOOQ0:=O0COQQOOQ0(OOOOOOOOQ0);
if OQOOOOOOQ0<>'' then
OOC0OOOOQ0:=OQOOOOOOQ0;
if Assigned(O00OOOOOQ0)then
O00OOOOOQ0(Self);
end;
end;
function OCCOOOOOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=O0C0OOOOQ0;
end;
function OCCOOOOOQ0.O00Q0OOOQ0(OO0Q0OOOQ0:integer):O0C0OOOOQ0;
begin
Result:=TObject(OQQC00QOQ0[OO0Q0OOOQ0])as O0C0OOOOQ0;
end;
procedure OCCOOOOOQ0.OQ0Q0OOOQ0(OC0Q0OOOQ0:integer;O0OQ0OOOQ0:O0C0OOOOQ0);
begin
OQQC00QOQ0[OC0Q0OOOQ0]:=O0OQ0OOOQ0;
end;
constructor OQOQ0OOOQ0.Create;
begin
inherited Create;
OCOQ0OOOQ0:=O0C0OOOOQ0.Create;
end;
destructor OQOQ0OOOQ0.Destroy;
begin
OCOQ0OOOQ0.Free;
inherited;
end;
procedure OQOQ0OOOQ0.O0OC0OOOQ0;
begin
end;
procedure OQOQ0OOOQ0.OQCQ0OOOQ0(OOQOOOOOQ0:boolean);
begin
OOCQ0OOOQ0:=OOQOOOOOQ0;
OCOQ0OOOQ0.O0QOOOOOQ0(OOQOOOOOQ0);
end;
procedure OQOQ0OOOQ0.OCCQ0OOOQ0;
begin
if OOCQ0OOOQ0 then
raise EScError.Create(seChangingReadOnlyObject);
end;
function OQOQ0OOOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQOQ0OOOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure OQOQ0OOOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OQOQ0OOOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
OCCQ0OOOQ0;
OCOQ0OOOQ0.OCQOO0QOQ0(OQOQ0OOOQ0(OO0COOOOQ0).OCOQ0OOOQ0);
O0QQ0OOOQ0:=OQOQ0OOOQ0(OO0COOOOQ0).O0QQ0OOOQ0;
O0OC0OOOQ0;
end;
procedure OQOQ0OOOQ0.O0QC0OOOQ0;
begin
OCCQ0OOOQ0;
OCOQ0OOOQ0.OOCOOOOOQ0:='';
SetLength(O0QQ0OOOQ0,0);
O0OC0OOOQ0;
end;
procedure OQOQ0OOOQ0.OCOC0OOOQ0;
begin
OCCQ0OOOQ0;
OCOQ0OOOQ0.OOCOOOOOQ0:=OID_RSA_ENCRYPTION;
SetLength(O0QQ0OOOQ0,2);
O0QQ0OOOQ0[0]:=5;
O0QQ0OOOQ0[1]:=0;
O0OC0OOOQ0;
end;
procedure OQOQ0OOOQ0.O00C0OOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
var
OQ0C0OOOQ0:OOO0QCOOQ0;
OC0C0OOOQ0:boolean;
begin
OC0C0OOOQ0:=OOCQ0OOOQ0;
OQCQ0OOOQ0(False);
try
OCOQ0OOOQ0.OOCOOOOOQ0:=OO0C0OOOQ0['Algorithm'].O0COOQOOQ0;
OQ0C0OOOQ0:=OO0C0OOOQ0['Parameters'];
if OQ0C0OOOQ0.OOOOOQOOQ0 then
SetLength(O0QQ0OOOQ0,0)
else
O0QQ0OOOQ0:=OQ0C0OOOQ0.O0OOOQOOQ0;
O0OC0OOOQ0;
finally
OQCQ0OOOQ0(OC0C0OOOQ0);
end;
end;
procedure OQOQ0OOOQ0.OOQQ0OOOQ0(OQQQ0OOOQ0:O0C0OOOOQ0);
begin
OCCQ0OOOQ0;
OCOQ0OOOQ0.OCQOO0QOQ0(OQQQ0OOOQ0);
O0OC0OOOQ0;
end;
procedure OQOQ0OOOQ0.OCQQ0OOOQ0(const O0CQ0OOOQ0:TBytes);
begin
OCCQ0OOOQ0;
SetLength(O0QQ0OOOQ0,Length(O0CQ0OOOQ0));
if Length(O0CQ0OOOQ0)>0 then
Move(O0CQ0OOOQ0[0],O0QQ0OOOQ0[0],Length(O0CQ0OOOQ0));
O0OC0OOOQ0;
end;
constructor OCQC0OOOQ0.Create;
begin
inherited;
OQCC0OOOQ0:=OOQQOOOOQ0.Create;
end;
destructor OCQC0OOOQ0.Destroy;
begin
OQCC0OOOQ0.Free;
inherited;
end;
procedure OCQC0OOOQ0.O0OC0OOOQ0;
begin
if(OCOQ0OOOQ0.OOCOOOOOQ0=OID_Ed25519)or(OCOQ0OOOQ0.OOCOOOOOQ0=OID_X25519)then begin
O0CC0OOOQ0:=OQQ0COQOQ0;
OOCC0OOOQ0:=OCOQOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_SHA1_WITH_RSA_ENC then begin
O0CC0OOOQ0:=OCQ0COQOQ0;
OOCC0OOOQ0:=OC0QOOOOQ0;
end
else
if(OCOQ0OOOQ0.OOCOOOOOQ0=OID_DSA_WITH_SHA1)or(OCOQ0OOOQ0.OOCOOOOOQ0=OID_ECDSA_WITH_SHA1)then begin
O0CC0OOOQ0:=OCQ0COQOQ0;
OOCC0OOOQ0:=OCOQOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_RSA_PSS_ENCRYPTION then begin
O0CC0OOOQ0:=OCQ0COQOQ0;
OOCC0OOOQ0:=OQOQOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_SHA256_WITH_RSA_ENC then begin
O0CC0OOOQ0:=O0C0COQOQ0;
OOCC0OOOQ0:=OC0QOOOOQ0;
end
else
if(OCOQ0OOOQ0.OOCOOOOOQ0=OID_DSA_WITH_SHA256)or(OCOQ0OOOQ0.OOCOOOOOQ0=OID_ECDSA_WITH_SHA256)then begin
O0CC0OOOQ0:=O0C0COQOQ0;
OOCC0OOOQ0:=OCOQOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_SHA224_WITH_RSA_ENC then begin
O0CC0OOOQ0:=OQC0COQOQ0;
OOCC0OOOQ0:=OC0QOOOOQ0;
end
else
if(OCOQ0OOOQ0.OOCOOOOOQ0=OID_DSA_WITH_SHA224)or(OCOQ0OOOQ0.OOCOOOOOQ0=OID_ECDSA_WITH_SHA224)then begin
O0CC0OOOQ0:=OQC0COQOQ0;
OOCC0OOOQ0:=OCOQOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_SHA512_WITH_RSA_ENC then begin
O0CC0OOOQ0:=OOC0COQOQ0;
OOCC0OOOQ0:=OC0QOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_ECDSA_WITH_SHA512 then begin
O0CC0OOOQ0:=OOC0COQOQ0;
OOCC0OOOQ0:=OCOQOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_SHA384_WITH_RSA_ENC then begin
O0CC0OOOQ0:=OCC0COQOQ0;
OOCC0OOOQ0:=OC0QOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_ECDSA_WITH_SHA384 then begin
O0CC0OOOQ0:=OCC0COQOQ0;
OOCC0OOOQ0:=OCOQOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_MD5_WITH_RSA_ENC then begin
O0CC0OOOQ0:=O00OCOQOQ0;
OOCC0OOOQ0:=OC0QOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_MD4_WITH_RSA_ENC then begin
O0CC0OOOQ0:=OO0OCOQOQ0;
OOCC0OOOQ0:=OC0QOOOOQ0;
end
else
if OCOQ0OOOQ0.OOCOOOOOQ0=OID_MD2_WITH_RSA_ENC then begin
O0CC0OOOQ0:=OQ0OCOQOQ0;
OOCC0OOOQ0:=OC0QOOOOQ0;
end
else
raise EScError.Create(seUnknownHashAlgorithm);
if OOCC0OOOQ0=OQOQOOOOQ0 then
OQCC0OOOQ0.OOOCOOOOQ0(O0QQ0OOOQ0)
else
OQCC0OOOQ0.OQ0COOOOQ0;
end;
function OQ000OOOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OQOQ0OOOQ0;
end;
function OQ000OOOQ0.OC000OOOQ0(O0O00OOOQ0:integer):OQOQ0OOOQ0;
begin
Result:=TObject(OQQC00QOQ0[O0O00OOOQ0])as OQOQ0OOOQ0;
end;
procedure OQ000OOOQ0.OOO00OOOQ0(OQO00OOOQ0:integer;OCO00OOOQ0:OQOQ0OOOQ0);
begin
OQQC00QOQ0[OQO00OOOQ0]:=OCO00OOOQ0;
end;
constructor OOQ00OOOQ0.Create(const OO0O0OOOQ0:string;const OQ0O0OOOQ0:TBytes;OC0O0OOOQ0:OOQCQCOOQ0);
begin
inherited Create;
OQQ00OOOQ0:=O0C0OOOOQ0.Create(OO0O0OOOQ0);
OCQ00OOOQ0:=OC0O0OOOQ0;
O0C00OOOQ0:=OQ0O0OOOQ0;
end;
constructor OOQ00OOOQ0.Create(const OO0O0OOOQ0:string;const OQ0O0OOOQ0:string;OC0O0OOOQ0:OOQCQCOOQ0);
var
O0OO0OOOQ0:OCQCQCOOQ0;
begin
inherited Create;
OQQ00OOOQ0:=O0C0OOOOQ0.Create(OO0O0OOOQ0);
OCQ00OOOQ0:=OC0O0OOOQ0;
O0OO0OOOQ0.OC00QCOOQ0:=OCQ00OOOQ0;
OQOO0QOOQ0.OOQO0QOOQ0(O0OO0OOOQ0,OQ0O0OOOQ0);
O0C00OOOQ0:=O0OO0OOOQ0.O0CCQCOOQ0;
end;
destructor OOQ00OOOQ0.Destroy;
begin
OQQ00OOOQ0.Free;
inherited;
end;
function OOQ00OOOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OOQ00OOOQ0.Create(OQQ00OOOQ0.OOCOOOOOQ0,O0C00OOOQ0,OCQ00OOOQ0);
end;
procedure OOQ00OOOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OOQ00OOOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
OQQ00OOOQ0.OCQOO0QOQ0(OOQ00OOOQ0(OO0COOOOQ0).OQQ00OOOQ0);
OCQ00OOOQ0:=OOQ00OOOQ0(OO0COOOOQ0).OCQ00OOOQ0;
O0C00OOOQ0:=OOQ00OOOQ0(OO0COOOOQ0).O0C00OOOQ0;
end;
function OOQ00OOOQ0.Equals(OQOO0OOOQ0:OOQ00OOOQ0):boolean;
begin
Result:=(OCQ00OOOQ0=OQOO0OOOQ0.OCQ00OOOQ0)and
(Length(O0C00OOOQ0)=Length(OQOO0OOOQ0.O0C00OOOQ0))and
(MemCompare(@O0C00OOOQ0[0],@OQOO0OOOQ0.O0C00OOOQ0[0],Length(O0C00OOOQ0))=0);
end;
function OOQ00OOOQ0.OCOO0OOOQ0:TBytes;
var
O0OCOOOOQ0:OQOCCQOOQ0;
O0QO0OOOQ0:OOO0QCOOQ0;
begin
O0OCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not O0OCOOOOQ0.OOO0QQOOQ0(O00QCCOOQ0)then
raise EScError.Create(seWrongDataFormat);
O0OCOOOOQ0['AttrType'].O0COOQOOQ0:=OQQ00OOOQ0.OOCOOOOOQ0;
O0QO0OOOQ0:=O0OCOOOOQ0['AttrValue'];
O0QO0OOOQ0.OCCOOQOOQ0:=OCQ00OOOQ0;
O0QO0OOOQ0.OQOOOQOOQ0:=O0C00OOOQ0;
Result:=O0OCOOOOQ0.O0O0QQOOQ0;
finally
O0OCOOOOQ0.Free;
end;
end;
function OOQ00OOOQ0.OQC00OOOQ0:string;
var
OCC00OOOQ0:OCQCQCOOQ0;
begin
OCC00OOOQ0.OOCCQCOOQ0:=TMemoryStream.Create;
try
OCC00OOOQ0.OOCCQCOOQ0.WriteBuffer(O0C00OOOQ0[0],Length(O0C00OOOQ0));
OCC00OOOQ0.OQCCQCOOQ0:=0;
OCC00OOOQ0.OCCCQCOOQ0:=0;
OCC00OOOQ0.O000QCOOQ0:=Length(O0C00OOOQ0);
OCC00OOOQ0.OC00QCOOQ0:=OCQ00OOOQ0;
Result:=O0CQ0QOOQ0.OCCQ0QOOQ0(OCC00OOOQ0);
finally
OCC00OOOQ0.OOCCQCOOQ0.Free;
end;
end;
procedure OOQ00OOOQ0.OOC00OOOQ0(OQQQ0OOOQ0:O0C0OOOOQ0);
begin
OQQ00OOOQ0.OCQOO0QOQ0(OQQQ0OOOQ0);
end;
function OOCO0OOOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OOQ00OOOQ0;
end;
function OOCO0OOOQ0.OQCO0OOOQ0(OCCO0OOOQ0:integer):OOQ00OOOQ0;
begin
Result:=TObject(OQQC00QOQ0[OCCO0OOOQ0])as OOQ00OOOQ0;
end;
procedure OOCO0OOOQ0.O00QCOOOQ0(OO0QCOOOQ0:integer;OQ0QCOOOQ0:OOQ00OOOQ0);
begin
if OQ0QCOOOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[OO0QCOOOQ0]:=OQ0QCOOOQ0;
end;
constructor O0OQCOOOQ0.Create;
begin
inherited Create;
OQOQCOOOQ0:=OOCO0OOOQ0.Create;
OOOQCOOOQ0:=O0C0OOOOQ0.Create;
end;
destructor O0OQCOOOQ0.Destroy;
begin
OOCCCOOOQ0;
OOOQCOOOQ0.Free;
OQOQCOOOQ0.Free;
inherited;
end;
procedure O0OQCOOOQ0.OQCQCOOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
var
OCCQCOOOQ0,O00CCOOOQ0:OOO0QCOOQ0;
OO0CCOOOQ0:integer;
begin
OOCCCOOOQ0;
OOOQCOOOQ0.OOCOOOOOQ0:=OO0C0OOOQ0['Type'].O0COOQOOQ0;
OCCQCOOOQ0:=OO0C0OOOQ0['Values'];
for OO0CCOOOQ0:=0 to OCCQCOOOQ0.OC0Q0QOOQ0-1 do begin
O00CCOOOQ0:=OCCQCOOOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['Value'];
OOQCCOOOQ0(OOQ00OOOQ0.Create(OOOQCOOOQ0.OOCOOOOOQ0,O00CCOOOQ0.OQOOOQOOQ0,O00CCOOOQ0.OCCOOQOOQ0));
end;
end;
function O0OQCOOOQ0.OQOCCOOOQ0:TBytes;
var
O0OCOOOOQ0:OQOCCQOOQ0;
OCOCCOOOQ0,O0QO0OOOQ0:OOO0QCOOQ0;
O0QCCOOOQ0:integer;
begin
O0OCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not O0OCOOOOQ0.OOO0QQOOQ0(OO0QCCOOQ0)then
raise EScError.Create(seWrongDataFormat);
O0OCOOOOQ0['Type'].O0COOQOOQ0:=OOOQCOOOQ0.OOCOOOOOQ0;
OCOCCOOOQ0:=O0OCOOOOQ0['Values'];
OCOCCOOOQ0.OC0Q0QOOQ0:=OQOQCOOOQ0.OOQC00QOQ0;
for O0QCCOOOQ0:=0 to OQOQCOOOQ0.OOQC00QOQ0-1 do begin
O0QO0OOOQ0:=OCOCCOOOQ0.OQ0Q0QOOQ0[O0QCCOOOQ0]['Value'];
O0QO0OOOQ0.OCCOOQOOQ0:=OQOQCOOOQ0[O0QCCOOOQ0].OQQO0OOOQ0;
O0QO0OOOQ0.OQOOOQOOQ0:=OQOQCOOOQ0[O0QCCOOOQ0].OCQO0OOOQ0;
end;
Result:=O0OCOOOOQ0.O0O0QQOOQ0;
finally
O0OCOOOOQ0.Free;
end;
end;
function O0OQCOOOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=O0OQCOOOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure O0OQCOOOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
var
O0OCCOOOQ0:O0OQCOOOQ0;
OOOCCOOOQ0:integer;
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,O0OQCOOOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
O0OCCOOOQ0:=O0OQCOOOQ0(OO0COOOOQ0);
OOOQCOOOQ0.OCQOO0QOQ0(O0OCCOOOQ0.OOOQCOOOQ0);
OQOQCOOOQ0.OCCQ00QOQ0;
for OOOCCOOOQ0:=0 to O0OCCOOOQ0.OQOQCOOOQ0.OOQC00QOQ0-1 do
OQOQCOOOQ0.OOCQ00QOQ0(O0OCCOOOQ0.OQOQCOOOQ0[OOOCCOOOQ0].OQQOO0QOQ0);
end;
procedure O0OQCOOOQ0.OOQCCOOOQ0(OQQCCOOOQ0:OOQ00OOOQ0);
begin
if OQQCCOOOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQOQCOOOQ0.OOCQ00QOQ0(OQQCCOOOQ0);
end;
procedure O0OQCOOOQ0.OOQCCOOOQ0(const OCQCCOOOQ0:TBytes;O0CCCOOOQ0:OOQCQCOOQ0);
begin
OOQCCOOOQ0(OOQ00OOOQ0.Create(OOOQCOOOQ0.OOCOOOOOQ0,OCQCCOOOQ0,O0CCCOOOQ0));
end;
procedure O0OQCOOOQ0.OOQCCOOOQ0(const OCQCCOOOQ0:string;O0CCCOOOQ0:OOQCQCOOQ0);
begin
OOQCCOOOQ0(OOQ00OOOQ0.Create(OOOQCOOOQ0.OOCOOOOOQ0,OCQCCOOOQ0,O0CCCOOOQ0));
end;
procedure O0OQCOOOQ0.OOCCCOOOQ0;
begin
OQOQCOOOQ0.OCCQ00QOQ0;
end;
procedure O0OQCOOOQ0.OQCCCOOOQ0(OCCCCOOOQ0:integer);
begin
OQOQCOOOQ0.O00C00QOQ0(OCCCCOOOQ0);
end;
function O0OQCOOOQ0.O0QQCOOOQ0:integer;
begin
Result:=OQOQCOOOQ0.OOQC00QOQ0;
end;
function O0OQCOOOQ0.OOQQCOOOQ0(OQQQCOOOQ0:integer):OOQ00OOOQ0;
begin
Result:=OQOQCOOOQ0[OQQQCOOOQ0];
end;
procedure O0OQCOOOQ0.OCQQCOOOQ0(O0CQCOOOQ0:integer;OOCQCOOOQ0:OOQ00OOOQ0);
begin
if OOCQCOOOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQOQCOOOQ0[O0CQCOOOQ0]:=OOCQCOOOQ0;
end;
procedure O0OQCOOOQ0.OCOQCOOOQ0(OQQQ0OOOQ0:O0C0OOOOQ0);
begin
OOOQCOOOQ0.OCQOO0QOQ0(OQQQ0OOOQ0);
end;
function OC00COOOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=O0OQCOOOQ0;
end;
function OC00COOOQ0.OQO0COOOQ0:OQCOCCOOQ0;
begin
Result:=OQOOCCOOQ0;
end;
procedure OC00COOOQ0.OCO0COOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
var
O0Q0COOOQ0:O0OQCOOOQ0;
OO0CCOOOQ0:integer;
begin
OCCQ00QOQ0;
for OO0CCOOOQ0:=0 to OO0C0OOOQ0.OC0Q0QOOQ0-1 do begin
O0Q0COOOQ0:=O0OQCOOOQ0.Create;
OOCQ00QOQ0(O0Q0COOOQ0);
O0Q0COOOQ0.OQCQCOOOQ0(OO0C0OOOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]);
end;
end;
function OC00COOOQ0.OOQ0COOOQ0:TBytes;
var
O0OCOOOOQ0:OQOCCQOOQ0;
OQQ0COOOQ0:OOO0QCOOQ0;
O0QCCOOOQ0:integer;
begin
O0OCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not O0OCOOOOQ0.OOO0QQOOQ0(OQO0COOOQ0)then
raise EScError.Create(seWrongDataFormat);
OQQ0COOOQ0:=O0OCOOOOQ0.OQQ0QQOOQ0;
OQQ0COOOQ0.OC0Q0QOOQ0:=OOQC00QOQ0;
for O0QCCOOOQ0:=0 to OOQC00QOQ0-1 do
OQQ0COOOQ0.OQ0Q0QOOQ0[O0QCCOOOQ0].OQOOOQOOQ0:=OCQ0COOOQ0[O0QCCOOOQ0].OQOCCOOOQ0;
Result:=O0OCOOOOQ0.O0O0QQOOQ0;
finally
O0OCOOOOQ0.Free;
end;
end;
function OC00COOOQ0.O0O0COOOQ0(OCCO0OOOQ0:integer):O0OQCOOOQ0;
begin
Result:=TObject(OQQC00QOQ0[OCCO0OOOQ0])as O0OQCOOOQ0;
end;
procedure OC00COOOQ0.OOO0COOOQ0(OO0QCOOOQ0:integer;OQ0QCOOOQ0:O0OQCOOOQ0);
begin
if OQ0QCOOOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[OO0QCOOOQ0]:=OQ0QCOOOQ0;
end;
constructor O0C0COOOQ0.Create;
begin
inherited;
OOC0COOOQ0:=OOCO0OOOQ0.Create;
end;
destructor O0C0COOOQ0.Destroy;
begin
OOC0COOOQ0.Free;
inherited;
end;
function O0C0COOOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=O0C0COOOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure O0C0COOOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
var
O0OCCOOOQ0:O0C0COOOQ0;
OQOQQOOOQ0,OCOQQOOOQ0:OOQ00OOOQ0;
OOOCCOOOQ0:integer;
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,O0C0COOOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
if Self=OO0COOOOQ0 then
Exit;
OOC0COOOQ0.OCCQ00QOQ0;
O0OCCOOOQ0:=O0C0COOOQ0(OO0COOOOQ0);
for OOOCCOOOQ0:=0 to O0OCCOOOQ0.OOC0COOOQ0.OOQC00QOQ0-1 do begin
OCOQQOOOQ0:=O0OCCOOOQ0.OOC0COOOQ0[OOOCCOOOQ0];
OQOQQOOOQ0:=OOQ00OOOQ0.Create(OCOQQOOOQ0.OOQO0OOOQ0.OOCOOOOOQ0,OCOQQOOOQ0.OCQO0OOOQ0,OCOQQOOOQ0.OQQO0OOOQ0);
OOC0COOOQ0.OOCQ00QOQ0(OQOQQOOOQ0);
end;
end;
procedure O0C0COOOQ0.O00QQOOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
var
OO0QQOOOQ0:OOO0QCOOQ0;
OQ0QQOOOQ0:OOQ00OOOQ0;
OC0QQOOOQ0:string;
OO0CCOOOQ0:integer;
begin
OOC0COOOQ0.OCCQ00QOQ0;
if OO0C0OOOQ0=nil then
Exit;
for OO0CCOOOQ0:=0 to OO0C0OOOQ0.OC0Q0QOOQ0-1 do begin
OC0QQOOOQ0:=OO0C0OOOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['AttrType'].O0COOQOOQ0;
OO0QQOOOQ0:=OO0C0OOOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['AttrValue'];
OQ0QQOOOQ0:=OOQ00OOOQ0.Create(OC0QQOOOQ0,OO0QQOOOQ0.OQOOOQOOQ0,OO0QQOOOQ0.OCCOOQOOQ0);
OOC0COOOQ0.OOCQ00QOQ0(OQ0QQOOOQ0);
end;
end;
function O0C0COOOQ0.O0QQQOOOQ0:TBytes;
var
O0OCOOOOQ0:OQOCCQOOQ0;
O0QCCOOOQ0:integer;
begin
O0OCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not O0OCOOOOQ0.OOO0QQOOQ0(OQ0QCCOOQ0)then
raise EScError.Create(seWrongDataFormat);
O0OCOOOOQ0.OQQ0QQOOQ0.OC0Q0QOOQ0:=OOC0COOOQ0.OOQC00QOQ0;
for O0QCCOOOQ0:=0 to OOC0COOOQ0.OOQC00QOQ0-1 do
O0OCOOOOQ0.OQQ0QQOOQ0.OQ0Q0QOOQ0[O0QCCOOOQ0]['Attr'].OQOOOQOOQ0:=OOC0COOOQ0[O0QCCOOOQ0].OCOO0OOOQ0;
Result:=O0OCOOOOQ0.O0O0QQOOQ0;
finally
O0OCOOOOQ0.Free;
end;
end;
function O0C0COOOQ0.OCOOCOOOQ0(const O0QOCOOOQ0:string):integer;
var
OOQOCOOOQ0:OOQ00OOOQ0;
OQQOCOOOQ0:integer;
begin
for OQQOCOOOQ0:=0 to OOC0COOOQ0.OOQC00QOQ0-1 do begin
OOQOCOOOQ0:=OOC0COOOQ0.OC0QCOOOQ0[OQQOCOOOQ0];
if SameText(OOQOCOOOQ0.OOQO0OOOQ0.OOCOOOOOQ0,O0QOCOOOQ0)or SameText(OOQOCOOOQ0.OOQO0OOOQ0.OQCOOOOOQ0,O0QOCOOOQ0)then begin
Result:=OQQOCOOOQ0;
Exit;
end;
end;
Result:=-1;
end;
procedure O0C0COOOQ0.OCQOCOOOQ0(const O0COCOOOQ0:string);
var
OOCOCOOOQ0:integer;
begin
OOCOCOOOQ0:=OCOOCOOOQ0(O0COCOOOQ0);
if OOCOCOOOQ0>=0 then
OOC0COOOQ0.O00C00QOQ0(OOCOCOOOQ0);
end;
procedure O0C0COOOQ0.OQCOCOOOQ0(const OCCOCOOOQ0:integer);
begin
OOC0COOOQ0.O00C00QOQ0(OCCOCOOOQ0);
end;
function O0C0COOOQ0.OQC0COOOQ0(OCC0COOOQ0:integer):OOQ00OOOQ0;
begin
Result:=OOC0COOOQ0.OC0QCOOOQ0[OCC0COOOQ0];
end;
function O0C0COOOQ0.O00OCOOOQ0(OO0OCOOOQ0:integer):string;
begin
Result:=OOC0COOOQ0.OC0QCOOOQ0[OO0OCOOOQ0].OOQO0OOOQ0.OQCOOOOOQ0;
end;
function O0C0COOOQ0.O0OOCOOOQ0(OOOOCOOOQ0:integer):string;
begin
Result:=OOC0COOOQ0.OC0QCOOOQ0[OOOOCOOOQ0].O0CO0OOOQ0;
end;
function O0C0COOOQ0.OQ0OCOOOQ0(const OC0OCOOOQ0:string):string;
var
OQQQCOOOQ0:integer;
begin
OQQQCOOOQ0:=OCOOCOOOQ0(OC0OCOOOQ0);
if OQQQCOOOQ0>=0 then
Result:=OOC0COOOQ0.OC0QCOOOQ0[OQQQCOOOQ0].O0CO0OOOQ0
else
raise EScError.CreateFmt(SDistinguishedNameNotFound,[OC0OCOOOQ0],seDistinguishedNameNotFound);
end;
function O0C0COOOQ0.OQOOCOOOQ0:integer;
begin
Result:=OOC0COOOQ0.OOQC00QOQ0;
end;
function O0C0COOOQ0.Equals(OOQQQOOOQ0:O0C0COOOQ0):boolean;
var
OQQQQOOOQ0,OCQQQOOOQ0:OOQ00OOOQ0;
O0CQQOOOQ0,OOCQQOOOQ0:integer;
begin
Result:=(OOQQQOOOQ0<>nil)and(OOC0COOOQ0.OOQC00QOQ0=OOQQQOOOQ0.OOC0COOOQ0.OOQC00QOQ0);
if not Result then
Exit;
for O0CQQOOOQ0:=0 to OOC0COOOQ0.OOQC00QOQ0-1 do begin
OQQQQOOOQ0:=OOC0COOOQ0.OC0QCOOOQ0[O0CQQOOOQ0];
OOCQQOOOQ0:=0;
while OOCQQOOOQ0<OOQQQOOOQ0.OOC0COOOQ0.OOQC00QOQ0 do begin
OCQQQOOOQ0:=OOQQQOOOQ0.OOC0COOOQ0.OC0QCOOOQ0[OOCQQOOOQ0];
if OQQQQOOOQ0.OOQO0OOOQ0.OOCOOOOOQ0=OCQQQOOOQ0.OOQO0OOOQ0.OOCOOOOOQ0 then begin
if not OQQQQOOOQ0.Equals(OCQQQOOOQ0)then begin
Result:=False;
Exit;
end;
break;
end;
Inc(OOCQQOOOQ0);
end;
if OOCQQOOOQ0=OOQQQOOOQ0.OOC0COOOQ0.OOQC00QOQ0 then begin
Result:=False;
Exit;
end;
end;
end;
function O0C0COOOQ0.ToString:string;
var
OQCQQOOOQ0:OOQ00OOOQ0;
OCCQQOOOQ0:integer;
begin
Result:='';
for OCCQQOOOQ0:=0 to OOC0COOOQ0.OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+', ';
OQCQQOOOQ0:=OOC0COOOQ0.OC0QCOOOQ0[OCCQQOOOQ0];
Result:=Result+OQCQQOOOQ0.OOQO0OOOQ0.OQCOOOOOQ0+'='+OQCQQOOOQ0.O0CO0OOOQ0;
end;
end;
constructor OOOCQOOOQ0.Create;
begin
inherited;
OQOCQOOOQ0:=TCRObjectList.Create;
end;
destructor OOOCQOOOQ0.Destroy;
begin
OQOCQOOOQ0.Free;
inherited;
end;
function OOOCQOOOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OOOCQOOOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure OOOCQOOOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
var
O0C0QOOOQ0:O0C0COOOQ0;
OOOCCOOOQ0:integer;
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OOOCQOOOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
if Self=OO0COOOOQ0 then
Exit;
OQOCQOOOQ0.Clear;
for OOOCCOOOQ0:=0 to OOOCQOOOQ0(OO0COOOOQ0).OQOCQOOOQ0.Count-1 do begin
O0C0QOOOQ0:=O0C0COOOQ0.Create;
OQOCQOOOQ0.Add(O0C0QOOOQ0);
O0C0QOOOQ0.OCQOO0QOQ0(O0C0COOOQ0(OOOCQOOOQ0(OO0COOOOQ0).OQOCQOOOQ0[OOOCCOOOQ0]));
end;
end;
procedure OOOCQOOOQ0.OQO0QOOOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
var
OCO0QOOOQ0:OOO0QCOOQ0;
O0Q0QOOOQ0:O0C0COOOQ0;
OO0CCOOOQ0:integer;
begin
OQOCQOOOQ0.Clear;
if OO0C0OOOQ0=nil then
Exit;
for OO0CCOOOQ0:=0 to OO0C0OOOQ0.OC0Q0QOOQ0-1 do begin
OCO0QOOOQ0:=OO0C0OOOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['Attrs'];
O0Q0QOOOQ0:=O0C0COOOQ0.Create;
OQOCQOOOQ0.Add(O0Q0QOOOQ0);
O0Q0QOOOQ0.O00QQOOOQ0(OCO0QOOOQ0);
end;
end;
function OOOCQOOOQ0.OOC0QOOOQ0:TBytes;
var
O0OCOOOOQ0:OQOCCQOOQ0;
O0QCCOOOQ0:integer;
begin
O0OCOOOOQ0:=OQOCCQOOQ0.Create;
try
if not O0OCOOOOQ0.OOO0QQOOQ0(OC0QCCOOQ0)then
raise EScError.Create(seWrongDataFormat);
O0OCOOOOQ0.OQQ0QQOOQ0.OC0Q0QOOQ0:=OQOCQOOOQ0.Count;
for O0QCCOOOQ0:=0 to OQOCQOOOQ0.Count-1 do
O0OCOOOOQ0.OQQ0QQOOQ0.OQ0Q0QOOQ0[O0QCCOOOQ0].O0OOOQOOQ0:=O0C0COOOQ0(OQOCQOOOQ0[O0QCCOOOQ0]).O0QQQOOOQ0;
Result:=O0OCOOOOQ0.O0O0QQOOQ0;
finally
O0OCOOOOQ0.Free;
end;
end;
procedure OOOCQOOOQ0.OOQ0QOOOQ0;
begin
OQOCQOOOQ0.Clear;
end;
function OOOCQOOOQ0.OCOCQOOOQ0(OCC0COOOQ0:integer):O0C0COOOQ0;
begin
Result:=O0C0COOOQ0(OQOCQOOOQ0.Items[OCC0COOOQ0]);
end;
function OOOCQOOOQ0.O0QCQOOOQ0:integer;
begin
Result:=OQOCQOOOQ0.Count;
end;
function OOOCQOOOQ0.OQC0QOOOQ0(const O0QOCOOOQ0:string):integer;
var
OCC0QOOOQ0:O0C0COOOQ0;
O00OQOOOQ0,OO0OQOOOQ0:integer;
OQQOCOOOQ0:integer;
begin
O00OQOOOQ0:=0;
for OQQOCOOOQ0:=0 to OQOCQOOOQ0.Count-1 do begin
OCC0QOOOQ0:=O0C0COOOQ0(OQOCQOOOQ0.Items[OQQOCOOOQ0]);
OO0OQOOOQ0:=OCC0QOOOQ0.OCOOCOOOQ0(O0QOCOOOQ0);
if OO0OQOOOQ0>=0 then begin
Result:=O00OQOOOQ0+OO0OQOOOQ0;
Exit;
end;
O00OQOOOQ0:=O00OQOOOQ0+OCC0QOOOQ0.O00CQOOOQ0;
end;
Result:=-1;
end;
function OOOCQOOOQ0.OOQCQOOOQ0(OO0OCOOOQ0:integer):string;
var
OQQCQOOOQ0:O0C0COOOQ0;
OCQCQOOOQ0:integer;
begin
for OCQCQOOOQ0:=0 to OQOCQOOOQ0.Count-1 do begin
OQQCQOOOQ0:=O0C0COOOQ0(OQOCQOOOQ0.Items[OCQCQOOOQ0]);
if OQQCQOOOQ0.O00CQOOOQ0>OO0OCOOOQ0 then begin
Result:=OQQCQOOOQ0.OQ0CQOOOQ0[OO0OCOOOQ0];
Exit;
end;
OO0OCOOOQ0:=OO0OCOOOQ0-OQQCQOOOQ0.O00CQOOOQ0;
end;
raise Exception.CreateFmt(SListIndexError,[OO0OCOOOQ0]);
end;
function OOOCQOOOQ0.O000QOOOQ0(OOOOCOOOQ0:integer):string;
var
OO00QOOOQ0:O0C0COOOQ0;
OQ00QOOOQ0:integer;
begin
for OQ00QOOOQ0:=0 to OQOCQOOOQ0.Count-1 do begin
OO00QOOOQ0:=O0C0COOOQ0(OQOCQOOOQ0.Items[OQ00QOOOQ0]);
if OO00QOOOQ0.O00CQOOOQ0>OOOOCOOOQ0 then begin
Result:=OO00QOOOQ0.O0OCQOOOQ0[OOOOCOOOQ0];
Exit;
end;
OOOOCOOOQ0:=OOOOCOOOQ0-OO00QOOOQ0.O00CQOOOQ0;
end;
raise Exception.CreateFmt(SListIndexError,[OOOOCOOOQ0]);
end;
function OOOCQOOOQ0.O0CCQOOOQ0(const OC0OCOOOQ0:string):string;
var
OOCCQOOOQ0:O0C0COOOQ0;
OQCCQOOOQ0:integer;
OCCCQOOOQ0:integer;
begin
for OCCCQOOOQ0:=0 to OQOCQOOOQ0.Count-1 do begin
OOCCQOOOQ0:=O0C0COOOQ0(OQOCQOOOQ0.Items[OCCCQOOOQ0]);
OQCCQOOOQ0:=OOCCQOOOQ0.OCOOCOOOQ0(OC0OCOOOQ0);
if OQCCQOOOQ0>=0 then begin
Result:=OOCCQOOOQ0.O0OCQOOOQ0[OQCCQOOOQ0];
Exit;
end;
end;
raise EScError.CreateFmt(SDistinguishedNameNotFound,[OC0OCOOOQ0],seDistinguishedNameNotFound);
end;
function OOOCQOOOQ0.OC00QOOOQ0:integer;
var
O0O0QOOOQ0:O0C0COOOQ0;
OOO0QOOOQ0:integer;
begin
Result:=0;
for OOO0QOOOQ0:=0 to OQOCQOOOQ0.Count-1 do begin
O0O0QOOOQ0:=O0C0COOOQ0(OQOCQOOOQ0.Items[OOO0QOOOQ0]);
Result:=Result+O0O0QOOOQ0.O00CQOOOQ0;
end;
end;
function OOOCQOOOQ0.Equals(OOQQQOOOQ0:OOOCQOOOQ0):boolean;
var
OQ0OQOOOQ0,OC0OQOOOQ0:O0C0COOOQ0;
O0CQQOOOQ0:integer;
begin
Result:=(OOQQQOOOQ0<>nil)and(OQOCQOOOQ0.Count=OOQQQOOOQ0.OQOCQOOOQ0.Count);
if not Result then
Exit;
for O0CQQOOOQ0:=0 to OQOCQOOOQ0.Count-1 do begin
OQ0OQOOOQ0:=O0C0COOOQ0(OQOCQOOOQ0.Items[O0CQQOOOQ0]);
OC0OQOOOQ0:=O0C0COOOQ0(OOQQQOOOQ0.OQOCQOOOQ0.Items[O0CQQOOOQ0]);
if not OQ0OQOOOQ0.Equals(OC0OQOOOQ0)then begin
Result:=False;
Exit;
end;
end;
end;
function OOOCQOOOQ0.ToString:string;
var
O0OOQOOOQ0:O0C0COOOQ0;
OCCQQOOOQ0:integer;
begin
Result:='';
for OCCQQOOOQ0:=0 to OQOCQOOOQ0.Count-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+'; ';
O0OOQOOOQ0:=O0C0COOOQ0(OQOCQOOOQ0.Items[OCCQQOOOQ0]);
Result:=Result+O0OOQOOOQ0.ToString;
end;
end;
function OCQOQOOOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OOOCQOOOQ0;
end;
function OCQOQOOOQ0.O0COQOOOQ0(OO0OCOOOQ0:integer):OOOCQOOOQ0;
begin
Result:=TObject(OQQC00QOQ0[OO0OCOOOQ0])as OOOCQOOOQ0;
end;
procedure OCQOQOOOQ0.OOCOQOOOQ0(OQCOQOOOQ0:integer;OCCOQOOOQ0:OOOCQOOOQ0);
begin
if OCCOQOOOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[OQCOQOOOQ0]:=OCCOQOOOQ0;
end;
constructor OO0QO0OOQ0.Create;
begin
inherited;
O0OQO0OOQ0:=OOOCQOOOQ0.Create;
end;
destructor OO0QO0OOQ0.Destroy;
begin
O0OQO0OOQ0.Free;
inherited;
end;
function OO0QO0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OO0QO0OOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure OO0QO0OOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OO0QO0OOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
OQ0QO0OOQ0:=OO0QO0OOQ0(OO0COOOOQ0).OQ0QO0OOQ0;
OC0QO0OOQ0:=OO0QO0OOQ0(OO0COOOOQ0).OC0QO0OOQ0;
O0OQO0OOQ0.OCQOO0QOQ0(OO0QO0OOQ0(OO0COOOOQ0).O0OQO0OOQ0);
end;
function OO0QO0OOQ0.Equals(OQQQO0OOQ0:OO0QO0OOQ0):boolean;
begin
if OQQQO0OOQ0=nil then
Result:=False
else
if(OQ0QO0OOQ0='DirectoryName')and(OQQQO0OOQ0.OQ0QO0OOQ0='DirectoryName')then
Result:=O0OQO0OOQ0.Equals(OQQQO0OOQ0.O0OQO0OOQ0)
else
Result:=SameText(OC0QO0OOQ0,OQQQO0OOQ0.OC0QO0OOQ0);
end;
function OO0QO0OOQ0.Equals(OCQQO0OOQ0:OOOCQOOOQ0):boolean;
begin
Result:=(OCQQO0OOQ0<>nil)and O0OQO0OOQ0.Equals(OCQQO0OOQ0);
end;
procedure OO0QO0OOQ0.OCOQO0OOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
begin
OQ0QO0OOQ0:=OO0C0OOOQ0.OO0Q0QOOQ0;
if SameText(OQ0QO0OOQ0,'OtherName')then
OC0QO0OOQ0:=OO0C0OOOQ0['TypeId'].OCOOOQOOQ0+'='+OO0C0OOOQ0['Value'].OCOOOQOOQ0
else
if SameText(OQ0QO0OOQ0,'DirectoryName')then begin
O0OQO0OOQ0.OQO0QOOOQ0(OO0C0OOOQ0);
OC0QO0OOQ0:=O0OQO0OOQ0.ToString;
end
else
if SameText(OQ0QO0OOQ0,'EdiPartyName')then
OC0QO0OOQ0:=OO0C0OOOQ0['NameAssigner'].OCOOOQOOQ0+'='+OO0C0OOOQ0['PartyName'].OCOOOQOOQ0
else
OC0QO0OOQ0:=OO0C0OOOQ0.OCOOOQOOQ0;
end;
function OO0QO0OOQ0.ToString:string;
begin
if O0CQO0OOQ0='' then
Result:=OC0QO0OOQ0
else
if O0CQO0OOQ0='DirectoryName' then
Result:='Directory Address: '+OC0QO0OOQ0
else
if(O0CQO0OOQ0='OtherName')or(O0CQO0OOQ0='EdiPartyName')or(O0CQO0OOQ0='Relative Name')then
Result:=OQ0QO0OOQ0+': '+OC0QO0OOQ0
else
Result:=OQ0QO0OOQ0+'='+OC0QO0OOQ0;
end;
procedure OO0QO0OOQ0.OOOQO0OOQ0(OQOQO0OOQ0:OOOCQOOOQ0);
begin
O0OQO0OOQ0.OCQOO0QOQ0(OQOQO0OOQ0);
end;
function OCCQO0OOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OO0QO0OOQ0;
end;
function OCCQO0OOQ0.O00CO0OOQ0(OO0CO0OOQ0:integer):OO0QO0OOQ0;
begin
Result:=TObject(OQQC00QOQ0[OO0CO0OOQ0])as OO0QO0OOQ0;
end;
procedure OCCQO0OOQ0.OQ0CO0OOQ0(OC0CO0OOQ0:integer;O0OCO0OOQ0:OO0QO0OOQ0);
begin
if O0OCO0OOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[OC0CO0OOQ0]:=O0OCO0OOQ0;
end;
function OCCQO0OOQ0.O0CCO0OOQ0(const OOCCO0OOQ0:string):OO0QO0OOQ0;
var
OQCCO0OOQ0:integer;
begin
for OQCCO0OOQ0:=0 to OOQC00QOQ0-1 do begin
if SameText(OO0QO0OOQ0(OQQC00QOQ0[OQCCO0OOQ0]).O0CQO0OOQ0,OOCCO0OOQ0)then begin
Result:=OO0QO0OOQ0(OQQC00QOQ0[OQCCO0OOQ0]);
Exit;
end;
end;
Result:=nil;
end;
function OCCQO0OOQ0.Equals(OOQQQOOOQ0:OCCQO0OOQ0):boolean;
var
OCOCO0OOQ0,O0QCO0OOQ0:OO0QO0OOQ0;
O0CQQOOOQ0:integer;
begin
Result:=(OOQQQOOOQ0<>nil)and(OOQC00QOQ0=OOQQQOOOQ0.OOQC00QOQ0);
if not Result then
Exit;
for O0CQQOOOQ0:=0 to OOQC00QOQ0-1 do begin
OCOCO0OOQ0:=OO0QO0OOQ0(OCCCO0OOQ0[O0CQQOOOQ0]);
O0QCO0OOQ0:=OO0QO0OOQ0(OOQQQOOOQ0.OCCCO0OOQ0[O0CQQOOOQ0]);
if not OCOCO0OOQ0.Equals(O0QCO0OOQ0)then begin
Result:=False;
Exit;
end;
end;
end;
function OCCQO0OOQ0.OOQCO0OOQ0(OQQCO0OOQ0:OOOCQOOOQ0):boolean;
var
OCQCO0OOQ0:integer;
begin
Result:=False;
if OQQCO0OOQ0=nil then
Exit;
for OCQCO0OOQ0:=0 to OOQC00QOQ0-1 do begin
if OCCCO0OOQ0[OCQCO0OOQ0].Equals(OQQCO0OOQ0)then begin
Result:=True;
Exit;
end;
end;
end;
procedure OCCQO0OOQ0.OOOCO0OOQ0(OO0C0OOOQ0:OOO0QCOOQ0);
var
OQOCO0OOQ0:OO0QO0OOQ0;
OO0CCOOOQ0:integer;
begin
if OO0C0OOOQ0.OOOOOQOOQ0 then
Exit;
for OO0CCOOOQ0:=0 to OO0C0OOOQ0.OC0Q0QOOQ0-1 do begin
OQOCO0OOQ0:=OO0QO0OOQ0.Create;
OOCQ00QOQ0(OQOCO0OOQ0);
OQOCO0OOQ0.OCOQO0OOQ0(OO0C0OOOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['Name']);
end;
end;
function OCCQO0OOQ0.ToString:string;
var
OCCQQOOOQ0:integer;
begin
Result:='';
for OCCQQOOOQ0:=0 to OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+'; ';
Result:=Result+OCCCO0OOQ0[OCCQQOOOQ0].ToString;
end;
end;
constructor OO00O0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited Create;
OQ00O0OOQ0:=O0C0OOOOQ0.Create(O0Q0O0OOQ0);
OC00O0OOQ0:=OOQ0O0OOQ0;
O0O0O0OOQ0:=OQQ0O0OOQ0;
OOO0O0OOQ0(OQQ0O0OOQ0);
end;
destructor OO00O0OOQ0.Destroy;
begin
OQ00O0OOQ0.Free;
inherited;
end;
function OO00O0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OO00O0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
procedure OO00O0OOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OO00O0OOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
OQ00O0OOQ0.OCQOO0QOQ0(OO00O0OOQ0(OO0COOOOQ0).OQ00O0OOQ0);
OC00O0OOQ0:=OO00O0OOQ0(OO0COOOOQ0).OC00O0OOQ0;
O0O0O0OOQ0:=OO00O0OOQ0(OO0COOOOQ0).O0O0O0OOQ0;
OOO0O0OOQ0(O0O0O0OOQ0);
end;
procedure OO00O0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
begin
end;
function OO00O0OOQ0.ToString:string;
begin
Result:=OQ0COCOOQ0(O0O0O0OOQ0);
end;
constructor OCC0O0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OCC0O0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OCC0O0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
procedure OCC0O0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
const
OC0OO0OOQ0=$80;
var
O0OOO0OOQ0:OQOCCQOOQ0;
OOOOO0OOQ0:OOO0QCOOQ0;
OQOOO0OOQ0:TBytes;
begin
SetLength(OQOOO0OOQ0,0);
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if OQ00O0OOQ0.OOCOOOOOQ0=OID_CE_BASIC_CONSTRAINTS then begin
if not O0OOO0OOQ0.OOO0QQOOQ0(OCCCCCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OOOOO0OOQ0:=O0OOO0OOQ0['Info'];
OQOOO0OOQ0:=OOOOO0OOQ0['SubjectType'].OQOOOQOOQ0;
if Length(OQOOO0OOQ0)>0 then
O00OO0OOQ0:=(OQOOO0OOQ0[0]and OC0OO0OOQ0)<>0
else
O00OO0OOQ0:=False;
OO0OO0OOQ0:=not OOOOO0OOQ0['Len'].OOOOOQOOQ0;
OQ0OO0OOQ0:=OOOOO0OOQ0['Len'].OQQOOQOOQ0;
end
else begin
if not O0OOO0OOQ0.OOO0QQOOQ0(O000CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OOOOO0OOQ0:=O0OOO0OOQ0['Info'];
O00OO0OOQ0:=OOOOO0OOQ0['CA'].OOQOOQOOQ0;
OO0OO0OOQ0:=not OOOOO0OOQ0['Len'].OOOOOQOOQ0;
OQ0OO0OOQ0:=OOOOO0OOQ0['Len'].OQQOOQOOQ0;
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OCC0O0OOQ0.ToString:string;
begin
Result:='Subject Type=';
if O00OO0OOQ0 then
Result:=Result+'CA'
else
Result:=Result+'End Entity';
Result:=Result+'; Path Length Constraint=';
if not OO0OO0OOQ0 then
Result:=Result+'None'
else
Result:=Result+IntToStr(OQ0OO0OOQ0);
end;
constructor O0OQ00OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function O0OQ00OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=O0OQ00OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
procedure O0OQ00OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
const
OQOQ00OOQ0=$80;
OCOQ00OOQ0=$40;
O0QQ00OOQ0=$20;
OOQQ00OOQ0=$10;
OQQQ00OOQ0=$08;
OCQQ00OOQ0=$04;
O0CQ00OOQ0=$02;
OOCQ00OOQ0=$01;
OQCQ00OOQ0=$80;
var
O0OOO0OOQ0:OQOCCQOOQ0;
OCCQ00OOQ0:TBytes;
begin
OOOQ00OOQ0:=[];
SetLength(OCCQ00OOQ0,0);
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OO00CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OCCQ00OOQ0:=O0OOO0OOQ0['Data'].OQOOOQOOQ0;
if Length(OCCQ00OOQ0)>0 then begin
if(OCCQ00OOQ0[0]and OQOQ00OOQ0)>0 then
Include(OOOQ00OOQ0,OQQOO0OOQ0);
if(OCCQ00OOQ0[0]and OCOQ00OOQ0)>0 then
Include(OOOQ00OOQ0,OCQOO0OOQ0);
if(OCCQ00OOQ0[0]and O0QQ00OOQ0)>0 then
Include(OOOQ00OOQ0,O0COO0OOQ0);
if(OCCQ00OOQ0[0]and OOQQ00OOQ0)>0 then
Include(OOOQ00OOQ0,OOCOO0OOQ0);
if(OCCQ00OOQ0[0]and OQQQ00OOQ0)>0 then
Include(OOOQ00OOQ0,OQCOO0OOQ0);
if(OCCQ00OOQ0[0]and OCQQ00OOQ0)>0 then
Include(OOOQ00OOQ0,OCCOO0OOQ0);
if(OCCQ00OOQ0[0]and O0CQ00OOQ0)>0 then
Include(OOOQ00OOQ0,O00Q00OOQ0);
if(OCCQ00OOQ0[0]and OOCQ00OOQ0)>0 then
Include(OOOQ00OOQ0,OO0Q00OOQ0);
if(Length(OCCQ00OOQ0)>1)and((OCCQ00OOQ0[1]and OQCQ00OOQ0)>0)then
OOOQ00OOQ0:=OOOQ00OOQ0+[OQ0Q00OOQ0];
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function O0OQ00OOQ0.ToString:string;
const
O00C00OOQ0:array[OC0Q00OOQ0]of string=(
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
OO0C00OOQ0:OC0Q00OOQ0;
begin
Result:='';
for OO0C00OOQ0:=Low(OC0Q00OOQ0)to High(OC0Q00OOQ0)do begin
if OO0C00OOQ0 in OOOQ00OOQ0 then begin
if Result<>'' then
Result:=Result+', ';
Result:=Result+O00C00OOQ0[OO0C00OOQ0];
end;
end;
end;
constructor OC0C00OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OC0C00OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OC0C00OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OC0C00OOQ0.Destroy;
begin
O0OC00OOQ0.Free;
inherited;
end;
procedure OC0C00OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
OOOC00OOQ0:OOO0QCOOQ0;
OC0QQOOOQ0:O0C0OOOOQ0;
OO0CCOOOQ0:integer;
begin
if O0OC00OOQ0=nil then
O0OC00OOQ0:=OCCOOOOOQ0.Create
else
O0OC00OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OQ00CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OOOC00OOQ0:=O0OOO0OOQ0['Usage'];
for OO0CCOOOQ0:=0 to OOOC00OOQ0.OC0Q0QOOQ0-1 do begin
OC0QQOOOQ0:=O0C0OOOOQ0.Create(OOOC00OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['ID'].O0COOQOOQ0);
O0OC00OOQ0.OOCQ00QOQ0(OC0QQOOOQ0);
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OC0C00OOQ0.ToString:string;
var
OCCQQOOOQ0:integer;
begin
Result:='';
if O0OC00OOQ0=nil then
Exit;
for OCCQQOOOQ0:=0 to O0OC00OOQ0.OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+', ';
Result:=Result+O0OC00OOQ0.OOOQ0OOOQ0[OCCQQOOOQ0].OQCOOOOOQ0+' ('+O0OC00OOQ0.OOOQ0OOOQ0[OCCQQOOOQ0].OOCOOOOOQ0+')';
end;
end;
constructor OCOC00OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OCOC00OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OCOC00OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
procedure OCOC00OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
begin
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OC00CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
O0QC00OOQ0:=OQ0COCOOQ0(O0OOO0OOQ0['Data'].OQOOOQOOQ0);
finally
O0OOO0OOQ0.Free;
end;
end;
function OCOC00OOQ0.ToString:string;
begin
Result:=O0QC00OOQ0;
end;
constructor OQQC00OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OQQC00OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQQC00OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OQQC00OOQ0.Destroy;
begin
OOCC00OOQ0.Free;
inherited;
end;
procedure OQQC00OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
OQCC00OOQ0:OQCOCCOOQ0;
O0OOO0OOQ0:OQOCCQOOQ0;
OCCC00OOQ0:OOO0QCOOQ0;
OQOCO0OOQ0:OO0QO0OOQ0;
OO0CCOOOQ0:integer;
begin
if OOCC00OOQ0=nil then
OOCC00OOQ0:=OCCQO0OOQ0.Create
else
OOCC00OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if OQ00O0OOQ0.OOC0OOOOQ0=OID_CE_AUTHORITY_KEY_IDENTIFIER then
OQCC00OOQ0:=O0OOCCOOQ0
else
OQCC00OOQ0:=OOOOCCOOQ0;
if not O0OOO0OOQ0.OOO0QQOOQ0(OQCC00OOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OCQC00OOQ0:=OQ0COCOOQ0(O0OOO0OOQ0['KeyID'].OQOOOQOOQ0);
O0CC00OOQ0:=O0OOO0OOQ0['SerialNumber'].OCOOOQOOQ0;
OCCC00OOQ0:=O0OOO0OOQ0['Issuer'];
if OQ00O0OOQ0.OOC0OOOOQ0=OID_CE_AUTHORITY_KEY_IDENTIFIER then
OOCC00OOQ0.OOOCO0OOQ0(OCCC00OOQ0)
else begin
for OO0CCOOOQ0:=0 to OCCC00OOQ0.OC0Q0QOOQ0-1 do begin
OQOCO0OOQ0:=OO0QO0OOQ0.Create;
OOCC00OOQ0.OOCQ00QOQ0(OQOCO0OOQ0);
OQOCO0OOQ0.OQCQO0OOQ0.OQO0QOOOQ0(OCCC00OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['DirectoryName']);
OQOCO0OOQ0.OOCQO0OOQ0:=OQOCO0OOQ0.OQCQO0OOQ0.ToString;
end;
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OQQC00OOQ0.ToString:string;
begin
if OOCC00OOQ0=nil then begin
Result:='';
Exit;
end;
Result:='KeyID='+OCQC00OOQ0;
if OOCC00OOQ0.OOQC00QOQ0>0 then begin
Result:=Result+'; '#13#10'Certificate Issuer: '#13#10;
Result:=Result+OOCC00OOQ0.ToString;
end;
if O0CC00OOQ0<>'' then
Result:=Result+'; '#13#10'Certificate SerialNumber='+O0CC00OOQ0;
end;
function O0Q000OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=O0Q000OOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure O0Q000OOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
var
OOOCCOOOQ0:integer;
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,O0Q000OOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
OOQ000OOQ0:=O0Q000OOQ0(OO0COOOOQ0).OOQ000OOQ0;
SetLength(OQQ000OOQ0,Length(O0Q000OOQ0(OO0COOOOQ0).OQQ000OOQ0));
for OOOCCOOOQ0:=0 to Length(O0Q000OOQ0(OO0COOOOQ0).OQQ000OOQ0)-1 do
OQQ000OOQ0[OOOCCOOOQ0]:=O0Q000OOQ0(OO0COOOOQ0).OQQ000OOQ0[OOOCCOOOQ0];
end;
function OCQ000OOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=O0Q000OOQ0;
end;
function OCQ000OOQ0.O0C000OOQ0(OOC000OOQ0:integer):O0Q000OOQ0;
begin
Result:=TObject(OQQC00QOQ0[OOC000OOQ0])as O0Q000OOQ0;
end;
procedure OCQ000OOQ0.OQC000OOQ0(OCC000OOQ0:integer;O00O00OOQ0:O0Q000OOQ0);
begin
if O00O00OOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[OCC000OOQ0]:=O00O00OOQ0;
end;
constructor OQ0O00OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OQ0O00OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQ0O00OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OQ0O00OOQ0.Destroy;
begin
OC0O00OOQ0.Free;
inherited;
end;
procedure OQ0O00OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
O0OO00OOQ0,OOOO00OOQ0:OOO0QCOOQ0;
OQOO00OOQ0,OCOO00OOQ0,O0QO00OOQ0:OOO0QCOOQ0;
OOQO00OOQ0:O0Q000OOQ0;
OO0CCOOOQ0,OQQO00OOQ0:integer;
begin
if OC0O00OOQ0=nil then
OC0O00OOQ0:=OCQ000OOQ0.Create
else
OC0O00OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(O0O0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
O0OO00OOQ0:=O0OOO0OOQ0['Policies'];
for OO0CCOOOQ0:=0 to O0OO00OOQ0.OC0Q0QOOQ0-1 do begin
OOQO00OOQ0:=O0Q000OOQ0.Create;
OC0O00OOQ0.OOCQ00QOQ0(OOQO00OOQ0);
OOOO00OOQ0:=O0OO00OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0];
OOQO00OOQ0.OOQ000OOQ0:=OOOO00OOQ0['Identifier'].O0COOQOOQ0;
OQOO00OOQ0:=OOOO00OOQ0['Qualifiers'];
SetLength(OOQO00OOQ0.OQQ000OOQ0,OQOO00OOQ0.OC0Q0QOOQ0);
for OQQO00OOQ0:=0 to OQOO00OOQ0.OC0Q0QOOQ0-1 do begin
OCOO00OOQ0:=OQOO00OOQ0.OQ0Q0QOOQ0[OQQO00OOQ0];
OOQO00OOQ0.OQQ000OOQ0[OQQO00OOQ0].O0O000OOQ0:=OCOO00OOQ0['QualifierId'].O0COOQOOQ0;
O0QO00OOQ0:=OCOO00OOQ0['Qualifier'];
if OOQO00OOQ0.OQQ000OOQ0[OQQO00OOQ0].O0O000OOQ0=OID_POLICY_QUALIFIER_CPS then begin
if O0QO00OOQ0.OO0Q0QOOQ0<>'CPSuri' then
raise EScError.Create(seWrongExtensionData);
OOQO00OOQ0.OQQ000OOQ0[OQQO00OOQ0].OOO000OOQ0:=O0QO00OOQ0.OCOOOQOOQ0;
end
else
if OOQO00OOQ0.OQQ000OOQ0[OQQO00OOQ0].O0O000OOQ0=OID_POLICY_QUALIFIER_UNOTICE then begin
OOQO00OOQ0.OQQ000OOQ0[OQQO00OOQ0].OQO000OOQ0:=O0QO00OOQ0['Organization'].OCOOOQOOQ0;
OOQO00OOQ0.OQQ000OOQ0[OQQO00OOQ0].OCO000OOQ0:=O0QO00OOQ0['ExplicitText'].OCOOOQOOQ0;
end
else
raise EScError.Create(seWrongExtensionData);
end;
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OQ0O00OOQ0.ToString:string;
var
OCQO00OOQ0:O0Q000OOQ0;
O0CO00OOQ0:string;
OCCQQOOOQ0,OOCO00OOQ0:integer;
begin
Result:='';
if OC0O00OOQ0=nil then
Exit;
for OCCQQOOOQ0:=0 to OC0O00OOQ0.OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+'; '#13#10;
OCQO00OOQ0:=OC0O00OOQ0[OCCQQOOOQ0];
Result:=Result+'['+IntToStr(OCCQQOOOQ0+1)+']Certificate Policy: '#13#10;
O0CO00OOQ0:=OOQOQQOOQ0(OCQO00OOQ0.OOQ000OOQ0);
if O0CO00OOQ0='' then
O0CO00OOQ0:=OCQO00OOQ0.OOQ000OOQ0;
Result:=Result+'Policy Identifier='+O0CO00OOQ0;
for OOCO00OOQ0:=0 to Length(OCQO00OOQ0.OQQ000OOQ0)-1 do begin
Result:=Result+'; '#13#10;
Result:=Result+'['+IntToStr(OCCQQOOOQ0+1)+','+IntToStr(OOCO00OOQ0+1)+']Policy Qualifier Info: '#13#10;
O0CO00OOQ0:=OOQOQQOOQ0(OCQO00OOQ0.OQQ000OOQ0[OOCO00OOQ0].O0O000OOQ0);
if O0CO00OOQ0='' then
O0CO00OOQ0:=OCQO00OOQ0.OQQ000OOQ0[OOCO00OOQ0].O0O000OOQ0;
Result:=Result+'Policy Qualifier Id='+O0CO00OOQ0+'; ';
Result:=Result+'Qualifier: ';
if OCQO00OOQ0.OQQ000OOQ0[OOCO00OOQ0].O0O000OOQ0=OID_POLICY_QUALIFIER_CPS then
Result:=Result+OCQO00OOQ0.OQQ000OOQ0[OOCO00OOQ0].OOO000OOQ0
else
if OCQO00OOQ0.OQQ000OOQ0[OOCO00OOQ0].O0O000OOQ0=OID_POLICY_QUALIFIER_UNOTICE then begin
if OCQO00OOQ0.OQQ000OOQ0[OOCO00OOQ0].OQO000OOQ0<>'' then
Result:=Result+'Organization='+OCQO00OOQ0.OQQ000OOQ0[OOCO00OOQ0].OQO000OOQ0+'; ';
Result:=Result+'Explicit Text='+OCQO00OOQ0.OQQ000OOQ0[OOCO00OOQ0].OCO000OOQ0;
end;
end;
end;
end;
constructor OCCO00OOQ0.Create;
begin
inherited Create;
O00QC0OOQ0:=O0C0OOOOQ0.Create;
OO0QC0OOQ0:=O0C0OOOOQ0.Create;
end;
constructor OCCO00OOQ0.Create(const OC0QC0OOQ0,O0OQC0OOQ0:string);
begin
inherited Create;
O00QC0OOQ0:=O0C0OOOOQ0.Create(OC0QC0OOQ0);
OO0QC0OOQ0:=O0C0OOOOQ0.Create(O0OQC0OOQ0);
end;
destructor OCCO00OOQ0.Destroy;
begin
O00QC0OOQ0.Free;
OO0QC0OOQ0.Free;
inherited;
end;
function OCCO00OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OCCO00OOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure OCCO00OOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OCCO00OOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
O00QC0OOQ0.OCQOO0QOQ0(OCCO00OOQ0(OO0COOOOQ0).O00QC0OOQ0);
OO0QC0OOQ0.OCQOO0QOQ0(OCCO00OOQ0(OO0COOOOQ0).OO0QC0OOQ0);
end;
function O0QQC0OOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OCCO00OOQ0;
end;
function O0QQC0OOQ0.OOQQC0OOQ0(OQQQC0OOQ0:integer):OCCO00OOQ0;
begin
Result:=TObject(OQQC00QOQ0[OQQQC0OOQ0])as OCCO00OOQ0;
end;
procedure O0QQC0OOQ0.OCQQC0OOQ0(O0CQC0OOQ0:integer;OOCQC0OOQ0:OCCO00OOQ0);
begin
if OOCQC0OOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[O0CQC0OOQ0]:=OOCQC0OOQ0;
end;
constructor OCCQC0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OCCQC0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OCCQC0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OCCQC0OOQ0.Destroy;
begin
O00CC0OOQ0.Free;
inherited;
end;
procedure OCCQC0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
OO0CC0OOQ0,OOOO00OOQ0:OOO0QCOOQ0;
OQ0CC0OOQ0:OCCO00OOQ0;
OO0CCOOOQ0:integer;
begin
if O00CC0OOQ0=nil then
O00CC0OOQ0:=O0QQC0OOQ0.Create
else
O00CC0OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OOO0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OO0CC0OOQ0:=O0OOO0OOQ0['PolicyMappings'];
for OO0CCOOOQ0:=0 to OO0CC0OOQ0.OC0Q0QOOQ0-1 do begin
OOOO00OOQ0:=OO0CC0OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0];
OQ0CC0OOQ0:=OCCO00OOQ0.Create(OOOO00OOQ0['IssuerDomainPolicy'].O0COOQOOQ0,OOOO00OOQ0['SubjectDomainPolicy'].O0COOQOOQ0);
O00CC0OOQ0.OOCQ00QOQ0(OQ0CC0OOQ0);
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OCCQC0OOQ0.ToString:string;
var
OC0CC0OOQ0:OCCO00OOQ0;
OCCQQOOOQ0:integer;
begin
Result:='';
if O00CC0OOQ0=nil then
Exit;
for OCCQQOOOQ0:=0 to O00CC0OOQ0.OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+'; '#13#10;
OC0CC0OOQ0:=O00CC0OOQ0[OCCQQOOOQ0];
Result:=Result+'Issuer Domain Policy='+OC0CC0OOQ0.OQOQC0OOQ0.OQCOOOOOQ0;
Result:=Result+', Subject Domain Policy='+OC0CC0OOQ0.OCOQC0OOQ0.OQCOOOOOQ0;
end;
end;
constructor OOOCC0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OOOCC0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OOOCC0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OOOCC0OOQ0.Destroy;
begin
OQOCC0OOQ0.Free;
inherited;
end;
procedure OOOCC0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
OCOCC0OOQ0:OOO0QCOOQ0;
begin
if OQOCC0OOQ0=nil then
OQOCC0OOQ0:=OCCQO0OOQ0.Create
else
OQOCC0OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OQO0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OCOCC0OOQ0:=O0OOO0OOQ0['GeneralNames'];
OQOCC0OOQ0.OOOCO0OOQ0(OCOCC0OOQ0);
finally
O0OOO0OOQ0.Free;
end;
end;
function OOOCC0OOQ0.ToString:string;
begin
if OQOCC0OOQ0=nil then
Result:=''
else
Result:=OQOCC0OOQ0.ToString;
end;
constructor OOQCC0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OOQCC0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OOQCC0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
constructor OQQCC0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OQQCC0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQQCC0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
constructor OCQCC0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OCQCC0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OCQCC0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OCQCC0OOQ0.Destroy;
begin
O0CCC0OOQ0.Free;
inherited;
end;
procedure OCQCC0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
OOCCC0OOQ0:OOO0QCOOQ0;
O0Q0COOOQ0:O0OQCOOOQ0;
OO0CCOOOQ0:integer;
begin
if O0CCC0OOQ0=nil then
O0CCC0OOQ0:=OC00COOOQ0.Create
else
O0CCC0OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OCO0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OOCCC0OOQ0:=O0OOO0OOQ0['Attributes'];
for OO0CCOOOQ0:=0 to OOCCC0OOQ0.OC0Q0QOOQ0-1 do begin
O0Q0COOOQ0:=O0OQCOOOQ0.Create;
O0CCC0OOQ0.OOCQ00QOQ0(O0Q0COOOQ0);
O0Q0COOOQ0.OQCQCOOOQ0(OOCCC0OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]);
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OCQCC0OOQ0.ToString:string;
var
OQCCC0OOQ0:O0OQCOOOQ0;
OCCQQOOOQ0,OOCO00OOQ0:integer;
begin
Result:='';
if O0CCC0OOQ0=nil then
Exit;
for OCCQQOOOQ0:=0 to O0CCC0OOQ0.OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+'; '#13#10;
OQCCC0OOQ0:=O0CCC0OOQ0[OCCQQOOOQ0];
Result:=Result+OQCCC0OOQ0.O000COOOQ0.OQCOOOOOQ0+': ';
for OOCO00OOQ0:=0 to OQCCC0OOQ0.OO00COOOQ0-1 do begin
if OOCO00OOQ0>0 then
Result:=Result+', ';
Result:=Result+OQCCC0OOQ0.OQ00COOOQ0[OOCO00OOQ0].O0CO0OOOQ0;
end;
end;
end;
constructor OCQ0C0OOQ0.Create;
begin
inherited Create;
O0C0C0OOQ0:=OCCQO0OOQ0.Create;
OQC0C0OOQ0:=OCCQO0OOQ0.Create;
end;
destructor OCQ0C0OOQ0.Destroy;
begin
O0C0C0OOQ0.Free;
OQC0C0OOQ0.Free;
inherited;
end;
function OCQ0C0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OCQ0C0OOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure OCQ0C0OOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OCQ0C0OOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
O0C0C0OOQ0.OQQQ00QOQ0(OCQ0C0OOQ0(OO0COOOOQ0).O0C0C0OOQ0);
OQC0C0OOQ0.OQQQ00QOQ0(OCQ0C0OOQ0(OO0COOOOQ0).OQC0C0OOQ0);
OOC0C0OOQ0:=OCQ0C0OOQ0(OO0COOOOQ0).OOC0C0OOQ0;
end;
class procedure OCQ0C0OOQ0.OCC0C0OOQ0(O00OC0OOQ0:OOO0QCOOQ0;out OO0OC0OOQ0:TScCRLReasons);
const
OQ0OC0OOQ0=$40;
OC0OC0OOQ0=$20;
O0OOC0OOQ0=$10;
OOOOC0OOQ0=$08;
OQOOC0OOQ0=$04;
OCOOC0OOQ0=$02;
O0QOC0OOQ0=$01;
OOQOC0OOQ0=$80;
var
OQQOC0OOQ0:TBytes;
begin
OO0OC0OOQ0:=[];
if not O00OC0OOQ0.OOOOOQOOQ0 then begin
SetLength(OQQOC0OOQ0,0);
OQQOC0OOQ0:=O00OC0OOQ0.OQOOOQOOQ0;
if Length(OQQOC0OOQ0)>0 then begin
if(OQQOC0OOQ0[0]and OQ0OC0OOQ0)>0 then
Include(OO0OC0OOQ0,O000C0OOQ0);
if(OQQOC0OOQ0[0]and OC0OC0OOQ0)>0 then
Include(OO0OC0OOQ0,OO00C0OOQ0);
if(OQQOC0OOQ0[0]and O0OOC0OOQ0)>0 then
Include(OO0OC0OOQ0,OQ00C0OOQ0);
if(OQQOC0OOQ0[0]and OOOOC0OOQ0)>0 then
Include(OO0OC0OOQ0,OC00C0OOQ0);
if(OQQOC0OOQ0[0]and OQOOC0OOQ0)>0 then
Include(OO0OC0OOQ0,O0O0C0OOQ0);
if(OQQOC0OOQ0[0]and OCOOC0OOQ0)>0 then
Include(OO0OC0OOQ0,OOO0C0OOQ0);
if(OQQOC0OOQ0[0]and O0QOC0OOQ0)>0 then
Include(OO0OC0OOQ0,OQO0C0OOQ0);
if(Length(OQQOC0OOQ0)>1)and((OQQOC0OOQ0[1]and OOQOC0OOQ0)>0)then
Include(OO0OC0OOQ0,OCO0C0OOQ0);
end;
end;
end;
class function OCQ0C0OOQ0.OCQOC0OOQ0(const O0COC0OOQ0:TScCRLReasons):string;
var
OOCOC0OOQ0:OQQ0C0OOQ0;
begin
Result:='';
for OOCOC0OOQ0:=Low(OQQ0C0OOQ0)to High(OQQ0C0OOQ0)do begin
if OOCOC0OOQ0 in O0COC0OOQ0 then begin
if Result<>'' then
Result:=Result+', ';
Result:=Result+O0OQ0C0OQ0[OOCOC0OOQ0];
end;
end;
end;
function OC0QQ0OOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OCQ0C0OOQ0;
end;
function OC0QQ0OOQ0.O0OQQ0OOQ0(OOOQQ0OOQ0:integer):OCQ0C0OOQ0;
begin
Result:=TObject(OQQC00QOQ0[OOOQQ0OOQ0])as OCQ0C0OOQ0;
end;
procedure OC0QQ0OOQ0.OQOQQ0OOQ0(OCOQQ0OOQ0:integer;O0QQQ0OOQ0:OCQ0C0OOQ0);
begin
if O0QQQ0OOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[OCOQQ0OOQ0]:=O0QQQ0OOQ0;
end;
constructor OQQQQ0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OQQQQ0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQQQQ0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OQQQQ0OOQ0.Destroy;
begin
OCQQQ0OOQ0.Free;
inherited;
end;
procedure OQQQQ0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
O0CQQ0OOQ0:OOO0QCOOQ0;
OOCQQ0OOQ0,OQCQQ0OOQ0,OCCQQ0OOQ0:OOO0QCOOQ0;
O00CQ0OOQ0:OCQ0C0OOQ0;
OQOCO0OOQ0:OO0QO0OOQ0;
O0Q0QOOOQ0:O0C0COOOQ0;
OO0CCOOOQ0:integer;
begin
if OCQQQ0OOQ0=nil then
OCQQQ0OOQ0:=OC0QQ0OOQ0.Create
else
OCQQQ0OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(O0Q0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
O0CQQ0OOQ0:=O0OOO0OOQ0['CRLDistributionPoints'];
for OO0CCOOOQ0:=0 to O0CQQ0OOQ0.OC0Q0QOOQ0-1 do begin
O00CQ0OOQ0:=OCQ0C0OOQ0.Create;
OCQQQ0OOQ0.OOCQ00QOQ0(O00CQ0OOQ0);
OOCQQ0OOQ0:=O0CQQ0OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['DistributionPoint'];
if not OOCQQ0OOQ0.OOOOOQOOQ0 then begin
if OOCQQ0OOQ0.OO0Q0QOOQ0='FullName' then
O00CQ0OOQ0.O00QQ0OOQ0.OOOCO0OOQ0(OOCQQ0OOQ0)
else
if OOCQQ0OOQ0.OO0Q0QOOQ0='NameRelativeToCRLIssuer' then begin
OQOCO0OOQ0:=OO0QO0OOQ0.Create;
O00CQ0OOQ0.O00QQ0OOQ0.OOCQ00QOQ0(OQOCO0OOQ0);
OQOCO0OOQ0.OQ0QO0OOQ0:='Relative Name';
O0Q0QOOOQ0:=O0C0COOOQ0.Create;
try
O0Q0QOOOQ0.O00QQOOOQ0(OOCQQ0OOQ0);
OQOCO0OOQ0.OC0QO0OOQ0:=O0Q0QOOOQ0.ToString;
finally
O0Q0QOOOQ0.Free;
end;
end;
end;
OQCQQ0OOQ0:=O0CQQ0OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['Reasons'];
OCQ0C0OOQ0.OCC0C0OOQ0(OQCQQ0OOQ0,O00CQ0OOQ0.OOC0C0OOQ0);
OCCQQ0OOQ0:=O0CQQ0OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['CRLIssuer'];
O00CQ0OOQ0.OQ0QQ0OOQ0.OOOCO0OOQ0(OCCQQ0OOQ0);
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OQQQQ0OOQ0.ToString:string;
var
OO0CQ0OOQ0:OCQ0C0OOQ0;
OQ0CQ0OOQ0:string;
OCCQQOOOQ0:integer;
begin
Result:='';
if OCQQQ0OOQ0=nil then
Exit;
for OCCQQOOOQ0:=0 to OCQQQ0OOQ0.OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+'; '#13#10;
OO0CQ0OOQ0:=OCQQQ0OOQ0[OCCQQOOOQ0];
Result:=Result+'['+IntToStr(OCCQQOOOQ0+1)+']CRL Distribution Point '#13#10;
OQ0CQ0OOQ0:=OO0CQ0OOQ0.O00QQ0OOQ0.ToString;
if OQ0CQ0OOQ0<>'' then
Result:=Result+'Distribution Point Name: '#13#10+OQ0CQ0OOQ0;
OQ0CQ0OOQ0:=OCQ0C0OOQ0.OCQOC0OOQ0(OO0CQ0OOQ0.OOC0C0OOQ0);
if OQ0CQ0OOQ0<>'' then
Result:=Result+'; '#13#10'CRL Reasons='+OQ0CQ0OOQ0;
OQ0CQ0OOQ0:=OO0CQ0OOQ0.OQ0QQ0OOQ0.ToString;
if OQ0CQ0OOQ0<>'' then
Result:=Result+'; '#13#10'CRL Issuer: '#13#10+OQ0CQ0OOQ0;
end;
end;
constructor O0OCQ0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function O0OCQ0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=O0OCQ0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
constructor OOOCQ0OOQ0.Create;
begin
inherited Create;
OQOCQ0OOQ0:=O0C0OOOOQ0.Create;
OCOCQ0OOQ0:=OO0QO0OOQ0.Create;
end;
destructor OOOCQ0OOQ0.Destroy;
begin
OQOCQ0OOQ0.Free;
OCOCQ0OOQ0.Free;
inherited;
end;
function OOOCQ0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OOOCQ0OOQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure OOOCQ0OOQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OOOCQ0OOQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
OQOCQ0OOQ0.OCQOO0QOQ0(OOOCQ0OOQ0(OO0COOOOQ0).OQOCQ0OOQ0);
OCOCQ0OOQ0.OCQOO0QOQ0(OOOCQ0OOQ0(OO0COOOOQ0).OCOCQ0OOQ0);
end;
function O0CCQ0OOQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OOOCQ0OOQ0;
end;
function O0CCQ0OOQ0.OOCCQ0OOQ0(OQCCQ0OOQ0:integer):OOOCQ0OOQ0;
begin
Result:=TObject(OQQC00QOQ0[OQCCQ0OOQ0])as OOOCQ0OOQ0;
end;
procedure O0CCQ0OOQ0.OCCCQ0OOQ0(O000Q0OOQ0:integer;OO00Q0OOQ0:OOOCQ0OOQ0);
begin
if OO00Q0OOQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[O000Q0OOQ0]:=OO00Q0OOQ0;
end;
constructor OC00Q0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OC00Q0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OC00Q0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OC00Q0OOQ0.Destroy;
begin
O0O0Q0OOQ0.Free;
inherited;
end;
procedure OC00Q0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
OOO0Q0OOQ0,OQO0Q0OOQ0:OOO0QCOOQ0;
OCO0Q0OOQ0:OOOCQ0OOQ0;
OO0CCOOOQ0:integer;
begin
if O0O0Q0OOQ0=nil then
O0O0Q0OOQ0:=O0CCQ0OOQ0.Create
else
O0O0Q0OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OOQ0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OOO0Q0OOQ0:=O0OOO0OOQ0['AuthorityInfoAccess'];
for OO0CCOOOQ0:=0 to OOO0Q0OOQ0.OC0Q0QOOQ0-1 do begin
OCO0Q0OOQ0:=OOOCQ0OOQ0.Create;
O0O0Q0OOQ0.OOCQ00QOQ0(OCO0Q0OOQ0);
OQO0Q0OOQ0:=OOO0Q0OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['AccessDescription'];
OCO0Q0OOQ0.OQQCQ0OOQ0.OOCOOOOOQ0:=OQO0Q0OOQ0['AccessMethod'].O0COOQOOQ0;
OCO0Q0OOQ0.OCQCQ0OOQ0.OCOQO0OOQ0(OQO0Q0OOQ0['AccessLocation']);
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OC00Q0OOQ0.ToString:string;
var
O0Q0Q0OOQ0:OOOCQ0OOQ0;
OCCQQOOOQ0:integer;
begin
Result:='';
if O0O0Q0OOQ0=nil then
Exit;
for OCCQQOOOQ0:=0 to O0O0Q0OOQ0.OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+'; '#13#10;
O0Q0Q0OOQ0:=O0O0Q0OOQ0[OCCQQOOOQ0];
Result:=Result+'['+IntToStr(OCCQQOOOQ0+1)+']Authority Info Access '#13#10;
Result:=Result+'Access Method='+O0Q0Q0OOQ0.OQQCQ0OOQ0.OQCOOOOOQ0;
Result:=Result+' ('+O0Q0Q0OOQ0.OQQCQ0OOQ0.OOCOOOOOQ0+'); '#13#10;
Result:=Result+'Alternative Name: '+O0Q0Q0OOQ0.OCQCQ0OOQ0.ToString;
end;
end;
constructor OQQ0Q0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OQQ0Q0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQQ0Q0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OQQ0Q0OOQ0.Destroy;
begin
OCQ0Q0OOQ0.Free;
inherited;
end;
procedure OQQ0Q0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
O0C0Q0OOQ0,OQO0Q0OOQ0:OOO0QCOOQ0;
OOC0Q0OOQ0:OOOCQ0OOQ0;
OO0CCOOOQ0:integer;
begin
if OCQ0Q0OOQ0=nil then
OCQ0Q0OOQ0:=O0CCQ0OOQ0.Create
else
OCQ0Q0OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OQQ0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
O0C0Q0OOQ0:=O0OOO0OOQ0['SubjectInfoAccess'];
for OO0CCOOOQ0:=0 to O0C0Q0OOQ0.OC0Q0QOOQ0-1 do begin
OOC0Q0OOQ0:=OOOCQ0OOQ0.Create;
OCQ0Q0OOQ0.OOCQ00QOQ0(OOC0Q0OOQ0);
OQO0Q0OOQ0:=O0C0Q0OOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0]['AccessDescription'];
OOC0Q0OOQ0.OQQCQ0OOQ0.OOCOOOOOQ0:=OQO0Q0OOQ0['AccessMethod'].O0COOQOOQ0;
OOC0Q0OOQ0.OCQCQ0OOQ0.OCOQO0OOQ0(OQO0Q0OOQ0['AccessLocation']);
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OQQ0Q0OOQ0.ToString:string;
var
OQC0Q0OOQ0:OOOCQ0OOQ0;
OCCQQOOOQ0:integer;
begin
Result:='';
if OCQ0Q0OOQ0=nil then
Exit;
for OCCQQOOOQ0:=0 to OCQ0Q0OOQ0.OOQC00QOQ0-1 do begin
if OCCQQOOOQ0>0 then
Result:=Result+'; '#13#10;
OQC0Q0OOQ0:=OCQ0Q0OOQ0[OCCQQOOOQ0];
Result:=Result+'['+IntToStr(OCCQQOOOQ0+1)+']Subject Info Access '#13#10;
Result:=Result+'Access Method='+OQC0Q0OOQ0.OQQCQ0OOQ0.OQCOOOOOQ0;
Result:=Result+' ('+OQC0Q0OOQ0.OQQCQ0OOQ0.OOCOOOOOQ0+'); '#13#10;
Result:=Result+'Alternative Name: '+OQC0Q0OOQ0.OCQCQ0OOQ0.ToString;
end;
end;
constructor O00OQ0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function O00OQ0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=O00OQ0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
procedure O00OQ0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
begin
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OCQ0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OO0OQ0OOQ0:=O0OOO0OOQ0['CRLNumber'].OCOOOQOOQ0;
finally
O0OOO0OOQ0.Free;
end;
end;
function O00OQ0OOQ0.ToString:string;
begin
Result:='CRL Number: '+OO0OQ0OOQ0;
end;
constructor OC0OQ0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OC0OQ0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OC0OQ0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
procedure OC0OQ0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
begin
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OCQ0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
O0OOQ0OOQ0:=O0OOO0OOQ0['CRLNumber'].OCOOOQOOQ0;
finally
O0OOO0OOQ0.Free;
end;
end;
function OC0OQ0OOQ0.ToString:string;
begin
Result:='Base CRL Number: '+O0OOQ0OOQ0;
end;
constructor OQOOQ0OOQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OQOOQ0OOQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQOOQ0OOQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OQOOQ0OOQ0.Destroy;
begin
OCOOQ0OOQ0.Free;
inherited;
end;
procedure OQOOQ0OOQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
OOCQQ0OOQ0,OOCOQ0OOQ0:OOO0QCOOQ0;
OQOCO0OOQ0:OO0QO0OOQ0;
O0Q0QOOOQ0:O0C0COOOQ0;
begin
if OCOOQ0OOQ0=nil then
OCOOQ0OOQ0:=OCCQO0OOQ0.Create
else
OCOOQ0OOQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(O0C0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OOCQQ0OOQ0:=O0OOO0OOQ0['DistributionPoint'];
if not OOCQQ0OOQ0.OOOOOQOOQ0 then begin
if OOCQQ0OOQ0.OO0Q0QOOQ0='FullName' then
OCOOQ0OOQ0.OOOCO0OOQ0(OOCQQ0OOQ0)
else
if OOCQQ0OOQ0.OO0Q0QOOQ0='NameRelativeToCRLIssuer' then begin
OQOCO0OOQ0:=OO0QO0OOQ0.Create;
OCOOQ0OOQ0.OOCQ00QOQ0(OQOCO0OOQ0);
OQOCO0OOQ0.OQ0QO0OOQ0:='Relative Name';
O0Q0QOOOQ0:=O0C0COOOQ0.Create;
try
O0Q0QOOOQ0.O00QQOOOQ0(OOCQQ0OOQ0);
OQOCO0OOQ0.OC0QO0OOQ0:=O0Q0QOOOQ0.ToString;
finally
O0Q0QOOOQ0.Free;
end;
end;
end;
OOCOQ0OOQ0:=O0OOO0OOQ0['OnlySomeReasons'];
OCQ0C0OOQ0.OCC0C0OOQ0(OOCOQ0OOQ0,O0QOQ0OOQ0);
OOQOQ0OOQ0:=O0OOO0OOQ0['IndirectCRL'].OOQOOQOOQ0;
OQQOQ0OOQ0:=O0OOO0OOQ0['OnlyContainsUserCerts'].OOQOOQOOQ0;
OCQOQ0OOQ0:=O0OOO0OOQ0['OnlyContainsCACerts'].OOQOOQOOQ0;
O0COQ0OOQ0:=O0OOO0OOQ0['OnlyContainsAttributeCerts'].OOQOOQOOQ0;
finally
O0OOO0OOQ0.Free;
end;
end;
function OQOOQ0OOQ0.ToString:string;
var
OQ0CQ0OOQ0:string;
begin
Result:='';
if OCOOQ0OOQ0=nil then
Exit;
Result:='Issuing CRL Distribution Point '#13#10;
OQ0CQ0OOQ0:=OCOOQ0OOQ0.ToString;
if OQ0CQ0OOQ0<>'' then
Result:=Result+'Distribution Point Name: '#13#10+OQ0CQ0OOQ0+#13#10;
Result:=Result+'Only Contains User Certs='+BoolToStr(OQQOQ0OOQ0,True)+'; '#13#10;
Result:=Result+'Only Contains CA Certs='+BoolToStr(OCQOQ0OOQ0,True)+'; '#13#10;
OQ0CQ0OOQ0:=OCQ0C0OOQ0.OCQOC0OOQ0(O0QOQ0OOQ0);
if OQ0CQ0OOQ0<>'' then
Result:=Result+'Only Some Reasons='+OQ0CQ0OOQ0+'; '#13#10;
Result:=Result+'Indirect CRL='+BoolToStr(OOQOQ0OOQ0,True)+'; '#13#10;
Result:=Result+'Only Contains Attribute Certs='+BoolToStr(O0COQ0OOQ0,True);
end;
constructor O0OQOC0OQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function O0OQOC0OQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=O0OQOC0OQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
procedure O0OQOC0OQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
begin
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OOC0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
case O0OOO0OOQ0['CRLReason'].OQQOOQOOQ0 of
1:
OOOQOC0OQ0:=O000C0OOQ0;
2:
OOOQOC0OQ0:=OO00C0OOQ0;
3:
OOOQOC0OQ0:=OQ00C0OOQ0;
4:
OOOQOC0OQ0:=OC00C0OOQ0;
5:
OOOQOC0OQ0:=O0O0C0OOQ0;
6:
OOOQOC0OQ0:=OOO0C0OOQ0;
8:
OOOQOC0OQ0:=O0Q0C0OOQ0;
9:
OOOQOC0OQ0:=OQO0C0OOQ0;
10:
OOOQOC0OQ0:=OCO0C0OOQ0;
else
OOOQOC0OQ0:=OOQ0C0OOQ0;
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function O0OQOC0OQ0.ToString:string;
begin
Result:='CRL Reason: '+O0OQ0C0OQ0[OOOQOC0OQ0];
end;
constructor OCOQOC0OQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OCOQOC0OQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OCOQOC0OQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
procedure OCOQOC0OQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
begin
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OQC0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
O0QQOC0OQ0:=O0OOO0OOQ0['InvalidityDate'].OOCOOQOOQ0;
finally
O0OOO0OOQ0.Free;
end;
end;
function OCOQOC0OQ0.ToString:string;
begin
Result:='Invalidity Date: '+DateTimeToStr(O0QQOC0OQ0);
end;
constructor OQQQOC0OQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OQQQOC0OQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQQQOC0OQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OQQQOC0OQ0.Destroy;
begin
OCQQOC0OQ0.Free;
inherited;
end;
procedure OQQQOC0OQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
begin
if OCQQOC0OQ0=nil then
OCQQOC0OQ0:=OCCQO0OOQ0.Create
else
OCQQOC0OQ0.OCCQ00QOQ0;
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(OCC0CCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OCQQOC0OQ0.OOOCO0OOQ0(O0OOO0OOQ0['CertificateIssuer']);
finally
O0OOO0OOQ0.Free;
end;
end;
function OQQQOC0OQ0.ToString:string;
begin
Result:='';
if OCQQOC0OQ0=nil then
Exit;
Result:='Certificate Issuer: '#13#10+OCQQOC0OQ0.ToString;
end;
function OOCQOC0OQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OOCQOC0OQ0.Create;
Result.OCQOO0QOQ0(Self);
end;
procedure OOCQOC0OQ0.OCQOO0QOQ0(OO0COOOOQ0:OQOOO0QOQ0);
begin
if(OO0COOOOQ0=nil)or not IsClass(OO0COOOOQ0,OOCQOC0OQ0)then
OCOOO0QOQ0(OO0COOOOQ0);
OQCQOC0OQ0:=OOCQOC0OQ0(OO0COOOOQ0).OQCQOC0OQ0;
SetLength(OCCQOC0OQ0,Length(OOCQOC0OQ0(OO0COOOOQ0).OCCQOC0OQ0));
if Length(OCCQOC0OQ0)>0 then
Move(OOCQOC0OQ0(OO0COOOOQ0).OCCQOC0OQ0[0],OCCQOC0OQ0[0],Length(OCCQOC0OQ0));
O00COC0OQ0:=OOCQOC0OQ0(OO0COOOOQ0).O00COC0OQ0;
OO0COC0OQ0:=OOCQOC0OQ0(OO0COOOOQ0).OO0COC0OQ0;
OQ0COC0OQ0:=OOCQOC0OQ0(OO0COOOOQ0).OQ0COC0OQ0;
SetLength(OC0COC0OQ0,Length(OOCQOC0OQ0(OO0COOOOQ0).OC0COC0OQ0));
if Length(OC0COC0OQ0)>0 then
Move(OOCQOC0OQ0(OO0COOOOQ0).OC0COC0OQ0[0],OC0COC0OQ0[0],Length(OC0COC0OQ0));
end;
procedure OOCQOC0OQ0.O0OCOC0OQ0(const OOOCOC0OQ0:TBytes;OQOCOC0OQ0:integer);
var
OCOCOC0OQ0:integer;
O0QCOC0OQ0:Int64;
begin
OQCQOC0OQ0:=OOOCOC0OQ0[OQOCOC0OQ0];
if OQCQOC0OQ0=0 then begin
if(OQOCOC0OQ0+47)>Length(OOOCOC0OQ0)then
raise EScError.Create(seWrongExtensionData);
SetLength(OCCQOC0OQ0,32);
Move(OOOCOC0OQ0[OQOCOC0OQ0+1],OCCQOC0OQ0[0],32);
Inc(OQOCOC0OQ0,33);
O0QCOC0OQ0:=GetInt64BE(OOOCOC0OQ0,OQOCOC0OQ0);
O00COC0OQ0:=(O0QCOC0OQ0/MSecsPerDay)+UnixDateDelta+OC00OCOOQ0;
Inc(OQOCOC0OQ0,8);
OCOCOC0OQ0:=OOOCOC0OQ0[OQOCOC0OQ0]shl 8+OOOCOC0OQ0[OQOCOC0OQ0+1];
Inc(OQOCOC0OQ0,2);
if(OQOCOC0OQ0+OCOCOC0OQ0)>Length(OOOCOC0OQ0)then
raise EScError.Create(seWrongExtensionData);
Inc(OQOCOC0OQ0,OCOCOC0OQ0);
case OOOCOC0OQ0[OQOCOC0OQ0]of
0:
OO0COC0OQ0:=OQQ0COQOQ0;
1:
OO0COC0OQ0:=O00OCOQOQ0;
2:
OO0COC0OQ0:=OCQ0COQOQ0;
3:
OO0COC0OQ0:=OQC0COQOQ0;
4:
OO0COC0OQ0:=O0C0COQOQ0;
5:
OO0COC0OQ0:=OCC0COQOQ0;
6:
OO0COC0OQ0:=OOC0COQOQ0;
else
OO0COC0OQ0:=OQQ0COQOQ0;
end;
case OOOCOC0OQ0[OQOCOC0OQ0+1]of
1:
OQ0COC0OQ0:=OOOQQOQOQ0;
2:
OQ0COC0OQ0:=O0OQQOQOQ0;
3:
OQ0COC0OQ0:=OQOQQOQOQ0;
else
OQ0COC0OQ0:=OOOQQOQOQ0;
end;
Inc(OQOCOC0OQ0,2);
OCOCOC0OQ0:=OOOCOC0OQ0[OQOCOC0OQ0]shl 8+OOOCOC0OQ0[OQOCOC0OQ0+1];
Inc(OQOCOC0OQ0,2);
if(OCOCOC0OQ0=0)or((OQOCOC0OQ0+OCOCOC0OQ0)>Length(OOOCOC0OQ0))then
raise EScError.Create(seWrongExtensionData);
SetLength(OC0COC0OQ0,OCOCOC0OQ0);
Move(OOOCOC0OQ0[OQOCOC0OQ0],OC0COC0OQ0[0],OCOCOC0OQ0);
end;
end;
function OOCQOC0OQ0.ToString:string;
begin
Result:='v'+IntToStr(OQCQOC0OQ0+1)+#13#10;
Result:=Result+OQ0COCOOQ0(OCCQOC0OQ0)+#13#10;
Result:=Result+DateTimeToStr(O00COC0OQ0)+#13#10;
Result:=Result+OOOQ0C0OQ0.OC0O0C0OQ0(OO0COC0OQ0)+#13#10;
Result:=Result+OOOQ0C0OQ0.OCC00C0OQ0(OQ0COC0OQ0)+#13#10;
Result:=Result+OQ0COCOOQ0(OC0COC0OQ0)+#13#10;
end;
function OCCCOC0OQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OOCQOC0OQ0;
end;
function OCCCOC0OQ0.O000OC0OQ0(OO00OC0OQ0:integer):OOCQOC0OQ0;
begin
Result:=TObject(OQQC00QOQ0[OO00OC0OQ0])as OOCQOC0OQ0;
end;
procedure OCCCOC0OQ0.OQ00OC0OQ0(OC00OC0OQ0:integer;O0O0OC0OQ0:OOCQOC0OQ0);
begin
if O0O0OC0OQ0=nil then
raise EScError.Create(seInvalidInputArgs);
OQQC00QOQ0[OC00OC0OQ0]:=O0O0OC0OQ0;
end;
function OCCCOC0OQ0.ToString:string;
var
OCCQQOOOQ0:integer;
begin
Result:='';
for OCCQQOOOQ0:=0 to OOQC00QOQ0-1 do
Result:=Result+O000OC0OQ0(OCCQQOOOQ0).ToString+#13#10;
end;
constructor OQO0OC0OQ0.Create(const O0Q0O0OOQ0:string;OOQ0O0OOQ0:boolean;const OQQ0O0OOQ0:TBytes);
begin
inherited;
end;
function OQO0OC0OQ0.OQQOO0QOQ0:OQOOO0QOQ0;
begin
Result:=OQO0OC0OQ0.Create(OQ00O0OOQ0.OOCOOOOOQ0,OC00O0OOQ0,O0O0O0OOQ0);
end;
destructor OQO0OC0OQ0.Destroy;
begin
OCO0OC0OQ0.Free;
inherited;
end;
procedure OQO0OC0OQ0.OOO0O0OOQ0(const OQO0O0OOQ0:TBytes);
var
O0OOO0OOQ0:OQOCCQOOQ0;
OOOCOC0OQ0:TBytes;
OQOCOC0OQ0,OCOCOC0OQ0:integer;
O0Q0OC0OQ0:OOCQOC0OQ0;
begin
if OCO0OC0OQ0=nil then
OCO0OC0OQ0:=OCCCOC0OQ0.Create
else
OCO0OC0OQ0.OCCQ00QOQ0;
SetLength(OOOCOC0OQ0,0);
O0OOO0OOQ0:=OQOCCQOOQ0.Create;
try
if not O0OOO0OOQ0.OOO0QQOOQ0(O00OCCOOQ0,OQO0O0OOQ0)then
raise EScError.Create(seWrongExtensionData);
OOOCOC0OQ0:=O0OOO0OOQ0.OQQ0QQOOQ0.OQOOOQOOQ0;
if Length(OOOCOC0OQ0)<2 then
raise EScError.Create(seWrongExtensionData);
OCOCOC0OQ0:=OOOCOC0OQ0[0]shl 8+OOOCOC0OQ0[1];
if(OCOCOC0OQ0<2)or((OCOCOC0OQ0+2)<>Length(OOOCOC0OQ0))then
raise EScError.Create(seWrongExtensionData);
OQOCOC0OQ0:=2;
while(OQOCOC0OQ0+1)<Length(OOOCOC0OQ0)do begin
OCOCOC0OQ0:=OOOCOC0OQ0[OQOCOC0OQ0]shl 8+OOOCOC0OQ0[OQOCOC0OQ0+1];
Inc(OQOCOC0OQ0,2);
if(OCOCOC0OQ0<1)or((OQOCOC0OQ0+OCOCOC0OQ0)>Length(OOOCOC0OQ0))then
raise EScError.Create(seWrongExtensionData);
O0Q0OC0OQ0:=OOCQOC0OQ0.Create;
OCO0OC0OQ0.OOCQ00QOQ0(O0Q0OC0OQ0);
O0Q0OC0OQ0.O0OCOC0OQ0(OOOCOC0OQ0,OQOCOC0OQ0);
Inc(OQOCOC0OQ0,OCOCOC0OQ0);
end;
finally
O0OOO0OOQ0.Free;
end;
end;
function OQO0OC0OQ0.ToString:string;
begin
if OCO0OC0OQ0=nil then
Result:=''
else
Result:=OCO0OC0OQ0.ToString;
end;
function OQQ0OC0OQ0.OCOQ00QOQ0:O0COO0QOQ0;
begin
Result:=OO00O0OOQ0;
end;
procedure OQQ0OC0OQ0.O00OOC0OQ0(OO0C0OOOQ0:OOO0QCOOQ0);
var
OO0OOC0OQ0:OOO0QCOOQ0;
OQ0OOC0OQ0:OO00O0OOQ0;
OC0QQOOOQ0:string;
OQO0O0OOQ0:TBytes;
OC0OOC0OQ0:boolean;
OO0CCOOOQ0:integer;
begin
OCCQ00QOQ0;
SetLength(OQO0O0OOQ0,0);
for OO0CCOOOQ0:=0 to OO0C0OOOQ0.OC0Q0QOOQ0-1 do begin
OO0OOC0OQ0:=OO0C0OOOQ0.OQ0Q0QOOQ0[OO0CCOOOQ0];
OC0QQOOOQ0:=OO0OOC0OQ0['ExtnID'].O0COOQOOQ0;
OC0OOC0OQ0:=OO0OOC0OQ0['Critical'].OOQOOQOOQ0;
OQO0O0OOQ0:=OO0OOC0OQ0['ExtnValue'].OQOOOQOOQ0;
OQ0OOC0OQ0:=nil;
try
if(OC0QQOOOQ0=OID_CE_BASIC_CONSTRAINTS)or(OC0QQOOOQ0=OID_CE_BASIC_CONSTRAINTS2)then
OQ0OOC0OQ0:=OCC0O0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_KEY_USAGE then
OQ0OOC0OQ0:=O0OQ00OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_EXTENDED_KEY_USAGE then
OQ0OOC0OQ0:=OC0C00OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_SUBJECT_KEY_IDENTIFIER then
OQ0OOC0OQ0:=OCOC00OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if(OC0QQOOOQ0=OID_CE_AUTHORITY_KEY_IDENTIFIER)or(OC0QQOOOQ0=OID_CE_AUTHORITY_KEY_IDENTIFIER2)then
OQ0OOC0OQ0:=OQQC00OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_SUBJECT_ALTERNATIVE_NAME then
OQ0OOC0OQ0:=OOQCC0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_ISSUER_ALTERNATIVE_NAME then
OQ0OOC0OQ0:=OQQCC0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_SUBJECT_DIRECTORY_ATTRIBUTES then
OQ0OOC0OQ0:=OCQCC0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_CERTIFICATE_POLICIES then
OQ0OOC0OQ0:=OQ0O00OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_POLICY_MAPPINGS then
OQ0OOC0OQ0:=OCCQC0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_CRL_DISTRIBUTION_POINTS then
OQ0OOC0OQ0:=OQQQQ0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_FRESHEST_CRL_POINTS then
OQ0OOC0OQ0:=O0OCQ0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_PE_AUTHORITY_INFO_ACCESS then
OQ0OOC0OQ0:=OC00Q0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_PE_SUBJECT_INFO_ACCESS then
OQ0OOC0OQ0:=OQQ0Q0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_CRL_NUMBER then
OQ0OOC0OQ0:=O00OQ0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_DELTA_CRL_INDICATOR then
OQ0OOC0OQ0:=OC0OQ0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_ISSUING_DISTRIBUTION_POINT then
OQ0OOC0OQ0:=OQOOQ0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_CRL_REASONS then
OQ0OOC0OQ0:=O0OQOC0OQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_CRL_INVALIDITY_DATE then
OQ0OOC0OQ0:=OCOQOC0OQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_CE_CRL_CERTIFICATE_ISSUER then
OQ0OOC0OQ0:=OQQQOC0OQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
if OC0QQOOOQ0=OID_SIGNED_CERTIFICATE_TIMESTAMP_LIST then
OQ0OOC0OQ0:=OQO0OC0OQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0)
else
OQ0OOC0OQ0:=OO00O0OOQ0.Create(OC0QQOOOQ0,OC0OOC0OQ0,OQO0O0OOQ0);
OOCQ00QOQ0(OQ0OOC0OQ0);
except
OQ0OOC0OQ0.Free;
raise;
end;
end;
end;
function OQQ0OC0OQ0.O0OOOC0OQ0(OOOOOC0OQ0:O000O0OOQ0):OO00O0OOQ0;
var
OQOOOC0OQ0:integer;
begin
for OQOOOC0OQ0:=0 to OOQC00QOQ0-1 do begin
Result:=TObject(OQQC00QOQ0[OQOOOC0OQ0])as OO00O0OOQ0;
if Result.ClassType=OOOOOC0OQ0 then
Exit;
end;
Result:=nil;
end;
function OQQ0OC0OQ0.OCQ0OC0OQ0(O0C0OC0OQ0:integer):OO00O0OOQ0;
begin
Result:=TObject(OQQC00QOQ0[O0C0OC0OQ0])as OO00O0OOQ0;
end;
procedure OQQ0OC0OQ0.OOC0OC0OQ0(OQC0OC0OQ0:integer;OCC0OC0OQ0:OO00O0OOQ0);
begin
OQQC00QOQ0[OQC0OC0OQ0]:=OCC0OC0OQ0;
end;
class procedure O0QOOC0OQ0.OOQOOC0OQ0(OQQOOC0OQ0:OQOQ0OOOQ0;OO0C0OOOQ0:OOO0QCOOQ0);
begin
OQQOOC0OQ0.O00C0OOOQ0(OO0C0OOOQ0);
end;
class procedure O0QOOC0OQ0.OOQOOC0OQ0(OQQOOC0OQ0:OOOCQOOOQ0;OO0C0OOOQ0:OOO0QCOOQ0);
begin
OQQOOC0OQ0.OQO0QOOOQ0(OO0C0OOOQ0);
end;
class procedure O0QOOC0OQ0.OOQOOC0OQ0(OQQOOC0OQ0:OC00COOOQ0;OO0C0OOOQ0:OOO0QCOOQ0);
begin
OQQOOC0OQ0.OCO0COOOQ0(OO0C0OOOQ0);
end;
class procedure O0QOOC0OQ0.OOQOOC0OQ0(OQQOOC0OQ0:OQQ0OC0OQ0;OO0C0OOOQ0:OOO0QCOOQ0);
begin
OQQOOC0OQ0.O00OOC0OQ0(OO0C0OOOQ0);
end;
class procedure O0QOOC0OQ0.OCQOOC0OQ0(O0COOC0OQ0:O0C0OOOOQ0;OOCOOC0OQ0:TNotifyEvent);
begin
O0COOC0OQ0.OCC0OOOOQ0:=OOCOOC0OQ0;
end;
class procedure O0QOOC0OQ0.OQCOOC0OQ0(OCCOOC0OQ0:O0C0OOOOQ0;O00Q0C0OQ0:TNotifyEvent);
begin
OCCOOC0OQ0.O00OOOOOQ0:=O00Q0C0OQ0;
end;
class procedure O0QOOC0OQ0.OO0Q0C0OQ0(OQ0Q0C0OQ0:O0C0OOOOQ0;OOQOOOOOQ0:boolean);
begin
OQ0Q0C0OQ0.O0QOOOOOQ0(OOQOOOOOQ0);
end;
class procedure O0QOOC0OQ0.OO0Q0C0OQ0(OC0Q0C0OQ0:OQOQ0OOOQ0;OOQOOOOOQ0:boolean);
begin
OC0Q0C0OQ0.OQCQ0OOOQ0(OOQOOOOOQ0);
end;
end.
