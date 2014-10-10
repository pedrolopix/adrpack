program xMethods;

uses
  Forms,
  xMethodsMain in 'xMethodsMain.pas' {xMethodsMainForm},
  xMethodsQueryService_Intf in 'Imports\xMethodsQueryService_Intf.pas',
  FedExTracker_Intf in 'Imports\FedExTracker_Intf.pas',
  eBayPriceWatcher_Intf in 'Imports\eBayPriceWatcher_Intf.pas',
  DomainChecker_Intf in 'Imports\DomainChecker_Intf.pas',
  CurrencyExchange_Intf in 'Imports\CurrencyExchange_Intf.pas',
  BabelFish_Intf in 'Imports\BabelFish_Intf.pas',
  CaliforniaTrafic_Intf in 'Imports\CaliforniaTrafic_Intf.pas',
  BarnsAndNoblePrice_Intf in 'Imports\BarnsAndNoblePrice_Intf.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'XMethods Client';
  Application.CreateForm(TxMethodsMainForm, xMethodsMainForm);
  Application.Run;
end.
