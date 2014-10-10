namespace RemObjects.Hydra.CrossPlatform;

interface

uses
  System.Runtime.InteropServices;
    
[assembly: Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  
type
  {$REGION Attributes}
  [Guid('244C2436-050E-4a63-A0B0-A025DBECFA16')]
  [CrossPlatformInterface]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformInterface = public interface
    // IHYCrossPlatformInterface must remain empty and may not implement any members!
  end;
  
  {$REGION Attributes}
  [Guid('092F6E96-04BF-43b6-B400-B6F3FCCB5472')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformPlugin = public interface(IHYCrossPlatformInterface)
    property Host: IHYCrossPlatformHost read write;
  end;

  {$REGION Attributes}
  [Guid('C2FA49B7-6BF1-4883-ABB4-5AFE3C925A32')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformActions = public interface(IHYCrossPlatformInterface)
    property ActionDefintions: String read;
    method GetActionImages: Int32;
    method InvokeAction(aActionName: String);
  end;

  {$REGION Attributes}
  [Guid('A8F3D290-7F65-476F-B5D8-427B5F6D6A3B')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformVisualPlugin = public interface(IHYCrossPlatformPlugin)
    method ShowParented(aParentHandle: IntPtr);
    method SetSize(aWidth, aHeight: Int32);
    method Hide;
    method Show;
    method HandleKeyboardAccelerator(aChar: word): boolean;
    method GetDialogCode: Int32;
    method GetHandle: Int32;
    method ProcessTabKey(aForward: boolean): boolean;
    property Visible: boolean read write;
  end;
  
  {$REGION Attributes}
  [Guid('45076085-E147-4FEF-8FB9-2DA3BC22AEF2')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformNonVisualPlugin = public interface(IHYCrossPlatformPlugin)
    method Start;
    method Stop;
    method Pause;
    method Resume;
  end;
  
  {$REGION Attributes}
  [Guid('DE5B5054-EA99-43b3-AC37-46CB98747ED7')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformPluginDescriptor = public interface(IHYCrossPlatformInterface)
    property Name: string read;
    property UserData: string read;
    method CheckPluginInterface(var aInterface: Guid): boolean;
    method CheckPluginType(aType: string): boolean;
  end;
  
  {$REGION Attributes}
  [Guid('52CEA3A5-7AAF-4bfa-97E4-7E77A9E086F6')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformModule = public interface(IHYCrossPlatformInterface)
    property PluginCount: Int32 read;
    property Plugin[aIndex: Int32]: IHYCrossPlatformPluginDescriptor read;
    method CreateInstance(aPluginName: string): IHYCrossPlatformPlugin;
    method GetModuleController: IHYCrossPlatformModuleController;
  end;
  
  {$REGION Attributes}
  [Guid('65AD4B74-55E9-4a3e-9CDE-3730A939C075')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformModuleController = public interface(IHYCrossPlatformInterface)
    method GetSmallImages: Int32;
    method GetLargeImages: Int32;
    property Host: IHYCrossPlatformHost read write;
  end;
  
  {$REGION Attributes}
  [Guid('C518DE62-CEDF-47e7-8267-669885AE0949')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformHost = public interface(IHYCrossPlatformInterface)
  end;

  {$REGION Attributes}
  [Guid('DB4051FB-6A49-4ca6-920D-42234E1F578F')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformStringList = public interface(IHYCrossPlatformInterface)
    property Count: Int32 read;    
    property Strings[aIndex: Int32]: string read write;
    method Add(aString: string);
    method Insert(aIndex: Int32; aString: string);
    method Remove(aIndex: Int32);
  end;
  
  {$REGION Attributes}
  [Guid('13ffb588-663e-4b8a-b81b-811ef2e056ed')]
  [Delphi(&Unit := 'uHYCrossPlatformInterfaces.pas')]
  {$ENDREGION}
  IHYCrossPlatformWrapper = public interface(IHYCrossPlatformInterface)
    method CreateInternalInstance(aPluginType: &Type);
  end;
  
implementation

end.