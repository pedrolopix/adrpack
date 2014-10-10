Imports System
Imports System.IO
Imports System.CodeDom.Compiler
Imports RemObjects.SDK.Rodl
Imports RemObjects.SDK.Rodl.CodeGen

Module Main



    Sub Main(ByVal cmdArgs() As String)

        Dim fileName As String
        If cmdArgs.Length > 0 Then
            fileName = cmdArgs(0)
        End If

        If Not File.Exists(fileName) Then
            Console.WriteLine("Syntax: RODL <filename>")
            Console.WriteLine()
            Console.WriteLine("Press Enter to exit.")
            Console.ReadLine()
            Return
        End If

        Console.WriteLine("Loading " & fileName)
        Console.WriteLine()

        Dim lLibrary As RodlLibrary
        lLibrary = New RodlLibrary(fileName)

        ' The code below shows how you can use the RodlLibrary class and 
        ' its membersto browse the individual elements of the library 
        ' (and their respective elements).
        Console.WriteLine("Library " & lLibrary.Name)
        Console.WriteLine()

        Console.WriteLine(lLibrary.Structs.Count & " structs")
        Console.WriteLine(lLibrary.Arrays.Count & " arrays")
        Console.WriteLine(lLibrary.Enums.Count & " enums")
        Console.WriteLine(lLibrary.Exceptions.Count & " exceptions")
        Console.WriteLine(lLibrary.Groups.Count & " groups")
        Console.WriteLine(lLibrary.Uses.Count & " uses")
        Console.WriteLine(lLibrary.Services.Count & " services")
        Console.WriteLine(lLibrary.EventSinks.Count & " eventsinks")
        Console.WriteLine()


        For Each s As RodlStruct In lLibrary.Structs
            Console.WriteLine("Struct " & s.Name)
            For Each f As RodlField In s
                Console.WriteLine("    Field " & f.Name & " datatype " & f.DataType)
            Next
            Console.WriteLine()
        Next
      

        For Each e As RodlException In lLibrary.Exceptions
            Console.WriteLine("Exception " & e.Name)
            For Each f As RodlField In e
                Console.WriteLine("    Field " & f.Name & " datatype " & f.DataType)
            Next
            Console.WriteLine()
        Next


        For Each s As RodlService In lLibrary.Services
            Console.WriteLine("Service " & s.Name)
            If s.CustomAttributes("Type") = "SOAP" Then
                Console.WriteLine("    This is a SOAP Service")
            End If
            For Each o As RodlOperation In s.DefaultInterface
                Console.WriteLine("    Operation " & o.Name)
            Next
            Console.WriteLine()
        Next

        For Each es As RodlEventSink In lLibrary.EventSinks
            Console.WriteLine("EventSink " & es.Name)
            For Each os As RodlField In es.DefaultInterface
                Console.WriteLine("    Event " & os.Name)
            Next
            Console.WriteLine()
        Next

        ' The code below shows how you can use the CodeGen classes to
        ' generate Interface, Invoker and Implementation code for pretty
        ' much every .NET language that has a CodeDom provider. 
        ' 
        ' The GenerateCode method will use CodeGen to generate interface, 
        ' invoker and a separate implementation files for each service
        ' (it will not overwrite existing implementation files) in each language */

        Console.WriteLine("Writing C# code")
        GenerateCode(lLibrary, fileName, New Microsoft.CSharp.CSharpCodeProvider)

        Console.WriteLine("Writing VB code")
        GenerateCode(lLibrary, fileName, New Microsoft.VisualBasic.VBCodeProvider)

        ' To use the Chrome CodeGen, please add a reference to RemObjects.Chrome.CodeDom.dll
        ' to the project (this dll can be found in the \Bin folder of your Chrome install).
        ' 
        ' Then add the REMOBJECTS_CHROME define to enable the below code (or simply remove
        ' the #if/#endif directives alltogether). 

#If REMOBJECTS_CHROME Then
        Console.WriteLine("Writing Chome code");
        GenerateCode(lLibrary, fileName, new RemObjects.Chrome.CodeDom.ChromeCodeProvider());
#End If

        Console.WriteLine()
        Console.WriteLine("Done. Press Enter to exit.")
        Console.ReadLine()

    End Sub


    Sub GenerateCode(ByVal aLibrary As RodlLibrary, ByVal aFilename As String, ByVal aProvider As CodeDomProvider)

        Dim lBase As String
        lBase = Path.GetDirectoryName(aFilename)

        Dim lNamespace As String = Nothing
        If (aLibrary.Namespace = Nothing And aLibrary.Namespace = "") Then
            lNamespace = "Your.Namespace.Here"
        End If

        RemObjects.SDK.Rodl.CodeGen.CodeGen.WriteToFile( _
            New CodeGen_Intf().GenerateCompileUnit(aLibrary, lNamespace), _
            aProvider, _
            Path.Combine(Path.GetDirectoryName(aFilename), aLibrary.Name & "_Intf." & aProvider.FileExtension) _
        )

        RemObjects.SDK.Rodl.CodeGen.CodeGen.WriteToFile( _
            New CodeGen_Invk().GenerateCompileUnit(aLibrary, lNamespace), _
            aProvider, _
            Path.Combine(Path.GetDirectoryName(aFilename), aLibrary.Name & "_Invk." & aProvider.FileExtension) _
        )

        If (aLibrary.EventSinks.Count > 0) Then
            RemObjects.SDK.Rodl.CodeGen.CodeGen.WriteToFile( _
                New CodeGen_Events().GenerateCompileUnit(aLibrary, lNamespace), _
                aProvider, _
                Path.Combine(Path.GetDirectoryName(aFilename), _
                aLibrary.Name & "_Events." & aProvider.FileExtension) _
            )
        End If

        For Each s As RodlService In aLibrary.Services

            If Not s.IsFromUsedRodl Then

                Dim lFilename As String
                lFilename = Path.Combine(lBase, s.Name & "_Impl." & aProvider.FileExtension)

                If (Not File.Exists(lFilename)) Then
                    RemObjects.SDK.Rodl.CodeGen.CodeGen.WriteToFile( _
                        New CodeGen_Impl().GenerateCompileUnit(s, lNamespace), _
                        aProvider, _
                        lFilename _
                    )
                Else
                    Console.WriteLine("    Skipped " & Path.GetFileName(lFilename) & ", file already exists")
                End If
            End If
        Next
    End Sub

End Module
