unit $(Module);

interface

uses
  {vcl:} Windows, Messages, SysUtils, Variants, Classes, Graphics, 
Controls, Forms, Dialogs, StdCtrls,
  {Hydra:} uHYVisualPlugin, uHYIntf;

type
  $(PluginClass) = class($(Ancestor))
  private
  protected
  public
  end;

implementation

uses
  {Hydra:} uHYPluginFactories;

{$R *.dfm}

procedure Create_$(PluginName)(out anInstance: IInterface);
begin
  anInstance := $(PluginClass).Create(NIL);
end;

resourcestring
  sDescription = $(Description);

const
  sRequiredPrivilege = $(Privilege);
  sUserData = $(UserData);

initialization
  THYPluginFactory.Create(HInstance, '$(PluginName)', Create_$(PluginName), $(PluginClass), 
                          $(MajorVersion), $(MinorVersion), sRequiredPrivilege, sDescription, sUserData);

end.
