unit uCustomInterfaces;

interface

uses
  uHYIntf;

type
  { IMessageBroadcaster }
  IMessageBroadcaster = interface
  ['{DF000BFE-8276-4364-8310-B43822AEFED5}']
    procedure BroadCastMessage(aSenderID : integer; const aMessageText : string);
  end;

  { IMessageReceiver }
  IMessageReceiver = interface(IHYVisualPlugin)
  ['{7B475BEC-A93E-4FE2-92A3-340C12F54037}']
    procedure GetMessage(aSenderID : integer; const aMessageText : string);
  end;

implementation

end.
