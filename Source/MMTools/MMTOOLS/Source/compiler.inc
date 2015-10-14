
{.$DEFINE BETA}

{.$DEFINE TRIAL}
{$IFDEF TRIAL} {$DEFINE USEDLL} {$ENDIF}

{$DEFINE INST}

{$DEFINE USEASM}

{$DEFINE DEBUG}

{$IFDEF TRIAL} {$UNDEF DEBUG} {$ENDIF}
{$IFDEF INST} {$UNDEF DEBUG} {$ENDIF}

{ Defines to allow writing code which uses _new_ features }
{$IFNDEF VER80}
    {$IFDEF VER90}
        {$DEFINE DELPHI2}       { Delphi 2.0          }
    {$ENDIF}

    {$IFDEF VER93}              { C++ Builder 1.0     }
        {$DEFINE BCB}
        {$DEFINE CBUILDER}
        {$DEFINE DELPHI2}
    {$ENDIF}

    {$IFDEF VER100}
        {$DEFINE DELPHI3}       { Delphi 3.0          }
    {$ENDIF}

    {$IFDEF VER110}             { C++ Builder 3.0     }
        {$DEFINE BCB}
        {$DEFINE CBUILDER3}
        {$DEFINE DELPHI3}
    {$ENDIF}

    {$IFDEF VER120}
        {$DEFINE DELPHI3}       { Delphi 4.0          }
        {$DEFINE DELPHI4}
    {$ENDIF}

    {$IFDEF VER125}             { C++ Builder 4.0     }
        {$DEFINE BCB}
        {$DEFINE CBUILDER3}
        {$DEFINE CBUILDER4}
        {$DEFINE DELPHI3}
        {$DEFINE DELPHI4}
    {$ENDIF}

    {$IFDEF VER130}
        {$DEFINE DELPHI3}       { Delphi 5.0          }
        {$DEFINE DELPHI4}
        {$DEFINE DELPHI5}
        {$IFDEF BCB}
          {$DEFINE CBUILDER3}
          {$DEFINE CBUILDER4}
          {$DEFINE CBUILDER5}
        {$ENDIF}
    {$ENDIF}

    {$IFDEF VER140}
        {$DEFINE DELPHI3}       { Delphi 6.0          }
        {$DEFINE DELPHI4}
        {$DEFINE DELPHI5}
        {$DEFINE DELPHI6}
        {$IFDEF BCB}
          {$DEFINE CBUILDER3}
          {$DEFINE CBUILDER4}
          {$DEFINE CBUILDER5}
          {$DEFINE CBUILDER6}
        {$ENDIF}
    {$ENDIF}

    {$IFDEF VER150}
        {$DEFINE DELPHI3}       { Delphi 7.0          }
        {$DEFINE DELPHI4}
        {$DEFINE DELPHI5}
        {$DEFINE DELPHI6}
        {$DEFINE DELPHI7}
        {$IFDEF BCB}
          {$DEFINE CBUILDER3}
          {$DEFINE CBUILDER4}
          {$DEFINE CBUILDER5}
          {$DEFINE CBUILDER6}
        {$ENDIF}
    {$ENDIF}

    {$IFDEF VER170}
        {$DEFINE DELPHI3}       { Delphi 9.0          }
        {$DEFINE DELPHI4}
        {$DEFINE DELPHI5}
        {$DEFINE DELPHI6}
        {$DEFINE DELPHI7}
        {$DEFINE DELPHI9}
        {$IFDEF BCB}
          {$DEFINE CBUILDER3}
          {$DEFINE CBUILDER4}
          {$DEFINE CBUILDER5}
          {$DEFINE CBUILDER6}
        {$ENDIF}
    {$ENDIF}
    {$IFDEF VER180}
        {$DEFINE DELPHI3}       { Delphi 10.0          }
        {$DEFINE DELPHI4}
        {$DEFINE DELPHI5}
        {$DEFINE DELPHI6}
        {$DEFINE DELPHI7}
        {$DEFINE DELPHI9}
        {$DEFINE DELPHI10}
        {$IFDEF BCB}
          {$DEFINE CBUILDER3}
          {$DEFINE CBUILDER4}
          {$DEFINE CBUILDER5}
          {$DEFINE CBUILDER6}
        {$ENDIF}
    {$ENDIF}
    {$IFDEF VER260}
        {$DEFINE DELPHI3}       { Delphi 10.0          }
        {$DEFINE DELPHI4}
        {$DEFINE DELPHI5}
        {$DEFINE DELPHI6}
        {$DEFINE DELPHI7}
        {$DEFINE DELPHI9}
        {$DEFINE DELPHI10}
        {$IFDEF BCB}
          {$DEFINE CBUILDER3}
          {$DEFINE CBUILDER4}
          {$DEFINE CBUILDER5}
          {$DEFINE CBUILDER6}
        {$ENDIF}
    {$ENDIF}
{$ENDIF}


{$IFDEF DEBUG}     { if Debugging ON }
     {$A+,B-,C+,D+,F-,G+,I-,J+,K+,L+,M-,O-,P+,Q-,R-,S-,T-,U-,V-,W+,X+,Y+,Z-}
     {$IFDEF WIN32} {$H+} {$ENDIF}
     {$N+,E-}

{$ELSE}            { if Debugging OFF }
     {$A+,B-,C-,D-,F-,G+,I-,J+,K+,L+,M-,O+,P+,Q-,R-,S-,T-,U-,V-,W-,X+,Y-,Z-}
     {$IFDEF WIN32} {$H+} {$ENDIF}
     {$N+,E-}
{$ENDIF}

{$IFNDEF TRIAL}
   {$IFDEF DELPHI3}
       {$IFNDEF CBUILDER3}
          {.$DEFINE BUILD_ACTIVEX}

          {$IFDEF BUILD_ACTIVEX}
            {$DEFINE CHECK_REGISTERED}
               {$IFDEF CHECK_REGISTERED}
                 {$DEFINE MMTOOLSX}
                 {.$DEFINE MMAUDIOX}
                 {.$DEFINE MMCDDAX}
                 {.$DEFINE MMWAVEX}
                 {.$DEFINE MMDSOUNDX}
                 {.$DEFINE MMPCXX}
                 {.$DEFINE MMRCPX}
               {$ENDIF}
            {$ENDIF}
          {$ENDIF}
   {$ENDIF}
{$ENDIF}

{$IFDEF CBUILDER3}
   {$OBJEXPORTALL ON}
   {$HPPEMIT '#pragma -w-'}
{$ENDIf}

{$IFDEF WIN32}
   {$IFNDEF DEBUG}
      {$DEFINE NO_WARNINGS}
   {$ENDIF}
{$ENDIF}

{$IFDEF BUILD_ACTIVEX}
   {$DEFINE DONT_USE_DLL}
{$ENDIF}

{.$DEFINE LEVEL_ONLY}

{.$DEFINE _BLADEENC}

{$IFNDEF INST} {$IFNDEF TRIAL} {$IFNDEF BUILD_ACTIVEX}
  {.$DEFINE USEWAVEMPEG}
{$ENDIF} {$ENDIF} {$ENDIF}

{$IFDEF USEWAVEMPEG}
   {$DEFINE DONT_USE_DLL}
   {$DEFINE NO_WARNINGS}
{$ENDIF}

{$IFDEF WIN32}
   {$IFDEF NO_WARNINGS}
       {$WARNINGS OFF}
       {$HINTS OFF}
   {$ENDIF}
{$ENDIF}

