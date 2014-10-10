object MainData: TMainData
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 189
  Top = 78
  Height = 172
  Width = 309
  object UserProfile: THYUserProfile
    Attributes = <>
    MaxLoginAttempts = 3
    OnProcessLogin = UserProfileProcessLogin
    AutoHideMainForm = True
    AutoTerminateIfLoginFails = True
    DisplayCurrentUserID = True
    Left = 24
    Top = 24
  end
end
