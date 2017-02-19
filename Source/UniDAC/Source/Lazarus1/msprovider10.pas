unit msprovider10; 

interface

uses
  SQLServerUniProvider, MSParserUni, MSConstsUni,{$IFDEF MSWINDOWS} OLEDBIntfUni, OLEDBCUni, OLEDBAccessUni, MSUDTUni,{$ENDIF}  
    CRThreadUni, MSConnectionPoolUni, MSServicesUni, 
    MSScriptProcessorUni, MSDataTypeMapUni,
    LazarusPackageIntf; 

implementation

procedure Register; 
begin
  RegisterUnit('SQLServerUniProvider', @SQLServerUniProvider.Register); 
end; 

initialization
  RegisterPackage('msprovider10', @Register); 
end.
