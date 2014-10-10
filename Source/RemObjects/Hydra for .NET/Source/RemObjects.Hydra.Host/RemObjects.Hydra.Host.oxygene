<Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003">
  <PropertyGroup>
    <ProjectGuid>{EF801FAF-9FE9-4152-9758-5E46225A02DA}</ProjectGuid>
    <DefaultUses>RemObjects.Hydra;RemObjects.Hydra.Internal;RemObjects.Hydra.CrossPlatform</DefaultUses>
    <RootNamespace>RemObjects.Hydra</RootNamespace>
    <OutputType>library</OutputType>
    <AssemblyName>RemObjects.Hydra.Host</AssemblyName>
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
    <OutputPath>..\..\Bin</OutputPath>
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
    <OutputPath>..\..\Bin</OutputPath>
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
    <ProjectReference Include="..\RemObjects.Hydra\RemObjects.Hydra.oxygene">
      <Project>{89249400-9DC6-4D9F-B515-0047648D5554}</Project>
      <AssemblyPath>..\..\Bin\RemObjects.Hydra.dll</AssemblyPath>
      <Private>True</Private>
    </ProjectReference>
    <Reference Include="$(Framework)\System.dll" />
    <Reference Include="$(Framework)\System.Data.dll" />
    <Reference Include="$(Framework)\System.Drawing.dll" />
    <Reference Include="$(Framework)\System.Windows.Forms.dll" />
    <Reference Include="$(Framework)\System.Xml.dll" />
  </ItemGroup>
  <ItemGroup>
    <Compile Include="Events.pas" />
    <EmbeddResource Include="Glyphs\HostPanel.bmp" />
    <EmbeddResource Include="Glyphs\ModuleManager.bmp" />
    <Compile Include="HostPanel.pas">
      <Subtype>Component</Subtype>
      <DesignableClassName>RemObjects.Hydra.HostPanel</DesignableClassName>
      <DisableDesigner>True</DisableDesigner>
    </Compile>
    <Compile Include="LoadedModule.pas" />
    <Compile Include="LoadedUnmanagedModule.pas" />
    <Compile Include="ModuleManager.pas">
      <Subtype>Component</Subtype>
      <DesignableClassName>RemObjects.Hydra.ModuleManager</DesignableClassName>
    </Compile>
    <Compile Include="PluginList.pas" />
    <Compile Include="Properties\AssemblyInfo.pas" />
    <None Include="Properties\Resources.resx">
      <Generator>ResXFileCodeGenerator</Generator>
    </None>
    <Compile Include="Properties\Resources.Designer.pas" />
    <Compile Include="UnmanagedUtilities.pas" />
  </ItemGroup>
</Project>