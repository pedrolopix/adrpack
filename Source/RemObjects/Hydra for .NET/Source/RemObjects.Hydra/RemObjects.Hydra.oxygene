<Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003">
  <PropertyGroup>
    <ProjectGuid>{89249400-9DC6-4D9F-B515-0047648D5554}</ProjectGuid>
    <DefaultUses>RemObjects.Hydra;RemObjects.Hydra.Actions;RemObjects.Hydra.CrossPlatform;RemObjects.Hydra.Internal</DefaultUses>
    <RootNamespace>RemObjects.Hydra</RootNamespace>
    <OutputType>library</OutputType>
    <AssemblyName>RemObjects.Hydra</AssemblyName>
    <AllowGlobals>False</AllowGlobals>
    <AllowLegacyWith>False</AllowLegacyWith>
    <AllowLegacyCreate>False</AllowLegacyCreate>
    <AllowLegacyOutParams>True</AllowLegacyOutParams>
    <AllowUnsafeCode>False</AllowUnsafeCode>
    <Configuration Condition="'$(Configuration)' == ''">Release</Configuration>
  </PropertyGroup>
  <PropertyGroup Condition=" '$(Configuration)' == 'Debug' ">
    <DefineConstants>DEBUG;TRACE;DESIGN</DefineConstants>
    <OutputPath>.\bin\Debug</OutputPath>
    <GeneratePDB>True</GeneratePDB>
    <GenerateMDB>True</GenerateMDB>
    <EnableAsserts>True</EnableAsserts>
    <TreatWarningsAsErrors>False</TreatWarningsAsErrors>
    <RegisterForComInterop>False</RegisterForComInterop>
    <CaptureConsoleOutput>False</CaptureConsoleOutput>
    <StartMode>Project</StartMode>
    <CpuType>anycpu</CpuType>
    <RuntimeVersion>v25</RuntimeVersion>
    <EnableUnmanagedDebugging>False</EnableUnmanagedDebugging>
    <WebDebugTarget>Cassini</WebDebugTarget>
    <WebLaunchBrowser>False</WebLaunchBrowser>
    <XmlDocAllMembers>False</XmlDocAllMembers>
    <CodeFlowAnalysis>True</CodeFlowAnalysis>
    <UseXmlDoc>False</UseXmlDoc>
    <XmlDocWarning>WarningOnPublicMembers</XmlDocWarning>
  </PropertyGroup>
  <PropertyGroup Condition=" '$(Configuration)' == 'Release' ">
    <DefineConstants>DESIGN</DefineConstants>
    <OutputPath>.\bin\Debug</OutputPath>
    <GeneratePDB>True</GeneratePDB>
    <GenerateMDB>True</GenerateMDB>
    <EnableAsserts>False</EnableAsserts>
    <TreatWarningsAsErrors>False</TreatWarningsAsErrors>
    <RegisterForComInterop>False</RegisterForComInterop>
    <CaptureConsoleOutput>False</CaptureConsoleOutput>
    <StartMode>Project</StartMode>
    <CpuType>anycpu</CpuType>
    <RuntimeVersion>v25</RuntimeVersion>
    <EnableUnmanagedDebugging>False</EnableUnmanagedDebugging>
    <WebDebugTarget>Cassini</WebDebugTarget>
    <WebLaunchBrowser>False</WebLaunchBrowser>
    <XmlDocAllMembers>False</XmlDocAllMembers>
    <CodeFlowAnalysis>True</CodeFlowAnalysis>
    <UseXmlDoc>False</UseXmlDoc>
    <XmlDocWarning>WarningOnPublicMembers</XmlDocWarning>
  </PropertyGroup>
  <PropertyGroup Condition=" '$(Configuration)' == 'Licensed' ">
    <DefineConstants>DESIGN;ENABLELICENSE</DefineConstants>
    <OutputPath>.\bin\Debug</OutputPath>
    <GeneratePDB>True</GeneratePDB>
    <GenerateMDB>True</GenerateMDB>
    <EnableAsserts>False</EnableAsserts>
    <TreatWarningsAsErrors>False</TreatWarningsAsErrors>
    <RegisterForComInterop>False</RegisterForComInterop>
    <CaptureConsoleOutput>False</CaptureConsoleOutput>
    <StartMode>Project</StartMode>
    <CpuType>anycpu</CpuType>
    <RuntimeVersion>v25</RuntimeVersion>
    <EnableUnmanagedDebugging>False</EnableUnmanagedDebugging>
    <WebDebugTarget>Cassini</WebDebugTarget>
    <WebLaunchBrowser>False</WebLaunchBrowser>
    <XmlDocAllMembers>False</XmlDocAllMembers>
    <CodeFlowAnalysis>True</CodeFlowAnalysis>
    <UseXmlDoc>False</UseXmlDoc>
    <XmlDocWarning>WarningOnPublicMembers</XmlDocWarning>
  </PropertyGroup>
  <Import Project="$(MSBuildExtensionsPath)\RemObjects Software\Oxygene\RemObjects.Oxygene.targets" />
  <ItemGroup>
    <Reference Include="$(Framework)\mscorlib.dll" />
    <Reference Include="$(Framework)\System.dll" />
    <Reference Include="$(Framework)\System.Data.dll" />
    <Reference Include="$(Framework)\System.Windows.Forms.dll" />
    <Reference Include="$(Framework)\System.Xml.dll" />
  </ItemGroup>
  <ItemGroup>
    <Compile Include="Actions\Action.pas">
      <DesignableClassName>RemObjects.Hydra.Action</DesignableClassName>
    </Compile>
    <Compile Include="Actions\ActionAndToolbarStreamer.pas" />
    <Compile Include="Actions\ActionList.pas">
      <Subtype>Component</Subtype>
      <DesignableClassName>RemObjects.Hydra.Actions.ActionList</DesignableClassName>
    </Compile>
    <Compile Include="Actions\Toolbar.pas" />
    <Compile Include="Actions\ToolbarList.pas">
      <Subtype>Component</Subtype>
      <DesignableClassName>RemObjects.Hydra.Actions.ToolbarList</DesignableClassName>
    </Compile>
    <Compile Include="Attributes.pas" />
    <Compile Include="CrossPlatformInterfaces.pas" />
    <Compile Include="DesigntimeConsts.pas" />
    <Compile Include="Events.pas" />
    <Compile Include="Interfaces.pas" />
    <Compile Include="Licensing.pas" />
    <Compile Include="ModuleController.pas">
      <Subtype>Component</Subtype>
      <DesignableClassName>RemObjects.Hydra.ModuleController</DesignableClassName>
    </Compile>
    <Compile Include="Plugins\NonVisualPlugin.pas">
      <Subtype>Component</Subtype>
      <DesignableClassName>RemObjects.Hydra.NonVisualPlugin</DesignableClassName>
    </Compile>
    <Compile Include="Plugins\PluginActions.pas" />
    <Compile Include="Plugins\VisualPlugin.pas">
      <Subtype>UserControl</Subtype>
      <DesignableClassName>RemObjects.Hydra.VisualPlugin</DesignableClassName>
    </Compile>
    <Compile Include="Plugins\WindowWrapper.pas" />
    <Compile Include="PluginServices.pas" />
    <Compile Include="Properties\AssemblyInfo.pas" />
    <None Include="Properties\Resources.resx">
      <Generator>ResXFileCodeGenerator</Generator>
    </None>
    <Compile Include="Properties\Resources.Designer.pas" />
  </ItemGroup>
</Project>