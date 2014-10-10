object NonVisualPlugin: TNonVisualPlugin
  OldCreateOrder = False
  OnDestroy = HYNonVisualPluginDestroy
  OnSetHost = HYNonVisualPluginSetHost
  OnStart = HYNonVisualPluginStart
  OnStop = HYNonVisualPluginStop
  OnPause = HYNonVisualPluginPause
  OnResume = HYNonVisualPluginResume
  Left = 105
  Top = 134
  Height = 220
  Width = 321
  object Timer: TTimer
    Enabled = False
    OnTimer = TimerTimer
    Left = 16
    Top = 16
  end
end
