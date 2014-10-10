unit Unit1;

interface

uses
  {vcl:} Windows, Messages, SysUtils, Variants, Classes, Graphics, 
Controls, Forms, Dialogs, StdCtrls,
  {Hydra:} uHYVisualPlugin, uHYIntf, Grids, Buttons;

type
  TConverter = class(THYVisualPlugin)
    gbConverter: TGroupBox;
    Label2: TLabel;
    edInput: TEdit;
    bbConvert: TBitBtn;
    gbDegrees: TGroupBox;
    sgDegrees: TStringGrid;
    gbDistance: TGroupBox;
    sgDistance: TStringGrid;
    procedure bbConvertClick(Sender: TObject);
    procedure HYVisualPluginCreate(Sender: TObject);
  private
  protected
  public
  end;

implementation

uses
  {Hydra:} uHYPluginFactories;

{$R *.dfm}

procedure Create_Converter(out anInstance: IInterface);
begin
  anInstance := TConverter.Create(NIL);
end;

resourcestring
  sDescription = '';

const
  sRequiredPrivilege = '';
  sUserData = '';

procedure TConverter.bbConvertClick(Sender: TObject);
var
  lValue: Double;
begin
  try
    try
      DecimalSeparator := '.';
      lValue := StrToFloat(edInput.Text);
    except
      try
        DecimalSeparator := ',';
        lValue := StrToFloat(edInput.Text);
      except
        raise;
      end;
    end;

    { C to C }sgDegrees.Cells[1, 1] := FloatToStrF(lValue, ffNumber, 12, 3);
    { F to C }sgDegrees.Cells[2, 1] := FloatToStrF((lValue - 32) / 1.8, ffNumber, 12, 3);
    { K to C }sgDegrees.Cells[3, 1] := FloatToStrF(lValue - 273.15, ffNumber, 12, 3);
    { C to F }sgDegrees.Cells[1, 2] := FloatToStrF(lValue * 1.8 + 32, ffNumber, 12, 3);
    { F to F }sgDegrees.Cells[2, 2] := FloatToStrF(lValue, ffNumber, 12, 3);
    { K to F }sgDegrees.Cells[3, 2] := FloatToStrF(lValue * 1.8 - 459.67, ffNumber, 12, 3);
    { C to K }sgDegrees.Cells[1, 3] := FloatToStrF(lValue + 273.15, ffNumber, 12, 3);
    { F to K }sgDegrees.Cells[2, 3] := FloatToStrF((lValue + 459.67) / 1.8, ffNumber, 12, 3);
    { K to K }sgDegrees.Cells[3, 3] := FloatToStrF(lValue, ffNumber, 12, 3);
    { M to C }sgDistance.Cells[1, 0] := FloatToStrF(lValue * 0.621371192, ffNumber, 12, 3);
    { C to C }sgDistance.Cells[1, 1] := FloatToStrF(lValue / 0.621371192, ffNumber, 12, 3);
  except
    sgDegrees.Cells[1, 1] := 'Invalid number';
    sgDegrees.Cells[2, 1] := 'Invalid number';
    sgDegrees.Cells[3, 1] := 'Invalid number';
    sgDegrees.Cells[1, 2] := 'Invalid number';
    sgDegrees.Cells[2, 2] := 'Invalid number';
    sgDegrees.Cells[3, 2] := 'Invalid number';
    sgDegrees.Cells[1, 3] := 'Invalid number';
    sgDegrees.Cells[2, 3] := 'Invalid number';
    sgDegrees.Cells[3, 3] := 'Invalid number';
    sgDistance.Cells[1, 0] := 'Invalid number';;
    sgDistance.Cells[1, 1] := 'Invalid number';;
  end;
end;

procedure TConverter.HYVisualPluginCreate(Sender: TObject);
begin
 sgDegrees.Cells[0, 1] := 'To Celsius';
 sgDegrees.Cells[0, 2] := 'To Fahrenheit';
 sgDegrees.Cells[0, 3] := 'To Kelvin';
 sgDegrees.Cells[1, 0] := 'From Celsius';
 sgDegrees.Cells[2, 0] := 'From Fahrenheit';
 sgDegrees.Cells[3, 0] := 'From Kelvin';

 sgDistance.Cells[0, 0] := 'KM to Miles';
 sgDistance.Cells[0, 1] := 'Miles to KM';
end;

initialization
  THYPluginFactory.Create(HInstance, 'UnmanagedPluginModule.Converter', Create_Converter, TConverter,
                          1, 0, sRequiredPrivilege, sDescription, sUserData);

end.
