unit acs_allformats;

interface

uses
  ACS_Vorbis,
  {$IFDEF MSWINDOWS}
  ACS_DSFiles,
  ACS_MAC,
  {$ENDIF}
  ACS_FLAC,
  ACS_LAME,
  ACS_Wave;

implementation

end.

