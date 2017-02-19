/////////////////////////////////////////////////
//  DB Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  Nexus ConnectionString
//  Created:            17.09.14
//////////////////////////////////////////////////

{$IFNDEF CLR}
{$I NexusDac.inc}
unit NexusConnectionStringUni;
{$ENDIF}
interface

uses
  SysUtils, Classes,
{$IFDEF VER6P}
  Variants,
{$ENDIF}
  CRAccess, CRConnectionString,
{$IFNDEF UNIDACPRO}
  NexusClasses;
{$ELSE}
  NexusClassesUni;
{$ENDIF}

type
  TNexusConnectionStringBuilder = class(TCRConnectionStringBuilder)
  public
    procedure InitParams; override;
  end;

implementation

uses
  CRProps,
  DAConsts,
{$IFNDEF UNIDACPRO}
  NexusProps;
{$ELSE}
  NexusPropsUni;
{$ENDIF}

{ TNexusConnectionStringBuilder }

procedure TNexusConnectionStringBuilder.InitParams;
begin
  inherited;

  AddParam(ppNormal, 'Connection Timeout', ['ConnectionTimeout', 'Connect Timeout', 'ConnectTimeout'], prConnectionTimeout, varInteger, DefValConnectionTimeout);
  AddParam(ppNormal, 'HeartbeatInterval', [], prHeartbeatInterval, varInteger, 10);
  AddParam(ppNormal, 'LostConnectionTimeout', [], prLostConnectionTimeout, varInteger, 10);
  AddParam(ppNormal, 'WatchdogInterval', [], prWatchdogInterval, varInteger, 10);
  AddParam(ppNormal, 'CommandTimeout', [], prCommandTimeout, varInteger, 15);
  AddParam(ppNormal, 'DatabaseReadOnly', [], prDatabaseReadOnly, varBoolean, False);
end;

end.
