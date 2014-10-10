unit SampleTargetImpl;

interface

{$INCLUDE eDefines.inc}

uses
  uDSDebugServerTypes,
  uDSDebugServerTargets;

type TSampleTargetFactory = class(TInterfacedObject, IDebugServerTargetFactory)
     public
       function TargetName: String;
       function CreateTarget(iConfig: String): IDebugServerTarget;
     end;

     TSampleTarget = class(TInterfacedObject, IDebugServerTarget)
     public
        procedure HandleMessage(
          const iTimeStamp : WideString;
          const iMessageName: WideString;
          const iMessageValue: WideString;
          iBinary: IDSBinary;
          const iType: TGUID;
          const iSeverityCode: integer;
          const iCategories: TDSStrings
        );

     end;

implementation

{ TCodeSite1Target }

uses SysUtils, Classes, Dialogs;

procedure TSampleTarget.HandleMessage(
        const iTimeStamp : WideString;
        const iMessageName: WideString;
        const iMessageValue: WideString;
        iBinary: IDSBinary;
        const iType: TGUID;
        const iSeverityCode: integer;
        const iCategories: TDSStrings
        );
begin
  ShowMessage(iMessageValue);
end;

{ TCodeSite1TargetFactory }

function TSampleTargetFactory.CreateTarget(
  iConfig: String): IDebugServerTarget;
begin
  result := TSampleTarget.Create();
end;

function TSampleTargetFactory.TargetName: String;
begin
  result := 'Sample Target';
end;

end.




