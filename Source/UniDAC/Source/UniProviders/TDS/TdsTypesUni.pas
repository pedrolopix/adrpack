//////////////////////////////////////////////////
//  SQL Server Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  Access in Direct mode
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsTypesUni;
interface
uses
SysUtils,CRTypes,MemData,
{$IFNDEF UNIDACPRO}
TdsConsts;
{$ELSE}
TdsConstsUni;
{$ENDIF}
type
O0Q0CQCOQ0=^OOQ0CQCOQ0;
OOQ0CQCOQ0=packed record
OQQ0CQCOQ0:Cardinal;
OCQ0CQCOQ0:Cardinal;
end;
O0C0CQCOQ0=^OOC0CQCOQ0;
OOC0CQCOQ0=packed record
OQC0CQCOQ0:Cardinal;
end;
OCC0CQCOQ0=^O00OCQCOQ0;
O00OCQCOQ0=packed record
OO0OCQCOQ0:Integer;
OQ0OCQCOQ0:Integer;
end;
OC0OCQCOQ0=packed record
O0OOCQCOQ0:array[0..7]of Byte;
end;
OOOOCQCOQ0=packed record
OQOOCQCOQ0:array[0..9]of Byte;
end;
OCOOCQCOQ0=^O0QOCQCOQ0;
O0QOCQCOQ0=packed record
OOQOCQCOQ0:Word;
OQQOCQCOQ0:Word;
end;
OCQOCQCOQ0=^O0COCQCOQ0;
O0COCQCOQ0=packed record
OOCOCQCOQ0:Cardinal;
OQCOCQCOQ0:Word;
OCCOCQCOQ0:Word;
O00QQQCOQ0:array[0..7]of Byte;
end;
OO0QQQCOQ0=packed record
case Integer of
0:(OQ0QQQCOQ0:array[0..7]of Byte);
1:(OC0QQQCOQ0:array[0..3]of Word);
2:(O0OQQQCOQ0:array[0..1]of Cardinal);
3:(OOOQQQCOQ0:UInt64);
end;
OQOQQQCOQ0=packed record
OCOQQQCOQ0:Word;
O0QQQQCOQ0:Word;
OOQQQQCOQ0:Byte;
end;
OQQQQQCOQ0=array of TBytes;
OQCQQQCOQ0=(OCQQQQCOQ0,O0CQQQCOQ0,OOCQQQCOQ0);
OCCQQQCOQ0=record
O00CQQCOQ0:string;
OO0CQQCOQ0:string;
OQ0CQQCOQ0:string;
OC0CQQCOQ0:string;
end;
O0OCQQCOQ0=record
OOOCQQCOQ0:string;
OQOCQQCOQ0:string;
OCOCQQCOQ0:string;
end;
O0QCQQCOQ0=packed record
OOQCQQCOQ0:Boolean;
OQQCQQCOQ0:Pointer;
OCQCQQCOQ0:Int64;
O0CCQQCOQ0:Boolean;
end;
OOCCQQCOQ0=array of O0QCQQCOQ0;
OQCCQQCOQ0=^OCCCQQCOQ0;
OCCCQQCOQ0=record
O000QQCOQ0:string;
OO00QQCOQ0:string;
OQ00QQCOQ0:Cardinal;
OC00QQCOQ0,O0O0QQCOQ0:Word;
OOO0QQCOQ0:Word;
OQO0QQCOQ0:Byte;
OCO0QQCOQ0:Word;
O0Q0QQCOQ0:string;
OOQ0QQCOQ0:TFieldDescKind;
OQQ0QQCOQ0:Byte;
OCQ0QQCOQ0:Cardinal;
O0C0QQCOQ0:OQOQCQCOQ0;
OOC0QQCOQ0:Cardinal;
OQC0QQCOQ0:Boolean;
OCC0QQCOQ0:Boolean;
O00OQQCOQ0:Boolean;
OO0OQQCOQ0:Boolean;
OQ0OQQCOQ0:Boolean;
OC0OQQCOQ0:OCCQQQCOQ0;
O0OOQQCOQ0:O0OCQQCOQ0;
OOOOQQCOQ0:OQOQQQCOQ0;
OQOOQQCOQ0:Cardinal;
OCOOQQCOQ0:O0QCQQCOQ0;
end;
O0QOQQCOQ0=array of OCCCQQCOQ0;
implementation
end.
