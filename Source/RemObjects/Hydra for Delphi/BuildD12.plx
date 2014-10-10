<plx Version="1">
  <FileDelete File="%libD12%\uhy*.*"/>
  <FileDelete File="%libD12%\Hydra*.*"/>
  <FileDelete File="%libD12%\dclHydra*.*"/>


   <DelphiCompile Project="%cd%\source\*D12.dpk" ConfigPath="%pack%\build" Options="LOG" ConfigFile="RemObjects.D12"/> 
   <DelphiCompile Project="%cd%\source\IDE\*D12.dpk" ConfigPath="%pack%\build" Options="LOG" ConfigFile="RemObjects.D12" Defines="DESIGNTIME"/>   
</plx>