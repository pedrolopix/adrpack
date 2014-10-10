unit ManagedSharedCode_Import;

{ This unit has been automatically created by Hydra. Any changes in this unit might be lost in automatic updates } 

interface
uses
  uHYCrossPlatformInterfaces;
type 
  IHostSample = interface;

  // Original Name: ManagedSharedCode.IHostSample
  IHostSample = interface(IHYCrossPlatformInterface)
  ['{90cd25c6-eea4-4331-b2e7-903b7b816eac}']
    procedure SetHostCaption(const aCaption: WideString); safecall;
  end;

implementation
end.
