program Mixer;

{$mode objfpc}{$H+}

uses
  Interfaces, // this includes the LCL widgetset
  Forms
  { add your units here }, uMixer, LAZ_ACS;

begin
  Application.Initialize;
  Application.CreateForm(TfMixer, fMixer);
  Application.Run;
end.

