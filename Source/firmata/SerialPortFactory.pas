unit SerialPortFactory;

interface

uses
  uHyperCos, uFirmata, classes;
  
type
  TSerialFactory=class(TInterfacedPersistent, IHyperCosDisplay)
  protected
    FFirmata: TFirmata;
    procedure ShowFirmataConnectionStatus( const Port: string; const Speed: Integer; const Version: string; const Connected: Boolean );
    procedure ShowScratchConnectionStatus( const Host: string; Port: Integer; const Connected: Boolean );
    procedure ShowErrorText( const Text: string );
    procedure ShowLastCmdText( const Text: string );
    procedure ShowPinState( const Pin: Integer; const State: Boolean );
    procedure ShowPinMode( const Pin: Integer; const Mode: TPinMode );
  public
    constructor Create();
  end;

implementation

{ TSerialFactory }

constructor TSerialFactory.Create;
begin
  FFirmata := TFirmata.Create(53,15,0);
  FFirmata.OnDigitalInput := OnFirmataDigitalInput;
  FFirmata.OnAnalogInput := OnFirmataAnalogInput;
  FFirmata.OnVersionInput := OnFirmataVersion;
  FFirmata.OnError := OnFirmataError;
  FFirmata.CommPort := 'COM3';
end;

procedure TSerialFactory.ShowErrorText(const Text: string);
begin
  Display.ShowErrorText( ErrorMsg );
end;

procedure TSerialFactory.ShowFirmataConnectionStatus(const Port: string;
  const Speed: Integer; const Version: string; const Connected: Boolean);
begin
  Display.ShowFirmataConnectionStatus( Firmata.CommPort, Firmata.CommBaud, Firmata.FirmataVersion, Firmata.CommOpen );
end;

procedure TSerialFactory.ShowLastCmdText(const Text: string);
begin

end;

procedure TSerialFactory.ShowPinMode(const Pin: Integer;
  const Mode: TPinMode);
begin

end;

procedure TSerialFactory.ShowPinState(const Pin: Integer;
  const State: Boolean);
begin

end;

procedure TSerialFactory.ShowScratchConnectionStatus(const Host: string;
  Port: Integer; const Connected: Boolean);
begin

end;

end.
