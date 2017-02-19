
//////////////////////////////////////////////////
//  SQLite Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I VirtualQuery.inc}
{$I LiteDac.inc}
unit LiteStaticCallVirtual;

interface

function InitStaticFunction(const API: pointer): boolean;

implementation

{$IFNDEF NOSTATIC}
uses
{$IFDEF VIRTUAL_QUERY}
  LiteStaticVirtual;
{$ELSE}
{$IFNDEF UNIDACPRO}
  LiteStatic;
{$ELSE}
  LiteStaticUni;
{$ENDIF}
{$ENDIF}
{$ENDIF}

function InitStaticFunction(const API: pointer): boolean;
begin
{$IFNDEF NOSTATIC}
  DoInitStaticFunction(API);
  Result := True;
{$ELSE}
  Result := False;
{$ENDIF}
end;

end.
