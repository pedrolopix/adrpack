
//////////////////////////////////////////////////
//  Virtual Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$UNDEF VIRTUAL_QUERY}
{$IFNDEF NO_VIRTUAL_QUERY}
  {$DEFINE VIRTUAL_QUERY}
  {$IFDEF FPC}
    {$DEFINE NOSTATIC}
  {$ENDIF}
{$ENDIF}