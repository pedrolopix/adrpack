unit uDSDebugServer;

{----------------------------------------------------------------------------}
{ RemObjects DebugServer Core Library                                        }
{                                                                            }
{ compiler: Delphi 3 and up, Kylix 1 and up                                  }
{ platform: Win32, Linux                                                     }
{                                                                            }
{ (c)opyright elitedevelopments software. all rights reserved.               }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of RemObjects DebugServer         }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$I DebugServer.inc}

interface

uses
  SysUtils, Classes,
  {$IFDEF DEBUG_GRAPHICS}
  {$IFDEF MSWINDOWS}Graphics, {$ENDIF}
  {$IFDEF LINUX}QGraphics, {$ENDIF}
  {$ENDIF DEBUG_GRAPHICS}
  uDSDebugServerTypes;

const
  CODE_STANDARD = 0;
  CODE_WARNING = 1;
  CODE_ERROR = 2;

type
  TDSDebugServer = class(TObject)
  private
    fDebugging: boolean;
    fCounts: TStrings;

    function GetThreadName: string;
    function GetModuleName: string;
    function GetProjectName: string;
    function GetMachineName: string;
    procedure SetThreadName(const iName: string);
    procedure SetModuleName(const iName: string);
    procedure SetProjectName(const iName: string);
    procedure SetMachineName(const iName: string);
    procedure SetDebugging(const iValue: boolean);

  public
    constructor Create;
    destructor Destroy; override;

    procedure Write(const iString: string; iCode: integer = CODE_STANDARD); overload;
    procedure Write(const iCategories: array of string; const iString: string; iCode: integer = CODE_STANDARD); overload;

    procedure Write(const iString, iMessage: string; iCode: integer = CODE_STANDARD); overload;
    procedure Write(const iMessage: string; iValue: TStrings; iCode: integer = CODE_STANDARD); overload;
    procedure Write(const iCategories: array of string; const iMessage: string; iValue: TStrings; iCode: integer = CODE_STANDARD); overload;
                                                                              
    procedure Write(const iFmt: string; iData: array of const); overload;
    procedure Write(const iCategories: array of string; const iFmt: string; iData: array of const); overload;

    {$IFDEF DEBUG_GRAPHICS}
    procedure Write(const iMessage: string; iGraphic: TGraphic); overload;
    procedure Write(const iCategories: array of string; const iMessage: string; iGraphic: TGraphic); overload;
    {$ENDIF DEBUG_GRAPHICS}

    procedure WriteHexDump(const iMessage: string; iData: pointer; iSize: integer); overload;
    procedure WriteHexDump(const iMessage: string; const iData: string); overload;
    procedure WriteHexDump(const iMessage: string; iData: TStream); overload;
    procedure WriteHexDump(const iData: string); overload;
    procedure WriteHexDump(const iCategories: array of string; const iMessage: string; iData: pointer; iSize: integer); overload;
    procedure WriteHexDump(const iCategories: array of string; const iMessage: string; const iData: string); overload;
    procedure WriteHexDump(const iCategories: array of string; const iData: string); overload;

    procedure SetValue(const iName, iValue: string); overload;
    procedure SetValue(const iName: string; iValue: TStrings); overload;
    procedure SetValueHexDump(const iName: string; iValue: TStrings); overload;

    { Enter/Exit Method }
    procedure EnterMethod(const iMethodName: string); overload;
    procedure EnterMethod(const iMethodName: string; iData: array of const); overload;
    procedure ExitMethod(const iMethodName: string = ''); overload;
    procedure ExitMethod(const iMethodName: string; iData: array of const); overload;
    procedure EnterMethod(const iCategories: array of string; const iMethodName: string); overload;
    procedure EnterMethod(const iCategories: array of string; const iMethodName: string; iData: array of const); overload;
    procedure ExitMethod(const iCategories: array of string; const iMethodName: string = ''); overload;
    procedure ExitMethod(const iCategories: array of string; const iMethodName: string; iData: array of const); overload;
    procedure EnterMethodEx(iObject: TObject; const iMethodName: string); overload;
    procedure EnterMethodEx(iObject: TObject; const iMethodName: string; iData: array of const); overload;
    procedure ExitMethodEx(iObject: TObject; const iMethodName: string = ''); overload;
    procedure ExitMethodEx(iObject: TObject; const iMethodName: string; iData: array of const); overload;
    procedure EnterMethodEx(iObject: TObject; const iCategories: array of string; const iMethodName: string); overload;
    procedure EnterMethodEx(iObject: TObject; const iCategories: array of string; const iMethodName: string; iData: array of const); overload;
    procedure ExitMethodEx(iObject: TObject; const iCategories: array of string; const iMethodName: string = ''); overload;
    procedure ExitMethodEx(iObject: TObject; const iCategories: array of string; const iMethodName: string; iData: array of const); overload;

    { Exceptions }
    procedure Write(iException: Exception; iCode: integer = CODE_ERROR); overload;
    procedure Write(const iCategories: array of string; iException: Exception; iCode: integer = CODE_ERROR); overload;
    procedure WriteException(); overload;
    procedure WriteException(const iCategories: array of string); overload;

    procedure TimeoutTest(const iInfo: string; iTime: integer; iEvent: TNotifyEvent = nil); overload;
    procedure TimeoutTest(const iInfo: string; iData: array of const; iTime: integer; iEvent: TNotifyEvent = nil); overload;
    procedure TimeoutTest(const iCategories: array of string; const iInfo: string; iTime: integer; iEvent: TNotifyEvent = nil); overload;
    procedure TimeoutTest(const iCategories: array of string; const iInfo: string; iData: array of const; iTime: integer; iEvent: TNotifyEvent = nil); overload;
    procedure EndTimeoutTest(const iInfo: string = '');

    procedure IncCounter(const iName: string; iValue: integer = 1);
    procedure DecCounter(const iName: string);

    { Description:
       The name of the current thread that will be sent with all messages to
       DebugServer. This is initialized to "Main Thread" for the application's
       Main Thread, and to an empty string for all other threads. }
    property ThreadName: string read GetThreadName write SetThreadName;

    { Description:
       The name of the module that will be sent with all messages to
       DebugServer. This is initialized to the name of the executable or
       library file that contains the code being executed. }
    property ModuleName: string read GetModuleName write SetModuleName;

    { Description:
       The name of the project that will be sent with all messages to
       DebugServer. This is initialized to the name of the main executable. }
    property ProjectName: string read GetProjectName write SetProjectName;

    { Description:
       The name of the computer that will be sent with all messages to
       DebugServer. This is initialized to the hostname of the computer, as
       obtained from the appropriate Windows or Linux API call. }
    property MachineName: string read GetMachineName write SetMachineName;

    { Description:
       Determins whether we are in debugging mode, or not. If set to false,
       no messages are being send to the DebugServer. }
    property Debugging: boolean read fDebugging write SetDebugging;

  end;

  { Description:
      This is a global instance of the TDSDebugServer class that should be used for all
      communication with DebugServer. This instance will be created on program startup and
      freed on program close. }
var
  DebugServer: TDSDebugServer;

implementation

{$IFDEF DEBUG}
uses
  TypInfo,
  uDSDebugServerComm, uDSDebugServerHelpers, uDSDebugServerTimeoutTest;
{$ENDIF DEBUG}

{$IFDEF DEBUG}
resourcestring
  sMainThread = 'Main Thread';
  sCannotNestTimeoutTests = 'Cannot nest TimeoutTests in this version of DebugServer';
{$ENDIF DEBUG}

{$IFDEF DEBUG}
threadvar
  ThreadTimeoutTestInstance: TTimeoutTest;
{$ENDIF DEBUG}

{ TDSDebugServer }

constructor TDSDebugServer.Create;
begin
  inherited;

  {$IFDEF DEBUG}
  {$IFNDEF DEBUG_ALWAYS}
  {$IFDEF MSWINDOWS}
  if FindCmdLineSwitch('debug', ['-', '/'], true) then begin
    {$ENDIF}
    {$IFDEF LINUX}
    if FindCmdLineSwitch('debug', ['-'], true) then begin
      {$ENDIF}
      {$ENDIF DEBUG_ALWAYS}

      fDebugging := true;

      {$IFNDEF DEBUG_ALWAYS}
      {$IFDEF MSWINDOWS}
    end;
    {$ENDIF}
    {$IFDEF LINUX}
  end;
  {$ENDIF}
  {$ENDIF DEBUG_ALWAYS}
  {$ENDIF DEBUG}
end;

destructor TDSDebugServer.Destroy;
begin
  FreeAndNil(fCounts);
  inherited;
end;

function TDSDebugServer.GetModuleName: string;
begin
  {$IFDEF DEBUG}
  result := uDSDebugServerComm.ModuleName;
  {$ELSE}
  result := '';
  {$ENDIF DEBUG}
end;

function TDSDebugServer.GetProjectName: string;
begin
  {$IFDEF DEBUG}
  result := uDSDebugServerComm.ProjectName;
  {$ELSE}
  result := '';
  {$ENDIF DEBUG}
end;

function TDSDebugServer.GetThreadName: string;
begin
  {$IFDEF DEBUG}
  result := uDSDebugServerComm.ThreadName;
  {$ELSE}
  result := '';
  {$ENDIF DEBUG}
end;

function TDSDebugServer.GetMachineName: string;
begin
  {$IFDEF DEBUG}
  result := uDSDebugServerComm.MachineName;
  {$ELSE}
  result := '';
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.SetDebugging(const iValue: boolean);
begin
  {$IFDEF DEBUG}
  fDebugging := iValue;
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.SetModuleName(const iName: string);
begin
  {$IFDEF DEBUG}
  uDSDebugServerComm.ModuleName := iName;
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.SetProjectName(const iName: string);
begin
  {$IFDEF DEBUG}
  uDSDebugServerComm.ProjectName := iName;
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.SetMachineName(const iName: string);
begin
  {$IFDEF DEBUG}
  uDSDebugServerComm.MachineName := iName;
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.SetThreadName(const iName: string);
begin
  {$IFDEF DEBUG}
  uDSDebugServerComm.ThreadName := iName;
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iString: string; iCode: integer);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iString);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iCategories: array of string; const iString: string; iCode: integer);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iCategories, iString);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteHexDump(const iData: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    WriteHexDump([], '', @iData[1], Length(iData));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteHexDump(const iMessage, iData: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    WriteHexDump([], iMessage, @iData[1], Length(iData));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteHexDump(const iMessage: string; iData: TStream);
{$IFDEF DEBUG}
var
  lMemStream: TMemoryStream;
  lPosition: integer;
  {$ENDIF DEBUG}
begin
  {$IFDEF DEBUG}
  if Debugging then begin
    lMemStream := TMemoryStream.Create();
    try
      lPosition := iData.Position;
      iData.Seek(0, soBeginning);
      lMemStream.CopyFrom(iData, iData.Size);
      iData.Seek(lPosition, soBeginning);
      WriteHexDump([], iMessage + ' (position: $' + IntToHex(lPosition, 1) + ' size:' + IntToHex(lMemStream.Size, 1) + ')', lMemStream.Memory, lMemStream.Size);
    finally
      lMemStream.Free();
    end;
  end;
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteHexDump(const iMessage: string; iData: pointer; iSize: integer);
begin
  {$IFDEF DEBUG}
  if Debugging then
    WriteHexDump([], iMessage, iData, iSize);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iMessage: string; iValue: TStrings; iCode: integer);
begin
  {$IFDEF DEBUG}
  if Debugging then
    Write([], iMessage, iValue, iCode);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iCategories: array of string; const iMessage: string; iValue: TStrings; iCode: integer);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iCategories, '', iMessage, TYPE_STRINGLIST, iValue.Text, iCode);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iString, iMessage: string; iCode: integer = CODE_STANDARD);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage([] {iCategories}, '', iString, TYPE_STRINGLIST, iMessage, iCode);
      {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteHexDump(const iCategories: array of string; const iData: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    WriteHexDump(iCategories, '', @iData[1], Length(iData));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteHexDump(const iCategories: array of string;
  const iMessage, iData: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    WriteHexDump([], iMessage, @iData[1], Length(iData));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteHexDump(const iCategories: array of string;
  const iMessage: string; iData: pointer; iSize: integer);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage([], '', iMessage, TYPE_HEXDUMP, iData, iSize);
  {$ENDIF DEBUG}
end;

{ Enter/Exit Method  }

procedure TDSDebugServer.EnterMethod(const iMethodName:string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    EnterMethod([], iMethodName, []);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.EnterMethod(const iMethodName: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    EnterMethod([], iMethodName, iData);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.ExitMethod(const iMethodName: string = '');
begin
  {$IFDEF DEBUG}
  if Debugging then
    ExitMethod([], iMethodName, []);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.ExitMethod(const iMethodName: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    ExitMethod([], iMethodName, iData);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.EnterMethod(const iCategories: array of string; const iMethodName: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    EnterMethod(iCategories, iMethodName, []);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.EnterMethod(const iCategories: array of string; const iMethodName: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iCategories, '', Format(iMethodName, iData), TYPE_ENTERMETHOD);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.ExitMethod(const iCategories: array of string; const iMethodName: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    ExitMethod(iCategories, iMethodName, []);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.ExitMethod(const iCategories: array of string; const iMethodName: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iCategories, '', Format(iMethodName, iData), TYPE_EXITMETHOD);
  {$ENDIF DEBUG}
end;

function BuildMethodData(iObject: TObject): string;
begin
  {$IFDEF DEBUG}
  if Assigned(iObject) then
  begin
    Result := iObject.ClassName+'|'+HexLongWord(iObject);
    try
      Result := Result+'|'+GetStrProp(iObject,'Name')
    except
      // don't do anything if GetStrProp fails
    end;
  end
  else
  {$ENDIF}
  Result := '';
end;

procedure TDSDebugServer.EnterMethodEx(iObject: TObject; const iCategories: array of string; const iMethodName: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iCategories, '', iMethodName, TYPE_ENTERMETHOD, BuildMethodData(iObject));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.EnterMethodEx(iObject: TObject; const iCategories: array of string; const iMethodName: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    EnterMethodEx(iObject, iCategories, Format(iMethodName, iData));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.EnterMethodEx(iObject: TObject; const iMethodName: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage([], '', iMethodName, TYPE_ENTERMETHOD, BuildMethodData(iObject));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.EnterMethodEx(iObject: TObject;
  const iMethodName: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    EnterMethodEx(iObject, Format(iMethodName, iData));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.ExitMethodEx(iObject: TObject;
  const iCategories: array of string; const iMethodName: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iCategories, '', iMethodName, TYPE_EXITMETHOD, BuildMethodData(iObject));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.ExitMethodEx(iObject: TObject;
  const iCategories: array of string; const iMethodName: string;
  iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    ExitMethodEx(iObject, iCategories, Format(iMethodName, iData));
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.ExitMethodEx(iObject: TObject;
  const iMethodName: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage([], '', iMethodName, TYPE_EXITMETHOD, BuildMethodData(iObject))
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.ExitMethodEx(iObject: TObject;
  const iMethodName: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    ExitMethodEx(iObject, Format(iMethodName, iData));
  {$ENDIF DEBUG}
end;

{ Exceptions }

procedure TDSDebugServer.Write(iException:Exception; iCode:integer);
begin
  {$IFDEF DEBUG}
  Write([], iException, iCode);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iCategories: array of string; iException: Exception; iCode: integer);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iCategories, '', Format('Exception %s: %s', [iException.ClassName, iException.Message]), TYPE_EXCEPTION, '', iCode)
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteException;
begin
  {$IFDEF DEBUG}
  WriteException([]);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.WriteException(const iCategories: array of string);
begin
  {$IFDEF DEBUG}
  if Debugging then begin
    if ExceptObject is Exception then begin
      Write(Exception(ExceptObject));
    end
    else begin
      TDSDebugServerCommunication.SendMessage([], '', Format('Exception %s (not an Exception descendant)', [ExceptObject.ClassName]), TYPE_EXCEPTION)
    end;
  end;
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.SetValue(const iName, iValue: string);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage([], iName, iValue, TYPE_PLAIN);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.SetValue(const iName: string; iValue: TStrings);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage([], iName, '', TYPE_STRINGLIST, iValue.Text);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.SetValueHexDump(const iName: string; iValue: TStrings);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage([], iName, '', TYPE_HEXDUMP, iValue.Text);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iFmt: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage([], '', Format(iFmt, iData), TYPE_PLAIN);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iCategories: array of string;
  const iFmt: string; iData: array of const);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TDSDebugServerCommunication.SendMessage(iCategories, '', Format(iFmt, iData), TYPE_PLAIN);
  {$ENDIF DEBUG}
end;

{$IFDEF DEBUG_GRAPHICS}
procedure TDSDebugServer.Write(const iMessage: string; iGraphic: TGraphic);
begin
  {$IFDEF DEBUG}
  if Debugging then
    Write([], iMessage, iGraphic);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.Write(const iCategories: array of string; const iMessage: string; iGraphic: TGraphic);
begin
  {$IFDEF DEBUG}
  if Debugging then begin
    if Assigned(iGraphic) then
      TDSDebugServerCommunication.SendMessage(iCategories, '', iMessage, TYPE_GRAPHICSTR, iGraphic.ClassName + '|' + SaveGraphicToString(iGraphic))
    else
      TDSDebugServerCommunication.SendMessage(iCategories, '', iMessage, TYPE_GRAPHICSTR);
  end;
  {$ENDIF DEBUG}
end;
{$ENDIF DEBUG_GRAPHICS}

procedure TDSDebugServer.EndTimeoutTest(const iInfo: string);
begin
  {$IFDEF DEBUG}
  if not Debugging then exit;

  if Assigned(ThreadTimeoutTestInstance) then begin
    DebugServer.Write('Successfully ended timeout test');
    ThreadTimeoutTestInstance.EndTest(iInfo);
    ThreadTimeoutTestInstance := nil;
  end;
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.TimeoutTest(const iCategories: array of string;
  const iInfo: string; iTime: integer; iEvent: TNotifyEvent);
begin
  {$IFDEF DEBUG}
  if not Debugging then exit;

  if Assigned(ThreadTimeoutTestInstance) then
    raise Exception.Create(sCannotNestTimeoutTests);

  DebugServer.Write('Starting timeout test "%s" for %d seconds', [iInfo, iTime]);
  ThreadTimeoutTestInstance := TTimeoutTest.Create(iCategories, iInfo, iTime, iEvent);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.TimeoutTest(const iCategories: array of string; const iInfo: string; iData: array of const; iTime: integer; iEvent: TNotifyEvent);
begin
  {$IFDEF DEBUG}
  TimeoutTest([], Format(iInfo, iData), iTime, iEvent);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.TimeoutTest(const iInfo: string; iTime: integer; iEvent: TNotifyEvent = nil);
begin
  {$IFDEF DEBUG}
  TimeoutTest([], iInfo, iTime, iEvent);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.TimeoutTest(const iInfo: string; iData: array of const; iTime: integer; iEvent: TNotifyEvent = nil);
begin
  {$IFDEF DEBUG}
  if Debugging then
    TimeoutTest([], Format(iInfo, iData), iTime, iEvent);
  {$ENDIF DEBUG}
end;

procedure TDSDebugServer.DecCounter(const iName: string);
begin
  IncCounter(iName, -1);
end;

procedure TDSDebugServer.IncCounter(const iName: string; iValue: integer = 1);
var
  lIndex: integer;
begin
  if not Assigned(fCounts) then fCounts := TStringList.Create();
  lIndex := fCounts.IndexOf(iName);
  if lIndex > -1 then begin
    iValue := integer(fCounts.Objects[lIndex]) + iValue;
    fCounts.Objects[lIndex] := TObject(pointer(iValue));
  end
  else begin
    fCounts.AddObject(iName, TObject(pointer(iValue)));
  end;
  DebugServer.Write('Counter "%s" value is %d', [iName, iValue]);
end;

initialization
  DebugServer := TDSDebugServer.Create();
  {$IFDEF DEBUG}
  with DebugServer do begin
    ThreadName := sMainThread;
    ModuleName := GetModule;
    ProjectName := GetProject;
    MachineName := GetMachine;
  end;
  {$ENDIF DEBUG}

finalization
  with DebugServer do begin
    { global string vars will not be freed automatically, and thus
      generate a one-time memory leak (which might get hard to trace back
      here. depending on what you assign to ThreadName...) }
    ThreadName := '';
  end;

  DebugServer.Free();
  DebugServer := nil;
end.

