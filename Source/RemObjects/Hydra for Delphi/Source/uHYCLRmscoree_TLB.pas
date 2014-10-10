unit uHYCLRmscoree_TLB;

// ************************************************************************ //
// WARNING                                                                    
// -------                                                                    
// The types declared in this file were generated from data read from a       
// Type Library. If this type library is explicitly or indirectly (via        
// another type library referring to this type library) re-imported, or the   
// 'Refresh' command of the Type Library Editor activated while editing the   
// Type Library, the contents of this file will be regenerated and all        
// manual modifications will be lost.                                         
// ************************************************************************ //

// PASTLWTR : 1.2
// File generated on 5/23/2003 4:38:55 PM from Type Library described below.

// ************************************************************************  //
// Type Lib: C:\WINDOWS\Microsoft.NET\Framework\v1.1.4322\mscoree.tlb (1)
// LIBID: {5477469E-83B1-11D2-8B49-00A0C9B7C9C4}
// LCID: 0
// Helpfile: 
// HelpString: Common Language Runtime Execution Engine 1.0 Library
// DepndLst: 
//   (1) v2.0 stdole, (C:\WINDOWS\system32\stdole2.tlb)
// Errors:
//   Hint: Symbol 'type' renamed to 'type_'
//   Error creating palette bitmap of (TComCallUnmarshal) : Server C:\WINDOWS\system32\mscoree.dll contains no icons
//   Error creating palette bitmap of (TCorRuntimeHost) : Server C:\WINDOWS\system32\mscoree.dll contains no icons
// ************************************************************************ //
// *************************************************************************//
// NOTE:                                                                      
// Items guarded by $IFDEF_LIVE_SERVER_AT_DESIGN_TIME are used by properties  
// which return objects that may need to be explicitly created via a function 
// call prior to any access via the property. These items have been disabled  
// in order to prevent accidental use from within the object inspector. You   
// may enable them by defining LIVE_SERVER_AT_DESIGN_TIME or by selectively   
// removing them from the $IFDEF blocks. However, such items must still be    
// programmatically created via a method of the appropriate CoClass before    
// they can be used.                                                          
{$TYPEDADDRESS OFF} // Unit must be compiled without type-checked pointers. 
{$WRITEABLECONST ON}
interface

uses Windows, ActiveX, Classes, Graphics, OleServer, StdVCL;
  

// *********************************************************************//
// GUIDS declared in the TypeLibrary. Following prefixes are used:        
//   Type Libraries     : LIBID_xxxx                                      
//   CoClasses          : CLASS_xxxx                                      
//   DISPInterfaces     : DIID_xxxx                                       
//   Non-DISP interfaces: IID_xxxx                                        
// *********************************************************************//
const
  // TypeLibrary Major and minor versions
  mscoreeMajorVersion = 1;
  mscoreeMinorVersion = 1;

  LIBID_mscoree: TGUID = '{5477469E-83B1-11D2-8B49-00A0C9B7C9C4}';

  IID_IApartmentCallback: TGUID = '{178E5337-1528-4591-B1C9-1C6E484686D8}';
  IID_IManagedObject: TGUID = '{C3FCC19E-A970-11D2-8B5A-00A0C9B7C9C4}';
  IID_ICatalogServices: TGUID = '{04C6BE1E-1DB1-4058-AB7A-700CCCFBF254}';
  IID_IMarshal: TGUID = '{00000003-0000-0000-C000-000000000046}';
  CLASS_ComCallUnmarshal: TGUID = '{3F281000-E95A-11D2-886B-00C04F869F04}';
  IID_ISequentialStream: TGUID = '{0C733A30-2A1C-11CE-ADE5-00AA0044773D}';
  IID_IStream: TGUID = '{0000000C-0000-0000-C000-000000000046}';
  IID_ICorRuntimeHost: TGUID = '{CB2F6722-AB3A-11D2-9C40-00C04FA30A3E}';
  IID_IGCHost: TGUID = '{FAC34F6E-0DCD-47B5-8021-531BC5ECCA63}';
  IID_ICorConfiguration: TGUID = '{5C2B07A5-1E98-11D3-872F-00C04F79ED0D}';
  IID_IGCThreadControl: TGUID = '{F31D1788-C397-4725-87A5-6AF3472C2791}';
  IID_IGCHostControl: TGUID = '{5513D564-8374-4CB9-AED9-0083F4160A1D}';
  IID_IDebuggerThreadControl: TGUID = '{23D86786-0BB5-4774-8FB5-E3522ADD6246}';
  IID_IValidator: TGUID = '{63DF8730-DC81-4062-84A2-1FF943F59FAC}';
  IID_IDebuggerInfo: TGUID = '{BF24142D-A47D-4D24-A66D-8C2141944E44}';
  IID_IVEHandler: TGUID = '{856CA1B2-7DAB-11D3-ACEC-00C04F86C309}';
  CLASS_CorRuntimeHost: TGUID = '{CB2F6723-AB3A-11D2-9C40-00C04FA30A3E}';
type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary                    
// *********************************************************************//
  IApartmentCallback = interface;
  IManagedObject = interface;
  ICatalogServices = interface;
  IMarshal = interface;
  ISequentialStream = interface;
  IStream = interface;
  ICorRuntimeHost = interface;
  IGCHost = interface;
  ICorConfiguration = interface;
  IGCThreadControl = interface;
  IGCHostControl = interface;
  IDebuggerThreadControl = interface;
  IValidator = interface;
  IDebuggerInfo = interface;
  IVEHandler = interface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library                       
// (NOTE: Here we map each CoClass to its Default Interface)              
// *********************************************************************//
  ComCallUnmarshal = IMarshal;
  CorRuntimeHost = ICorRuntimeHost;


// *********************************************************************//
// Declaration of structures, unions and aliases.                         
// *********************************************************************//
  PUserType1 = ^TGUID; {*}
  PPUserType1 = ^IStream; {*}
  PByte1 = ^Byte; {*}
  PUINT1 = ^LongWord; {*}

  ULONG_PTR = LongWord; 

  _LARGE_INTEGER = packed record
    QuadPart: Int64;
  end;

  _ULARGE_INTEGER = packed record
    QuadPart: Largeuint;
  end;

  _FILETIME = packed record
    dwLowDateTime: LongWord;
    dwHighDateTime: LongWord;
  end;

  tagSTATSTG = packed record
    pwcsName: PWideChar;
    type_: LongWord;
    cbSize: _ULARGE_INTEGER;
    mtime: _FILETIME;
    ctime: _FILETIME;
    atime: _FILETIME;
    grfMode: LongWord;
    grfLocksSupported: LongWord;
    clsid: TGUID;
    grfStateBits: LongWord;
    reserved: LongWord;
  end;

  _COR_GC_STATS = packed record
    Flags: LongWord;
    ExplicitGCCount: ULONG_PTR;
    GenCollectionsTaken: array[0..2] of ULONG_PTR;
    CommittedKBytes: ULONG_PTR;
    ReservedKBytes: ULONG_PTR;
    Gen0HeapSizeKBytes: ULONG_PTR;
    Gen1HeapSizeKBytes: ULONG_PTR;
    Gen2HeapSizeKBytes: ULONG_PTR;
    LargeObjectHeapSizeKBytes: ULONG_PTR;
    KBytesPromotedFromGen0: ULONG_PTR;
    KBytesPromotedFromGen1: ULONG_PTR;
  end;

  _COR_GC_THREAD_STATS = packed record
    PerThreadAllocation: Largeuint;
    Flags: LongWord;
  end;

  tag_VerError = packed record
    Flags: LongWord;
    opcode: LongWord;
    uOffset: LongWord;
    Token: LongWord;
    item1_flags: LongWord;
    item1_data: ^SYSINT;
    item2_flags: LongWord;
    item2_data: ^SYSINT;
  end;


// *********************************************************************//
// Interface: IApartmentCallback
// Flags:     (256) OleAutomation
// GUID:      {178E5337-1528-4591-B1C9-1C6E484686D8}
// *********************************************************************//
  IApartmentCallback = interface(IUnknown)
    ['{178E5337-1528-4591-B1C9-1C6E484686D8}']
    function DoCallback(pFunc: ULONG_PTR; pData: ULONG_PTR): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IManagedObject
// Flags:     (256) OleAutomation
// GUID:      {C3FCC19E-A970-11D2-8B5A-00A0C9B7C9C4}
// *********************************************************************//
  IManagedObject = interface(IUnknown)
    ['{C3FCC19E-A970-11D2-8B5A-00A0C9B7C9C4}']
    function GetSerializedBuffer(out pBSTR: WideString): HResult; stdcall;
    function GetObjectIdentity(out pBSTRGUID: WideString; out AppDomainID: SYSINT; out pCCW: SYSINT): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: ICatalogServices
// Flags:     (256) OleAutomation
// GUID:      {04C6BE1E-1DB1-4058-AB7A-700CCCFBF254}
// *********************************************************************//
  ICatalogServices = interface(IUnknown)
    ['{04C6BE1E-1DB1-4058-AB7A-700CCCFBF254}']
    function Autodone: HResult; stdcall;
    function NotAutodone: HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IMarshal
// Flags:     (0)
// GUID:      {00000003-0000-0000-C000-000000000046}
// *********************************************************************//
  IMarshal = interface(IUnknown)
    ['{00000003-0000-0000-C000-000000000046}']
    function GetUnmarshalClass(var riid: TGUID; var pv: Pointer; dwDestContext: LongWord; 
                               var pvDestContext: Pointer; mshlflags: LongWord; out pCid: TGUID): HResult; stdcall;
    function GetMarshalSizeMax(var riid: TGUID; var pv: Pointer; dwDestContext: LongWord; 
                               var pvDestContext: Pointer; mshlflags: LongWord; out pSize: LongWord): HResult; stdcall;
    function MarshalInterface(var pstm: IStream; var riid: TGUID; var pv: Pointer; 
                              dwDestContext: LongWord; var pvDestContext: Pointer; 
                              mshlflags: LongWord): HResult; stdcall;
    function UnmarshalInterface(const pstm: IStream; var riid: TGUID; out ppv: Pointer): HResult; stdcall;
    function ReleaseMarshalData(const pstm: IStream): HResult; stdcall;
    function DisconnectObject(dwReserved: LongWord): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: ISequentialStream
// Flags:     (0)
// GUID:      {0C733A30-2A1C-11CE-ADE5-00AA0044773D}
// *********************************************************************//
  ISequentialStream = interface(IUnknown)
    ['{0C733A30-2A1C-11CE-ADE5-00AA0044773D}']
    function Read(out pv: Pointer; cb: LongWord; out pcbRead: LongWord): HResult; stdcall;
    function RemoteRead(out pv: Byte; cb: LongWord; out pcbRead: LongWord): HResult; stdcall;
    function Write(var pv: Pointer; cb: LongWord; out pcbWritten: LongWord): HResult; stdcall;
    function RemoteWrite(var pv: Byte; cb: LongWord; out pcbWritten: LongWord): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IStream
// Flags:     (0)
// GUID:      {0000000C-0000-0000-C000-000000000046}
// *********************************************************************//
  IStream = interface(ISequentialStream)
    ['{0000000C-0000-0000-C000-000000000046}']
    function GhostMethod_IStream_0_1: HResult; stdcall;
    function GhostMethod_IStream_4_2: HResult; stdcall;
    function GhostMethod_IStream_8_3: HResult; stdcall;
    function GhostMethod_IStream_12_4: HResult; stdcall;
    function GhostMethod_IStream_16_5: HResult; stdcall;
    function GhostMethod_IStream_20_6: HResult; stdcall;
    function GhostMethod_IStream_24_7: HResult; stdcall;
    function Seek(dlibMove: _LARGE_INTEGER; dwOrigin: LongWord; out plibNewPosition: _ULARGE_INTEGER): HResult; stdcall;
    function RemoteSeek(dlibMove: _LARGE_INTEGER; dwOrigin: LongWord; 
                        out plibNewPosition: _ULARGE_INTEGER): HResult; stdcall;
    function SetSize(libNewSize: _ULARGE_INTEGER): HResult; stdcall;
    function CopyTo(const pstm: IStream; cb: _ULARGE_INTEGER; out pcbRead: _ULARGE_INTEGER; 
                    out pcbWritten: _ULARGE_INTEGER): HResult; stdcall;
    function RemoteCopyTo(const pstm: IStream; cb: _ULARGE_INTEGER; out pcbRead: _ULARGE_INTEGER; 
                          out pcbWritten: _ULARGE_INTEGER): HResult; stdcall;
    function Commit(grfCommitFlags: LongWord): HResult; stdcall;
    function Revert: HResult; stdcall;
    function LockRegion(libOffset: _ULARGE_INTEGER; cb: _ULARGE_INTEGER; dwLockType: LongWord): HResult; stdcall;
    function UnlockRegion(libOffset: _ULARGE_INTEGER; cb: _ULARGE_INTEGER; dwLockType: LongWord): HResult; stdcall;
    function Stat(out pstatstg: tagSTATSTG; grfStatFlag: LongWord): HResult; stdcall;
    function Clone(out ppstm: IStream): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: ICorRuntimeHost
// Flags:     (0)
// GUID:      {CB2F6722-AB3A-11D2-9C40-00C04FA30A3E}
// *********************************************************************//
  ICorRuntimeHost = interface(IUnknown)
    ['{CB2F6722-AB3A-11D2-9C40-00C04FA30A3E}']
    function CreateLogicalThreadState: HResult; stdcall;
    function DeleteLogicalThreadState: HResult; stdcall;
    function SwitchInLogicalThreadState(var pFiberCookie: LongWord): HResult; stdcall;
    function SwitchOutLogicalThreadState(out pFiberCookie: PUINT1): HResult; stdcall;
    function LocksHeldByLogicalThread(out pCount: LongWord): HResult; stdcall;
    function MapFile(var hFile: Pointer; out hMapAddress: Pointer): HResult; stdcall;
    function GetConfiguration(out pConfiguration: ICorConfiguration): HResult; stdcall;
    function Start: HResult; stdcall;
    function Stop: HResult; stdcall;
    function CreateDomain(pwzFriendlyName: PWideChar; const pIdentityArray: IUnknown; 
                          out pAppDomain: IUnknown): HResult; stdcall;
    function GetDefaultDomain(out pAppDomain: IUnknown): HResult; stdcall;
    function EnumDomains(out hEnum: Pointer): HResult; stdcall;
    function NextDomain(var hEnum: Pointer; out pAppDomain: IUnknown): HResult; stdcall;
    function CloseEnum(var hEnum: Pointer): HResult; stdcall;
    function CreateDomainEx(pwzFriendlyName: PWideChar; const pSetup: IUnknown; 
                            const pEvidence: IUnknown; out pAppDomain: IUnknown): HResult; stdcall;
    function CreateDomainSetup(out pAppDomainSetup: IUnknown): HResult; stdcall;
    function CreateEvidence(out pEvidence: IUnknown): HResult; stdcall;
    function UnloadDomain(const pAppDomain: IUnknown): HResult; stdcall;
    function CurrentDomain(out pAppDomain: IUnknown): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IGCHost
// Flags:     (0)
// GUID:      {FAC34F6E-0DCD-47B5-8021-531BC5ECCA63}
// *********************************************************************//
  IGCHost = interface(IUnknown)
    ['{FAC34F6E-0DCD-47B5-8021-531BC5ECCA63}']
    function SetGCStartupLimits(SegmentSize: LongWord; MaxGen0Size: LongWord): HResult; stdcall;
    function Collect(Generation: Integer): HResult; stdcall;
    function GetStats(var pStats: _COR_GC_STATS): HResult; stdcall;
    function GetThreadStats(var pFiberCookie: LongWord; var pStats: _COR_GC_THREAD_STATS): HResult; stdcall;
    function SetVirtualMemLimit(sztMaxVirtualMemMB: ULONG_PTR): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: ICorConfiguration
// Flags:     (0)
// GUID:      {5C2B07A5-1E98-11D3-872F-00C04F79ED0D}
// *********************************************************************//
  ICorConfiguration = interface(IUnknown)
    ['{5C2B07A5-1E98-11D3-872F-00C04F79ED0D}']
    function SetGCThreadControl(const pGCThreadControl: IGCThreadControl): HResult; stdcall;
    function SetGCHostControl(const pGCHostControl: IGCHostControl): HResult; stdcall;
    function SetDebuggerThreadControl(const pDebuggerThreadControl: IDebuggerThreadControl): HResult; stdcall;
    function AddDebuggerSpecialThread(dwSpecialThreadId: LongWord): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IGCThreadControl
// Flags:     (0)
// GUID:      {F31D1788-C397-4725-87A5-6AF3472C2791}
// *********************************************************************//
  IGCThreadControl = interface(IUnknown)
    ['{F31D1788-C397-4725-87A5-6AF3472C2791}']
    function ThreadIsBlockingForSuspension: HResult; stdcall;
    function SuspensionStarting: HResult; stdcall;
    function SuspensionEnding(Generation: LongWord): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IGCHostControl
// Flags:     (0)
// GUID:      {5513D564-8374-4CB9-AED9-0083F4160A1D}
// *********************************************************************//
  IGCHostControl = interface(IUnknown)
    ['{5513D564-8374-4CB9-AED9-0083F4160A1D}']
    function RequestVirtualMemLimit(sztMaxVirtualMemMB: ULONG_PTR; 
                                    var psztNewMaxVirtualMemMB: ULONG_PTR): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IDebuggerThreadControl
// Flags:     (0)
// GUID:      {23D86786-0BB5-4774-8FB5-E3522ADD6246}
// *********************************************************************//
  IDebuggerThreadControl = interface(IUnknown)
    ['{23D86786-0BB5-4774-8FB5-E3522ADD6246}']
    function ThreadIsBlockingForDebugger: HResult; stdcall;
    function ReleaseAllRuntimeThreads: HResult; stdcall;
    function StartBlockingForDebugger(dwUnused: LongWord): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IValidator
// Flags:     (0)
// GUID:      {63DF8730-DC81-4062-84A2-1FF943F59FAC}
// *********************************************************************//
  IValidator = interface(IUnknown)
    ['{63DF8730-DC81-4062-84A2-1FF943F59FAC}']
    function Validate(const veh: IVEHandler; const pAppDomain: IUnknown; ulFlags: LongWord; 
                      ulMaxError: LongWord; Token: LongWord; fileName: PWideChar; var pe: Byte; 
                      ulSize: LongWord): HResult; stdcall;
    function FormatEventInfo(hVECode: HResult; Context: tag_VerError; msg: PWideChar; 
                             ulMaxLength: LongWord; psa: PSafeArray): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IDebuggerInfo
// Flags:     (0)
// GUID:      {BF24142D-A47D-4D24-A66D-8C2141944E44}
// *********************************************************************//
  IDebuggerInfo = interface(IUnknown)
    ['{BF24142D-A47D-4D24-A66D-8C2141944E44}']
    function IsDebuggerAttached(out pbAttached: Integer): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IVEHandler
// Flags:     (0)
// GUID:      {856CA1B2-7DAB-11D3-ACEC-00C04F86C309}
// *********************************************************************//
  IVEHandler = interface(IUnknown)
    ['{856CA1B2-7DAB-11D3-ACEC-00C04F86C309}']
    function VEHandler(VECode: HResult; Context: tag_VerError; psa: PSafeArray): HResult; stdcall;
    function SetReporterFtn(lFnPtr: Int64): HResult; stdcall;
  end;

// *********************************************************************//
// The Class CoComCallUnmarshal provides a Create and CreateRemote method to          
// create instances of the default interface IMarshal exposed by              
// the CoClass ComCallUnmarshal. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoComCallUnmarshal = class
    class function Create: IMarshal;
    class function CreateRemote(const MachineName: string): IMarshal;
  end;


// *********************************************************************//
// OLE Server Proxy class declaration
// Server Object    : TComCallUnmarshal
// Help String      : Com Call Wrapper Unmarshalling Class
// Default Interface: IMarshal
// Def. Intf. DISP? : No
// Event   Interface: 
// TypeFlags        : (2) CanCreate
// *********************************************************************//
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
  TComCallUnmarshalProperties= class;
{$ENDIF}
  TComCallUnmarshal = class(TOleServer)
  private
    FIntf:        IMarshal;
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
    FProps:       TComCallUnmarshalProperties;
    function      GetServerProperties: TComCallUnmarshalProperties;
{$ENDIF}
    function      GetDefaultInterface: IMarshal;
  protected
    procedure InitServerData; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;
    procedure Connect; override;
    procedure ConnectTo(svrIntf: IMarshal);
    procedure Disconnect; override;
    function GetUnmarshalClass(var riid: TGUID; var pv: Pointer; dwDestContext: LongWord; 
                               var pvDestContext: Pointer; mshlflags: LongWord; out pCid: TGUID): HResult;
    function GetMarshalSizeMax(var riid: TGUID; var pv: Pointer; dwDestContext: LongWord; 
                               var pvDestContext: Pointer; mshlflags: LongWord; out pSize: LongWord): HResult;
    function MarshalInterface(var pstm: IStream; var riid: TGUID; var pv: Pointer; 
                              dwDestContext: LongWord; var pvDestContext: Pointer; 
                              mshlflags: LongWord): HResult;
    function UnmarshalInterface(const pstm: IStream; var riid: TGUID; out ppv: Pointer): HResult;
    function ReleaseMarshalData(const pstm: IStream): HResult;
    function DisconnectObject(dwReserved: LongWord): HResult;
    property DefaultInterface: IMarshal read GetDefaultInterface;
  published
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
    property Server: TComCallUnmarshalProperties read GetServerProperties;
{$ENDIF}
  end;

{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
// *********************************************************************//
// OLE Server Properties Proxy Class
// Server Object    : TComCallUnmarshal
// (This object is used by the IDE's Property Inspector to allow editing
//  of the properties of this server)
// *********************************************************************//
 TComCallUnmarshalProperties = class(TPersistent)
  private
    FServer:    TComCallUnmarshal;
    function    GetDefaultInterface: IMarshal;
    constructor Create(AServer: TComCallUnmarshal);
  protected
  public
    property DefaultInterface: IMarshal read GetDefaultInterface;
  published
  end;
{$ENDIF}


// *********************************************************************//
// The Class CoCorRuntimeHost provides a Create and CreateRemote method to          
// create instances of the default interface ICorRuntimeHost exposed by              
// the CoClass CorRuntimeHost. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoCorRuntimeHost = class
    class function Create: ICorRuntimeHost;
    class function CreateRemote(const MachineName: string): ICorRuntimeHost;
  end;


// *********************************************************************//
// OLE Server Proxy class declaration
// Server Object    : TCorRuntimeHost
// Help String      : Cor Runtime Hosting Class
// Default Interface: ICorRuntimeHost
// Def. Intf. DISP? : No
// Event   Interface: 
// TypeFlags        : (2) CanCreate
// *********************************************************************//
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
  TCorRuntimeHostProperties= class;
{$ENDIF}
  TCorRuntimeHost = class(TOleServer)
  private
    FIntf:        ICorRuntimeHost;
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
    FProps:       TCorRuntimeHostProperties;
    function      GetServerProperties: TCorRuntimeHostProperties;
{$ENDIF}
    function      GetDefaultInterface: ICorRuntimeHost;
  protected
    procedure InitServerData; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;
    procedure Connect; override;
    procedure ConnectTo(svrIntf: ICorRuntimeHost);
    procedure Disconnect; override;
    function CreateLogicalThreadState: HResult;
    function DeleteLogicalThreadState: HResult;
    function SwitchInLogicalThreadState(var pFiberCookie: LongWord): HResult;
    function SwitchOutLogicalThreadState(out pFiberCookie: PUINT1): HResult;
    function LocksHeldByLogicalThread(out pCount: LongWord): HResult;
    function MapFile(var hFile: Pointer; out hMapAddress: Pointer): HResult;
    function GetConfiguration(out pConfiguration: ICorConfiguration): HResult;
    function Start: HResult;
    function Stop: HResult;
    function CreateDomain(pwzFriendlyName: PWideChar; const pIdentityArray: IUnknown; 
                          out pAppDomain: IUnknown): HResult;
    function GetDefaultDomain(out pAppDomain: IUnknown): HResult;
    function EnumDomains(out hEnum: Pointer): HResult;
    function NextDomain(var hEnum: Pointer; out pAppDomain: IUnknown): HResult;
    function CloseEnum(var hEnum: Pointer): HResult;
    function CreateDomainEx(pwzFriendlyName: PWideChar; const pSetup: IUnknown; 
                            const pEvidence: IUnknown; out pAppDomain: IUnknown): HResult;
    function CreateDomainSetup(out pAppDomainSetup: IUnknown): HResult;
    function CreateEvidence(out pEvidence: IUnknown): HResult;
    function UnloadDomain(const pAppDomain: IUnknown): HResult;
    function CurrentDomain(out pAppDomain: IUnknown): HResult;
    property DefaultInterface: ICorRuntimeHost read GetDefaultInterface;
  published
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
    property Server: TCorRuntimeHostProperties read GetServerProperties;
{$ENDIF}
  end;

{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
// *********************************************************************//
// OLE Server Properties Proxy Class
// Server Object    : TCorRuntimeHost
// (This object is used by the IDE's Property Inspector to allow editing
//  of the properties of this server)
// *********************************************************************//
 TCorRuntimeHostProperties = class(TPersistent)
  private
    FServer:    TCorRuntimeHost;
    function    GetDefaultInterface: ICorRuntimeHost;
    constructor Create(AServer: TCorRuntimeHost);
  protected
  public
    property DefaultInterface: ICorRuntimeHost read GetDefaultInterface;
  published
  end;
{$ENDIF}


procedure Register;

resourcestring
  dtlServerPage = 'ActiveX';

  dtlOcxPage = 'ActiveX';

implementation

uses ComObj;

class function CoComCallUnmarshal.Create: IMarshal;
begin
  Result := CreateComObject(CLASS_ComCallUnmarshal) as IMarshal;
end;

class function CoComCallUnmarshal.CreateRemote(const MachineName: string): IMarshal;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ComCallUnmarshal) as IMarshal;
end;

procedure TComCallUnmarshal.InitServerData;
const
  CServerData: TServerData = (
    ClassID:   '{3F281000-E95A-11D2-886B-00C04F869F04}';
    IntfIID:   '{00000003-0000-0000-C000-000000000046}';
    EventIID:  '';
    LicenseKey: nil;
    Version: 500);
begin
  ServerData := @CServerData;
end;

procedure TComCallUnmarshal.Connect;
var
  punk: IUnknown;
begin
  if FIntf = nil then
  begin
    punk := GetServer;
    Fintf:= punk as IMarshal;
  end;
end;

procedure TComCallUnmarshal.ConnectTo(svrIntf: IMarshal);
begin
  Disconnect;
  FIntf := svrIntf;
end;

procedure TComCallUnmarshal.DisConnect;
begin
  if Fintf <> nil then
  begin
    FIntf := nil;
  end;
end;

function TComCallUnmarshal.GetDefaultInterface: IMarshal;
begin
  if FIntf = nil then
    Connect;
  Assert(FIntf <> nil, 'DefaultInterface is NULL. Component is not connected to Server. You must call ''Connect'' or ''ConnectTo'' before this operation');
  Result := FIntf;
end;

constructor TComCallUnmarshal.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
  FProps := TComCallUnmarshalProperties.Create(Self);
{$ENDIF}
end;

destructor TComCallUnmarshal.Destroy;
begin
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
  FProps.Free;
{$ENDIF}
  inherited Destroy;
end;

{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
function TComCallUnmarshal.GetServerProperties: TComCallUnmarshalProperties;
begin
  Result := FProps;
end;
{$ENDIF}

function TComCallUnmarshal.GetUnmarshalClass(var riid: TGUID; var pv: Pointer; 
                                             dwDestContext: LongWord; var pvDestContext: Pointer; 
                                             mshlflags: LongWord; out pCid: TGUID): HResult;
begin
  Result := DefaultInterface.GetUnmarshalClass(riid, pv, dwDestContext, pvDestContext, mshlflags, 
                                               pCid);
end;

function TComCallUnmarshal.GetMarshalSizeMax(var riid: TGUID; var pv: Pointer; 
                                             dwDestContext: LongWord; var pvDestContext: Pointer; 
                                             mshlflags: LongWord; out pSize: LongWord): HResult;
begin
  Result := DefaultInterface.GetMarshalSizeMax(riid, pv, dwDestContext, pvDestContext, mshlflags, 
                                               pSize);
end;

function TComCallUnmarshal.MarshalInterface(var pstm: IStream; var riid: TGUID; var pv: Pointer; 
                                            dwDestContext: LongWord; var pvDestContext: Pointer; 
                                            mshlflags: LongWord): HResult;
begin
  Result := DefaultInterface.MarshalInterface(pstm, riid, pv, dwDestContext, pvDestContext, 
                                              mshlflags);
end;

function TComCallUnmarshal.UnmarshalInterface(const pstm: IStream; var riid: TGUID; out ppv: Pointer): HResult;
begin
  Result := DefaultInterface.UnmarshalInterface(pstm, riid, ppv);
end;

function TComCallUnmarshal.ReleaseMarshalData(const pstm: IStream): HResult;
begin
  Result := DefaultInterface.ReleaseMarshalData(pstm);
end;

function TComCallUnmarshal.DisconnectObject(dwReserved: LongWord): HResult;
begin
  Result := DefaultInterface.DisconnectObject(dwReserved);
end;

{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
constructor TComCallUnmarshalProperties.Create(AServer: TComCallUnmarshal);
begin
  inherited Create;
  FServer := AServer;
end;

function TComCallUnmarshalProperties.GetDefaultInterface: IMarshal;
begin
  Result := FServer.DefaultInterface;
end;

{$ENDIF}

class function CoCorRuntimeHost.Create: ICorRuntimeHost;
begin
  Result := CreateComObject(CLASS_CorRuntimeHost) as ICorRuntimeHost;
end;

class function CoCorRuntimeHost.CreateRemote(const MachineName: string): ICorRuntimeHost;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_CorRuntimeHost) as ICorRuntimeHost;
end;

procedure TCorRuntimeHost.InitServerData;
const
  CServerData: TServerData = (
    ClassID:   '{CB2F6723-AB3A-11D2-9C40-00C04FA30A3E}';
    IntfIID:   '{CB2F6722-AB3A-11D2-9C40-00C04FA30A3E}';
    EventIID:  '';
    LicenseKey: nil;
    Version: 500);
begin
  ServerData := @CServerData;
end;

procedure TCorRuntimeHost.Connect;
var
  punk: IUnknown;
begin
  if FIntf = nil then
  begin
    punk := GetServer;
    Fintf:= punk as ICorRuntimeHost;
  end;
end;

procedure TCorRuntimeHost.ConnectTo(svrIntf: ICorRuntimeHost);
begin
  Disconnect;
  FIntf := svrIntf;
end;

procedure TCorRuntimeHost.DisConnect;
begin
  if Fintf <> nil then
  begin
    FIntf := nil;
  end;
end;

function TCorRuntimeHost.GetDefaultInterface: ICorRuntimeHost;
begin
  if FIntf = nil then
    Connect;
  Assert(FIntf <> nil, 'DefaultInterface is NULL. Component is not connected to Server. You must call ''Connect'' or ''ConnectTo'' before this operation');
  Result := FIntf;
end;

constructor TCorRuntimeHost.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
  FProps := TCorRuntimeHostProperties.Create(Self);
{$ENDIF}
end;

destructor TCorRuntimeHost.Destroy;
begin
{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
  FProps.Free;
{$ENDIF}
  inherited Destroy;
end;

{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
function TCorRuntimeHost.GetServerProperties: TCorRuntimeHostProperties;
begin
  Result := FProps;
end;
{$ENDIF}

function TCorRuntimeHost.CreateLogicalThreadState: HResult;
begin
  Result := DefaultInterface.CreateLogicalThreadState;
end;

function TCorRuntimeHost.DeleteLogicalThreadState: HResult;
begin
  Result := DefaultInterface.DeleteLogicalThreadState;
end;

function TCorRuntimeHost.SwitchInLogicalThreadState(var pFiberCookie: LongWord): HResult;
begin
  Result := DefaultInterface.SwitchInLogicalThreadState(pFiberCookie);
end;

function TCorRuntimeHost.SwitchOutLogicalThreadState(out pFiberCookie: PUINT1): HResult;
begin
  Result := DefaultInterface.SwitchOutLogicalThreadState(pFiberCookie);
end;

function TCorRuntimeHost.LocksHeldByLogicalThread(out pCount: LongWord): HResult;
begin
  Result := DefaultInterface.LocksHeldByLogicalThread(pCount);
end;

function TCorRuntimeHost.MapFile(var hFile: Pointer; out hMapAddress: Pointer): HResult;
begin
  Result := DefaultInterface.MapFile(hFile, hMapAddress);
end;

function TCorRuntimeHost.GetConfiguration(out pConfiguration: ICorConfiguration): HResult;
begin
  Result := DefaultInterface.GetConfiguration(pConfiguration);
end;

function TCorRuntimeHost.Start: HResult;
begin
  Result := DefaultInterface.Start;
end;

function TCorRuntimeHost.Stop: HResult;
begin
  Result := DefaultInterface.Stop;
end;

function TCorRuntimeHost.CreateDomain(pwzFriendlyName: PWideChar; const pIdentityArray: IUnknown; 
                                      out pAppDomain: IUnknown): HResult;
begin
  Result := DefaultInterface.CreateDomain(pwzFriendlyName, pIdentityArray, pAppDomain);
end;

function TCorRuntimeHost.GetDefaultDomain(out pAppDomain: IUnknown): HResult;
begin
  Result := DefaultInterface.GetDefaultDomain(pAppDomain);
end;

function TCorRuntimeHost.EnumDomains(out hEnum: Pointer): HResult;
begin
  Result := DefaultInterface.EnumDomains(hEnum);
end;

function TCorRuntimeHost.NextDomain(var hEnum: Pointer; out pAppDomain: IUnknown): HResult;
begin
  Result := DefaultInterface.NextDomain(hEnum, pAppDomain);
end;

function TCorRuntimeHost.CloseEnum(var hEnum: Pointer): HResult;
begin
  Result := DefaultInterface.CloseEnum(hEnum);
end;

function TCorRuntimeHost.CreateDomainEx(pwzFriendlyName: PWideChar; const pSetup: IUnknown; 
                                        const pEvidence: IUnknown; out pAppDomain: IUnknown): HResult;
begin
  Result := DefaultInterface.CreateDomainEx(pwzFriendlyName, pSetup, pEvidence, pAppDomain);
end;

function TCorRuntimeHost.CreateDomainSetup(out pAppDomainSetup: IUnknown): HResult;
begin
  Result := DefaultInterface.CreateDomainSetup(pAppDomainSetup);
end;

function TCorRuntimeHost.CreateEvidence(out pEvidence: IUnknown): HResult;
begin
  Result := DefaultInterface.CreateEvidence(pEvidence);
end;

function TCorRuntimeHost.UnloadDomain(const pAppDomain: IUnknown): HResult;
begin
  Result := DefaultInterface.UnloadDomain(pAppDomain);
end;

function TCorRuntimeHost.CurrentDomain(out pAppDomain: IUnknown): HResult;
begin
  Result := DefaultInterface.CurrentDomain(pAppDomain);
end;

{$IFDEF LIVE_SERVER_AT_DESIGN_TIME}
constructor TCorRuntimeHostProperties.Create(AServer: TCorRuntimeHost);
begin
  inherited Create;
  FServer := AServer;
end;

function TCorRuntimeHostProperties.GetDefaultInterface: ICorRuntimeHost;
begin
  Result := FServer.DefaultInterface;
end;

{$ENDIF}

procedure Register;
begin
  RegisterComponents(dtlServerPage, [TComCallUnmarshal, TCorRuntimeHost]);
end;

end.
