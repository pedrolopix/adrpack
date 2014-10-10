unit uHYIDEPackageChecker;

{$INCLUDE Hydra.inc}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ToolsAPI, ComCtrls, StdCtrls, Buttons;

type
  TPackage = class(TCollectionItem)
  private
    fSkip: boolean;
    fCorrect: string;
    fCurrent: string;
  public
    property Skip: boolean read fSkip write fSkip default False;
    property Correct: string read fCorrect write fCorrect;
    property Current: string read fCurrent write fCurrent;
  end;

  TPackages = class(TCollection)
  private
    fProject: IOTAProject;
    fDelphiVersion: Integer;
    fNeedUpdate: Boolean;
    function GetItem(Index: Integer): TPackage;
    procedure SetItem(Index: Integer; const Value: TPackage);
    function GetUpdatedPackage(const aCurrentPackage: string): string;
    property Project: IOTAProject read fProject;
  public
    constructor Create(const aProject: IOTAProject);
    procedure Save;
    procedure Load;
    property Items[Index: Integer]: TPackage read GetItem write SetItem; default;
    property NeedUpdate: boolean read fNeedUpdate;
  end;

  THYPackageCheckerForm = class(TForm)
    lbl_Caption: TLabel;
    btn_Update: TBitBtn;
    btn_Cancel: TBitBtn;
    lv_Packages: TListView;
    cbHideUnaffected: TCheckBox;
    procedure cbHideUnaffectedClick(Sender: TObject);
    procedure lv_PackagesDblClick(Sender: TObject);
    procedure lv_PackagesChange(Sender: TObject; Item: TListItem;
      Change: TItemChange);
  private
    fPackages: TPackages;
    procedure UpdateListview(const aHideUnaffected: Boolean = True);
    property Packages: TPackages read fPackages;
  public
    class function Execute(const aProject: IOTAProject): boolean;
  end;

  TProjectNotification = class(TInterfacedObject, IOTAIDENotifier)
  public
    { IOTANotifier }
    procedure BeforeSave;
    procedure AfterSave;
    procedure Destroyed;
    procedure Modified;
    { IOTAIDENotifier }
    procedure AfterCompile(Succeeded: Boolean);
    procedure BeforeCompile(const Project: IOTAProject; var Cancel: Boolean);
    procedure FileNotification(NotifyCode: TOTAFileNotification; const FileName: String; var Cancel: Boolean);
  end;

implementation

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF} uEWOTAHelpers;

{$R *.dfm}

var
  gNotify: integer;

{ TProjectNotification }

procedure TProjectNotification.AfterCompile(Succeeded: Boolean);
begin
end;

procedure TProjectNotification.AfterSave;
begin
end;

procedure TProjectNotification.BeforeCompile(const Project: IOTAProject; var Cancel: Boolean);
begin
end;

procedure TProjectNotification.BeforeSave;
begin
end;

procedure TProjectNotification.Destroyed;
begin
end;

procedure TProjectNotification.Modified;
begin
end;

procedure TProjectNotification.FileNotification(NotifyCode: TOTAFileNotification; const FileName: String; var Cancel: Boolean);
var
  lFileExt: string;
begin
  exit;
  if NotifyCode = ofnFileOpened then try
    lFileExt := ExtractFileExt(Filename);
    if SameText(lFileExt,'.dpr') or SameText(lFileExt,'.dpk') or SameText(lFileExt,'.bdsproj') or SameText(lFileExt,'.dproj') then
      THYPackageCheckerForm.Execute(ProjectByName(Filename));
  except
    on E: Exception do ShowMessage(E.Message);
  end;
end;

{ THYPackageCheckerForm }

class function THYPackageCheckerForm.Execute(const aProject: IOTAProject): boolean;
var
  lPackages: TPackages;
begin
  result := false;

  lPackages := TPackages.Create(aProject);
  try
    lPackages.Load;
    if lPackages.NeedUpdate then
      with self.Create(Application) do try
        lbl_Caption.Caption := Format(lbl_Caption.Caption, [ExtractFileName(aProject.FileName)]);
        fPackages := lPackages;

        UpdateListview;
        if ShowModal() = ID_OK then begin
          Packages.Save;
          result := true;
        end;
      finally
        Free;
      end;
  finally
    lPackages.Free;
  end;
end;

procedure THYPackageCheckerForm.UpdateListview(const aHideUnaffected: Boolean);
var
  i: Integer;
begin
  lv_Packages.Items.BeginUpdate;
  try
    lv_Packages.Items.Clear;
    for i := 0 to Packages.Count - 1 do begin
      if aHideUnaffected and (Packages[i].Current = Packages[i].Correct) then
        Continue;
      with lv_Packages.Items.Add do begin
        Data := Pointer(Packages[i]);
        Checked := not Packages[i].Skip;
        Caption := Packages[i].Current;
        SubItems.Add(Packages[i].Correct);
      end;
    end;
  finally
    lv_Packages.Items.EndUpdate;
  end;
end;

procedure THYPackageCheckerForm.cbHideUnaffectedClick(Sender: TObject);
begin
  UpdateListview(cbHideUnaffected.Checked);
end;

procedure THYPackageCheckerForm.lv_PackagesDblClick(Sender: TObject);
begin
  if assigned(lv_Packages.Selected) then
    lv_Packages.Selected.Checked := not lv_Packages.Selected.Checked;
end;

procedure THYPackageCheckerForm.lv_PackagesChange(Sender: TObject;
  Item: TListItem; Change: TItemChange);
begin
  if (Change = ctState) and assigned(TPackage(Item.Data)) then
    TPackage(Item.Data).Skip := not Item.Checked;
end;

{ TPackages }

constructor TPackages.Create(const aProject: IOTAProject);
begin
  inherited Create(TPackage);
  fProject := aProject;
  fDelphiVersion := GetDelphiVersion;
end;

function TPackages.GetItem(Index: Integer): TPackage;
begin
  result := inherited GetItem(Index) as TPackage
end;

function TPackages.GetUpdatedPackage(const aCurrentPackage: string): string;
var
  i, lPackageVersion: integer;
begin
  result := aCurrentPackage;

  if Pos('_D', aCurrentPackage) > 0 then begin
    result := ChangeFileExt(aCurrentPackage, '');

    i := LastDelimiter('_', result) + 2;
    try
      lPackageVersion := StrToInt(Copy(result, i, MaxInt));
      if (lPackageVersion <> fDelphiVersion) and (lPackageVersion < 13) then begin
        result := Copy(result, 1, i - 1) + IntToStr(fDelphiVersion);
        result := ChangeFileExt(result, ExtractFileExt(aCurrentPackage));
      end
      else begin
        result := aCurrentPackage;
      end;
    except
      result := aCurrentPackage;
    end;
  end;
end;

procedure TPackages.Load;
var
  i: integer;
  lPackageList: TStringList;
begin
  if not assigned(Project) then Exit;

  lPackageList := TStringList.Create;
  try
    if Project.GetProjectOptions.Values['UsePackages'] then begin
      lPackageList.Delimiter := ';';
      lPackageList.DelimitedText := Project.GetProjectOptions.Values['Packages'];
    end;

    for i := 0 to Project.GetModuleCount - 1 do begin
      if Project.GetModule(i).ModuleType = omtPackageImport then
        lPackageList.Add(Project.GetModule(i).FileName);
    end;

    for i := 0 to lPackageList.Count - 1 do
      with Add as TPackage do begin
        Current := lPackageList[i];
        Correct := GetUpdatedPackage(Current);
        Skip := Current = Correct;
        if not Skip then
          fNeedUpdate := True;
      end;
  finally
    lPackageList.Free;
  end;
end;

procedure TPackages.Save;
var
  i: integer;
  lPackageList: TStringList;
begin
  if not assigned(Project) then Exit;
  
  lPackageList := TStringList.Create;
  try
    for i := 0 to Count - 1 do
      if ExtractFileExt(Items[i].Correct) = '.dcp' then begin
        if not Items[i].Skip then begin
          Project.RemoveFile(Items[i].Current);
          Project.AddFile(Items[i].Correct, False);
        end;
      end
      else begin
        if Items[i].Skip then
          lPackageList.Add(Items[i].Current)
        else
          lPackageList.Add(Items[i].Correct)
      end;
    lPackageList.Delimiter := ';';

    if Project.GetProjectOptions.Values['UsePackages'] then
      Project.GetProjectOptions.Values['Packages'] := lPackageList.DelimitedText;
  finally
    lPackageList.Free;
  end;
end;

procedure TPackages.SetItem(Index: Integer; const Value: TPackage);
begin
  inherited SetItem(Index, Value);
end;

initialization
  gNotify := (BorlandIDEServices as IOTAServices).AddNotifier(TProjectNotification.Create());

finalization
  (BorlandIDEServices as IOTAServices).RemoveNotifier(gNotify);

end.
