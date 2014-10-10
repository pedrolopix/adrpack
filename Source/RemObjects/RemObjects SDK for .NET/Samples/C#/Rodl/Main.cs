using System;
using System.IO;
using System.CodeDom.Compiler;
using RemObjects.SDK.Rodl;
using RemObjects.SDK.Rodl.CodeGen;

  /* This sample illustrates how to use the Rodl* classes to load and work with 
   * RemObjects SDK .RODL files, how to access the information within them, and
   * how to use CodeGen to generate interface, invoker and implementation
   * soure files for different .NET languages.
   * 
   * Chrome users, please check the comment below for info on how to activate
   * support for Chrome GodeGen in this sample. */

namespace RemObjects.SDK.Samples.Rodl
{

	class RodlMain
	{
    [STAThread]
    static void Main(string[] args)
    {
      if (args.Length != 1 || !File.Exists(args[0]))
      {
        Console.WriteLine("Syntax: RODL <filename>");
        Console.WriteLine();
	    Console.WriteLine("Press Enter to exit.");
	    Console.ReadLine();
        return;
      }

      Console.WriteLine("Loading "+args[0]);
      Console.WriteLine();

      RodlLibrary lLibrary = new RodlLibrary(args[0]);

      /* The code below shows how you can use the RodlLibrary class and 
       * its membersto browse the individual elements of the library 
       * (and their respective elements). */

      Console.WriteLine("Library "+lLibrary.Name);
      Console.WriteLine();

      Console.WriteLine(lLibrary.Structs.Count+" structs");
      Console.WriteLine(lLibrary.Arrays.Count+" arrays");
      Console.WriteLine(lLibrary.Enums.Count+" enums");
      Console.WriteLine(lLibrary.Exceptions.Count+" exceptions");
      Console.WriteLine(lLibrary.Groups.Count+" groups");
      Console.WriteLine(lLibrary.Uses.Count+" uses");
      Console.WriteLine(lLibrary.Services.Count+" services");
      Console.WriteLine(lLibrary.EventSinks.Count+" eventsinks");
      Console.WriteLine();

      foreach (RodlStruct s in lLibrary.Structs)
      {
        Console.WriteLine("Struct "+s.Name);
        foreach (RodlField f in s)
        {
          Console.WriteLine("    Field "+f.Name+" datatype "+f.DataType);
        }
        Console.WriteLine();
      }

      foreach (RodlException e in lLibrary.Exceptions)
      {
        Console.WriteLine("Exception "+e.Name);
        foreach (RodlField f in e)
        {
          Console.WriteLine("    Field "+f.Name+" datatype "+f.DataType);
        }
        Console.WriteLine();
      }

      foreach (RodlService s in lLibrary.Services)
      {
        Console.WriteLine("Service "+s.Name);
        if (s.CustomAttributes["Type"] == "SOAP") Console.WriteLine("    This is a SOAP Service");
        foreach (RodlOperation o in s.DefaultInterface)
        {
          Console.WriteLine("    Operation "+o.Name);
        }
        Console.WriteLine();
      }

      foreach (RodlEventSink s in lLibrary.EventSinks)
      {
        Console.WriteLine("EventSink "+s.Name);
        foreach (RodlOperation o in s.DefaultInterface)
        {
          Console.WriteLine("    Event "+o.Name);
        }
        Console.WriteLine();
      }

      /* The code below shows how you can use the CodeGen classes to
       * generate Interface, Invoker and Implementation code for pretty
       * much every .NET language that has a CodeDom provider. 
       * 
       * The GenerateCode method will use CodeGen to generate interface, 
       * invoker and a separate implementation files for each service
       * (it will not overwrite existing implementation files) in each language */

      Console.WriteLine("Writing C# code");
      GenerateCode(lLibrary, args[0], new Microsoft.CSharp.CSharpCodeProvider());

      Console.WriteLine("Writing VB code");
      GenerateCode(lLibrary, args[0], new Microsoft.VisualBasic.VBCodeProvider());

      /* To use the Chrome CodeGen, please add a reference to RemObjects.Chrome.CodeDom.dll
       * to the project (this dll can be found in the \Bin folder of your Chrome install).
       * 
       * Then add the REMOBJECTS_CHROME define to enable the below code (or simply remove
       * the #if/#endif directives alltogether). */

#if REMOBJECTS_CHROME
      Console.WriteLine("Writing Chome code");
      GenerateCode(lLibrary, args[0], new RemObjects.Chrome.CodeDom.ChromeCodeProvider());
#endif

      Console.WriteLine();
      Console.WriteLine("Done. Press Enter to exit.");
      Console.ReadLine();

    }

    static void GenerateCode(RodlLibrary aLibrary, string aFilename, CodeDomProvider aProvider)
    {
      string lBase = Path.GetDirectoryName(aFilename);

      string lNamespace = null;
      if (aLibrary.Namespace == null || aLibrary.Namespace == "")
        lNamespace = "Your.Namespace.Here";

      CodeGen.WriteToFile(
        new CodeGen_Intf().GenerateCompileUnit(aLibrary, lNamespace), 
        aProvider, 
        Path.Combine(Path.GetDirectoryName(aFilename), aLibrary.Name+"_Intf."+aProvider.FileExtension));

      CodeGen.WriteToFile(
        new CodeGen_Invk().GenerateCompileUnit(aLibrary, lNamespace), 
        aProvider, 
        Path.Combine(Path.GetDirectoryName(aFilename), aLibrary.Name+"_Invk."+aProvider.FileExtension));

      if (aLibrary.EventSinks.Count > 0)
      {
        CodeGen.WriteToFile(
          new CodeGen_Events().GenerateCompileUnit(aLibrary, lNamespace), 
          aProvider, 
          Path.Combine(Path.GetDirectoryName(aFilename), aLibrary.Name+"_Events."+aProvider.FileExtension));
      }

      foreach (RodlService s in aLibrary.Services)
      {
        if (s.IsFromUsedRodl) continue;

        string lFilename = Path.Combine(lBase, s.Name+"_Impl."+aProvider.FileExtension);
        if (!File.Exists(lFilename))
        {
          CodeGen.WriteToFile(
            new CodeGen_Impl().GenerateCompileUnit(s, lNamespace), 
            aProvider, 
            lFilename);
        }
        else
        {
          Console.WriteLine("    Skipped "+Path.GetFileName(lFilename)+", file already exists");
        }
      }
		}
  }
}
