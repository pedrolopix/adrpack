unit uDSDebugServerTimeoutTest;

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
  Windows,SysUtils,
  Classes, SyncObjs;

type
  TTimeouttestStatus = (ttsWaiting, ttsEndedSuccessfully, ttsTimeout, ttsUnknownEndReason);

  TTimeoutTest = class(TThread)
  private
    fInfos: TStringList;
    fNotifyEvent: TNotifyEvent;
    fTime: integer;
    fCriticalSection: TCriticalSection;
    fEvent: TEvent;
    fStatus: TTimeouttestStatus;
    fThreadID: cardinal;
    fCategories: array of string;
  protected
    procedure Execute; override;
  public
    constructor Create(const iCategories: array of string; const iInfo: string; iTime: integer; iEvent: TNotifyEvent); reintroduce;
    destructor Destroy; override;
    procedure EndTest(const iInfo: string);
    property Status: TTimeouttestStatus read fStatus;
  end;

implementation

uses
  uDSDebugServer;

resourcestring
  sTimeoutTestHasTimedOut = 'TimeoutTest has timed out.';

  { TTimeoutTest }

constructor TTimeoutTest.Create(const iCategories: array of string; const iInfo: string; iTime: integer; iEvent: TNotifyEvent);
begin
  inherited Create(true);
  fInfos := TStringList.Create();
  fCriticalSection := TCriticalSection.Create();
  fEvent := TEvent.Create(nil, true, false, '');

  fInfos.Add(iInfo);
  fTime := iTime;
  fNotifyEvent := iEvent;
  fStatus := ttsWaiting;
  fThreadID := GetCurrentThreadId();

  Resume();
end;

destructor TTimeoutTest.Destroy;
begin
  FreeAndNil(fInfos);
  FreeAndNil(fCriticalSection);
  FreeAndNil(fEvent);
  inherited;
end;

procedure TTimeoutTest.EndTest(const iInfo: string);
begin
  fEvent.SetEvent();
end;

procedure TTimeoutTest.Execute;
begin
  case WaitForSingleObject(THandle(fEvent.Handle), fTime * 1000) of { fTime is in seconds }
    WAIT_OBJECT_0: begin
        fStatus := ttsEndedSuccessfully;
        FreeOnTerminate := true;
      end;
    WAIT_TIMEOUT: begin
        fStatus := ttsTimeout;
        DebugServer.Write(fCategories, sTimeoutTestHasTimedOut, fInfos);
      end;
  else begin
      fStatus := ttsUnknownEndReason;
    end;
  end;
end;

end.

