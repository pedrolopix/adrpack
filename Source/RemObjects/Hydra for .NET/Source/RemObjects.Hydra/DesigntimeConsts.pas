namespace RemObjects.Hydra.Internal;

interface

type
  DesigntimeConsts = assembly class
  public
    const
      Version = {$PARAMETER AssemblyVersion};
      DesigntimeAssembly = 'RemObjects.Hydra.DesignTime, Version='+{$PARAMETER AssemblyVersion}+', Culture=neutral, PublicKeyToken=3df3cad1b7aa5098';
      CodeDomSerializer = 'System.ComponentModel.Design.Serialization.CodeDomSerializer, System.Design, Version=1.0.5000.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a';
      UITypeEditor = 'System.Drawing.Design.UITypeEditor, System.Drawing, Version=1.0.5000.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a';
  end;
  
implementation

end.