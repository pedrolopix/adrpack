
//////////////////////////////////////////////////
//  NexusDB Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  NexusDB Properties
//  Created:            04.06.15
//////////////////////////////////////////////////

{$I NexusDac.inc}
unit NexusPropsUni;


interface

const
  prNexusBase             = 2000;
  prDatabaseReadOnly      = prNexusBase + 1;
//  prCommandTimeout        = prNexusBase + 2; moved to common level
  prCommandReadOnly       = prNexusBase + 3;
  prDirectLoad            = prNexusBase + 4;
  prServerCursor          = prNexusBase + 5;
  prCursorUpdate          = prNexusBase + 6;
  prHeartbeatInterval     = prNexusBase + 7;
  prLostConnectionTimeout = prNexusBase + 8;
  prWatchdogInterval      = prNexusBase + 9;

implementation

end.
