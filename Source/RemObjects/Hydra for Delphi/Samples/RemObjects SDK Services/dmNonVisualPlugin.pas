unit dmNonVisualPlugin;

interface

uses
  {vcl:} SysUtils, Classes,
  {Hydra:} uHYNonVisualPlugin, uHYIntf;

type
  THYNonVisualPlugin2 = class(THYNonVisualPlugin)
  private
  protected
  public
  end;

implementation

uses
  {Hydra:} uHYPluginFactories;

{$R *.dfm}

procedure Create_HYNonVisualPlugin2(out anInstance: IInterface);
begin
  anInstance := THYNonVisualPlugin2.Create(NIL);
end;

initialization
  THYPluginFactory.Create(HInstance, 'HYNonVisualPlugin2', Create_HYNonVisualPlugin2, THYNonVisualPlugin2);

end.
