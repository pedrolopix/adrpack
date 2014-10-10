unit uSelfCloseInterfaces;

interface

uses
  uHYIntf, Messages;

const
  UM_CloseMe = WM_APP + 1;
type
  { ICanClosePlugin
       Implemented by the host and called bny the plugins when they need to
       be destroyed }

  ICanClosePlugin = interface
  ['{387313B6-2610-42F5-B9CF-F0F673FBCD56}']
    procedure CloseMe(anInstanceID : integer);
  end;

implementation

end.
