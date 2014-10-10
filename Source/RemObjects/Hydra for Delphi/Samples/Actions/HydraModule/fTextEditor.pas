unit fTextEditor;

interface

uses
  {vcl:} Windows, Messages, SysUtils, Variants, Classes, Graphics, 
  Controls, Forms, Dialogs, StdCtrls,
  {Hydra:} uHYVisualPlugin, uHYIntf, ActnList, ImgList, uHYActions, Menus,
  ToolWin, ComCtrls, uHYUserInterface,
  uHYPluginControlsRepository;

type
  TTextEditor = class(THYVisualPlugin)
    ActionList: TActionList;
    ImageList: TImageList;
    actCopy: THYHydraAction;
    actCut: THYHydraAction;
    actPaste: THYHydraAction;
    actOpen: THYHydraAction;
    actSave: THYHydraAction;
    Memo: TMemo;
    OpenDialog: TOpenDialog;
    HYPluginControlsRepository1: THYPluginControlsRepository;
    procedure actCopyExecute(Sender: TObject);
    procedure actCutExecute(Sender: TObject);
    procedure actPasteExecute(Sender: TObject);
    procedure actOpenExecute(Sender: TObject);
    procedure actSaveExecute(Sender: TObject);
    procedure HYPluginControlsRepository1AfterMergeMenuItems(
      Sender: THYPluginControlsRepository; const aHost: IHYHost;
      const anUpdateID: TGUID);
  private
    fFileName: string;
  protected

  public
  end;

implementation

uses
  {Hydra:} uHYPluginFactories;

{$R *.dfm}

procedure Create_TextEditor(out anInstance: IInterface);
begin
  anInstance := TTextEditor.Create(NIL);
end;

resourcestring
  sDescription = 'Simple Text Editor';

const
  sRequiredPrivilege = '';
  sUserData = '';

procedure TTextEditor.actCopyExecute(Sender: TObject);
begin
  Memo.CopyToClipboard
end;

procedure TTextEditor.actCutExecute(Sender: TObject);
begin
  Memo.CutToClipboard
end;

procedure TTextEditor.actPasteExecute(Sender: TObject);
begin
  Memo.PasteFromClipboard
end;

procedure TTextEditor.actOpenExecute(Sender: TObject);
begin
  if OpenDialog.Execute then begin
    Memo.Lines.LoadFromFile(OpenDialog.FileName);
    fFileName := OpenDialog.FileName;
  end;
end;

procedure TTextEditor.actSaveExecute(Sender: TObject);
begin
  if not (fFileName<>'')
    then raise Exception.Create('Open a file first!');

  Memo.Lines.SaveToFile(fFileName);
end;

procedure TTextEditor.HYPluginControlsRepository1AfterMergeMenuItems(
  Sender: THYPluginControlsRepository; const aHost: IHYHost;
  const anUpdateID: TGUID);
var filemenu : IHYMenuItem;
begin
  // Here we do a little bit of manual customization since the Open and Save
  // items needs to go under the File menu
  if (aHost.MenuController=NIL) then Exit;

  filemenu := aHost.MenuController.Items.MenuItemByCaption('File');
  filemenu.Insert(0, actOpen);
  filemenu.Insert(1, actSave);
  filemenu.InsertSeparator(2);
end;

initialization
  THYPluginFactory.Create(HInstance, 'TextEditor', Create_TextEditor, TTextEditor,
                          1, 0, sRequiredPrivilege, sDescription, sUserData);

end.
