unit dmMainData;

interface

uses
  SysUtils, Classes, uHYModuleManager, uHYUserProfile;

type
  TMainData = class(TDataModule)
    UserProfile: THYUserProfile;
    procedure DataModuleCreate(Sender: TObject);
    procedure UserProfileProcessLogin(Sender: THYUserProfile;
      const aUserID, aPassword: String; var LoginResult: THYLoginResult);
  private

  public
    procedure DoLogin;
  end;

var
  MainData: TMainData;

implementation

uses Forms, fLoginForm, uApplicationPrivileges;

{$R *.dfm}

procedure TMainData.DoLogin;
begin
  UserProfile.Login(TLoginForm);
end;

procedure TMainData.DataModuleCreate(Sender: TObject);
begin
  DoLogin;
end;

procedure TMainData.UserProfileProcessLogin(Sender: THYUserProfile;
  const aUserID, aPassword: String; var LoginResult: THYLoginResult);
begin
  LoginResult := lrFailed;

  // Performs the login
  if (
      (SameText(aUserID, 'john') and SameText(aPassword, 'smith'))
       or
      (SameText(aUserID, 'lara') and SameText(aPassword, 'croft'))
       or
      (SameText(aUserID, 'joe') and SameText(aPassword, 'hills'))
       or
      (SameText(aUserID, 'carlo') and SameText(aPassword, 'lean'))
     )
  then LoginResult := lrOK;

  // Assigns the right privileges
  if (LoginResult=lrOK) then begin
    if SameText(aUserID, 'john')
      then Sender.SetPrivilegeList([priv_View, priv_Add, priv_Delete])

    else if SameText(aUserID, 'lara')
      then Sender.SetPrivilegeList([priv_View, priv_Add])

    else if SameText(aUserID, 'joe')
      then Sender.SetPrivilegeList([priv_View])

    else Sender.SetPrivilegeList([])
  end;
end;

end.
