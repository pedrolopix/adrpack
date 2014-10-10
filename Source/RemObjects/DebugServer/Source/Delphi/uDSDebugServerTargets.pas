unit uDSDebugServerTargets;

{----------------------------------------------------------------------------}
{ RemObjects DebugServer Core Library
{
{ compiler: Delphi 3 and up, Kylix 1 and up
{ platform: Win32, Linux
{
{ (c)opyright elitedevelopments software. all rights reserved.
{ (c)opyright RemObjects Software. all rights reserved.
{
{ Using this code requires a valid license of RemObjects DebugServer
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$I DebugServer.inc}

interface

uses
  {$IFDEF MSWINDOWS}
  Windows,
  {$ENDIF MSWINDOWS}
  uDSDebugServerTypes;

type
  IDebugServerTarget = interface
    ['{30042CB4-FDC7-47B4-9CA1-8E703F99D2BF}']
    procedure HandleMessage(const iTimeStamp, iMessageName, iMessageValue: WideString;
      {const} iBinary: IDSBinary; const iType: TGUID;
      const iSeverityCode: integer;
      const iCategories: TDSStrings);
  end;

  IDebugServerTargetFactory = interface
    ['{B3373B81-4649-4FC9-A88A-0200B80209F3}']
    function TargetName: string;
    function CreateTarget(iConfig: string): IDebugServerTarget;
  end;

  {$IFDEF MSWINDOWS}
  IDebugServerTargetConfig = interface
    ['{81616CA4-A1FE-479F-8758-75D7215F8EAA}']
    function CanConfig: boolean;
    function DisplayConfigString: boolean;
    function DefautConfigString: string;
    function Configure(iOwner: THandle; var iConfigString: string): boolean;
  end;
  {$ENDIF MSWINDOWS}

  DebugServerGetTargetCountFn = function: integer; stdcall;
  DebugServerGetTargetFactoryFn = function(iIndex: integer): IDebugServerTargetFactory; stdcall;

implementation

end.

