program DataSnapClient;

{%DelphiDotNetAssemblyCompiler '$(SystemRoot)\microsoft.net\framework\v1.1.4322\System.Drawing.dll'}
{%DelphiDotNetAssemblyCompiler 'c:\program files\common files\borland shared\bds\shared assemblies\2.0\Borland.VclDSnapCon.dll'}
{%DelphiDotNetAssemblyCompiler 'c:\program files\common files\borland shared\bds\shared assemblies\2.0\Borland.Delphi.dll'}
{%DelphiDotNetAssemblyCompiler 'c:\program files\common files\borland shared\bds\shared assemblies\2.0\Borland.VclRtl.dll'}
{%DelphiDotNetAssemblyCompiler 'c:\program files\common files\borland shared\bds\shared assemblies\2.0\Borland.VclDSnap.dll'}
{%DelphiDotNetAssemblyCompiler 'c:\program files\common files\borland shared\bds\shared assemblies\2.0\Borland.VclDbRtl.dll'}
{%DelphiDotNetAssemblyCompiler 'c:\program files\common files\borland shared\bds\shared assemblies\2.0\Borland.Vcl.dll'}
{%DelphiDotNetAssemblyCompiler '..\..\bin\RemObjects.InternetPack.dll'}
{%DelphiDotNetAssemblyCompiler '..\..\bin\RemObjects.SDK.dll'}
{%DelphiDotNetAssemblyCompiler '..\..\bin\RemObjects.SDK.Delphi8.DataSnap.dll'}
{%DelphiDotNetAssemblyCompiler '..\..\bin\RemObjects.SDK.ZLib.dll'}
{%DelphiDotNetAssemblyCompiler '..\..\bin\RemObjects.SDK.Delphi8.dll'}
{%DelphiDotNetAssemblyCompiler '$(SystemRoot)\Microsoft.NET\Framework\v1.1.4322\System.dll'}

uses
  System.Reflection,
  System.Runtime.CompilerServices,
  SysUtils,
  Forms,
  Main in 'Main.pas' {Form1};

[STAThread]
begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.


