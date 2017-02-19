
//////////////////////////////////////////////////
//  SQL Server Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//////////////////////////////////////////////////

// Type of build

{$I Dac.inc}

{$DEFINE UNIDACPRO}

{$IFNDEF NOTDS}
  {$DEFINE TDS}           // enable Direct Mode
{$ENDIF}


{$IFNDEF LITE}
  {$DEFINE USE_DB_ERROR}
{$ENDIF}

{$DEFINE USE_SSL}

{$DEFINE DAC}
