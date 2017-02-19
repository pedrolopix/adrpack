//////////////////////////////////////////////////
//  SQL Server Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  Access in Direct mode
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsPacketsUni;
interface
{$IFDEF NEXTGEN}
uses
CRTypes;
{$ENDIF}
type
O00QO0COQ0=^OO0QO0COQ0;
OO0QO0COQ0=packed record
OQ0QO0COQ0:Byte;
OC0QO0COQ0:Byte;
O0OQO0COQ0:Word;
OOOQO0COQ0:Word;
OQOQO0COQ0:Byte;
OCOQO0COQ0:Byte;
end;
const
O0QQO0COQ0=0;
OOQQO0COQ0=1;
OQQQO0COQ0=0;
OCQQO0COQ0=1;
O0CQO0COQ0=2;
OOCQO0COQ0=3;
OQCQO0COQ0=4;
OCCQO0COQ0=5;
O00CO0COQ0=$FF;
const
OO0CO0COQ0=$0000;
OQ0CO0COQ0=$0001;
OC0CO0COQ0=$0002;
O0OCO0COQ0=$0004;
OOOCO0COQ0=$0008;
OQOCO0COQ0=$10;
OCOCO0COQ0=$0020;
O0QCO0COQ0=$0040;
OOQCO0COQ0=$0100;
implementation
end.
