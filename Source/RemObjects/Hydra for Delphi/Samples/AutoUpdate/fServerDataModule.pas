unit fServerDataModule;

interface

uses
  SysUtils, Classes, uROClient, uROServer, uROIndyTCPServer,
  uROClientIntf, uROClasses, uROBinMessage, uROIndyHTTPServer, 
  uROHTTPDispatch, uROBPDXHTTPServer, uROBPDXTCPServer;

const
  { INI sections }
  sect_Configuration = 'Configuration';
  sect_Message = 'Message';
  sect_Channel = 'Channel';
  sect_Directories = 'Directories';

  id_UpdateID = 'UpdateID';

type
  TServerDataModule = class(TDataModule)
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    fROServer : TROServer;
    fROMessage : TROMessage;
    fCurrentUpdateID: string;

  public
    property CurrentUpdateID : string read fCurrentUpdateID;
  end;

var
  ServerDataModule: TServerDataModule;

implementation

uses
  uHYFileUtils, INIFiles;

{$R *.dfm}

procedure TServerDataModule.DataModuleCreate(Sender: TObject);
var list : TStringList;
    dispatcher : TROMessageDispatcher;
    i : integer;
begin
  { Registers all RO servers known }
  for i := 0 to GetServerClassCount-1 do
    RegisterClass(GetServerClass(i));

  { Reads the INI configuration file }
  list := TStringList.Create;
  with TIniFile.Create(ChangeFileExt(ApplicationFileName, '.ini')) do try
    fCurrentUpdateID := UpperCase(ReadString(sect_Configuration, id_UpdateID, ''));

    { Creates the message component }
    ReadSectionValues(sect_Message, list);
    ReadComponent(list, fROMessage, id_Class, Self);

    { Creates the server }
    ReadSectionValues(sect_Channel, list);
    ReadComponent(list, fROServer, id_Class, Self);

    { Binds the two }
    dispatcher := fROServer.Dispatchers.Add as TROMessageDispatcher;
    dispatcher.Message := fROMessage;
    dispatcher.Enabled := TRUE;
    if (dispatcher is TROHTTPDispatcher) then begin
      if (fROMessage is TROBinMessage)
        then TROHTTPDispatcher(dispatcher).PathInfo := 'BIN'
        else TROHTTPDispatcher(dispatcher).PathInfo := 'SOAP';
    end;
  finally
    Free;
    list.Free;
  end;

  fROServer.Active := TRUE;
end;

procedure TServerDataModule.DataModuleDestroy(Sender: TObject);
var i : integer;
begin
  { Unregisters all RO servers known }
  for i := 0 to GetServerClassCount-1 do
    UnregisterClass(GetServerClass(i));
end;

end.
