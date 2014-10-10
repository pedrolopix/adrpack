unit uHYActions;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF MSWINDOWS}ActnList,{$ENDIF}
  {$IFDEF LINUX}QActnList,{$ENDIF}
  Classes;

type
  { Misc. }
  THYActionDisableOption = (adoHide, adoDisable);
  THYActionDisableOptions = set of THYActionDisableOption;
  THYActionDisplayOption = (adsMainMenu, adsToolBar, adsSideBar);
  THYActionDisplayOptions = set of THYActionDisplayOption;

  { THYHydraAction }
  THYHydraAction = class(TAction)
  private
    fRequiredPrivilege: string;
    fDisableOptions: THYActionDisableOptions;
    fDisplayOptions: THYActionDisplayOptions;
    fUserData: string;
    fUserObject: TObject;

    procedure SetRequiredPrivilege(const Value: string);

  protected

  public
    constructor Create(aOwner: TComponent); override;

    property UserObject: TObject read fUserObject write fUserObject;
    
  published
    property RequiredPrivilege: string read fRequiredPrivilege write SetRequiredPrivilege;
    property DisableOptions: THYActionDisableOptions read fDisableOptions write fDisableOptions;
    property DisplayOptions: THYActionDisplayOptions read fDisplayOptions write fDisplayOptions;
    property UserData: string read fUserData write fUserData;
  end;

implementation

uses
  SysUtils;

{ THYHydraAction }

constructor THYHydraAction.Create(aOwner: TComponent);
begin
  inherited;

  fDisableOptions := [adoHide, adoDisable];
  fDisplayOptions := [adsMainMenu, adsToolBar, adsSideBar];
end;

procedure THYHydraAction.SetRequiredPrivilege(const Value: string);
begin
  fRequiredPrivilege := UpperCase(Trim(Value));
end;

end.
