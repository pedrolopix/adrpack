program player;

{$mode objfpc}{$H+}

uses
  Interfaces, // this includes the LCL widgetset
  Forms
  { add your units here }, uMain, LAZ_ACS, uPlaylist, uvis;

begin
  Application.Title:='Lazarus Player Example';
  Application.Initialize;
  Application.CreateForm(TfMain, fMain);
  Application.CreateForm(TfPlaylist, fPlaylist);
  Application.CreateForm(TfVizu, fVizu);
  Application.Run;
end.

