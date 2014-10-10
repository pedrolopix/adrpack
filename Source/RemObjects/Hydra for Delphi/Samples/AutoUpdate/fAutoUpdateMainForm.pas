unit fAutoUpdateMainForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  uROClient, uROClientIntf, uRORemoteService, uROBinMessage, uROIndyHTTPChannel,
   uROIndyTCPChannel,
  uHYAutoUpdateClient, uROWinInetHttpChannel, HydraAutoUpdate_Intf,
  ExtCtrls, ComCtrls, Buttons, ImgList, ActnList, uHYFileUtils,
  dmAutoUpdateClientData;

const
  { Image indexes }
  img_Downloading = 5;
  img_Downloaded = 4;
  img_ToDownload = 3;
  img_Resume = 6;

  { Messages }
  msg_FirstInstructions          = 'Click the Check for Updates button to see if there are any updates available.';
  msg_InstructionsOnUpdatesFound = 'The following %d updates were found. '+
                                   'Click the Download Updates button to download them and update your application.';

  msg_DownloadingFile            = 'Downloading file %s...';
  msg_FinishedDownloadingFile    = 'Download of file %s is complete';
  msg_DownloadUpdatesComplete    = 'The download is complete';
  msg_UserInterrupted            = 'Download interrupted by user';
  msg_NoUpdatesAvailable         = 'There are no updates available on the server';
  msg_UpdateFinalized            = 'The updates have been installed successfully';
  msg_UpdateFailed               = 'Some updates have not been installed correctly';
  msg_ConfirmInterruptDownload   = 'Are you sure you want to interrupt the download of the updates?';

type
  TAutoUpdateMainForm = class(TForm)
    pMain: TPanel;
    Image2: TImage;
    Information: TGroupBox;
    lvUpdateList: TListView;
    bbDownload: TBitBtn;
    bbClose: TBitBtn;
    Bevel1: TBevel;
    bbAbout: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lbStatusMessage: TLabel;
    pbFileProgress: TProgressBar;
    pbTotalProgress: TProgressBar;
    ActionList: TActionList;
    ImageList: TImageList;
    actCheckUpdates: TAction;
    actDownloadUpdates: TAction;
    actClose: TAction;
    actAbout: TAction;
    Label4: TLabel;
    lbInstructions: TLabel;
    Image1: TImage;
    bbCheckUpdates: TBitBtn;

    procedure actDownloadUpdatesExecute(Sender: TObject);
    procedure actCheckUpdatesExecute(Sender: TObject);
    procedure actCloseExecute(Sender: TObject);
    procedure actAboutExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);

  private
    fCurrentUpdate : THYFileUpdateInfo;

    { Property setters and getters }
    function GetStatusMessage: string;
    procedure SetStatusMessage(const Value: string);

    function GetInstructions: string;
    procedure SetInstructions(const Value: string);

  protected
    { Misc }
    function FindListItem(anUpdateInfo : THYFileUpdateInfo) : TListItem;

    { Actual methods }
    procedure SetImageIndex(anItem: TListItem; anImageIndex: integer);
    procedure UpdateUI(CallProcessMessages : boolean);

    { Data module event handlers }
    procedure OnResetUpdates(Sender: TAutoUpdateClientData;
      anUpdateList: THYFileUpdateInfoArray);
    procedure OnBeginDownloadUpdates(
      Sender: THYAutoUpdateClient;
      const anUpdateList: THYFileUpdateInfoArray);
    procedure OnEndDownloadUpdates(
      Sender: THYAutoUpdateClient;
      const anUpdateList: THYFileUpdateInfoArray;
      UserInterrupted: Boolean);
    procedure OnBeginDownloadUpdate(
      Sender: THYAutoUpdateClient; UpdateInfo: THYFileUpdateInfo;
      Resumed: Boolean; Progress, Size: Integer);
    procedure OnEndDownloadUpdate(
      Sender: THYAutoUpdateClient; UpdateInfo: THYFileUpdateInfo);
    procedure OnDownloadProgress(Sender: THYAutoUpdateClient;
      UpdateInfo: THYFileUpdateInfo; Progress: Integer;
      var Continue: Boolean);
    procedure OnUpdatesFound(
      Sender: THYAutoUpdateClient; const anUpdateList: THYFileUpdateInfoArray;
      Resumable: Boolean);
    procedure OnUpdatesNotFound(Sender: THYAutoUpdateClient);
    procedure OnVerityUpdateStatus(
      Sender: THYAutoUpdateClient; var Status: THYUpdateStatus;
      const ServerUpdateID, UserData: String);

  public
    constructor Create(aOwner : TComponent); override;

    property StatusMessage : string read GetStatusMessage write SetStatusMessage;
    property Instructions : string read GetInstructions write SetInstructions;
  end;

var
  AutoUpdateMainForm: TAutoUpdateMainForm;

implementation

{$R *.dfm}

uses
  INIFiles, TypInfo, fAboutForm;

constructor TAutoUpdateMainForm.Create(aOwner: TComponent);
begin
  inherited;

  { Initializes the data module and assigns the event handlers to update the UI }
  with AutoUpdateClientData do begin
    OnResetUpdates := Self.OnResetUpdates;

    AutoUpdateClient.OnBeginDownloadUpdate := OnBeginDownloadUpdate;
    AutoUpdateClient.OnBeginDownloadUpdates := OnBeginDownloadUpdates;
    AutoUpdateClient.OnEndDownloadUpdate := OnEndDownloadUpdate;
    AutoUpdateClient.OnEndDownloadUpdates := OnEndDownloadUpdates;
    AutoUpdateClient.OnDownloadProgress := OnDownloadProgress;
    AutoUpdateClient.OnUpdatesFound := OnUpdatesFound;
    AutoUpdateClient.OnUpdatesNotFound := OnUpdatesNotFound;
    AutoUpdateClient.OnVerityUpdateStatus := OnVerityUpdateStatus;
  end;


  { Finishes the form's setup }
  Instructions := msg_FirstInstructions;
end;

procedure TAutoUpdateMainForm.OnResetUpdates(Sender : TAutoUpdateClientData; anUpdateList : THYFileUpdateInfoArray);
var i, percent : integer;
    item : TListItem;
begin
  with lvUpdateList do try
    Items.BeginUpdate;
    try
      Items.Clear;
      if (anUpdateList=NIL) then Exit;

      for i := 0 to (anUpdateList.Count-1) do begin
        item := Items.Add;
        item.Caption := ExtractFileName(anUpdateList[i].FileName);
        item.SubItems.Add(IntToStr(anUpdateList[i].Size));
        item.SubItems.Add(DateTimeToStr(anUpdateList[i].TimeStamp));

        percent := (anUpdateList[i].DownloadProgress*100) div anUpdateList[i].Size;
        item.SubItems.Add(IntToStr(percent)+'%');
        item.SubItems.Add(ExtractFileDir(anUpdateList[i].FileName));

        item.Data := anUpdateList[i];
      end;
    finally
      UpdateUI(FALSE); // Adjusts images and progress bars

      Items.EndUpdate;
    end;
  finally
    actDownloadUpdates.Enabled := (anUpdateList<>NIL) and (anUpdateList.Count>0);
  end;
end;

function TAutoUpdateMainForm.GetInstructions: string;
begin
  result := lbInstructions.Caption
end;

procedure TAutoUpdateMainForm.SetInstructions(const Value: string);
begin
  lbInstructions.Caption := Value
end;

function TAutoUpdateMainForm.GetStatusMessage: string;
begin
  result := lbStatusMessage.Caption
end;

procedure TAutoUpdateMainForm.SetStatusMessage(const Value: string);
begin
  lbStatusMessage.Caption := Value
end;

procedure TAutoUpdateMainForm.actCheckUpdatesExecute(Sender: TObject);
begin
  StatusMessage := '';
  AutoUpdateClientData.CheckForUpdates;
end;

procedure TAutoUpdateMainForm.actDownloadUpdatesExecute(Sender: TObject);
begin
  if not AutoUpdateClientData.DownloadUpdates
    then MessageDlg(msg_UpdateFailed, mtWarning, [mbOK], 0)
    else MessageDlg(msg_UpdateFinalized, mtInformation, [mbOK], 0);
end;

procedure TAutoUpdateMainForm.actCloseExecute(Sender: TObject);
begin
  Close;
end;

procedure TAutoUpdateMainForm.actAboutExecute(Sender: TObject);
begin
  ShowAboutDialog(Self);
end;

procedure TAutoUpdateMainForm.SetImageIndex(anItem : TListItem; anImageIndex : integer);
begin
  anItem.ImageIndex := anImageIndex;
  anItem.StateIndex := anImageIndex;
end;

function TAutoUpdateMainForm.FindListItem(
  anUpdateInfo: THYFileUpdateInfo): TListItem;
var i : integer;
begin
  result := NIL;
  for i := 0 to (lvUpdateList.Items.Count-1) do
    if (lvUpdateList.Items[i].Data=anUpdateInfo) then begin
      result := lvUpdateList.Items[i];
      Break;
    end;
end;

procedure TAutoUpdateMainForm.UpdateUI(CallProcessMessages : boolean);
var i : integer;
    upd : THYFileUpdateInfo;
begin
  // Updates thelist view images
  with lvUpdateList do begin
    for i := 0 to (Items.Count-1) do begin
      upd := THYFileUpdateInfo(Items[i].Data);

      if (upd.DownloadProgress>=upd.Size) then SetImageIndex(Items[i], img_Downloaded)
      else if (upd=fCurrentUpdate) then begin
        SetImageIndex(Items[i], img_Downloading);
        lvUpdateList.Selected := Items[i];
        Items[i].MakeVisible(FALSE);
      end
      else if (upd.DownloadProgress>0) then SetImageIndex(Items[i], img_Resume)

      else SetImageIndex(Items[i], img_ToDownload);
    end;
  end;

  // Updates the progress bars
  with AutoUpdateClientData.AutoUpdateClient do begin
    if Downloading then begin
      if (fCurrentUpdate<>NIL)
        then pbFileProgress.Position := fCurrentUpdate.DownloadProgress
        else pbFileProgress.Position := 0;

      pbTotalProgress.Position := DownloadProgress;
      pbTotalProgress.Max := DownloadSize;
    end
    else begin
      pbFileProgress.Position := 0;
      pbTotalProgress.Position := 0;
      pbTotalProgress.Max := 0;
    end;
  end;

  Application.ProcessMessages;
end;

procedure TAutoUpdateMainForm.OnBeginDownloadUpdates(
  Sender: THYAutoUpdateClient; const anUpdateList: THYFileUpdateInfoArray);
begin
  actCheckUpdates.Enabled := FALSE;
end;

procedure TAutoUpdateMainForm.OnEndDownloadUpdates(
  Sender: THYAutoUpdateClient; const anUpdateList: THYFileUpdateInfoArray;
  UserInterrupted: Boolean);
begin
  actDownloadUpdates.Enabled := FALSE;
  actCheckUpdates.Enabled := TRUE;

  Instructions := msg_FirstInstructions;

  if not UserInterrupted
    then StatusMessage := msg_DownloadUpdatesComplete
    else StatusMessage := msg_UserInterrupted;

  UpdateUI(FALSE);
end;

procedure TAutoUpdateMainForm.OnBeginDownloadUpdate(
  Sender: THYAutoUpdateClient; UpdateInfo: THYFileUpdateInfo;
  Resumed: Boolean; Progress, Size: Integer);
begin
  fCurrentUpdate := UpdateInfo;
  StatusMessage := Format(msg_DownloadingFile, [ExtractFileName(UpdateInfo.FileName)]);
end;

procedure TAutoUpdateMainForm.OnEndDownloadUpdate(
  Sender: THYAutoUpdateClient; UpdateInfo: THYFileUpdateInfo);
begin
  lvUpdateList.Selected := NIL;
  fCurrentUpdate := NIL;
  StatusMessage := '';
end;

procedure TAutoUpdateMainForm.OnDownloadProgress(
  Sender: THYAutoUpdateClient; UpdateInfo: THYFileUpdateInfo;
  Progress: Integer; var Continue: Boolean);
begin
  UpdateUI(TRUE);
end;

procedure TAutoUpdateMainForm.OnVerityUpdateStatus(Sender: THYAutoUpdateClient; var Status: THYUpdateStatus;
  const ServerUpdateID, UserData: String);
begin
  case Status of
    usNoUpdates : begin
      OnUpdatesNotFound(Sender);
    end;
  end;
end;

procedure TAutoUpdateMainForm.OnUpdatesFound(Sender: THYAutoUpdateClient;
  const anUpdateList: THYFileUpdateInfoArray; Resumable: Boolean);
begin
  Instructions := Format(msg_InstructionsOnUpdatesFound, [anUpdateList.Count]);
end;

procedure TAutoUpdateMainForm.OnUpdatesNotFound(Sender: THYAutoUpdateClient);
begin
  Instructions := msg_NoUpdatesAvailable;
end;

procedure TAutoUpdateMainForm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  with AutoUpdateClientData.AutoUpdateClient do begin
    if Downloading then begin
      CanClose := MessageDlg(msg_ConfirmInterruptDownload, mtWarning, [mbYes, mbNO], 0)=mrYes;
      StopDownload;

      while not Downloading do ;
    end;
  end;
end;

end.
