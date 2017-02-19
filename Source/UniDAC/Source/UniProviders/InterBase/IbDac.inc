//////////////////////////////////////////////////
//  InterBase Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.

// Type of build

{$I Dac.inc}

{$DEFINE UNIDACPRO}

{$DEFINE _DEBUG}          // DEBUG

{$IFDEF UNIX}
  {$J+}                   // allows to write typed constants
{$ENDIF}


{$IFDEF CPUARM}
  {$DEFINE IBTOGO_STATIC}
{$ENDIF}
