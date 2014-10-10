library SampleTarget;

uses
  ShareMem, { You need this! }
  SysUtils,
  Windows,
  SampleTargetImpl in 'SampleTargetImpl.pas',
  uDSDebugServerTargets in 'uDSDebugServerTargets.pas';

resourcestring
  sxInvalidTargetIndex = 'Invalid Target Index';

function DebugServerGetTargetCount:integer; stdcall;
begin
  result := 1
end;

function DebugServerGetTargetFactory(iIndex:integer):IDebugServerTargetFactory; stdcall;
begin
  case iIndex of
    0:result := TSampleTargetFactory.Create;
    else raise ERangeError.Create(sxInvalidTargetIndex);
  end;
end;

exports
  DebugServerGetTargetCount,
  DebugServerGetTargetFactory;

begin
  { TODO -oUser -cConsole Main : Insert code here }
end.
