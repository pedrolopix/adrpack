unit uMain;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
   cxDataStorage, cxEdit, DB, cxDBData, dxmdaset, cxGridCustomTableView,
	cxGridTableView, cxGridDBTableView, dxDockControl, dxDockPanel,
   cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls,
   StrUtils, Buttons, Grids, DBGrids, cxContainer, cxLabel,
   Menus, ADODB, cxGridCardView, cxGridDBCardView, 
   cxGridBandedTableView, cxInplaceContainer, cxVGrid, cxDBVGrid, cxTL,
   cxTLData, cxDBTL, cxMaskEdit, cxImageComboBox, cxBlobEdit, ImgList,
   cxTextEdit, cxDropDownEdit, cxDBEdit, cxGridCustomPopupMenu,
   cxGridPopupMenu, ExtCtrls, dxBar, DBCtrls, dxStatusBar, cxHeader, ComCtrls, cxLookAndFeels, cxLookAndFeelPainters;

type
   TCompareLine = function(ALine: string): Boolean;
   TReadState = (RS_UNKNOWN, RS_GENERAL, RS_CTHREAD, RS_THREAD, RS_MODULE, RS_DISASS, RS_HARDWARE);

	TfrmMadExceptViewer = class(TForm)
      mdMainInfo: TdxMemData;
      CompName: TStringField;
      UserName: TStringField;
		OS: TStringField;
		SysLanguage: TStringField;
      SysUpTime: TStringField;
      ProgUpTime: TStringField;
		Memory: TStringField;
      FreeDiskSpace: TStringField;
		ProcessID: TStringField;
      ComLine: TStringField;
      EXE: TStringField;
      EXEVersion: TStringField;
      MadExceptVersion: TStringField;
      Fehlertyp: TStringField;
      Fehlermessage: TStringField;
      Date: TStringField;
      EXEDate: TStringField;
      tMainInfo: TDataSource;
      dxDockSite1: TdxDockSite;
      dpAssembler: TdxDockPanel;
      dpGeneral: TdxDockPanel;
      dpDetails: TdxTabContainerDockSite;
      dpModule: TdxDockPanel;
      dpCThread: TdxDockPanel;
      dpThread: TdxDockPanel;
      ctvMain: TcxGridDBTableView;
      cxGrid1Level1: TcxGridLevel;
      cxGrid1: TcxGrid;
		ctvMainDate: TcxGridDBColumn;
		ctvMainEXE: TcxGridDBColumn;
      ctvMainTyp: TcxGridDBColumn;
      ctvMainMessage: TcxGridDBColumn;
		cxGrid3: TcxGrid;
      ctvAssembler: TcxGridDBTableView;
		cxGridLevel2: TcxGridLevel;
      cxGrid4: TcxGrid;
      ctvModule: TcxGridDBTableView;
      cxGridLevel3: TcxGridLevel;
      lstCrashedThread: TcxGrid;
      cxGridLevel4: TcxGridLevel;
      ctvAssemblerRecId: TcxGridDBColumn;
      ctvAssemblerAdress: TcxGridDBColumn;
      ctvAssemblerAssembler: TcxGridDBColumn;
      ctvAssemblerComment: TcxGridDBColumn;
      ctvModuleAdress: TcxGridDBColumn;
      ctvModuleModule: TcxGridDBColumn;
      ctvModuleVersion: TcxGridDBColumn;
      ctvModulePath: TcxGridDBColumn;
      OpenDialog: TOpenDialog;
      mdThread: TdxMemData;
      mdThreadAdress: TStringField;
      mdThreadModule: TStringField;
      mdThreadUnit: TStringField;
      mdThreadLine: TStringField;
		mdThreadMethod: TStringField;
		mdModules: TdxMemData;
      IntegerField2: TIntegerField;
      StringField23: TStringField;
		StringField24: TStringField;
      StringField25: TStringField;
		StringField26: TStringField;
      mdAssembler: TdxMemData;
      StringField27: TStringField;
      StringField28: TStringField;
      StringField29: TStringField;
      StringField30: TStringField;
      mdThreadName: TdxMemData;
      mdThreadnameRID: TStringField;
      ctvModuleID: TcxGridDBColumn;
      ctvAssemblerID: TcxGridDBColumn;
      tThread: TDataSource;
      tModules: TDataSource;
      tAssembler: TDataSource;
      tThreadName: TDataSource;
      dxDockingManager1: TdxDockingManager;
      cvgGeneral: TcxDBVerticalGrid;
      mdMainInfoprocessors: TStringField;
      mdMainInfodisplaymode: TStringField;
      dpHardware: TdxDockPanel;
		lstCrashedThreadLevel1: TcxGridLevel;
		cxThreadDetails: TcxGridDBTableView;
      ctvCrashedThread: TcxGridDBTableView;
      mdThreadNameName: TStringField;
		mdThreadNameCrashed: TBooleanField;
      mdThreadTID: TIntegerField;
		mdThreadKommentar: TStringField;
      ctvCrashedThreadRecId: TcxGridDBColumn;
      ctvCrashedThreadRID: TcxGridDBColumn;
      ctvCrashedThreadName: TcxGridDBColumn;
      ctvCrashedThreadCrashed: TcxGridDBColumn;
      cxThreadDetailsRecId: TcxGridDBColumn;
      cxThreadDetailsAdress: TcxGridDBColumn;
      cxThreadDetailsModule: TcxGridDBColumn;
      cxThreadDetailsUnit: TcxGridDBColumn;
      cxThreadDetailsLine: TcxGridDBColumn;
      cxThreadDetailsMethod: TcxGridDBColumn;
      cxThreadDetailsTID: TcxGridDBColumn;
      cxThreadDetailsKommentar: TcxGridDBColumn;
      lstOtherThreads: TcxGrid;
      ctvOtherThreadsDetail: TcxGridDBTableView;
      ctvOtherThreads: TcxGridDBTableView;
      cxGridLevel1: TcxGridLevel;
      cxGridLevel5: TcxGridLevel;
      ctvOtherThreadsRecId: TcxGridDBColumn;
      ctvOtherThreadsRID: TcxGridDBColumn;
		ctvOtherThreadsName: TcxGridDBColumn;
		ctvOtherThreadsCrashed: TcxGridDBColumn;
      ctvOtherThreadsDetailRecId: TcxGridDBColumn;
      ctvOtherThreadsDetailAdress: TcxGridDBColumn;
		ctvOtherThreadsDetailModule: TcxGridDBColumn;
      ctvOtherThreadsDetailUnit: TcxGridDBColumn;
		ctvOtherThreadsDetailLine: TcxGridDBColumn;
      ctvOtherThreadsDetailMethod: TcxGridDBColumn;
      ctvOtherThreadsDetailTID: TcxGridDBColumn;
      ctvOtherThreadsDetailKommentar: TcxGridDBColumn;
      mdHardware: TdxMemData;
      tHardware: TDataSource;
      mdHardwareText: TStringField;
      mdHardwareParentID: TIntegerField;
      mdHardwareRID: TIntegerField;
      dpExceptionList: TdxDockPanel;
      dxLayoutDockSite1: TdxLayoutDockSite;
      dxLayoutDockSite2: TdxLayoutDockSite;
      mdMainInfoAStatus: TIntegerField;
      mdMainInfoAKommentar: TMemoField;
      ctvMainStatus: TcxGridDBColumn;
      ctvMainKommentar: TcxGridDBColumn;
		imStat: TImageList;
		cxGridPopupMenu1: TcxGridPopupMenu;
      mdAssemblerZeile: TIntegerField;
      ctvAssemblerZeile: TcxGridDBColumn;
		mdThreadRelAdress: TStringField;
      mdThreadRelLine: TStringField;
		cxThreadDetailsRelativeAdresse: TcxGridDBColumn;
      cxThreadDetailsRelLine: TcxGridDBColumn;
      ctvOtherThreadsDetailRelAdress: TcxGridDBColumn;
      ctvOtherThreadsDetailRelLine: TcxGridDBColumn;
      mdAssemblerCrashedLine: TBooleanField;
      ctvAssemblerCrashedLine: TcxGridDBColumn;
      dxBarManager1: TdxBarManager;
      dxBarButton1: TdxBarButton;
      dxBarButton2: TdxBarButton;
      popMain: TdxBarPopupMenu;
      mnuDelete: TdxBarButton;
      mdMainInfoProcessor: TStringField;
      mdMainInfowts_client_name: TStringField;
      mdMainInfosystem_resources: TStringField;
      mdMainInfocurrent_module: TStringField;
      mdMainInfomodule_date_time: TStringField;
      mdMainInfobde_version: TStringField;
      cvgGeneraldate_time: TcxDBEditorRow;
      cvgGeneralcomputer_name: TcxDBEditorRow;
      cvgGeneralwts_client_name: TcxDBEditorRow;
		cvgGeneraluser_name: TcxDBEditorRow;
		cvgGeneraloperating_system: TcxDBEditorRow;
      cvgGeneralsystem_language: TcxDBEditorRow;
      cvgGeneralsystem_up_time: TcxDBEditorRow;
		cvgGeneralprogram_up_time: TcxDBEditorRow;
      cvgGeneralProcessor: TcxDBEditorRow;
		cvgGeneralprocessors: TcxDBEditorRow;
      cvgGeneralphysical_memory: TcxDBEditorRow;
      cvgGeneralsystem_resources: TcxDBEditorRow;
      cvgGeneralfree_disk_space: TcxDBEditorRow;
      cvgGeneraldisplay_mode: TcxDBEditorRow;
      cvgGeneralprocess_id: TcxDBEditorRow;
      cvgGeneralcommand_line: TcxDBEditorRow;
      cvgGeneralexecutable: TcxDBEditorRow;
      cvgGeneralexec__date_time: TcxDBEditorRow;
      cvgGeneralcurrent_module: TcxDBEditorRow;
      cvgGeneralmodule_date_time: TcxDBEditorRow;
      cvgGeneralversion: TcxDBEditorRow;
      cvgGeneralmadExcept_version: TcxDBEditorRow;
      cvgGeneralbde_version: TcxDBEditorRow;
      cvgGeneralexception_class: TcxDBEditorRow;
      cvgGeneralexception_message: TcxDBEditorRow;
      mdThreadRID: TIntegerField;
      mdMainInfoID: TAutoIncField;
      mdThreadNameID: TAutoIncField;
      mdHardwareID: TAutoIncField;
		mnuGotoWeb: TdxBarButton;
		dxBarButton3: TdxBarButton;
      InfoBar: TdxStatusBar;
      cxStyleRepository1: TcxStyleRepository;
		cxStyle1: TcxStyle;
      mnuDocking: TdxBarButton;
		dxDockPanel1: TdxDockPanel;
      mdUnknown: TdxMemData;
      StringField1: TStringField;
      FirstLine: TStringField;
      Content: TStringField;
      tUnknown: TDataSource;
      cxGrid2: TcxGrid;
      ctvUnknown: TcxGridDBTableView;
      cxGridLevel6: TcxGridLevel;
      ctvUnknownRecId: TcxGridDBColumn;
      ctvUnknownRID: TcxGridDBColumn;
      ctvUnknownFirstLine: TcxGridDBColumn;
      ctvUnknownContent: TcxGridDBColumn;
    tvHardware: TTreeView;
    cxHeader1: TcxHeader;
    procedure dpDetailsActiveChildChanged(Sender: TdxContainerDockSite;
      Child: TdxCustomDockControl);
      procedure Schlieen1Click(Sender: TObject);
      procedure ctvMainFocusedRecordChanged(Sender: TcxCustomGridTableView;
         APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
         ANewItemRecordFocusingChanged: Boolean);
      procedure mdHardwareFilterRecord(DataSet: TDataSet; var Accept: Boolean);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
		procedure FormCreate(Sender: TObject);
		function GetLayoutFile: string;
		function GetDockingLayoutFile: string;
      procedure File1Click(Sender: TObject);
      procedure mdMainInfoBeforeDelete(DataSet: TDataSet);
		procedure FormShow(Sender: TObject);
      procedure fromClipboard1Click(Sender: TObject);
		procedure ctvAssemblerCustomDrawCell(Sender: TcxCustomGridTableView;
         ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
         var ADone: Boolean);
      procedure cxThreadDetailsDblClick(Sender: TObject);
      procedure ctvCrashedThreadFocusedRecordChanged(
         Sender: TcxCustomGridTableView; APrevFocusedRecord,
         AFocusedRecord: TcxCustomGridRecord;
         ANewItemRecordFocusingChanged: Boolean);
      procedure cxGridPopupMenu1PopupMenus0Popup(ASenderMenu: TComponent;
         AHitTest: TcxCustomGridHitTest; X, Y: Integer);
      procedure mnuDeleteClick(Sender: TObject);
      procedure mnuGotoWebClick(Sender: TObject);
      procedure mnuDockingClick(Sender: TObject);
	 procedure FormDestroy(Sender: TObject);
	private
		DataUpdate: boolean; //wird gerade ein Datenbankupdate gemacht?
		procedure SetMSG(sMSG: string); //Statusanzeige setzen
		procedure LoadClipboard(ConfirmReload: boolean = false);
		procedure SetAllFilter; //Filter setzen
		procedure LoadDB;
		procedure SaveDB;
		function GetDataPath: string;
		procedure DisableAllControls;
		procedure EnableAllControls;
		procedure SetDataSetFilter(AActive: boolean);
		procedure StoreBugReport(AReport: TStringList);
		procedure LoadBugReport(AFile: string);
		Procedure WMCopyData( var msg: TWMCopyData ); message WM_COPYDATA;
		procedure WMDropFiles( Var msg: TWMDropFiles );	message WM_DROPFILES;
		Procedure HandleParameter( const param: String );
      Procedure UpdateTree;
 { Private-Deklarationen }
	public
 { Public-Deklarationen }
		procedure StoreLayout;
		procedure LoadLayout;
	end;

var
	frmMadExceptViewer: TfrmMadExceptViewer;

const
	BugKeyWord: array[TReadState] of string = ('', 'date/time', '', '', 'modules:', 'disassembling:', 'hardware:');
//  TReadState = (RS_UNKNOWN, RS_GENERAL, RS_CTHREAD, RS_THREAD, RS_MODULE, RS_DISASS, RS_HARDWARE);

implementation

uses uStrings, ShellAPI, clipbrd, madExcept, IniFiles, PBOnceOnly;

{$R *.dfm}

function CutFirstWord(var ALine: string): string;
var p: integer;
begin
   p := pos(' ', ALine);
	if p < 1 then begin
      Result := ALine;
      ALine := '';
   end else begin
      Result := LeftStr(ALine, p - 1);
      ALine := TrimLeft(copy(ALine, p + 1, MaxInt));
   end;
end;

function FirstWord(ALine: string): string;
var i: integer;
begin
   i := Pos(' ', ALine);
   if i < 1 then Result := ALine else Result := LeftStr(ALine, i - 1)
end;

function FirstChar(ALine: string): char;
begin
   if Length(ALine) > 0 then Result := ALine[1] else Result := #0;
end;

function IsHex(AWord: string): boolean;
var i: integer;
begin
   Result := True;
   for i := 1 to Length(AWord) do
		if not (ord(AWord[i]) in [48..58, 97..102]) then begin
         Result := False;
         break;
      end;
end;

function IsHexLine(ALine: string): Boolean;
begin
   Result := IsHex(FirstWord(ALine))
end;

function IsThreadLine(ALine: string): Boolean;
begin
   ALine := FirstWord(ALine);
   Result := IsHex(ALine) or (ALine = '>>')
end;

function IsGeneralLine(ALine: string): boolean;
begin
   Result := Pos(':', ALine) > 0;
end;

function IsHardwareLine(ALine: string): Boolean;
begin
   Result := FirstChar(ALine) in ['-', '+'];
end;

procedure RepairReportPart(APart: TStringList; CompareLine: TCompareLine);
var i: integer;
begin
   for i := APart.Count - 1 downto 1 do
      if not CompareLine(APart[i]) then begin
         APart[i - 1] := APart[i - 1] + ' ' + APart[i];
         APart.Delete(i);
      end;
end;

procedure RepairGeneral(AGeneral: TStringList);
begin
   RepairReportPart(AGeneral, IsGeneralLine);
end;

procedure RepairHardware(AHardware: TStringList);
begin
   RepairReportPart(AHardware, IsHardwareLine);
end;

procedure RepairThread(AThread: TStringList);
begin
	RepairReportPart(AThread, IsThreadLine);
end;

procedure RepairModule(AModule: TStringList);
begin
   RepairReportPart(AModule, IsHexline);
end;

procedure RepairDisassembling(ASMText: TStringList);
begin
   RepairReportPart(ASMText, IsHexline);
end;

procedure DelRows(ATable: TdxMemData);
begin
   with ATable do begin
      DisableControls;
      First;
      while not IsEmpty do
         Delete;
      EnableControls;
   end;
end;

function StringToFieldname(AName: string): string;
var i: integer;
begin
   Result := trim(AName);
   for i := 1 to Length(Result) do
		if not (Result[i] in ['A'..'z', '0'..'9']) then
         Result[i] := '_';
end;

procedure TfrmMadExceptViewer.LoadBugReport(AFile: string);
var AReport: TStringList;
begin
   if not FileExists(AFile) then exit;
   AReport := TStringList.Create;
   AReport.LoadFromFile(AFile);
   StoreBugReport(AReport);
	AReport.Free;
	SetAllFilter;
end;

function TfrmMadExceptViewer.GetLayoutFile: string;
begin
   Result := GetDataPath + 'Layout.ini';
end;

function TfrmMadExceptViewer.GetDockingLayoutFile: string;
begin
   Result := GetDataPath + 'Layout2.ini';
end;

function TfrmMadExceptViewer.GetDataPath: string;
begin
	Result := ExtractFilePath(Application.ExeName);
end;

procedure TfrmMadExceptViewer.SetMSG(sMSG: string);
begin
   InfoBar.Panels[1].Text := sMSG;
   InfoBar.Update;
end;

procedure TfrmMadExceptViewer.SetDataSetFilter(AActive: boolean);
begin
   mdMainInfo.Filtered := AActive;
   mdModules.Filtered := AActive;
   mdThread.Filtered := AActive;
   mdThreadName.Filtered := AActive;
   mdAssembler.Filtered := AActive;
   mdHardware.Filtered := AActive;
   mdUnknown.Filtered := AActive;
end;

procedure TfrmMadExceptViewer.EnableAllControls;
begin
   mdMainInfo.EnableControls;
	mdModules.EnableControls;
   mdThreadName.EnableControls;
   mdThread.EnableControls;
	mdAssembler.EnableControls;
   mdHardware.EnableControls;
   mdUnknown.EnableControls;
end;

procedure TfrmMadExceptViewer.DisableAllControls;
begin
   mdMainInfo.DisableControls;
   mdModules.DisableControls;
   mdThread.DisableControls;
   mdThreadName.DisableControls;
   mdAssembler.DisableControls;
   mdHardware.DisableControls;
   mdUnknown.DisableControls;
end;

procedure TfrmMadExceptViewer.StoreBugReport(AReport: TStringList);
   procedure GetNextPart(APart: TStringList);
   begin
      APart.Clear;
      if AReport[0] = '' then AReport.Delete(0);
      while (AReport.Count > 0) and (AReport[0] <> '') do begin
         APart.Append(Trim(AReport[0]));
			AReport.Delete(0);
      end;
   end;
	procedure WriteGeneral(APart: TStringList);
   var i, j: integer;
      AFieldname, AValue: string;
   begin
      SetMSG(format(SD_LOADDATA, [mdMainInfoID.AsInteger]));
      j := Pos(':', APart[0]);
      with mdMainInfo do begin
         Append;
         FieldByName(StringToFieldname(BugKeyWord[RS_GENERAL])).Value := Trim(copy(APart[0], j + 2, MaxInt));
         j := Pos(':', APart[1]);
         for i := 1 to APart.Count - 1 do begin
            AFieldname := LeftStr(APart[i], j - 1);
            AValue := Trim(copy(APart[i], j + 2, MaxInt));
            try
               FieldByName(StringToFieldname(AFieldName)).Value := AValue;
            except; end;
         end;
         FieldValues['AStatus'] := 1;
         Post;
      end;
   end;

   procedure WriteThread(APart: TStringList; bCrashed: boolean = false);
	var sZeile: string;
      i, ID: Integer;
   begin
		RepairThread(APart);
      with mdThreadName do begin
         Append;
         FieldByName('Name').AsString := APart[0];
         FieldByName('Crashed').AsBoolean := bCrashed;
         FieldByName('RID').AsInteger := mdMainInfoID.Value;
         Post;
         ID := FieldByName('ID').AsInteger;
      end;
      i := 1;
      while i < APart.Count do begin
         with mdThread do begin
            Append;
            sZeile := APart[i];
            if LeftStr(sZeile, 2) = '>>' then begin
               FieldByName('Kommentar').AsString := RightStr(sZeile, Length(sZeile) - 2);
               inc(i);
               if i<APart.Count then
                  sZeile := APart[i]
               else
                  sZeile := '00000000       nop';
            end;
            FieldByName('RID').AsInteger := mdMainInfoID.Value;
            FieldByName('TID').AsInteger := ID;
            FieldByName('Adress').AsString := LeftStr(sZeile, Pos(' ', sZeile) - 1);
            sZeile := RightStr(sZeile, length(sZeile) - Pos(' ', sZeile));
				if sZeile[1] = '+' then begin
               FieldByName('RelAdress').AsString := LeftStr(sZeile, Pos(' ', sZeile) - 1);
               sZeile := RightStr(sZeile, length(sZeile) - Pos(' ', sZeile));
				end;
            FieldByName('Module').AsString := LeftStr(sZeile, Pos(' ', sZeile) - 1);
            sZeile := RightStr(sZeile, length(sZeile) - Pos(' ', sZeile));
            FieldByName('Method').AsString := RightStr(sZeile, Pos(' ', ReverseString(sZeile)) - 1);
            sZeile := Trim(LeftStr(sZeile, length(sZeile) - Pos(' ', ReverseString(sZeile))));
            if (Length(sZeile) > 0) and
               (Ord(sZeile[Length(sZeile)]) > 47) and
            (Ord(sZeile[Length(sZeile)]) < 58) then begin
     //Letztes zeichen eine Zahl: muss RelLine oder Line sein!

               if Pos('+', RightStr(sZeile, Pos(' ', ReverseString(sZeile)) - 1)) > 0 then begin
                  FieldByName('RelLine').AsString := RightStr(sZeile, Pos(' ', ReverseString(sZeile)) - 1);
                  sZeile := LeftStr(sZeile, length(sZeile) - Pos(' ', ReverseString(sZeile)));
               end; //wenn RelLine besteht besteht Line auch!
               FieldByName('Line').AsString := RightStr(sZeile, Pos(' ', ReverseString(sZeile)) - 1);
               sZeile := LeftStr(sZeile, length(sZeile) - Pos(' ', ReverseString(sZeile)));
            end;
            if (Length(sZeile) > 0) and
               (Ord(sZeile[Length(sZeile)]) > 47) and
            (Ord(sZeile[Length(sZeile)]) < 58) then begin
     //Sicherstellen das letztes Zeichen eine Zahl ist
               FieldByName('Line').AsString := RightStr(sZeile, Pos(' ', ReverseString(sZeile)) - 1);
               sZeile := LeftStr(sZeile, length(sZeile) - Pos(' ', ReverseString(sZeile)));
				end;
            FieldByName('Unit').AsString := Trim(sZeile);
            Post;
			end;
         inc(i);
      end;
   end;

   procedure WriteModules(APart: TStringList);
   var i: integer; sZeile: string;
   begin
      APart.Delete(0);
      RepairModule(APart);
      for i := 0 to APart.Count - 1 do begin
         sZeile := APart[i];
         with mdModules do begin
            Append;
            FieldByName('RID').AsInteger := mdMainInfoID.Value;
            FieldByName('Adress').AsString := CutFirstWord(sZeile);
            FieldByName('Module').AsString := CutFirstWord(sZeile);
            FieldByName('Version').AsString := CutFirstWord(sZeile);
            if sZeile = '' then begin
               FieldByName('Path').AsString := FieldByName('Version').AsString;
               FieldByName('Version').AsString := '';
            end else FieldByName('Path').AsString := sZeile;
            Post;
			end;
      end;
   end;

   procedure WriteDisassembling(APart: TStringList);
   var sZeile: string; i: integer;
   begin
      APart.Delete(0);
      RepairDisassembling(APart);
      for i := 0 to APart.Count - 1 do begin
         sZeile := APart[i];
         if sZeile = '[...]' then Continue;
         with mdAssembler do begin
            Append;
            FieldByName('RID').AsInteger := mdMainInfoID.Value;
            if Pos(' ', sZeile) > 0 then begin
               FieldByName('Adress').AsString := CutFirstWord(sZeile);
               if ord(sZeile[1]) in [48..57] then
                  FieldByName('Zeile').AsInteger := StrToInt(CutFirstWord(sZeile));

               if Pos(';', sZeile) > 0 then begin
                  FieldByName('Comment').AsString := RightStr(sZeile, Pos(';', ReverseString(sZeile)) - 1);
                  sZeile := LeftStr(sZeile, length(sZeile) - Pos(';', ReverseString(sZeile)));
               end;
               sZeile := trim(sZeile);
               if LeftStr(sZeile, 1) = '>' then begin
						sZeile := RightStr(sZeile, Length(sZeile) - 2);
                  FieldByName('CrashedLine').AsBoolean := True;
               end;
					FieldByName('Assembler').AsString := sZeile;
            end else
               FieldByName('Adress').AsString := sZeile;
            Post;
         end;
      end;
   end;

   procedure WriteHardware(APart: TStringList);
   var ID, i: Integer; sZeile, FirstLine: string;
   begin
      FirstLine := APart[0];
      APart.Delete(0);
      RepairHardware(APart);
      ID := -1;
      for i := 0 to APart.Count - 1 do begin
         sZeile := APart[i];
         if sZeile <> '' then
            with mdHardware do begin
               Append;
               FieldByName('RID').AsInteger := mdMainInfoID.Value;
               FieldByName('Text').AsString := RightStr(sZeile, Length(sZeile) - 2);
               if sZeile[1] = '-' then begin
						FieldByName('ParentID').AsInteger := ID;
                  Post;
               end else if sZeile[1] = '+' then begin
						Post;
                  ID := FieldByName('ID').AsInteger;
               end;
            end;
      end;
   end;

   procedure WriteUnknown(APart: TStringList);
   var FirstLine: string; i: integer;
   begin
      FirstLine := APart[0];
      APart.Delete(0);
      for i := 0 to APart.Count - 1 do begin
         with mdUnknown do begin
            Append;
            FieldByName('RID').AsInteger := mdMainInfoID.Value;
            FieldByName('FirstLine').Value := FirstLine;
            FieldByName('Content').Value := APart[i];
            Post;
         end;
      end;
   end;

	procedure DisableAllControlsAndFilter;
   begin
      DisableAllControls;
		SetDataSetFilter(False);
   end;

   procedure EnableAllControlsAndFilter;
   begin
      SetDataSetFilter(True);
      EnableAllControls;
   end;
   procedure SelectFocusedRecord;
   begin
      with ctvMain do begin
         BeginUpdate;
         Controller.ClearSelection;
         if DataController.LocateByKey(mdMainInfoID.AsInteger) then
            Controller.FocusedRow.Selected := True;
         EndUpdate;
      end;
   end;
   function CheckState(var AState: TReadState; APart: TStringList): boolean;
      function IsGeneral(ALine: string): boolean;
//		var APos: integer; i: integer; //pos(':', APart[i])=(pos(':', APart[i-1])-APos+1)
      begin
         Result := (pos(BugKeyWord[RS_GENERAL], ALine) > 0) and
				(pos(':', ALine) > 0);
      end;
   var ALine: string;
	begin
      Result := APart.Count > 1;
      if Result then begin
         ALine := APart[0];
         if IsGeneral(ALine) then AState := RS_GENERAL
         else if ALine = BugKeyWord[RS_MODULE] then AState := RS_MODULE
         else if ALine = BugKeyWord[RS_DISASS] then AState := RS_DISASS
         else if ALine = BugKeyWord[RS_HARDWARE] then AState := RS_HARDWARE
         else if AState = RS_GENERAL then AState := RS_CTHREAD
         else if AState in [RS_CTHREAD, RS_THREAD] then AState := RS_THREAD
         else AState := RS_UNKNOWN;
//			else Result := False;
      end;
   end;
var APart: TStringList; AState: TReadState;
begin
   DataUpdate := True;
   frmMadExceptViewer.Update;
   SetMSG(SD_REMOVEDATA);
   DisableAllControls;
   SetMsg(SD_READDATA);
   AState := RS_UNKNOWN;
   APart := TStringList.Create;
	AReport.Text := Copy(AReport.Text, pos(BugKeyWord[RS_GENERAL], AReport.Text), MaxInt);
   while AReport.Count > 0 do begin
      GetNextPart(APart);
		if CheckState(AState, APart) then begin
         case AState of
            RS_GENERAL: WriteGeneral(APart);
            RS_CTHREAD: WriteThread(APart, True);
            RS_THREAD: WriteThread(APart, False);
            RS_MODULE: WriteModules(APart);
            RS_DISASS: WriteDisassembling(APart);
            RS_HARDWARE: WriteHardware(APart);
            RS_UNKNOWN: WriteUnknown(APart);
         end;
      end;
   end;
   APart.Free;
   SelectFocusedRecord;
   EnableAllControls;
   frmMadExceptViewer.Update;
   SetMSG(SD_READY);
   DataUpdate := false;
end;


procedure TfrmMadExceptViewer.SetAllFilter;
   procedure SetThreadFilter(CrashedColumn: TcxGridDBColumn; Crashed: boolean);
	begin
      with CrashedColumn.GridView.DataController.Filter do begin
         Clear;
			Root.AddItem(CrashedColumn, foEqual, Crashed, BoolToStr(Crashed));
         Active := True;
      end;
      CrashedColumn.GridView.DataController.GotoFirst;
   end;
   procedure RemoveEmptyRows;
   var i: integer;
   begin
      if cvgGeneral.RecordCount < 1 then exit;
      for i := cvgGeneral.Rows.Count - 1 downto 0 do
         with TcxDBEditorRow(cvgGeneral.Rows[i]) do
            Visible := Properties.DataBinding.Field.Value <> Null;
   end;
begin
   SetMSG(SD_SETFILTER);
   RemoveEmptyRows;
   mdAssembler.UpdateFilters;
   mdModules.UpdateFilters;
   mdThreadName.UpdateFilters;
   mdThread.UpdateFilters;
   mdHardware.UpdateFilters;
   mdUnknown.UpdateFilters;
   SetThreadFilter(ctvCrashedThreadCrashed, True);
	SetThreadFilter(ctvOtherThreadsCrashed, False);
   SetMSG(SD_READY);
end;

procedure TfrmMadExceptViewer.Schlieen1Click(Sender: TObject);
begin
   Application.Terminate;
end;

procedure TfrmMadExceptViewer.ctvMainFocusedRecordChanged(
   Sender: TcxCustomGridTableView; APrevFocusedRecord,
   AFocusedRecord: TcxCustomGridRecord;
   ANewItemRecordFocusingChanged: Boolean);
begin
   if not DataUpdate and (AFocusedRecord <> nil) then begin
      SetAllFilter;
      UpdateTree;
   end;
end;

procedure TfrmMadExceptViewer.StoreLayout;
var Ini: TIniFile; AFile: string;
begin
   AFile := GetLayoutFile;
   ctvMain.StoreToIniFile(AFile, True, [gsoUseFilter, gsoUseSummary], 'ctvMain');
   Ini := TIniFile.Create(AFile);
   try
      if WindowState = wsNormal then begin
			Ini.WriteInteger('Form', 'Top', Top);
         Ini.WriteInteger('Form', 'Left', Left);
         Ini.WriteInteger('Form', 'Width', Width);
			Ini.WriteInteger('Form', 'Height', Height);
      end;
      Ini.WriteBool('Form', 'InitMax', WindowState = wsMaximized);
//		Ini.WriteBool('Form', 'InitDocking', mnuDocking.Down);
   finally
      Ini.Free;
   end;
   dxDockingManager1.SaveLayoutToIniFile(GetDockingLayoutFile);
end;

procedure TfrmMadExceptViewer.LoadLayout;
   function FileIsUpToDate(AFile: string): boolean;
   begin
      Result := (FileDateToDateTime(FileAge(AFile)) > FileDateToDateTime(FileAge(Application.ExeName)))
   end;
var Ini: TIniFile; AFile: string;
begin
   AFile := GetDockingLayoutFile;
   if FileExists(AFile) and FileIsUpToDate(AFile) then
      dxDockingManager1.LoadLayoutFromIniFile(AFile);
   AFile := GetLayoutFile;
   if FileExists(AFile) and FileIsUpToDate(AFile) then begin
      Ini := TIniFile.Create(AFile);
		try
         Top := Ini.ReadInteger('Form', 'Top', Top);
         Left := Ini.ReadInteger('Form', 'Left', Left);
			Width := Ini.ReadInteger('Form', 'Width', Width);
         Height := Ini.ReadInteger('Form', 'Height', Height);
         if Ini.ReadBool('Form', 'InitMax', WindowState = wsMaximized) = True then
            WindowState := wsMaximized;
//			mnuDocking.Down := Ini.ReadBool('Form', 'InitDocking', True);
      finally
         Ini.Free;
      end;
      ctvMain.RestoreFromIniFile(AFile, True, True, [gsoUseFilter, gsoUseSummary], 'ctvMain');
   end;
end;

procedure TfrmMadExceptViewer.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   SaveDB;
   StoreLayout;
end;

procedure TfrmMadExceptViewer.FormCreate(Sender: TObject);
begin
 // PBOnceOnly
	LoadLayout;
	mdModules.Filtered := True;
	mdHardware.Filtered := True;
	mdAssembler.Filtered := True;
	mdThreadName.Filtered := True;
	mdThread.Filtered := True;
	mdUnknown.Filtered := True;
	DragAcceptFiles( handle, true );
end;

procedure TfrmMadExceptViewer.File1Click(Sender: TObject);
var i: integer;
begin
	if OpenDialog.Execute then
		for i := 0 to OpenDialog.Files.Count - 1 do
			LoadBugReport(OpenDialog.Files[i]);
end;

procedure TfrmMadExceptViewer.mdMainInfoBeforeDelete(DataSet: TDataSet);
begin
   DisableAllControls;
   SetAllFilter;
   DelRows(mdModules);
   DelRows(mdThreadName);
   DelRows(mdAssembler);
   DelRows(mdHardware);
   DelRows(mdThread);
	DelRows(mdUnknown);
   EnableAllControls;
end;

procedure TfrmMadExceptViewer.LoadDB;
var APath: string;
   procedure LoadTable(ATable: TdxMemData);
   begin
      if FileExists(APath + ATable.Name) then
         ATable.LoadFromBinaryFile(APath + ATable.Name)
      else ATable.Open;
   end;
begin
   APath := GetDataPath;
   LoadTable(mdMainInfo);
   LoadTable(mdModules);
   LoadTable(mdAssembler);
   LoadTable(mdHardware);
   LoadTable(mdThreadName);
   LoadTable(mdThread);
   LoadTable(mdUnknown);
end;

procedure TfrmMadExceptViewer.SaveDB;
var APath: string;
   procedure SaveTable(ATable: TdxMemData);
	begin
      if ATable.State in [dsInsert, dsEdit] then ATable.Post;
      ATable.SaveToBinaryFile(APath + ATable.Name);
	end;
begin
   APath := GetDataPath;
   SaveTable(mdMainInfo);
   SaveTable(mdModules);
   SaveTable(mdAssembler);
   SaveTable(mdHardware);
   SaveTable(mdThreadName);
   SaveTable(mdThread);
   SaveTable(mdUnknown);
end;



procedure TfrmMadExceptViewer.FormShow(Sender: TObject);
begin
	LoadDB;
	HandleCommandline( HandleParameter );
	LoadClipboard;
end;

procedure TfrmMadExceptViewer.LoadClipboard(ConfirmReload: boolean = false);
   function AskContinue: Boolean;
   begin
		with CreateMessageDialog(SD_IMPORT_CLIPBOARD, mtConfirmation, mbOKCancel) do begin
         Caption := 'Confirmation';
         TButton(FindComponent('Cancel')).Caption := 'Cancel';
         Result := ShowModal = mrOk;
		end;
   end;
var AReport: TStringList;
begin
	if Clipboard.HasFormat(CF_TEXT) then begin
      AReport := TStringList.Create;
      AReport.Text := Clipboard.AsText;

      if (pos(UpperCase(BugKeyWord[RS_GENERAL]), Clipboard.AsText) > 0) and not (ConfirmReload and AskContinue) then exit
      else Clipboard.AsText := StringReplace(Clipboard.AsText, BugKeyWord[RS_GENERAL], UpperCase(BugKeyWord[RS_GENERAL]), []);
      StoreBugReport(AReport);
      AReport.Free;
		SetAllFilter;
   end;
end;

procedure TfrmMadExceptViewer.fromClipboard1Click(Sender: TObject);
begin
	LoadClipboard(True);
end;

procedure TfrmMadExceptViewer.mdHardwareFilterRecord(DataSet: TDataSet;
	var Accept: Boolean);
begin
   Accept := DataSet['RID'] = mdMainInfo.FieldByName('ID').AsInteger;
end;

procedure TfrmMadExceptViewer.ctvAssemblerCustomDrawCell(
   Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
   AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var v: variant;
begin
   v := aViewInfo.GridRecord.Values[ctvAssemblerCrashedLine.Index];
   if (AViewInfo.GridRecord <> nil) and (v <> null) then
      if AViewInfo.GridRecord.ViewInfo.Focused then
         ACanvas.Brush.Color := clMaroon
      else
         ACanvas.Brush.Color := clRed;
end;

procedure TfrmMadExceptViewer.cxThreadDetailsDblClick(Sender: TObject);
   function GetCallStackItem: string; //(r: TcxCustomGridRecord): string;
   begin
      Result := mdThreadAdress.AsString + ' ' +
         mdThreadModule.AsString + ' ' +
			mdThreadUnit.AsString + ' ' +
         mdThreadLine.AsString + ' ' +
         mdThreadRelLine.AsString + ' ' +
			mdThreadMethod.AsString + ' ';
   end;
var HT: TcxCustomGridHitTest;
begin
   with sender as TcxGridSite do begin
      HT := ViewInfo.GetHitTest(ScreenToClient(Mouse.CursorPos));
      if HT is TcxGridRecordHitTest then
         HyperJumpCallstack(GetCallStackItem);
   end;
end;

procedure TfrmMadExceptViewer.ctvCrashedThreadFocusedRecordChanged(
   Sender: TcxCustomGridTableView; APrevFocusedRecord,
   AFocusedRecord: TcxCustomGridRecord;
   ANewItemRecordFocusingChanged: Boolean);
begin
   if AFocusedRecord <> nil then AFocusedRecord.Expand(True);
end;

procedure TfrmMadExceptViewer.cxGridPopupMenu1PopupMenus0Popup(
   ASenderMenu: TComponent; AHitTest: TcxCustomGridHitTest; X, Y: Integer);
begin
   popMain.PopupFromCursorPos;
end;

procedure TfrmMadExceptViewer.mnuDeleteClick(Sender: TObject);
begin
   ctvMain.Controller.DeleteSelection;
end;

procedure TfrmMadExceptViewer.mnuGotoWebClick(Sender: TObject);
begin
   OpenWebPage('http://www.madshi.net');
end;

procedure TfrmMadExceptViewer.mnuDockingClick(Sender: TObject);
begin
   exit;
   try
		dpDetails.Dockable := mnuDocking.Down;
		dpAssembler.Dockable := mnuDocking.Down;
      dpCThread.Dockable := mnuDocking.Down;
      dpGeneral.Dockable := mnuDocking.Down;
      dpHardware.Dockable := mnuDocking.Down;
      dpModule.Dockable := mnuDocking.Down;
      dpThread.Dockable := mnuDocking.Down;
      dpExceptionList.Dockable := mnuDocking.Down;
   except;
   end;
end;

Procedure TfrmMadExceptViewer.WMCopyData( var msg: TWMCopyData );
begin
	HandleSendCommandline( msg.CopyDataStruct^, HandleParameter );
end;

Procedure TfrmMadExceptViewer.HandleParameter( const param: String );
begin
	LoadBugReport(param);
end;

procedure TfrmMadExceptViewer.wmDropFiles( Var msg: TWMDropFiles );
var
  filename: Array [0..MAX_PATH] of Char;
  i,FileCount: integer;
begin
  FileCount := DragQueryFile(Msg.Drop, $FFFFFFFF, nil, 0);
  for i:=0 to FileCount-1 do begin
	  DragQueryFile( msg.Drop, i, filename, sizeof( filename ));
	  LoadBugReport(filename);
  end;
  DragFinish( msg.Drop );
end;

procedure TfrmMadExceptViewer.FormDestroy(Sender: TObject);
begin
	DragAcceptFiles( handle, false );
end;

Procedure TfrmMadExceptViewer.UpdateTree;
var n: TTreeNode;
begin
   if (dpDetails.ActiveChild <> dpHardware) or not mdHardware.Active or (dpHardware.Tag = mdHardwareRID.AsInteger) then
      exit;
   tvHardware.Items.Clear;
   if mdHardware.IsEmpty then exit;
   mdHardware.First;
   while not mdHardware.Eof do begin
      if mdHardwareParentID.IsNull then
         n := tvHardware.Items.Add(nil, mdHardwareText.Value)
      else
         tvHardware.Items.AddChild(n, mdHardwareText.AsString);
      mdHardware.Next;
   end;
   dpHardware.Tag := mdHardwareRID.AsInteger;
end;

procedure TfrmMadExceptViewer.dpDetailsActiveChildChanged(
  Sender: TdxContainerDockSite; Child: TdxCustomDockControl);
begin
   UpdateTree;
end;

end.

