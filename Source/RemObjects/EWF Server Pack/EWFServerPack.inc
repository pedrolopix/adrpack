{$I eDefines.inc}

{ Indy }

{$DEFINE ESP17UP}

(*;
    {$IFDEF DELPHI7UP}
      {$DEFINE EWFServerPack_INDY9}
    {$ELSE}
      {$DEFINE EWFServerPack_INDY8}
    {$ENDIF}

    {$IFDEF KYLIX3UP}
      {$DEFINE EWFServerPack_INDY9}
    {$ELSE}
      {$DEFINE EWFServerPack_INDY8}
    {$ENDIF}

    { If you are using Indy 9 in Delphi 6 just uncomment the Indy9 DEFINE below,
      and remove the Indy package references from the Requires section of
      RemObjects_Indy_D6.dpk before compiling your RemObjects Indy package. }

    {.$DEFINE EWFServerPack_INDY9}

    {$IFDEF EWFServerPack_INDY9}
      {$UNDEF EWFServerPack_INDY8}
    {$ENDIF}

*)

{ In the current beta, we will need Indy 9 }

{$UNDEF EWFServerPack_INDY8}
{$DEFINE EWFServerPack_INDY9}

