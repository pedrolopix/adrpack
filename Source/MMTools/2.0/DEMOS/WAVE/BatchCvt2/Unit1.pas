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
{=  $Date: 09.03.98 - 20:49:35 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  MMObj, MMCstDlg, MMACMDlg, StdCtrls, MMGauge, MMACMCvt, MMHook, MMDesign,
  MMWave, MMDSPObj, MMTrigg, MMSystem;

type
  TForm1 = class(TForm)
    Trigger: TMMTrigger;
    SrcFile: TMMWaveFile;
    MMDesigner1: TMMDesigner;
    ACMConverter: TMMACMConverter;
    btnStart: TButton;
    btnStop: TButton;
    Gauge: TMMGauge;
    ListBox: TListBox;
    btnFile: TButton;
    ACM: TMMACM;
    WaveOpenDialog: TMMWaveOpenDialog;
    MMDSPInterface1: TMMDSPInterface;
    procedure btnFileClick(Sender: TObject);
    procedure btnStartClick(Sender: TObject);
    procedure btnStopClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure TriggerOpen(Sender: TObject);
    procedure TriggerClose(Sender: TObject);
    procedure TriggerBufferReady(Sender: TObject; lpWaveHdr: PWaveHdr);
    procedure TriggerStop(Sender: TObject);
    procedure MMDSPInterface1Open(Sender: TObject);
    procedure MMDSPInterface1BufferReady(Sender: TObject;
      lpWaveHdr: PWaveHdr);
    procedure MMDSPInterface1Close(Sender: TObject);
  public
    FileIndex: integer;
    Stopping : Boolean;
    hFile: integer;
    procedure ConvertFile(Index: integer);
    procedure ShowProgress;
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

{------------------------------------------------------------------------------}
procedure TForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   // Close the form only if we not converting !
   CanClose := (trClose in Trigger.State);
end;

{------------------------------------------------------------------------------}
procedure TForm1.btnFileClick(Sender: TObject);
begin
   if WaveOpenDialog.Execute then
   begin
      ListBox.Items.Add(WaveOpenDialog.FileName);
      btnStart.Enabled := True;
   end;
end;

{------------------------------------------------------------------------------}
procedure TForm1.btnStartClick(Sender: TObject);
begin
   if ACM.ChooseFormat(nil,'') then
   begin
      FileIndex := 0;
      Stopping  := False;
      ConvertFile(FileIndex);
   end;
end;

{------------------------------------------------------------------------------}
procedure TForm1.btnStopClick(Sender: TObject);
begin
   Stopping := True;
   Trigger.Close;
end;

{------------------------------------------------------------------------------}
procedure TForm1.ConvertFile(index: integer);
var
   FName: String;
begin
   try
      ListBox.ItemIndex := index;

      FName := ListBox.Items[FileIndex];

      // load the source file
      SrcFile.Wave.FileName := FName;

      // set the destination format
      ACMConverter.PWaveFormat := ACM.PWaveFormat;

      // start the conversion
      Trigger.Start;
   except
      Stopping := True;
      Trigger.Stop;
      raise;
   end;
end;

{------------------------------------------------------------------------------}
procedure TForm1.TriggerOpen(Sender: TObject);
begin
   // converting started so we adjust some controls
   Gauge.Visible := True;
   btnStart.Enabled := False;
   btnStop.Enabled := True;
end;

{------------------------------------------------------------------------------}
procedure TForm1.TriggerStop(Sender: TObject);
begin
   // the file was done so we can close the trigger to prepare for the next file
   Trigger.Close;
end;

{------------------------------------------------------------------------------}
procedure TForm1.TriggerClose(Sender: TObject);
begin
   // Trigger has closed so we can prepare the next file
   inc(FileIndex);
   if not Stopping and (FileIndex < ListBox.Items.Count) then
   begin
      // convert the next file
      ConvertFile(FileIndex);
   end
   else
   begin
      Gauge.Visible := False;
      btnStart.Enabled := True;
      btnStop.Enabled := False;

      if not Stopping then
         MessageDlg('Batch conversion done.',mtInformation,[mbOK], 0);
   end;
end;

{------------------------------------------------------------------------------}
procedure TForm1.ShowProgress;
begin
   Gauge.Progress := Trunc((SrcFile.Wave.Position * 100)/SrcFile.Wave.DataSize);
end;

{------------------------------------------------------------------------------}
procedure TForm1.TriggerBufferReady(Sender: TObject; lpWaveHdr: PWaveHdr);
begin
   // this event occurs in a different thread so we must snchronize to the VCL
   Trigger.SynchronizeVCL(ShowProgress);
end;

{------------------------------------------------------------------------------}
procedure TForm1.MMDSPInterface1Open(Sender: TObject);
var
   FName: String;
begin

   // the pipe has opened, create the destination file

   // build a unique FileName for destination: "FName.raw"
   FName := ChangeFileExt(SrcFile.Wave.FileName,'.raw');

   // delete the DestFile
   DeleteFile(FName);

   hFile := FileCreate(FName);
end;

{------------------------------------------------------------------------------}
procedure TForm1.MMDSPInterface1Close(Sender: TObject);
begin
   // the pipe has closed, close the destination file
   FileClose(hFile);
   hFile := -1;
end;

{------------------------------------------------------------------------------}
procedure TForm1.MMDSPInterface1BufferReady(Sender: TObject; lpWaveHdr: PWaveHdr);
begin
   // we got a buffer with data, write it out
   FileWrite(hFile,lpWaveHdr^.lpData^,lpWaveHdr^.dwBytesRecorded);
end;

end.
