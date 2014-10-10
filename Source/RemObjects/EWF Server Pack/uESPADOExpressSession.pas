unit uESPADOExpressSession;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses Classes, uESPSessions, uESPDBSession, DB, ADODB;

type
  { TESPADOExpressSessionManager }
  TESPADOExpressSessionManager = class(TESPDBSessionManager)
  private
    fConnection: TADOConnection;

  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    procedure ExecuteSQLCommand(const aSQLCommand: string); override;
    function OpenDataset(const aSQLCommand: string): TDataset; override;

  public

  published
    property ADOConnection: TADOConnection read fConnection write fConnection;
  end;

implementation

{ TESPADOExpressSessionManager }

procedure TESPADOExpressSessionManager.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation = opRemove) and (AComponent = fConnection) then begin
    fConnection := nil;
  end;
end;

procedure TESPADOExpressSessionManager.ExecuteSQLCommand(
  const aSQLCommand: string);
var
  ra: integer;
begin
  fConnection.Execute(aSQLCommand, ra);
end;

function TESPADOExpressSessionManager.OpenDataset(
  const aSQLCommand: string): TDataset;
begin
  result := TADODataSet.Create(nil);
  try
    TADODataSet(result).Connection := fConnection;
    TADODataSet(result).CommandText := aSQLCommand;
    TADODataSet(result).Open;
  except
    result.Free;
    //result := NIL;
    raise
  end;
end;

end.

