unit RemObjects_Everwood_Reg;

interface

{$IFNDEF FPC}
  {$R 'EverwoodIDEResources.res' 'EverwoodIDEResources.rc'}
{$ENDIF}

{$IFDEF FPC}
procedure Register;
{$ENDIF}
implementation

{$IFDEF FPC}
uses
    LResources,FormEditingIntf,
    uEWWizard;
    
    
procedure Register;
begin
  FormEditingHook.RegisterDesignerBaseClass(TEWWizardForm);
end;

initialization
  {$I EverwoodIDEResources.lrs}
{$ENDIF}
end.
 
