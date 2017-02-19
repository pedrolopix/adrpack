
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFParserUni;

interface

uses
  Classes, CRTypes, CRParser;

const
  lxDBFFirst = 1000;

  lxCREATE   = lxDBFFirst;
  lxDROP     = lxCREATE + 1;
  lxTABLE    = lxDROP + 1;
  lxPACK     = lxTABLE + 1;
  lxMEMO     = lxPACK + 1;
  lxDBF      = lxMEMO + 1;
  lxZAP      = lxDBF + 1;
  lxREINDEX  = lxZAP + 1;

type
  TDBFParser = class(TSQLParser)
  protected
    procedure InitParser; override;
  end;

implementation

var
  DBFKeywordLexems: TIntValueStringList;

{ TASEParser }

procedure TDBFParser.InitParser;
begin
  inherited;

  FKeywordLexems := DBFKeywordLexems;
end;

initialization
  DBFKeywordLexems := TIntValueStringList.Create;
  DBFKeywordLexems.Assign(SQLKeywordLexems);
  DBFKeywordLexems.Add('CREATE', lxCREATE);
  DBFKeywordLexems.Add('DROP', lxDROP);
  DBFKeywordLexems.Add('TABLE', lxTABLE);
  DBFKeywordLexems.Add('PACK', lxPACK);
  DBFKeywordLexems.Add('MEMO', lxMEMO);
  DBFKeywordLexems.Add('DBF', lxDBF);
  DBFKeywordLexems.Add('ZAP', lxZAP);
  DBFKeywordLexems.Add('REINDEX', lxREINDEX);
  DBFKeywordLexems.Sort;

finalization
  DBFKeywordLexems.Free;

end.
