{##############################################################################}
{# NexusDB: nxDefine.inc %NXDBVERSION%                                        #}
{# NexusDB Memory Manager: nxDefine.inc %MMVERSION%                           #}
{# Copyright (c) NexusDB Pty. Ltd. %COPYRIGHT%                                #}
{# All rights reserved.                                                       #}
{##############################################################################}
{# NexusDB: Compiler options/directives include file                          #}
{##############################################################################}

{NOTE: nxDefine.inc is included in all NexusDB units; hence you can
       specify global compiler options here. nxDefine.inc is included
       *before* each unit's own required compiler options, so options
       specified here could be overridden by hardcoded options in the
       unit source file.}

{$I nxDefineJedi.inc}

{$IFDEF CPU386}
  {$DEFINE CPUX86}
{$ENDIF}

{$IFDEF CPUX86}
  {$DEFINE CPU386}
{$ENDIF}

{$IFDEF CPUX64}
  {$UNDEF CPUX86}
  {$UNDEF CPU386}
{$ENDIF}

{$DEFINE HANDLETHREADEXCEPTION}

{ Note: temporary switches for Windows cleanout }
{.$DEFINE LINUX} // Set this switch to force use of nxWinAPI instead of Windows

{$IFDEF LINUX}
  {$DEFINE NXWINAPI}
  {$DEFINE COMPAT}
  {$UNDEF HANDLETHREADEXCEPTION}
{$ENDIF}
{ End temporary switches for Windows cleanout }

{$IFDEF FPC}
  {$DEFINE VER150}
  {$DEFINE COMPAT}
  {$DEFINE HAS_UNIT_SYSTEM_PComp}
  {$CALLING register}

  {$packenum 1}
  {$packset 1}
{$ENDIF}

{====Determination of compiler (do NOT change)====}
{$IFDEF VER100}
  Not supported!
  {$DEFINE Delphi3}
  {$DEFINE IsDelphi}
  {$DEFINE CannotOverrideDispatch}
{$ENDIF}
{$IFDEF VER110}
  Not supported!
  {$DEFINE CBuilder3}
{$ENDIF}
{$IFDEF VER120}
  Not supported!
  {$DEFINE Delphi4}
  {$DEFINE IsDelphi}
  {$DEFINE DCC4OrLater}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER125}
  Not supported!
  {$DEFINE CBuilder4}
  {$DEFINE DCC4OrLater}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER130}
  Not supported!
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi5}
    {$DEFINE IsDelphi}
    {$DEFINE HasStrictCardinal}
    {$DEFINE ResizePersistFields}
  {$ELSE}
    {$DEFINE CBuilder5}
    {$DEFINE HasStrictCardinal}
    {$DEFINE ResizePersistFields}
  {$ENDIF}
{$ENDIF}
{$IFDEF VER140}
  Not supported!
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi6}
    {$DEFINE IsDelphi}
    {$DEFINE HasStrictCardinal}
    {$DEFINE ResizePersistFields}
  {$ELSE}
    {$DEFINE CBuilder6}
    {$DEFINE HasStrictCardinal}
    {$DEFINE ResizePersistFields}
  {$ENDIF}
{$ENDIF}
{$IFDEF VER150}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi7}
    {$DEFINE IsDelphi}
    {$DEFINE HasStrictCardinal}
    {$DEFINE ResizePersistFields}
  {$ELSE}
    Not supported!
  {$ENDIF}
{$ENDIF}
{$IFDEF VER170}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi9}
    {$DEFINE IsDelphi}
    {$DEFINE HasStrictCardinal}
    {$DEFINE ResizePersistFields}
  {$ELSE}
    Not supported!
  {$ENDIF}
{$ENDIF}
{$IFDEF VER180}
  {$IFNDEF VER185}
    {$DEFINE DCC4OrLater}
    {$DEFINE DCC5OrLater}
    {$DEFINE DCC6OrLater}
    {$DEFINE DCC7OrLater}
    {$DEFINE DCC9OrLater}
    {$DEFINE DCC10OrLater}
    {$DEFINE ProvidesDatasource}
    {$IFNDEF BCB}
      {$DEFINE Delphi10}
      {$DEFINE IsDelphi}
    {$ELSE}
      {$DEFINE CBuilder10}
    {$ENDIF}
    {$DEFINE HasStrictCardinal}
    {$DEFINE ResizePersistFields}
  {$ENDIF}
{$ENDIF}
{$IFDEF VER185}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi11}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder11}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER200}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi12}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder12}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER210}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$UNDEF Delphi12}
  {$UNDEF CBuilder12}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE DCC14OrLater}
  {$DEFINE RS2010OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi14}
    {$DEFINE Delphi2010}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder14}
    {$DEFINE CBuilder2010}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER220}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$UNDEF Delphi12}
  {$UNDEF CBuilder12}
  {$UNDEF Delphi14}
  {$UNDEF CBuilder14}
  {$UNDEF Delphi2010}
  {$UNDEF CBuilder2010}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE DCC14OrLater}
  {$DEFINE RS2010OrLater}
  {$DEFINE DCC15OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi15}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder15}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER230}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$UNDEF Delphi12}
  {$UNDEF CBuilder12}
  {$UNDEF Delphi14}
  {$UNDEF CBuilder14}
  {$UNDEF Delphi2010}
  {$UNDEF CBuilder2010}
  {$UNDEF Delphi15}
  {$UNDEF CBuilder15}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE DCC14OrLater}
  {$DEFINE RS2010OrLater}
  {$DEFINE DCC15OrLater}
  {$DEFINE DCC16OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi16}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder16}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER240}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$UNDEF Delphi12}
  {$UNDEF CBuilder12}
  {$UNDEF Delphi14}
  {$UNDEF CBuilder14}
  {$UNDEF Delphi2010}
  {$UNDEF CBuilder2010}
  {$UNDEF Delphi15}
  {$UNDEF CBuilder15}
  {$UNDEF Delphi16}
  {$UNDEF CBuilder16}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE DCC14OrLater}
  {$DEFINE RS2010OrLater}
  {$DEFINE DCC15OrLater}
  {$DEFINE DCC16OrLater}
  {$DEFINE DCC17OrLater}
  {$DEFINE XE3OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi17}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder17}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER250}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$UNDEF Delphi12}
  {$UNDEF CBuilder12}
  {$UNDEF Delphi14}
  {$UNDEF CBuilder14}
  {$UNDEF Delphi2010}
  {$UNDEF CBuilder2010}
  {$UNDEF Delphi15}
  {$UNDEF CBuilder15}
  {$UNDEF Delphi16}
  {$UNDEF CBuilder16}
  {$UNDEF Delphi17}
  {$UNDEF CBuilder17}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE DCC14OrLater}
  {$DEFINE RS2010OrLater}
  {$DEFINE DCC15OrLater}
  {$DEFINE DCC16OrLater}
  {$DEFINE DCC17OrLater}
  {$DEFINE XE3OrLater}
  {$DEFINE DCC18OrLater}
  {$DEFINE XE4OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi18}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder18}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER260}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$UNDEF Delphi12}
  {$UNDEF CBuilder12}
  {$UNDEF Delphi14}
  {$UNDEF CBuilder14}
  {$UNDEF Delphi2010}
  {$UNDEF CBuilder2010}
  {$UNDEF Delphi15}
  {$UNDEF CBuilder15}
  {$UNDEF Delphi16}
  {$UNDEF CBuilder16}
  {$UNDEF Delphi17}
  {$UNDEF CBuilder17}
  {$UNDEF Delphi18}
  {$UNDEF CBuilder18}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE DCC14OrLater}
  {$DEFINE RS2010OrLater}
  {$DEFINE DCC15OrLater}
  {$DEFINE DCC16OrLater}
  {$DEFINE DCC17OrLater}
  {$DEFINE XE3OrLater}
  {$DEFINE DCC18OrLater}
  {$DEFINE XE4OrLater}
  {$DEFINE DCC19OrLater}
  {$DEFINE XE5OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi19}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder19}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER270}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$UNDEF Delphi12}
  {$UNDEF CBuilder12}
  {$UNDEF Delphi14}
  {$UNDEF CBuilder14}
  {$UNDEF Delphi2010}
  {$UNDEF CBuilder2010}
  {$UNDEF Delphi15}
  {$UNDEF CBuilder15}
  {$UNDEF Delphi16}
  {$UNDEF CBuilder16}
  {$UNDEF Delphi17}
  {$UNDEF CBuilder17}
  {$UNDEF Delphi18}
  {$UNDEF CBuilder18}
  {$UNDEF Delphi19}
  {$UNDEF CBuilder19}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE DCC14OrLater}
  {$DEFINE RS2010OrLater}
  {$DEFINE DCC15OrLater}
  {$DEFINE DCC16OrLater}
  {$DEFINE DCC17OrLater}
  {$DEFINE XE3OrLater}
  {$DEFINE DCC18OrLater}
  {$DEFINE XE4OrLater}
  {$DEFINE DCC19OrLater}
  {$DEFINE XE5OrLater}
  {$DEFINE DCC20OrLater}
  {$DEFINE XE6OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi20}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder20}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}
{$IFDEF VER280}
  {$UNDEF Delphi10}
  {$UNDEF CBuilder10}
  {$UNDEF Delphi11}
  {$UNDEF CBuilder11}
  {$UNDEF Delphi12}
  {$UNDEF CBuilder12}
  {$UNDEF Delphi14}
  {$UNDEF CBuilder14}
  {$UNDEF Delphi2010}
  {$UNDEF CBuilder2010}
  {$UNDEF Delphi15}
  {$UNDEF CBuilder15}
  {$UNDEF Delphi16}
  {$UNDEF CBuilder16}
  {$UNDEF Delphi17}
  {$UNDEF CBuilder17}
  {$UNDEF Delphi18}
  {$UNDEF CBuilder18}
  {$UNDEF Delphi19}
  {$UNDEF CBuilder19}
  {$UNDEF Delphi20}
  {$UNDEF CBuilder20}
  {$DEFINE DCC4OrLater}
  {$DEFINE DCC5OrLater}
  {$DEFINE DCC6OrLater}
  {$DEFINE DCC7OrLater}
  {$DEFINE DCC9OrLater}
  {$DEFINE DCC10OrLater}
  {$DEFINE DCC11OrLater}
  {$DEFINE DCC12OrLater}
  {$DEFINE DCC14OrLater}
  {$DEFINE RS2010OrLater}
  {$DEFINE DCC15OrLater}
  {$DEFINE DCC16OrLater}
  {$DEFINE DCC17OrLater}
  {$DEFINE XE3OrLater}
  {$DEFINE DCC18OrLater}
  {$DEFINE XE4OrLater}
  {$DEFINE DCC19OrLater}
  {$DEFINE XE5OrLater}
  {$DEFINE DCC20OrLater}
  {$DEFINE XE6OrLater}
  {$DEFINE DCC21OrLater}
  {$DEFINE XE7OrLater}
  {$DEFINE ProvidesDatasource}
  {$IFNDEF BCB}
    {$DEFINE Delphi21}
    {$DEFINE IsDelphi}
  {$ELSE}
    {$DEFINE CBuilder21}
  {$ENDIF}
  {$DEFINE HasStrictCardinal}
  {$DEFINE ResizePersistFields}
{$ENDIF}


{$IFNDEF DCC7OrLater}
  Compiler not supported!
{$ENDIF}

{====Global debug info option for NexusDB source====}
{.$D+} // Include Debug Info

{====Global fixed compiler options (do NOT change)====}
{$U-} // Pentium-safe FDIV OFF
{$I+} // I/O checking ON
{$A+} // align on quad word boundaries ON
{$B-} // Complete boolean eval OFF
{$X+} // Extended syntax ON
{$T-} // Typed @ operator OFF
{$P+} // Open parameters ON
{$H+} // Huge strings ON
{$J-} // Assignable typed constants OFF
{$Z-} // minimum enum size = 1 byte
{$IFOPT D+}
  {.$O-} // Optimization OFF
  {.$W+} // Stack frames ON
  {.$R+} // Range checking ON
  {.$Q+} // Overflow checking ON

  {.$L+} // Local symbols ON
  {.$Y+} // Reference info ON
  {.$C+} // Assertions ON
{$ELSE}
  {$O+} // Optimization ON
  {$W-} // Stack frames OFF
  {$R-} // Range checking OFF
  {$Q-} // Overflow checking OFF

  {$L-} // Local symbols OFF
  {$Y-} // Reference info OFF
  {$C-} // Assertions OFF
{$ENDIF}

{---Delphi 6---}
  {$IFDEF DCC6OrLater}
  {$WARN SYMBOL_PLATFORM OFF}
  {$WARN SYMBOL_DEPRECATED OFF}
  {$WARN UNIT_PLATFORM OFF}
  {$WARN UNIT_DEPRECATED OFF}
  {$ENDIF}
{---Delphi 7---}
  {$IFDEF DCC7OrLater}
    {$IFNDEF FPC}
      {$WARN UNSAFE_CODE OFF}
      {$WARN UNSAFE_TYPE OFF}
      {$WARN UNSAFE_CAST OFF}
    {$ENDIF}
  {$ENDIF}
{---C++Builder 5---}
  {$IFDEF CBuilder5}
  {$OBJEXPORTALL ON}
  {$ENDIF}
{---C++Builder 6---}
  {$IFDEF CBuilder6}
  {$OBJEXPORTALL ON}
  {$ENDIF}
{---Pre XE2---}
  {$IFNDEF DCC16OrLater}
  {$DEFINE CPUX86}
  {$ENDIF}

{====General defines=================================================}

{Activate the following define to remove most locking code from the
 server engine. When this define is enabled the following limitations apply:
 - only usable with an embedded server engine
 - only a single session can connect to the server engine
 - all databases are opened in exclusive mode
 - all tables are opened in exclusive mode
 - everything that creates a TnxThread will result in a DBIERR_NOTSUPPORTED
   exception. This includes: transports, restructure, pack,
   reindex, async record count
 - only a single thread may call the server engine.}
{.$DEFINE NoLocking}

{Activate the following define to enable safer text comparisons.
AnsiCompareText has problems comparing text for some locals that cause
this define to be necessary. For instance, in the Norwegian locale,
BAALAM <> BaAlam when using AnsiCompareText, instead AnsiCompareText
should report that the values are equal.
Enabling this define will cause AnsiLowerText to be performed on
both input strings before AnsiCompareText is called.}
{.$DEFINE SafeAnsiCompare}

{Deactivate the UseMMXInstructions define if you expect your
customers to have very old hardware without MMX support,
e.g. Pentium 133 and older. For Delphi 5 it is deactivated
as it doesnt support the assembly instructions.}
{$IFDEF DCC6OrLater}
  {$DEFINE UseMMXInstructions}
{$ENDIF}


{====CLIENT specific defines=========================================}

{Activate the following define to look to the Registry for Client
 configuration information.}
{$DEFINE UseRegistryConfig}

{Activate the following define to look to the ini file for Client
 configuration information}
{.$DEFINE UseINIConfig}

{====SERVER specific defines=========================================}
{Activate the following define to compile a secured server}
{$DEFINE SecureServer}
  {$IFDEF SecureServer}
    {Turn on the following define to make TempStorage secure}
    {.$DEFINE SecureTempStorage}
  {$ENDIF}

{ Turn this on to prevent creation of new and access to existing file blobs.}
{.$DEFINE BLOBENGINE_NOFILEBLOBS}

{Activate the following defines to enable debugging code}
{.$DEFINE NX_DEBUG}
  {$IFDEF NX_DEBUG}
    {.$DEFINE NX_DEBUG_WALKINDEX}
    {$DEFINE NX_DEBUG_THREAD}
      {$IFDEF NX_DEBUG_THREAD}
        {$IFDEF DCC7OrLater}
          {$DEFINE NX_DEBUG_THREAD_THREADNAMES}
        {$ENDIF}
      {$ENDIF}
    {$DEFINE NX_DEBUG_MEMORYMANAGER}
      {$IFDEF NX_DEBUG_MEMORYMANAGER}
        {.$DEFINE NX_DEBUG_MEMORYMANAGER_CLEARONFREE}
        {.$DEFINE NX_DEBUG_MEMORYMANAGER_SEPERATEBLOCKS}
        {.$DEFINE NX_DEBUG_MEMORYMANAGER_BYPASS}
      {$ENDIF}
    {.$DEFINE NX_DEBUG_STREAMS}
      {$IFDEF NX_DEBUG_STREAMS}
        {.$DEFINE NX_DEBUG_STREAMS_BYPASS}
      {$ENDIF}
    {.$DEFINE NX_DEBUG_BUFFERMANAGER}
      {$IFDEF NX_DEBUG_BUFFERMANAGER}
        {,$DEFINE NX_DEBUG_BUFFERMANAGER_PROTECT_READONLY}
      {$ENDIF}
    {.$DEFINE NX_DEBUG_CS}
      {$IFDEF NX_DEBUG_CS}
        {.$DEFINE NX_DEBUG_CS_BLOCKHEAPENGINE}
        {.$DEFINE NX_DEBUG_CS_REMOTING}
          {$IFDEF NX_DEBUG_CS_REMOTING}
            {.$DEFINE NX_DEBUG_CS_REMOTING_CHANNEL}
            {.$DEFINE NX_DEBUG_CS_REMOTING_CLASSPROXY}
            {.$DEFINE NX_DEBUG_CS_REMOTING_CLASSSTUB}
            {.$DEFINE NX_DEBUG_CS_REMOTING_CLASS}
          {$ENDIF}
      {$ENDIF}
  {$ENDIF}

{Activate the following define to enable exception logging.

Note: You must manually set the project to create a map file for this
      option to be useful}

{.$DEFINE NX_EXCEPTION_LOG}
{.$DEFINE NX_EXCEPTION_LOG_IN_APP_FOLDER}
{$DEFINE NX_PROTECT_SERVER_ON_CRITICAL_ERROR}

{.$DEFINE NX_BUFFERMANAGER_USE_WRITE_PROTECTION}

{.$DEFINE NX_TRIAL}

{$DEFINE NX_EMBEDDEDSERVER_ONLY}

{$DEFINE NX_EMBEDDEDSERVER_ONLY_FREE}

{.$DEFINE NX_LITE}

{.$DEFINE NX_MEMMAN_ONLY}

{.$DEFINE NX_MEMMANTRIAL}

{.$DEFINE NX_BETA}

{.$DEFINE NX_PUBLICBETA}

{.$DEFINE ALLOWOPENSTRSEC}

{.$define ExtendedLiterals}

{$define SQLCache}

{.$DEFINE StarterEdition}

{.$DEFINE NX_BDE_REPLACEMENT_EDITION}


{.$DEFINE NX_SECURE_STD_AESCCM}

{.$DEFINE NX_SECURE_STD_XTSAES}

{.$DEFINE NX_SECURE_PRO}

{$IFDEF NX_SECURE_PRO}
  {.$DEFINE NX_SECURE_STD_AESCCM}
  {.$DEFINE NX_SECURE_STD_XTSAES}
  {$DEFINE NX_SECURE_PRO_ONLY}
{$ENDIF NX_SECURE_PRO}

{.$DEFINE NX_SECURE_PRO_ONLY}
{$IFDEF NX_SECURE_PRO_ONLY}
  {$DEFINE NX_SECURE_PRO_AESCBCMAC}
  {$DEFINE NX_SECURE_PRO_AESCCM}
  {$DEFINE NX_SECURE_PRO_AESGCM}
  {$DEFINE NX_SECURE_PRO_SHACALCBCHMAC}
  {$DEFINE NX_SECURE_PRO_XCBAES}
  {$DEFINE NX_SECURE_PRO_DH}
{$ENDIF NX_SECURE_PRO_ONLY}

{$IFDEF NX_SECURE_PRO_DH}
  {$DEFINE NX_SECURE_PRO_DH2048_AES}
  {$DEFINE NX_SECURE_PRO_DH8192_AES}
  {$DEFINE NX_SECURE_PRO_DH8192_SHACAL}
{$ENDIF}
// compile client side transports only
{.$DEFINE NXCLIENTTRANSPORTONLY}
// use delphi's built in native sockets only
{.$DEFINE NXNATIVESOCKETS}


{-------- !! DO NOT CHANGE DEFINES BELOW THIS LINE !! --------}

{$DEFINE NEXUS}
{$DEFINE NEXUS2}
{$DEFINE NEXUS3}
{$DEFINE NEXUS4}

{$IFDEF NX_SECURE_PRO_AESCCM}
  {$UNDEF NX_SECURE_STD_AESCCM}
{$ENDIF NX_SECURE_PRO_AESCCM}

