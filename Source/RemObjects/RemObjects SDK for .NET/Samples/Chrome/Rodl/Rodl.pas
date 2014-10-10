namespace Rodl;

interface

uses 
  System,
  System.Collections,
  System.IO,
  System.CodeDom.Compiler,
  RemObjects.SDK.Rodl,
  RemObjects.SDK.Rodl.CodeGen;

{$REGION RodlMain }
type
  RodlMain = public class  
  public
    class method Main(args: array of string);    
  private
    class method GenerateCode(aLibrary: RodlLibrary; aFilename: string; aProvider: CodeDomProvider);  
  end;
  
type
  TStringArray = array of string;  
{$ENDREGION}
  
implementation            

{$REGION RodlMain Main}
class method RodlMain.Main( args: array of string );
var
  lLibrary : RodlLibrary; 
begin                         
  if (args.Length <> 1) or not File.Exists(args[0]) then begin
    Console.WriteLine('Syntax: RODL <filename>');
    Console.WriteLine();
	Console.WriteLine('Press Enter to exit.');
    Console.ReadLine();
    exit;        
  end;
        
  Console.WriteLine('Loading '+args[0]);
  Console.WriteLine();

  lLibrary := new RodlLibrary(args[0]);
  
  Console.WriteLine('Library '+lLibrary.Name);
  Console.WriteLine();

  Console.WriteLine(lLibrary.Structs.Count+' structs');
  Console.WriteLine(lLibrary.Arrays.Count+' arrays');
  Console.WriteLine(lLibrary.Enums.Count+' enums');
  Console.WriteLine(lLibrary.Exceptions.Count+' exceptions');
  Console.WriteLine(lLibrary.Groups.Count+' groups');
  Console.WriteLine(lLibrary.Uses.Count+' uses');
  Console.WriteLine(lLibrary.Services.Count+' services');
  Console.WriteLine(lLibrary.EventSinks.Count+' eventsinks');
  Console.WriteLine();
      
  for each s : RodlStruct in lLibrary.Structs do begin      
    Console.WriteLine('Struct '+s.Name);
    for each f : RodlField in s do begin
      Console.WriteLine('    Field '+f.Name+' Datatype '+f.DataType);
    end;
    Console.WriteLine();
  end;

  for each e : RodlException in lLibrary.Exceptions do begin
    Console.WriteLine('Exception '+e.Name);
    for each f : RodlField in e do begin
      Console.WriteLine('    Field '+f.Name+' Datatype '+f.DataType);
    end;
    Console.WriteLine();
  end;

  for each s : RodlService in lLibrary.Services do begin
    Console.WriteLine('Service '+s.Name);
    for each o : RodlOperation in s.DefaultInterface do begin
      Console.WriteLine('    Operation '+o.Name);    
    end;
    Console.WriteLine();
  end;

  for each e : RodlEventSink in lLibrary.EventSinks do
  begin
    Console.WriteLine('EventSink '+e.Name);
    for each o : RodlOperation in e.DefaultInterface do begin
      Console.WriteLine('    Event '+o.Name);    
    end;
    Console.WriteLine();
  end;

  Console.WriteLine('Writing C# code');
  GenerateCode(lLibrary, args[0], new Microsoft.CSharp.CSharpCodeProvider());

  Console.WriteLine('Writing VB code');
  GenerateCode(lLibrary, args[0], new Microsoft.VisualBasic.VBCodeProvider());
    
  {$IFDEF REMOBJECTS_CHROME}
  Console.WriteLine('Writing Chome code');
  GenerateCode(lLibrary, args[0], new RemObjects.Chrome.CodeDom.ChromeCodeProvider());
  {$ENDIF}

  Console.WriteLine();
  Console.WriteLine('Done. Press Enter to exit.');      
  Console.ReadLine();
end;

class method RodlMain.GenerateCode(aLibrary: RodlLibrary; aFilename: string; aProvider: CodeDomProvider);
var
  lBase, lNamespace, lFileName: string;
begin
  lBase := Path.GetDirectoryName(aFilename);
  lNamespace := nil;
  
  if (aLibrary.Namespace = nil) or (aLibrary.Namespace.Length = 0) then	
	  lNamespace := 'Your.Namespace.Here';
	  
  CodeGen.WriteToFile(
    new CodeGen_Intf().GenerateCompileUnit(aLibrary, lNamespace), 
      aProvider, 
      Path.Combine(Path.GetDirectoryName(aFilename), aLibrary.Name+'_Intf.'+aProvider.FileExtension));

  CodeGen.WriteToFile(
    new CodeGen_Invk().GenerateCompileUnit(aLibrary, lNamespace), 
      aProvider, 
      Path.Combine(Path.GetDirectoryName(aFilename), aLibrary.Name+'_Invk.'+aProvider.FileExtension));

  if aLibrary.EventSinks.Count > 0 then begin
    CodeGen.WriteToFile(
      new CodeGen_Events().GenerateCompileUnit(aLibrary, lNamespace), 
        aProvider, 
        Path.Combine(Path.GetDirectoryName(aFilename), aLibrary.Name+'_Events.'+aProvider.FileExtension));
  end;

  for each s : RodlService in aLibrary.Services do begin
  
    if s.IsFromUsedRodl then begin
      Console.WriteLine('    Skipped '+s.Name+', service is from used RODL.');
      continue;
    end;
    
    lFilename := Path.Combine(lBase, s.Name+'_Impl.'+aProvider.FileExtension);
    
    if (not File.Exists(lFilename)) then begin
      CodeGen.WriteToFile(
        new CodeGen_Impl().GenerateCompileUnit(s, lNamespace), 
          aProvider, 
          lFilename);
    end
    else begin
      Console.WriteLine('    Skipped '+Path.GetFileName(lFilename)+', file already exists.');
    end;        
  end;
  
end;
    
end.
