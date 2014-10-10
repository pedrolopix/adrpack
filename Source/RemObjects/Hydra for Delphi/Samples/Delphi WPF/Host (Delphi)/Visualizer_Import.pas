unit Visualizer_Import;

{ This unit has been automatically created by Hydra. Any changes in this unit might be lost in automatic updates } 

interface
uses
  uHYCrossPlatformInterfaces;
type 
  IVisualizerControl = interface;

  // Original Name: Visualizer.IVisualizerControl
  IVisualizerControl = interface(IHYCrossPlatformInterface)
  ['{8032a51c-5961-41f5-9582-c77d98ea4d93}']
    function get_BarsVisible: WordBool; safecall;
    procedure set_BarsVisible(const value: WordBool); safecall;
    procedure Randomize; safecall;
    procedure Sinus(const aRange: Double); safecall;
    property BarsVisible: WordBool read get_BarsVisible write set_BarsVisible;
  end;

implementation
end.

