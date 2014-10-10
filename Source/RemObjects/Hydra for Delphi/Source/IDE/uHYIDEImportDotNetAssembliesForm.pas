unit uHYIDEImportDotNetAssembliesForm;

{$INCLUDE Hydra.inc}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, CheckLst, Buttons, ExtCtrls;

type
  THYIDEImportDotNetAssembliesForm = class(TForm)
    dlg_SelectFiles: TOpenDialog;
    btn_Ok: TBitBtn;
    btn_Cancel: TBitBtn;
    lb_Interfaces: TCheckListBox;
    cb_SelectAll: TCheckBox;
    Panel1: TPanel;
    Image1: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Bevel1: TBevel;
    procedure cb_SelectAllClick(Sender: TObject);
    procedure lb_InterfacesClick(Sender: TObject);
  private
    fChanging: boolean;
  public
    class function Execute(aOwner: TComponent): boolean;
  end;

var
  HYIDEImportDotNetAssembliesForm: THYIDEImportDotNetAssembliesForm;

implementation

uses
  ToolsAPI,
  uHYIDEData, uHYIDEManagedInterfaces, uEWOTAHelpers, uEWTools, uEWStringTools,
    uEWOTAMessages, uHYIDERes;

{$R *.dfm}

{ THYIDEImportDotNetAssembliesForm }

procedure THYIDEImportDotNetAssembliesForm.cb_SelectAllClick(Sender: TObject);
var
  i: integer;
begin
  if fChanging then exit;

  for i := 0 to lb_Interfaces.Items.Count-1 do
    lb_Interfaces.Checked[i] := cb_SelectAll.Checked;
  btn_Ok.Enabled := cb_SelectAll.State <> cbUnchecked;
end;

procedure THYIDEImportDotNetAssembliesForm.lb_InterfacesClick(Sender: TObject);
var
  i: integer;
  lNone, lAll: boolean;
begin
  fChanging := true;
  try
    lNone := true;
    lAll := true;
    for i := 0 to lb_Interfaces.Items.Count-1 do begin
      if lb_Interfaces.Checked[i] then
        lNone := false
      else
        lAll := false;
    end;
    if lNone then cb_SelectAll.State := cbUnchecked
    else if lAll then cb_SelectAll.State := cbChecked
    else cb_SelectAll.State := cbGrayed;
    btn_Ok.Enabled := cb_SelectAll.State <> cbUnchecked;
  finally
    fChanging := false;
  end;
end;

class function THYIDEImportDotNetAssembliesForm.Execute(aOwner: TComponent): boolean;
var
  s, lUnit, lCode: string;
  lInterfaces, lMessages: TStringArray;
  i, j: integer;
  lConverter: IHYConvertDotNetToDelphi;
  lModule: IOTAModule;
begin
  SetLength(lInterfaces, 0);
  SetLength(lMessages, 0);
  
  with self.Create(aOwner) do try
    result := false;
    if dlg_SelectFiles.Execute then begin

      lConverter := HYIDEData.GetDotNetToDelphiConverter();

      ClearIDEMessages(str_ProductName);
      for i := 0 to dlg_SelectFiles.Files.Count-1 do begin
        if not IsKeyDown(VK_SHIFT) and (LowerCase(ExtractFileName(dlg_SelectFiles.Files[i])) = 'remobjects.hydra.dll') then
          continue;
        s := lConverter.GetAssemblyInterfaceList(dlg_SelectFiles.Files[i], ExtractFilePath(dlg_SelectFiles.Files[i]));
        if s <> '' then begin
          lInterfaces := SplitString(s, ';');
          for j := Low(lInterfaces) to High(lInterfaces) do if lInterfaces[j] <> '' then
            lb_Interfaces.Items.Add(lInterfaces[j]);
        end;

        s := lConverter.GetAssemblyInterfaceWarnings(dlg_SelectFiles.Files[i], ExtractFilePath(dlg_SelectFiles.Files[i]));
        lMessages := SplitString(s, ';');
        for j := Low(lMessages) to High(lMessages) do if lMessages[j] <> '' then
          AddIDEMessage(str_ProductName, lMessages[j], -1, -1, ExtractFileName(dlg_SelectFiles.Files[i]), 'Interface Import');
      end;

      if lb_Interfaces.Items.Count > 0 then begin
        cb_SelectAll.Checked := true;
        cb_SelectAllClick(nil);

        if ShowModal() = idOk then begin

          s := '';
          for i := 0 to lb_Interfaces.Items.Count-1 do
            if lb_Interfaces.Checked[i] then s := s+lb_Interfaces.Items[i]+';';

          for i := 0 to dlg_SelectFiles.Files.Count-1 do begin
            lUnit := lConverter.GetUnitNameFromAssemblyName(dlg_SelectFiles.Files[i]);
            lCode := lConverter.ConvertAssembly(dlg_SelectFiles.Files[i], s, ExtractFilePath(dlg_SelectFiles.Files[i]));

            if lCode <> '' then begin
              lModule := FindModuleByUnitName(CurrentProject, lUnit);
              if assigned(lModule) then begin
                WriteModuleSource(lModule, lCode, '');
              end
              else begin
                lUnit :=  ExtractFilePath(CurrentProject.FileName)+lUnit;
                SaveStringToFile(lUnit, lCode);
                CurrentProject.AddFile(lUnit, true);
                lModule := FindModuleByUnitName(CurrentProject, lUnit);
                {$IFDEF DELPHI9UP}
                if assigned(lModule) then lModule.Show();
                {$ENDIF DELPHI9UP}
              end;
            end;

          end;
          result := true;

        end;

      end
      else begin
        ShowMessage('The selected assemblies contain no interfaces suitable for import.'#13#10'Please check messages for details.');
      end;
    end;
  finally
    Free();
  end;
end;

end.
