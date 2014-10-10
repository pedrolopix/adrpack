program DsSimpleTest;

{$APPTYPE CONSOLE}

uses eDebugServer;

var Data:string;

procedure WorkRecursively(iLevel, iStopAtLevel:integer);
var i,j:integer;
begin
  Debugserver.EnterMethod('WorkRecursively(%d,%d)',[iLevel,iStopAtLevel]);
  try

  if iLevel < iStopAtLevel then begin
    DebugServer.Write('Doing some work on level %d',[iLevel]);
    DebugServer.WriteHexDump('SomeBinarydata',Data);
    DebugServer.Write('Some further random number %d',[Random(2000)]);
    for i := 0 to Random(3) do WorkRecursively(iLevel+1,iStopAtLevel);
    for j := 0 to 10 do Data := Data+chr(Random(256));
  end;

  finally
    Debugserver.ExitMethod('WorkRecursively()');
  end;
end;

begin
  Writeln('DegugServer 2 sample application started.');
  DebugServer.Write('Started');
  Randomize();
  DebugServer.Write('Randomized');
  WorkRecursively(0,5);
  DebugServer.Write('Done');
  Writeln('DegugServer 2 sample application stopped.');
end.
