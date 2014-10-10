unit uHYRes;

{$INCLUDE Hydra.inc}

interface

uses
  SysUtils;

const
  name_HYGetModuleController = 'HYGetModuleController';
  name_HYInitializeModule = 'HYInitializeModule';
  name_HYFinalizeModule = 'HYFinalizeModule';

resourcestring
{
  err_ModuleControllerRegisteredAlready = 'A module controller has been already registered';
  err_ModuleControllerNotRegistered = 'A module has not been registered yet';

  err_CannotLoadModule = 'Cannot load module %s.  Code: %d.'+sLineBreak+'%s';

  err_WrongConstructor = 'Cannot use this constructor at runtime';

  err_NotAnHydraModule = '%s is not a valid Hydra module';

  err_UnknownModuleName = 'Unknown module %s';
  err_ModuleAlreadyLoaded = 'Module %s is already loaded';

  err_DuplicatePluginName = 'Duplicate plugin name %s';

  err_InvalidPluginClass = 'Invalid plugin class %s. This class does not implement the required interfaces';

  err_UnknownPluginName = 'Unknown plugin %s';
  err_UnknownAttribute = 'Unknown attribute %s';

  err_NotEnoughPrivileges = 'Not enough privileges';

  err_InvalidRODLFormat = 'Invalid RODL format';
}
  err_ModuleControllerRegisteredAlready = 'A module controller has been already registered';
  err_ModuleControllerNotRegistered = 'A module has not been registered yet';

  err_CannotLoadModule = 'Não foi possivel ler o modulo "%s".  Código: %d.'+sLineBreak+'%s';

  err_WrongConstructor = 'Cannot use this constructor at runtime';

  err_NotAnHydraModule = '"%s" não é um modulo válido';

  err_UnknownModuleName = 'Unknown module %s';
  err_ModuleAlreadyLoaded = 'Module %s is already loaded';

  err_DuplicatePluginName = 'Duplicate plugin name %s';

  err_InvalidPluginClass = 'Invalid plugin class %s. This class does not implement the required interfaces';

  err_UnknownPluginName = 'Plugin "%s" desconhecido';
  err_UnknownAttribute = 'Atributo "%s" desconhecido';

  err_NotEnoughPrivileges = 'Sem provilégios suficientes';

  err_InvalidRODLFormat = 'Formato RODL inválido';

implementation

end.



