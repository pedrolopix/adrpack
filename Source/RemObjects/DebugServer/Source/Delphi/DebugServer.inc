{$I eDefines.inc}

{ DebugServer can be compiled to use one of three different socket
  implementations:

  $DEFINE DEBUG_USE_Indy          - use Indy TIdTcpClient component
  $DEFINE DEBUG_USE_TClientSocket - use Delphi's TClientSocket (in Enterprise, only)
  $DEFINE DEBUG_USE_TTCpClient    - use Kylix' TTcpClient (in Server Developer, only)

  $DEFINE DEBUG_LOG_TO_FILE       - write messages to local file instead of talking
                                    to live DebugServer via TCP/IP

  $DEFINE DEBUG_ONE_COMM_FOR_ALL_THREADS - use one singleton communication instance
                                           for all threads. This will cause threads
                                           to synchronize when sending debug messages
                                           and yield to severe performance loss! }

{$DEFINE DEBUG_USE_Indy}
{.$DEFINE DEBUG_USE_TClientSocket}
{.$DEFINE DEBUG_USE_TTcpCLient}

{$IFDEF DELPHI9UP}
  {$DEFINE DEBUG_USE_Indy10}
{$ENDIF}

{$IFDEF FPC}
  {$DEFINE DEBUG_USE_Indy10}
  {$MODE DELPHI}  
  {$R-,Q-}
{$ENDIF}
