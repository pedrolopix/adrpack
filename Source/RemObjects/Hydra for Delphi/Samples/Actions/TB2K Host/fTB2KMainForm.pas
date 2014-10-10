unit fTB2KMainForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYModuleManager, fBaseMainForm, ImgList, ActnList, ExtCtrls,
  Menus, TB2Item, StdCtrls, TB2Dock, TB2Toolbar, uHYUserInterface,
  uHYTB2KUI;

type
  TTB2KMainForm = class(TBaseMainForm)
    tb2kMenuBar: TTBToolbar;
    File1: TTBSubmenuItem;
    Exit1: TTBItem;
    Help1: TTBSubmenuItem;
    Contents1: TTBItem;
    About1: TTBItem;
    tb2kMainToolbar: TTBToolbar;
    TBItem1: TTBItem;
    TBSeparatorItem1: TTBSeparatorItem;
    TBItem2: TTBItem;
    TBSeparatorItem2: TTBSeparatorItem;
    TBItem3: TTBItem;
    TBControlItem1: TTBControlItem;
    cbPluginNames: TComboBox;
    HYTB2KToolbarController1: THYTB2KToolbarController;
    HYTB2KMenuController1: THYTB2KMenuController;
    TBDock1: TTBDock;
    TBToolbar1: TTBToolbar;
  private
    { Private declarations }
  protected
    { Overrides }
    procedure AddPluginName(const aName : string); override;
    function GetSelectedPluginName : string; override;

  public
    { Public declarations }
  end;

var
  TB2KMainForm: TTB2KMainForm;

implementation

{$R *.dfm}

{ TTB2KMainForm }

procedure TTB2KMainForm.AddPluginName(const aName: string);
begin
  cbPluginNames.Items.Add(aName)
end;

function TTB2KMainForm.GetSelectedPluginName: string;
begin
  result := cbPluginNames.Text
end;

end.
