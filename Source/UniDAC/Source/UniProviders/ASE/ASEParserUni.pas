
//////////////////////////////////////////////////
//  ASE Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I ASEDac.inc}
unit ASEParserUni;

interface

uses
  Classes, CRTypes, CRParser;

const
  lxASEFirst = 1000;

  lxCREATE   = lxASEFirst;
  lxALTER    = lxASEFirst + 1;
  lxGO       = lxASEFirst + 2;
  lxTOP      = lxASEFirst + 3;
  lxASC      = lxASEFirst + 4;
  lxDESC     = lxASEFirst + 5;

type
  TASEParser = class(TSQLParser)
  protected
    procedure InitParser; override;
  end;

implementation

var
  ASEKeywordLexems: TIntValueStringList;

{ TASEParser }

procedure TASEParser.InitParser;
begin
  inherited;

  FKeywordLexems := ASEKeywordLexems;
end;

initialization
  ASEKeywordLexems := TIntValueStringList.Create;
  ASEKeywordLexems.Assign(SQLKeywordLexems);
  ASEKeywordLexems.Add('CREATE', lxCREATE);
  ASEKeywordLexems.Add('ALTER',  lxALTER);
  ASEKeywordLexems.Add('GO',     lxGO);
  ASEKeywordLexems.Add('TOP',    lxTOP);
  ASEKeywordLexems.Add('ASC',    lxASC);
  ASEKeywordLexems.Add('DESC',   lxDESC);
  ASEKeywordLexems.Sort;

finalization
  ASEKeywordLexems.Free;

end.
