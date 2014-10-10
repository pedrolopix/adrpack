unit CxTranslatePT;

interface

procedure TranslatePT;


implementation
uses cxIntl,
     CxTranslate,
     forms;

var FcxIntl:TcxIntl=nil;

procedure TranslatePT;
begin
  if FcxIntl=Nil then FcxIntl:=TcxIntl.Create(Application);

  CxTranslate.CxTranslation(FcxIntl);

end;


initialization
  TranslatePT;
end.
