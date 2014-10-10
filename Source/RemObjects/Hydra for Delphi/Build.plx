<plx Version="1">
  <FileDelete File="%libD11%\uhy*.*"/>
  <FileDelete File="%libD11%\Hydra*.*"/>
  <FileDelete File="%libD11%\dclHydra*.*"/>


   <DelphiCompile Project="%cd%\source\*D11.dpk" ConfigPath="%pack%\build" Options="LOG" ConfigFile="RemObjects.D11"/> 
   <DelphiCompile Project="%cd%\source\IDE\*D11.dpk" ConfigPath="%pack%\build" Options="LOG" ConfigFile="RemObjects.D11" Defines="DESIGNTIME"/>   
</plx>