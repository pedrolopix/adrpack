
//////////////////////////////////////////////////
//  SQLite Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$IFNDEF VIRTUAL_QUERY}
{$I LiteDac.inc}
unit LiteParserUni;
{$ENDIF}

interface

uses
  Classes, SysUtils, CRTypes, CRParser;

const
  lxLiteFirst  = 1000;
  lxALTER      = lxLiteFirst;
  lxCREATE     = lxALTER + 1;
  lxPRAGMA     = lxCREATE + 1;
  lxTRIGGER    = lxPRAGMA + 1;

type
  TLiteParser = class (TSQLParser)
  protected
    procedure ToRightQuote(RightQuote: char); override;
    function IsIdentQuote(Ch: char): boolean; override;

    procedure InitParser; override;
  end;

implementation

var
  LiteKeywordLexems: TIntValueStringList;

procedure TLiteParser.ToRightQuote(RightQuote: char);
begin
  if RightQuote = '[' then
    RightQuote := ']';

  inherited;
end;

function TLiteParser.IsIdentQuote(Ch: char): boolean;
begin
  Result := False;
  case Ch of
    '`', '"', '[':
      Result := True;
  end;
end;

procedure TLiteParser.InitParser;
begin
  inherited;

  SetLength(FClauses, Length(FClauses) + 1);
  FClauses[Length(FClauses) - 1] := lxLIMIT;

  FKeywordLexems := LiteKeywordLexems;
end;

initialization
  LiteKeywordLexems := TIntValueStringList.Create;
  LiteKeywordLexems.Assign(SQLKeywordLexems);

  LiteKeywordLexems.Add('ALTER', lxALTER);
  LiteKeywordLexems.Add('CREATE', lxCREATE);
  LiteKeywordLexems.Add('PRAGMA', lxPRAGMA);
  LiteKeywordLexems.Add('TRIGGER', lxTRIGGER);

  LiteKeywordLexems.Sort;

finalization
  LiteKeywordLexems.Free;

end.
