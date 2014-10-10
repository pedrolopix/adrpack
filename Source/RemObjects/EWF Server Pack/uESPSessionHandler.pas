unit uESPSessionHandler;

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

uses Classes, uESPSessions, HTTPApp;

type
  { TESPSessionHandler }
  TESPSessionHandler = class(TESPSessionHandler)
  protected
    function GetSessionID: TSessionID; override;

  private
    constructor Create(aOwner: TComponent); override;
  end;

implementation

uses cxWebModule, SysUtils, uESPSessionsRes, uESPConsts;

{ TESPSessionHandler }

constructor TESPSessionHandler.Create(aOwner: TComponent);
begin
  inherited;

  if not (aOwner is TcxWebHomeDataModule) then raise Exception.CreateFmt(err_InvalidOwner, [ClassName, TcxWebHomeDataModule.ClassName]);
end;

function TESPSessionHandler.GetSessionID: TSessionID;
var
  sessionid: string;
begin
  sessionid := TcxWebHomeDataModule(Owner).Request.CookieFields.Values[EWFCookieName];
  if (sessionid = '') then
    CreateGUID(result)
  else
    result := StringToGUID(sessionid);
end;

end.

