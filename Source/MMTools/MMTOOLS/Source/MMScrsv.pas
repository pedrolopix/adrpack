{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Fax.: +49 (0)351-8037944              =}
{=  Loewenstr.7a                = info@swiftsoft.de                     =}
{========================================================================}
{=  Actual versions on http://www.swiftsoft.de/mmtools.html             =}
{========================================================================}
{=  This code is for reference purposes only and may not be copied or   =}
{=  distributed in any format electronic or otherwise except one copy   =}
{=  for backup purposes.                                                =}
{=                                                                      =}
{=  No Delphi Component Kit or Component individually or in a collection=}
{=  subclassed or otherwise from the code in this unit, or associated   =}
{=  .pas, .dfm, .dcu, .asm or .obj files may be sold or distributed     =}
{=  without express permission from SwiftSoft.                          =}
{=                                                                      =}
{=  For more licence informations please refer to the associated        =}
{=  HelpFile.                                                           =}
{========================================================================}
{=  $Date: 12.08.98 - 13:15:42 $                                        =}
{========================================================================}
unit MMScrsv;

{$I COMPILER.INC}

{.$DEFINE _MMDEBUG}

interface

uses
{$IFDEF WIN32}
  Windows,
{$ELSE}
  WinProcs,
  WinTypes,
{$ENDIF}
  SysUtils,
  Messages,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  IniFiles,
  ExtCtrls,
  registry,
  MMObj
  {$IFDEF _MMDEBUG}
  ,MMDebug
  {$ENDIF}
  ;

type
  TPWCheckEvent = procedure(Sender: TObject; var CanClose: Boolean) of Object;
  TMMScreenSaverKind = (skFullScreen,skChildPreview,skNormalWindow,skConfigDialog,skSetPassword);

  EMMScreenSaver = class(Exception);

  {-- TMMScreenSaver ----------------------------------------------------}
  TMMScreenSaver = class(TMMComponent)
  private
    FBitmap:TBitmap;
    FColor:TColor;
    FSaveBack:Boolean;
    FPosition, FOldPos:TPoint;
    FTitle:String;
    FIniFile:TRegIniFile;
    FSection:String;
    FOnSetupDlg:TNotifyEvent;
    FOnSaverStart:TNotifyEvent;
    FOnSaverEnd:TNotifyEvent;
    FOnPasswordSuspend:TNotifyEvent;
    FOnPasswordResume:TNotifyEvent;
    FFlag:Boolean;
    FSave:Integer;
    FSavePos:TPoint;
    FSaverActive:Boolean;
    FHided:Boolean;
    FOwnerProc:Pointer;
    FOldProc:TFarProc;
    FPreviewScale:Boolean;
    FActivated:Boolean;
    FInClose:Boolean;
    FClosing:Boolean;

    function  GetPreviewMode: Boolean;
    function  GetFormParent: THandle;
    function  GetKind: TMMScreenSaverKind;
    Procedure SetTitle(aValue:String);
    function  GetSection:String;
    procedure SaverClose;
    procedure Apptest(var Msg: TMsg; var Handled: Boolean);
  protected
    procedure Loaded; override;
    procedure HideCursor;
    procedure ShowCursor;
    procedure CreateWrapper;
    procedure DestroyWrapper;
    procedure OwnerProc(var Msg: TMessage);
  public
    constructor Create(AOwner:TComponent);override;
    destructor Destroy;override;

    procedure ResizeOwner;
    procedure CreateParams(var Params: TCreateParams);
    property Kind: TMMScreenSaverKind read GetKind;
    property PreviewMode: Boolean read GetPreviewMode;
    property Bitmap:TBitmap read FBitmap;
    property FormParent: THandle read GetFormParent;
    property Inifile:TRegInifile read FIniFile;
    property Section:String read GetSection;
  published
    property OnSetupDlg: TNotifyEvent read FOnSetupDlg write FOnSetupDlg;
    property OnSaverStart: TNotifyEvent read FOnSaverStart write FOnSaverStart;
    property OnSaverEnd: TNotifyEvent read FOnSaverEnd write FOnSaverEnd;

    Property Color: TColor read FColor write FColor default clBlack;
    Property SaveBackground:Boolean read FSaveBack write FSaveBack default false;
    Property Title:String read FTitle write SetTitle;
    property PreviewScale: Boolean read FPreviewScale write FPreviewScale default True;
    property OnPasswordSuspend: TNotifyEvent read FOnPasswordSuspend write FOnPasswordSuspend;
    property OnPasswordResume: TNotifyEvent read FOnPasswordResume write FOnPasswordResume;
  end;

implementation

uses
    Consts,
    MMUtils;

var
    Kind        : TMMScreenSaverKind;
    ChildParent : THandle = 0;

{------------------------------------------------------------------------}
procedure ForceAppQuit;
begin
    Application.Terminate;
    Halt;
end;

{------------------------------------------------------------------------}
function GetParamHandle: THandle;
begin
    if ParamCount < 2 then ForceAppQuit;
    Result := 0;
    try
        Result := StrToInt(ParamStr(2));
    except
        ForceAppQuit;
    end;
end;

{------------------------------------------------------------------------}
procedure GetSaverParams;
var
    Key: string;
begin
    Kind := skNormalWindow;

    Key := UpperCase(Copy(ParamStr(1),1,2));
    if (Length(Key) >= 2) and (Key[1] = '/') then
        case Key[2] of
            'C': Kind := skConfigDialog;
            'S': Kind := skFullScreen;
            'W': Kind := skNormalWindow;
            'P': Kind := skChildPreview;
            'A': Kind := skSetPassword;
        end;

    if (Kind = skChildPreview) or (Kind = skSetPassword) then
        ChildParent := GetParamHandle;
end;

{== TMMScreenSaver ======================================================}
constructor TMMScreenSaver.Create(aOwner:TComponent);
begin
  inherited Create(aOwner);

  FPreviewScale := True;
  FBitmap := TBitmap.Create;
  FColor := clblack;
  FIniFile := TRegIniFile.Create('Control Panel\Desktop');
  FFlag := False;
end;

{-- TMMScreenSaver ------------------------------------------------------}
destructor TMMScreenSaver.Destroy;
var
   Dummy: Integer;
begin
   if not (csDesigning in ComponentState) then
   begin
       if PreviewMode then
          DestroyWrapper;
       ShowCursor;
       if FSaverActive then
       begin
          SystemParametersInfo(SPI_SETSCREENSAVEACTIVE,Word(False),@Dummy,0);
          SystemParametersInfo(SPI_SCREENSAVERRUNNING,Word(False),@Dummy,0);
          SystemParametersInfo(SPI_SETFASTTASKSWITCH,Word(True),@Dummy,0);
       end;
   end;

   FIniFile.Free;
   FBitmap.Free;

   inherited Destroy;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.Loaded;
var
   FCanvas      : TCanvas;
   DC           : HDC;
   Dummy        : Integer;
begin
   inherited Loaded;

   Application.Title := 'SCRNSAVE:'+FTitle;
   SetString(FSection,PChar(Application.Title),Length(Application.Title));

   if not (csDesigning in ComponentState) then
   begin
      case Kind of
            skConfigDialog:
                begin
                    TForm(Owner).Enabled := False;
                    if Assigned(FOnSetupDlg) then
                       FOnSetupDlg(Application);
                    ForceAppQuit;
                end;
            skFullScreen, skNormalWindow:
                begin
                    if FSaveBack then
                    begin
                        FCanvas := TCanvas.Create;
                        try
                            DC := GetDC(0);
                            try
                                FCanvas.Handle := DC;
                                with FBitmap do
                                begin
                                    Width := Screen.Width;
                                    Height:= Screen.Height;
                                    Canvas.Copyrect(Rect(0,0,Width,Height), FCanvas, Rect(0,0,Width,Height));
                                end;
                            finally
                                ReleaseDC(0, DC);
                            end;
                        finally
                            FCanvas.Free;
                        end;
                    end;

                    with (Owner as TForm) do
                    begin
                        Color := FColor;
                        Borderstyle := bsNone;
                        FormStyle := fsStayOnTop;
                        SetWindowLong(Handle,GWL_EXSTYLE,GetWindowLong(Handle,GWL_EXSTYLE) or WS_EX_TOPMOST);
                        Caption := '';
                        BorderIcons := [];
                        Setbounds(0,0,Screen.Width,Screen.Height);
                    end;
                end;
            skChildPreview:
                begin
                    with (Owner as TForm) do
                    begin
                        Color := FColor;
                        Borderstyle := bsNone;
                        FormStyle := fsNormal;
                        Caption := '';
                        BorderIcons := [];
                    end;
                    CreateWrapper;
                end;
        end;

        if Assigned(FOnSaverStart) then FOnSaverStart(Application);

        {Important!!! - Initializing Saver for System...}
        HideCursor;

        if not PreviewMode then
        begin
            SystemParametersInfo(SPI_SETSCREENSAVEACTIVE,Word(True),@Dummy,0);
            SystemParametersInfo(SPI_SCREENSAVERRUNNING,Word(True),@Dummy,0);
            SystemParametersInfo(SPI_SETFASTTASKSWITCH,Word(False),@Dummy,0);
            FSaverActive := True;
        end;

        Application.OnMessage := AppTest;
   end;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.HideCursor;
begin
    if PreviewMode then Exit;

    if not FHided then
    begin
        GetCursorPos(FSavePos);
        FSave := 0;
        while Windows.ShowCursor(False) >= 0 do Inc(FSave);
        FHided := True;
    end;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.ShowCursor;
var
    i: Integer;
begin
    if PreviewMode then Exit;

    if FHided then
    begin
        for i := 0 to FSave do Windows.ShowCursor(True);
        SetCursorPos(FSavePos.X,FSavePos.Y);
        FHided := False;
    end;
end;

{-- TMMScreenSaver ------------------------------------------------------}
function TMMScreenSaver.GetSection: string;
begin
   Result := FSection;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.SetTitle(aValue: String);
begin
   FTitle := Copy(aValue,1,15);
   Application.Title := 'SCRNSAVE:'+FTitle;
end;

{-- TMMScreenSaver ------------------------------------------------------}
Procedure TMMScreenSaver.SaverClose;
var
    CanClose: Boolean;
    hLib    : THandle;
    PCheckPW: function(Parent: THandle): Boolean; stdcall;
    Last    : THandle;
begin
   if FInClose or FClosing then Exit;

   FInClose := True;
   try
       CanClose := True;

       if not PreviewMode and _Win9x_ then
       begin
        if GetFromRegistry(HKEY_CURRENT_USER,'Control Panel\Desktop','ScreenSaveUsePassword',0) <> 0 then
        begin
           if Assigned(FOnPasswordSuspend) then FOnPasswordSuspend(Self);
           try
            ShowCursor;
            hLib := LoadLibrary('PASSWORD.CPL');
            if hLib <> 0 then
                try
                    PCheckPW := GetProcAddress(hLib, 'VerifyScreenSavePwd');
                    if Assigned(PCheckPW) then
                    begin
                        Last := GetFocus;
                        try
                            Application.NormalizeTopMosts;
                            try
                                CanClose := PCheckPW((Owner as TForm).Handle);
                            finally
                                Application.RestoreTopMosts;
                            end;
                        finally
                            SetFocus(Last);
                        end;
                    end;
                finally
                    FreeLibrary(hLib);
                end;
            HideCursor;
           finally
            if Assigned(FOnPasswordResume) then FOnPasswordResume(Self);
           end;
        end;
       end;

       if not CanClose then
       begin
        FPosition := Point(0,0);
        Exit;
       end;

       FClosing := True;

       if assigned(FOnSaverEnd) then FOnSaverEnd(Application);

       TForm(Owner).Perform(WM_CLOSE,0,0);
    finally
        FInClose := False;
    end;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.Apptest(var Msg: TMsg; var Handled: Boolean);
begin
   if FFlag or (Owner=nil) then exit;

   case Msg.Message of
    WM_MOUSEMOVE:
    begin
       if PreviewMode or (Kind = skNormalWindow) then Exit;

       if (FPosition.X = 0) and (FPosition.Y = 0) then
       begin
          FPosition:=Point(LOWORD(msg.lParam), HIWORD(msg.lParam));
          Exit;
       end;
       if (Abs(FPosition.X-LOWORD(msg.lParam))>1) or (Abs(FPosition.Y-HIWORD(msg.lParam))>1) then
       begin
        msg.message:=0;
        msg.wParam := 0;
        msg.lParam := 0;
        Handled := True;
        SaverClose;
       end;
    end;
    WM_KEYDOWN,
    WM_SYSKEYDOWN,
    WM_RBUTTONDOWN,
    WM_LBUTTONDOWN,
    WM_MBUTTONDOWN:
    begin
       if not PreviewMode then
       begin
          if (Kind = skNormalWindow) then
          begin
             if (ssAlt in KeyDataToShiftState(Msg.lParam)) then
             begin
                if (Msg.wParam <> Byte('X')) and
                   (Msg.wParam <> VK_F4) then exit;
             end
             else if (Msg.wParam <> VK_ESCAPE) then exit;
          end;

          msg.Message:= 0;
          msg.wParam := 0;
          msg.lParam := 0;
          Handled := True;
          SaverClose;
       end;
    end;
   end;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.CreateWrapper;
begin
    FOwnerProc := MakeObjectInstance(OwnerProc);
    FOldProc := TFarProc(GetWindowLong((Owner as TForm).Handle,GWL_WNDPROC));
    SetWindowLong((Owner as TForm).Handle,GWL_WNDPROC,LongInt(FOwnerProc));
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.DestroyWrapper;
begin
    if FOldProc <> nil then
        FOldProc := nil;

    if FOwnerProc <> nil then
    begin
        FreeObjectInstance(FOwnerProc);
        FOwnerProc := nil;
    end;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.OwnerProc(var Msg: TMessage);
    procedure FormProc;
    begin
        Msg.Result := CallWindowProc(FOldProc,(Owner as TForm).Handle,Msg.Msg,Msg.WParam,Msg.LParam);
    end;
begin
    try
        if Msg.Msg = WM_SHOWWINDOW then
            if (Msg.wParam <> 0) and not FActivated then
                ResizeOwner;
        FormProc;
    except
        Application.HandleException(nil);
    end;
end;

{-- TMMScreenSaver ------------------------------------------------------}
function  TMMScreenSaver.GetFormParent: THandle;
begin
    Result := MMScrSv.ChildParent;
end;

{-- TMMScreenSaver ------------------------------------------------------}
function  TMMScreenSaver.GetKind: TMMScreenSaverKind;
begin
    Result := MMScrSv.Kind;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.ResizeOwner;
var
    NewW, NewH: Integer;
    R : TRect;
begin
    if FActivated then
        Exit;

    if PreviewMode then
    begin
        GetClientRect(ChildParent,R);
        with Owner as TForm do
        begin
            NewW := R.Right-R.Left;
            NewH := R.Bottom-R.Top;
            if FPreviewScale and not FActivated then
            begin
                ScaleBy(R.Right-R.Left,Width);
            end;
            SetWindowPos(Handle,0,0,0,NewW,NewH,SWP_NOZORDER);
        end;
    end
    else
        (Owner as TForm).SetBounds(0,0,Screen.Width,Screen.Height);

    FActivated := True;
end;

{-- TMMScreenSaver ------------------------------------------------------}
function  TMMScreenSaver.GetPreviewMode: Boolean;
begin
    Result := Kind = skChildPreview;
end;

{-- TMMScreenSaver ------------------------------------------------------}
procedure TMMScreenSaver.CreateParams(var Params: TCreateParams);
begin
    if PreviewMode then
    begin
        Params.WndParent    := FormParent;
        Params.Style        := Params.Style and not WS_POPUP;
        Params.Style        := Params.Style or WS_CHILD;
    end;
end;

var
    Mutex      : THandle;
    hLib       : THandle;
    PChangePwd : function(a: PChar; ParentHandle: THandle; b, c :Integer): Integer; stdcall;

initialization
    if DesignMode then Exit;
    
    ShowWindow(Application.Handle,SW_HIDE);
    IsLibrary := False;
    GetSaverParams;

    if Kind = skSetPassword then
    begin
        if _Win9x_ then
        begin
            hLib    := LoadLibrary('MPR.DLL');
            if hLib <> 0 then
                try
                    PChangePwd := GetProcAddress(hLib,'PwdChangePasswordA');
                    if Assigned(PChangePwd) then
                        PChangePwd('SCRSAVE',ChildParent,0,0);
                finally
                    FreeLibrary(hLib);
                end;
        end;
        ForceAppQuit;
    end;
    Mutex := CreateMutex(nil,False,PChar('MMToolsScreenSaver'+
                                         ChangeFileExt(ExtractFileName(Application.ExeName),'')));
    if WaitForSingleObject(Mutex,10000) = WAIT_TIMEOUT then
        ForceAppQuit;

finalization
    if Mutex <> 0 then
    begin
        ReleaseMutex(Mutex);
        CloseHandle(Mutex);
    end;
    ShowWindow(Application.Handle,SW_SHOW);
end.
