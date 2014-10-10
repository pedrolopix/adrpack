unit uESPTableDirBrowser;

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

uses
  Windows,
  SysUtils,
  Messages,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  Menus,
  StdCtrls,
  ExtCtrls,
  cxWebModule,
  cxWebData,
  cxWebExtData,
  uESPDirMapper,
  uESPWebFileUpload;

type
  TESPTableDirBrowser = class(TComponent)
  private
    FESPUploader: TESPWebFileUpload;
    FCurrentLocalDir: string;
    FDirectoryMapper: TESPDirMapper;
    fUserOnActivate: TNotifyEvent;
    fEnabled: boolean;

    FWebDataSource: TcxWebDataSource;
    function GetWebPageModule: TcxWebPageModule;
    procedure SetEnabled(const Value: boolean);
    procedure SetWebDataSource(newValue: TcxWebDataSource);
    procedure SetDirectoryMapper(newValue: TESPDirMapper);
    procedure SetESPUploader(newValue: TESPWebFileUpload);
  protected
    function RunTime: Boolean;

    procedure DoOnActivate(aSender: TObject);

    procedure InternalOnActivate(aSender: TObject); virtual;

    property WebPageModule: TcxWebPageModule read GetWebPageModule;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Enabled: boolean read fEnabled write SetEnabled;
    property WebDataSource: TcxWebDataSource read FWebDataSource write SetWebDataSource;
    property DirectoryMapper: TESPDirMapper read FDirectoryMapper write SetDirectoryMapper;
    property CurrentLocalDir: string read FCurrentLocalDir write FCurrentLocalDir;
    property ESPUploader: TESPWebFileUpload read FESPUploader write SetESPUploader;
  end; { TESPTableDirBrowser }
implementation

uses uESPConsts;

procedure TESPTableDirBrowser.SetWebDataSource(newValue: TcxWebDataSource);
begin
  if FWebDataSource <> newValue then begin
    FWebDataSource := newValue;

    if RunTime = False then begin
      FWebDataSource.Fields.Clear;

      with FWebDataSource.Fields.Add do begin
        ValueType := IntegerType;
        DisplayLabel := 'Nr.';
        SortingOrder := wsoAscending;
      end; // with
      with FWebDataSource.Fields.Add do begin
        ValueType := StringType;
        DisplayLabel := '#';
      end; // with
      with FWebDataSource.Fields.Add do begin
        ValueType := StringType;
        DisplayLabel := 'Name';
      end; // with
      with FWebDataSource.Fields.Add do begin
        ValueType := StringType;
        DisplayLabel := 'Size';
      end; // with
      with FWebDataSource.Fields.Add do begin
        ValueType := StringType;
        DisplayLabel := 'Last modified';
      end; // with
    end;

    if newValue <> nil then
      newValue.FreeNotification(Self);
  end;
end; { SetWebDataSource }

procedure TESPTableDirBrowser.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if Operation = opRemove then begin
    if AComponent = FWebDataSource then
      FWebDataSource := nil;
  end;
  if Operation = opRemove then begin
    if AComponent = FDirectoryMapper then
      FDirectoryMapper := nil;
  end;
  if Operation = opRemove then begin
    if AComponent = FESPUploader then
      FESPUploader := nil;
  end;
end; { Notification }

destructor TESPTableDirBrowser.Destroy;
begin
  { ToDo: Free allocated memory and created objects here. }
  inherited Destroy;
end; { Destroy }

constructor TESPTableDirBrowser.Create(AOwner: TComponent);
{ Creates an object of type TESPTableDirBrowser, and initializes properties. }
var
  i: integer;
begin
  inherited Create(AOwner);

  if not (aOwner is TcxWebPageModule) then raise Exception.Create(ClassName + ' can only be owned by a TcxWebPageModule');

  for i := 0 to (Owner.ComponentCount - 1) do
    if (Owner.Components[i] is TESPTableDirBrowser) and (Owner.Components[i] <> Self) then
      raise ESPTableDirBrowserAlreadyPresent.Create('You can only have one ' + ClassName +
        ' at a time');
end; { Create }

function TESPTableDirBrowser.GetWebPageModule: TcxWebPageModule;
begin
  result := TcxWebPageModule(Owner);
end;

procedure TESPTableDirBrowser.SetEnabled(const Value: boolean);
begin
  fEnabled := Value;

  if not (csDesigning in ComponentState) then begin
    if Value then begin
      // Hooks the new event handlers
      if Assigned(WebPageModule.OnActivate) then fUserOnActivate := WebPageModule.OnActivate;

      WebPageModule.OnActivate := DoOnActivate;
    end

    else begin
      // Restores event handlers
      WebPageModule.OnActivate := fUserOnActivate;
    end;
  end;
end;

procedure TESPTableDirBrowser.DoOnActivate(aSender: TObject);
begin
  if Assigned(fUserOnActivate) then fUserOnActivate(aSender);

  InternalOnActivate(aSender);
end;

procedure TESPTableDirBrowser.InternalOnActivate(aSender: TObject);
var
  I: Integer;
  s: string;
  sRequestedDir, sRequestedDirTemp: string;
  sRootDir: string;
  sLocalDir: string;
  sParam, sImage: string;
  SL: TStringList;
  ReadSubDirs, AllowDownload, IsDir: boolean;
begin
  sRequestedDir := GetWebPageModule.Request.QueryFields.Values['Dir'];
  if (sRequestedDir <> '') and (assigned(FWebDataSource)) and (assigned(FDirectoryMapper)) then begin
    sLocalDir := '';
    if FDirectoryMapper.DirIsMapped(sRequestedDir, sRootDir, ReadSubDirs, AllowDownload) then
      sLocalDir := FDirectoryMapper.RemoteDirToLocalDir(sRequestedDir);
    if sLocalDir <> '' then begin
      FCurrentLocalDir := sLocalDir;
      if assigned(FESPUploader) then
        FESPUploader.UploadDir := sLocalDir;
    end;
    if FDirectoryMapper.LoadData(sLocalDir, ReadSubDirs) then begin
      for I := 0 to FDirectoryMapper.Files.Count - 1 do {// Iterate} begin
        with FWebDataSource do begin
          InsertRecord(FocusedRowIndex);
          //Counter
          SetEditValue(0, i + 1, [dtValue, dtText, dtKey]);

          IsDir := SameText(rsDirectory, FDirectoryMapper.GetDisplayText(i, 2));

          //Image
          sImage := '';
          if (IsDir) and (FDirectoryMapper.DirectoryImage <> '') then
            sImage := '<IMG SRC="' + FDirectoryMapper.DirectoryImage + '">'
          else if (FDirectoryMapper.FileImage <> '') then
            sImage := '<IMG SRC="' + FDirectoryMapper.FileImage + '">';
          if (sImage <> '') then
            SetEditValue(1, sImage, [dtValue, dtText, dtKey]);

          //Directory/Filename
          if IsDir then
            sParam := '?Dir='
          else
            sParam := '?File=';

          if IsDir then begin
            if FDirectoryMapper.GetDisplayText(i, 1) = '.' then
              s := '<a href="' + GetWebPageModule.Name + sParam +
                sRootDir + '">' + FDirectoryMapper.GetDisplayText(i, 1) + '</a>'
            else if FDirectoryMapper.GetDisplayText(i, 1) = '..' then begin
              SL := TStringList.Create;
              try
                sRequestedDirTemp := StringReplace(sRequestedDir, '\', '","',
                  [rfReplaceAll]);
                SL.CommaText := '"' + sRequestedDirTemp + '"';
                if SL.Count > 1 then
                  SL.Delete(SL.Count - 1);
                sRequestedDirTemp := SL.CommaText;
                sRequestedDirTemp :=
                  StringReplace(sRequestedDirTemp, ',', '\', [rfReplaceAll]);
                sRequestedDirTemp :=
                  StringReplace(sRequestedDirTemp, '"', '', [rfReplaceAll]);

                s := '<a href="' + GetWebPageModule.Name + sParam +
                  ExcludeTrailingPathDelimiter(sRequestedDirTemp)
                  + '">' + FDirectoryMapper.GetDisplayText(i, 1) + '</a>';
              finally
                SL.Free;
              end;
            end
            else
              s := '<a href="' + GetWebPageModule.Name + sParam +
                IncludeTrailingPathDelimiter(sRequestedDir) +
                FDirectoryMapper.GetDisplayText(i, 1)
                + '">' + FDirectoryMapper.GetDisplayText(i, 1) + '</a>';
          end
          else if AllowDownload then
            s := '<a href="' + GetWebPageModule.Name + sParam +
              IncludeTrailingPathDelimiter(sRequestedDir) +
              FDirectoryMapper.GetDisplayText(i, 1)
              + '">' + FDirectoryMapper.GetDisplayText(i, 1) + '</a>'
          else
            s := FDirectoryMapper.GetDisplayText(i, 1);

          SetEditValue(2, s, [dtValue, dtText, dtKey]);

          //Type/Size
          s := FDirectoryMapper.GetDisplayText(i, 2);
          SetEditValue(3, s, [dtValue, dtText, dtKey]);

          //Last Modified
          s := FDirectoryMapper.GetDisplayText(i, 3);
          SetEditValue(4, s, [dtValue, dtText, dtKey]);

          PostEdit('');
        end; // with
      end; // for
    end;
  end;

end;

procedure TESPTableDirBrowser.SetDirectoryMapper(newValue: TESPDirMapper);
begin
  if FDirectoryMapper <> newValue then begin
    FDirectoryMapper := newValue;
    { ToDo: Place code here to respond to the TESPDirMapper link being established, if necessary. }
    if newValue <> nil then
      newValue.FreeNotification(Self);
  end;
end; { SetDirectoryMapper }

procedure TESPTableDirBrowser.SetESPUploader(newValue: TESPWebFileUpload);
begin
  if FESPUploader <> newValue then begin
    FESPUploader := newValue;
    { ToDo: Place code here to respond to the TcxWebFileUpload link being established, if necessary. }
    if newValue <> nil then
      newValue.FreeNotification(Self);
  end;
end; { SetESPUploader }

function TESPTableDirBrowser.RunTime: Boolean;
begin
  RunTime := not (csDesigning in ComponentState);
end;

initialization
finalization

end.

