
{*******************************************************}
{                                                       }
{       Delphi Runtime Library                          }
{       OLE 2 Interface Unit                            }
{                                                       }
{       Copyright (c) 1996,98 Borland International     }
{                                                       }
{*******************************************************}

unit MMOLE2;

{$I COMPILER.INC}

interface

// For CBuilder v1.0 backward compatiblity, OLE2.HPP must include ole2.h
{$IFDEF BCB} {$HPPEMIT '#include <ole2.h>'} {$ENDIF}

uses Windows;

const
  {$IFDEF BCB} {$EXTERNALSYM MEMCTX_TASK} {$ENDIF}
  MEMCTX_TASK    = 1;
  {$IFDEF BCB} {$EXTERNALSYM MEMCTX_SHARED} {$ENDIF}
  MEMCTX_SHARED    = 2;
  {$IFDEF BCB} {$EXTERNALSYM MEMCTX_MACSYSTEM} {$ENDIF}
  MEMCTX_MACSYSTEM = 3;
  {$IFDEF BCB} {$EXTERNALSYM MEMCTX_UNKNOWN} {$ENDIF}
  MEMCTX_UNKNOWN   = -1;
  {$IFDEF BCB} {$EXTERNALSYM MEMCTX_SAME} {$ENDIF}
  MEMCTX_SAME    = -2;

  {$IFDEF BCB} {$EXTERNALSYM ROTFLAGS_REGISTRATIONKEEPSALIVE} {$ENDIF}
  ROTFLAGS_REGISTRATIONKEEPSALIVE = 1;

  {$IFDEF BCB} {$EXTERNALSYM CLSCTX_INPROC_SERVER} {$ENDIF}
  CLSCTX_INPROC_SERVER   = 1;
  {$IFDEF BCB} {$EXTERNALSYM CLSCTX_INPROC_HANDLER} {$ENDIF}
  CLSCTX_INPROC_HANDLER  = 2;
  {$IFDEF BCB} {$EXTERNALSYM CLSCTX_LOCAL_SERVER} {$ENDIF}
  CLSCTX_LOCAL_SERVER  = 4;
  {$IFDEF BCB} {$EXTERNALSYM CLSCTX_INPROC_SERVER16} {$ENDIF}
  CLSCTX_INPROC_SERVER16 = 8;

  {$IFDEF BCB} {$EXTERNALSYM CLSCTX_ALL} {$ENDIF}
  CLSCTX_ALL    = CLSCTX_INPROC_SERVER or CLSCTX_INPROC_HANDLER or
                  CLSCTX_LOCAL_SERVER;
  {$IFDEF BCB} {$EXTERNALSYM CLSCTX_INPROC} {$ENDIF}
  CLSCTX_INPROC = CLSCTX_INPROC_SERVER or CLSCTX_INPROC_HANDLER;
  {$IFDEF BCB} {$EXTERNALSYM CLSCTX_SERVER} {$ENDIF}
  CLSCTX_SERVER = CLSCTX_INPROC_SERVER or CLSCTX_LOCAL_SERVER;

  {$IFDEF BCB} {$EXTERNALSYM MSHLFLAGS_NORMAL} {$ENDIF}
  MSHLFLAGS_NORMAL  = 0;
  {$IFDEF BCB} {$EXTERNALSYM MSHLFLAGS_TABLESTRONG} {$ENDIF}
  MSHLFLAGS_TABLESTRONG = 1;
  {$IFDEF BCB} {$EXTERNALSYM MSHLFLAGS_TABLEWEAK} {$ENDIF}
  MSHLFLAGS_TABLEWEAK = 2;

  {$IFDEF BCB} {$EXTERNALSYM MSHCTX_LOCAL} {$ENDIF}
  MSHCTX_LOCAL            = 0;
  {$IFDEF BCB} {$EXTERNALSYM MSHCTX_NOSHAREDMEM} {$ENDIF}
  MSHCTX_NOSHAREDMEM    = 1;
  {$IFDEF BCB} {$EXTERNALSYM MSHCTX_DIFFERENTMACHINE} {$ENDIF}
  MSHCTX_DIFFERENTMACHINE = 2;
  {$IFDEF BCB} {$EXTERNALSYM MSHCTX_INPROC} {$ENDIF}
  MSHCTX_INPROC           = 3;

  {$IFDEF BCB} {$EXTERNALSYM DVASPECT_CONTENT} {$ENDIF}
  DVASPECT_CONTENT   = 1;
  {$IFDEF BCB} {$EXTERNALSYM DVASPECT_THUMBNAIL} {$ENDIF}
  DVASPECT_THUMBNAIL = 2;
  {$IFDEF BCB} {$EXTERNALSYM DVASPECT_ICON} {$ENDIF}
  DVASPECT_ICON      = 4;
  {$IFDEF BCB} {$EXTERNALSYM DVASPECT_DOCPRINT} {$ENDIF}
  DVASPECT_DOCPRINT  = 8;

  {$IFDEF BCB} {$EXTERNALSYM STGC_DEFAULT} {$ENDIF}
  STGC_DEFAULT                            = 0;
  {$IFDEF BCB} {$EXTERNALSYM STGC_OVERWRITE} {$ENDIF}
  STGC_OVERWRITE                    = 1;
  {$IFDEF BCB} {$EXTERNALSYM STGC_ONLYIFCURRENT} {$ENDIF}
  STGC_ONLYIFCURRENT                    = 2;
  {$IFDEF BCB} {$EXTERNALSYM STGC_DANGEROUSLYCOMMITMERELYTODISKCACHE} {$ENDIF}
  STGC_DANGEROUSLYCOMMITMERELYTODISKCACHE = 4;

  {$IFDEF BCB} {$EXTERNALSYM STGMOVE_MOVE} {$ENDIF}
  STGMOVE_MOVE = 0;
  {$IFDEF BCB} {$EXTERNALSYM STGMOVE_COPY} {$ENDIF}
  STGMOVE_COPY = 1;

  {$IFDEF BCB} {$EXTERNALSYM STATFLAG_DEFAULT} {$ENDIF}
  STATFLAG_DEFAULT = 0;
  {$IFDEF BCB} {$EXTERNALSYM STATFLAG_NONAME} {$ENDIF}
  STATFLAG_NONAME  = 1;

  {$IFDEF BCB} {$EXTERNALSYM BIND_MAYBOTHERUSER} {$ENDIF}
  BIND_MAYBOTHERUSER   = 1;
  {$IFDEF BCB} {$EXTERNALSYM BIND_JUSTTESTEXISTENCE} {$ENDIF}
  BIND_JUSTTESTEXISTENCE = 2;

  {$IFDEF BCB} {$EXTERNALSYM MKSYS_NONE} {$ENDIF}
  MKSYS_NONE           = 0;
  {$IFDEF BCB} {$EXTERNALSYM MKSYS_GENERICCOMPOSITE} {$ENDIF}
  MKSYS_GENERICCOMPOSITE = 1;
  {$IFDEF BCB} {$EXTERNALSYM MKSYS_FILEMONIKER} {$ENDIF}
  MKSYS_FILEMONIKER  = 2;
  {$IFDEF BCB} {$EXTERNALSYM MKSYS_ANTIMONIKER} {$ENDIF}
  MKSYS_ANTIMONIKER  = 3;
  {$IFDEF BCB} {$EXTERNALSYM MKSYS_ITEMMONIKER} {$ENDIF}
  MKSYS_ITEMMONIKER  = 4;
  {$IFDEF BCB} {$EXTERNALSYM MKSYS_POINTERMONIKER} {$ENDIF}
  MKSYS_POINTERMONIKER   = 5;

  {$IFDEF BCB} {$EXTERNALSYM MKRREDUCE_ONE} {$ENDIF}
  MKRREDUCE_ONE         = 3 shl 16;
  {$IFDEF BCB} {$EXTERNALSYM MKRREDUCE_TOUSER} {$ENDIF}
  MKRREDUCE_TOUSER  = 2 shl 16;
  {$IFDEF BCB} {$EXTERNALSYM MKRREDUCE_THROUGHUSER} {$ENDIF}
  MKRREDUCE_THROUGHUSER = 1 shl 16;
  {$IFDEF BCB} {$EXTERNALSYM MKRREDUCE_ALL} {$ENDIF}
  MKRREDUCE_ALL         = 0;

  {$IFDEF BCB} {$EXTERNALSYM STGTY_STORAGE} {$ENDIF}
  STGTY_STORAGE   = 1;
  {$IFDEF BCB} {$EXTERNALSYM STGTY_STREAM} {$ENDIF}
  STGTY_STREAM    = 2;
  {$IFDEF BCB} {$EXTERNALSYM STGTY_LOCKBYTES} {$ENDIF}
  STGTY_LOCKBYTES = 3;
  {$IFDEF BCB} {$EXTERNALSYM STGTY_PROPERTY} {$ENDIF}
  STGTY_PROPERTY  = 4;

  {$IFDEF BCB} {$EXTERNALSYM STREAM_SEEK_SET} {$ENDIF}
  STREAM_SEEK_SET = 0;
  {$IFDEF BCB} {$EXTERNALSYM STREAM_SEEK_CUR} {$ENDIF}
  STREAM_SEEK_CUR = 1;
  {$IFDEF BCB} {$EXTERNALSYM STREAM_SEEK_END} {$ENDIF}
  STREAM_SEEK_END = 2;

  {$IFDEF BCB} {$EXTERNALSYM LOCK_WRITE} {$ENDIF}
  LOCK_WRITE   = 1;
  {$IFDEF BCB} {$EXTERNALSYM LOCK_EXCLUSIVE} {$ENDIF}
  LOCK_EXCLUSIVE = 2;
  {$IFDEF BCB} {$EXTERNALSYM LOCK_ONLYONCE} {$ENDIF}
  LOCK_ONLYONCE  = 4;

  {$IFDEF BCB} {$EXTERNALSYM ADVF_NODATA} {$ENDIF}
  ADVF_NODATA          = 1;
  {$IFDEF BCB} {$EXTERNALSYM ADVF_PRIMEFIRST} {$ENDIF}
  ADVF_PRIMEFIRST  = 2;
  {$IFDEF BCB} {$EXTERNALSYM ADVF_ONLYONCE} {$ENDIF}
  ADVF_ONLYONCE          = 4;
  {$IFDEF BCB} {$EXTERNALSYM ADVF_DATAONSTOP} {$ENDIF}
  ADVF_DATAONSTOP  = 64;
  {$IFDEF BCB} {$EXTERNALSYM ADVFCACHE_NOHANDLER} {$ENDIF}
  ADVFCACHE_NOHANDLER  = 8;
  {$IFDEF BCB} {$EXTERNALSYM ADVFCACHE_FORCEBUILTIN} {$ENDIF}
  ADVFCACHE_FORCEBUILTIN = 16;
  {$IFDEF BCB} {$EXTERNALSYM ADVFCACHE_ONSAVE} {$ENDIF}
  ADVFCACHE_ONSAVE   = 32;

  {$IFDEF BCB} {$EXTERNALSYM TYMED_HGLOBAL} {$ENDIF}
  TYMED_HGLOBAL  = 1;
  {$IFDEF BCB} {$EXTERNALSYM TYMED_FILE} {$ENDIF}
  TYMED_FILE     = 2;
  {$IFDEF BCB} {$EXTERNALSYM TYMED_ISTREAM} {$ENDIF}
  TYMED_ISTREAM  = 4;
  {$IFDEF BCB} {$EXTERNALSYM TYMED_ISTORAGE} {$ENDIF}
  TYMED_ISTORAGE = 8;
  {$IFDEF BCB} {$EXTERNALSYM TYMED_GDI} {$ENDIF}
  TYMED_GDI  = 16;
  {$IFDEF BCB} {$EXTERNALSYM TYMED_MFPICT} {$ENDIF}
  TYMED_MFPICT   = 32;
  {$IFDEF BCB} {$EXTERNALSYM TYMED_ENHMF} {$ENDIF}
  TYMED_ENHMF  = 64;
  {$IFDEF BCB} {$EXTERNALSYM TYMED_NULL} {$ENDIF}
  TYMED_NULL   = 0;

  {$IFDEF BCB} {$EXTERNALSYM DATADIR_GET} {$ENDIF}
  DATADIR_GET = 1;
  {$IFDEF BCB} {$EXTERNALSYM DATADIR_SET} {$ENDIF}
  DATADIR_SET = 2;

  {$IFDEF BCB} {$EXTERNALSYM CALLTYPE_TOPLEVEL} {$ENDIF}
  CALLTYPE_TOPLEVEL         = 1;
  {$IFDEF BCB} {$EXTERNALSYM CALLTYPE_NESTED} {$ENDIF}
  CALLTYPE_NESTED         = 2;
  {$IFDEF BCB} {$EXTERNALSYM CALLTYPE_ASYNC} {$ENDIF}
  CALLTYPE_ASYNC          = 3;
  {$IFDEF BCB} {$EXTERNALSYM CALLTYPE_TOPLEVEL_CALLPENDING} {$ENDIF}
  CALLTYPE_TOPLEVEL_CALLPENDING = 4;
  {$IFDEF BCB} {$EXTERNALSYM CALLTYPE_ASYNC_CALLPENDING} {$ENDIF}
  CALLTYPE_ASYNC_CALLPENDING  = 5;

  {$IFDEF BCB} {$EXTERNALSYM SERVERCALL_ISHANDLED} {$ENDIF}
  SERVERCALL_ISHANDLED  = 0;
  {$IFDEF BCB} {$EXTERNALSYM SERVERCALL_REJECTED} {$ENDIF}
  SERVERCALL_REJECTED = 1;
  {$IFDEF BCB} {$EXTERNALSYM SERVERCALL_RETRYLATER} {$ENDIF}
  SERVERCALL_RETRYLATER = 2;

  {$IFDEF BCB} {$EXTERNALSYM PENDINGTYPE_TOPLEVEL} {$ENDIF}
  PENDINGTYPE_TOPLEVEL = 1;
  {$IFDEF BCB} {$EXTERNALSYM PENDINGTYPE_NESTED} {$ENDIF}
  PENDINGTYPE_NESTED   = 2;

  {$IFDEF BCB} {$EXTERNALSYM PENDINGMSG_CANCELCALL} {$ENDIF}
  PENDINGMSG_CANCELCALL     = 0;
  {$IFDEF BCB} {$EXTERNALSYM PENDINGMSG_WAITNOPROCESS} {$ENDIF}
  PENDINGMSG_WAITNOPROCESS  = 1;
  {$IFDEF BCB} {$EXTERNALSYM PENDINGMSG_WAITDEFPROCESS} {$ENDIF}
  PENDINGMSG_WAITDEFPROCESS = 2;

  {$IFDEF BCB} {$EXTERNALSYM REGCLS_SINGLEUSE} {$ENDIF}
  REGCLS_SINGLEUSE      = 0;
  {$IFDEF BCB} {$EXTERNALSYM REGCLS_MULTIPLEUSE} {$ENDIF}
  REGCLS_MULTIPLEUSE    = 1;
  {$IFDEF BCB} {$EXTERNALSYM REGCLS_MULTI_SEPARATE} {$ENDIF}
  REGCLS_MULTI_SEPARATE = 2;

  {$IFDEF BCB} {$EXTERNALSYM MARSHALINTERFACE_MIN} {$ENDIF}
  MARSHALINTERFACE_MIN = 500;

  {$IFDEF BCB} {$EXTERNALSYM CWCSTORAGENAME} {$ENDIF}
  CWCSTORAGENAME = 32;

  {$IFDEF BCB} {$EXTERNALSYM STGM_DIRECT} {$ENDIF}
  STGM_DIRECT           = $00000000;
  {$IFDEF BCB} {$EXTERNALSYM STGM_TRANSACTED} {$ENDIF}
  STGM_TRANSACTED       = $00010000;
  {$IFDEF BCB} {$EXTERNALSYM STGM_SIMPLE} {$ENDIF}
  STGM_SIMPLE           = $08000000;

  {$IFDEF BCB} {$EXTERNALSYM STGM_READ} {$ENDIF}
  STGM_READ             = $00000000;
  {$IFDEF BCB} {$EXTERNALSYM STGM_WRITE} {$ENDIF}
  STGM_WRITE            = $00000001;
  {$IFDEF BCB} {$EXTERNALSYM STGM_READWRITE} {$ENDIF}
  STGM_READWRITE        = $00000002;

  {$IFDEF BCB} {$EXTERNALSYM STGM_SHARE_DENY_NONE} {$ENDIF}
  STGM_SHARE_DENY_NONE  = $00000040;
  {$IFDEF BCB} {$EXTERNALSYM STGM_SHARE_DENY_READ} {$ENDIF}
  STGM_SHARE_DENY_READ  = $00000030;
  {$IFDEF BCB} {$EXTERNALSYM STGM_SHARE_DENY_WRITE} {$ENDIF}
  STGM_SHARE_DENY_WRITE = $00000020;
  {$IFDEF BCB} {$EXTERNALSYM STGM_SHARE_EXCLUSIVE} {$ENDIF}
  STGM_SHARE_EXCLUSIVE  = $00000010;

  {$IFDEF BCB} {$EXTERNALSYM STGM_PRIORITY} {$ENDIF}
  STGM_PRIORITY         = $00040000;
  {$IFDEF BCB} {$EXTERNALSYM STGM_DELETEONRELEASE} {$ENDIF}
  STGM_DELETEONRELEASE  = $04000000;

  {$IFDEF BCB} {$EXTERNALSYM STGM_CREATE} {$ENDIF}
  STGM_CREATE           = $00001000;
  {$IFDEF BCB} {$EXTERNALSYM STGM_CONVERT} {$ENDIF}
  STGM_CONVERT          = $00020000;
  {$IFDEF BCB} {$EXTERNALSYM STGM_FAILIFTHERE} {$ENDIF}
  STGM_FAILIFTHERE      = $00000000;

  {$IFDEF BCB} {$EXTERNALSYM FADF_AUTO} {$ENDIF}
  FADF_AUTO      = $0001;  { array is allocated on the stack }
  {$IFDEF BCB} {$EXTERNALSYM FADF_STATIC} {$ENDIF}
  FADF_STATIC    = $0002;  { array is staticly allocated }
  {$IFDEF BCB} {$EXTERNALSYM FADF_EMBEDDED} {$ENDIF}
  FADF_EMBEDDED  = $0004;  { array is embedded in a structure }
  {$IFDEF BCB} {$EXTERNALSYM FADF_FIXEDSIZE} {$ENDIF}
  FADF_FIXEDSIZE = $0010;  { array may not be resized or reallocated }
  {$IFDEF BCB} {$EXTERNALSYM FADF_BSTR} {$ENDIF}
  FADF_BSTR      = $0100;  { an array of BSTRs }
  {$IFDEF BCB} {$EXTERNALSYM FADF_UNKNOWN} {$ENDIF}
  FADF_UNKNOWN   = $0200;  { an array of IUnknown }
  {$IFDEF BCB} {$EXTERNALSYM FADF_DISPATCH} {$ENDIF}
  FADF_DISPATCH  = $0400;  { an array of IDispatch }
  {$IFDEF BCB} {$EXTERNALSYM FADF_VARIANT} {$ENDIF}
  FADF_VARIANT   = $0800;  { an array of VARIANTs }
  {$IFDEF BCB} {$EXTERNALSYM FADF_RESERVED} {$ENDIF}
  FADF_RESERVED  = $F0E8;  { bits reserved for future use }

{ VARENUM usage key,

    [V] - may appear in a VARIANT
    [T] - may appear in a TYPEDESC
    [P] - may appear in an OLE property set
    [S] - may appear in a Safe Array }

  {$IFDEF BCB} {$EXTERNALSYM VT_EMPTY} {$ENDIF}
  VT_EMPTY           = 0;   { [V]   [P]  nothing                     }
  {$IFDEF BCB} {$EXTERNALSYM VT_NULL} {$ENDIF}
  VT_NULL            = 1;   { [V]        SQL style Null              }
  {$IFDEF BCB} {$EXTERNALSYM VT_I2} {$ENDIF}
  VT_I2              = 2;   { [V][T][P]  2 byte signed int           }
  {$IFDEF BCB} {$EXTERNALSYM VT_I4} {$ENDIF}
  VT_I4              = 3;   { [V][T][P]  4 byte signed int           }
  {$IFDEF BCB} {$EXTERNALSYM VT_R4} {$ENDIF}
  VT_R4              = 4;   { [V][T][P]  4 byte real                 }
  {$IFDEF BCB} {$EXTERNALSYM VT_R8} {$ENDIF}
  VT_R8              = 5;   { [V][T][P]  8 byte real                 }
  {$IFDEF BCB} {$EXTERNALSYM VT_CY} {$ENDIF}
  VT_CY              = 6;   { [V][T][P]  currency                    }
  {$IFDEF BCB} {$EXTERNALSYM VT_DATE} {$ENDIF}
  VT_DATE            = 7;   { [V][T][P]  date                        }
  {$IFDEF BCB} {$EXTERNALSYM VT_BSTR} {$ENDIF}
  VT_BSTR            = 8;   { [V][T][P]  binary string               }
  {$IFDEF BCB} {$EXTERNALSYM VT_DISPATCH} {$ENDIF}
  VT_DISPATCH        = 9;   { [V][T]     IDispatch FAR*              }
  {$IFDEF BCB} {$EXTERNALSYM VT_ERROR} {$ENDIF}
  VT_ERROR           = 10;  { [V][T]     SCODE                       }
  {$IFDEF BCB} {$EXTERNALSYM VT_BOOL} {$ENDIF}
  VT_BOOL            = 11;  { [V][T][P]  True=-1, False=0            }
  {$IFDEF BCB} {$EXTERNALSYM VT_VARIANT} {$ENDIF}
  VT_VARIANT         = 12;  { [V][T][P]  VARIANT FAR*                }
  {$IFDEF BCB} {$EXTERNALSYM VT_UNKNOWN} {$ENDIF}
  VT_UNKNOWN         = 13;  { [V][T]     IUnknown FAR*               }

  {$IFDEF BCB} {$EXTERNALSYM VT_I1} {$ENDIF}
  VT_I1              = 16;  {    [T]     signed char                 }
  {$IFDEF BCB} {$EXTERNALSYM VT_UI1} {$ENDIF}
  VT_UI1             = 17;  {    [T]     unsigned char               }
  {$IFDEF BCB} {$EXTERNALSYM VT_UI2} {$ENDIF}
  VT_UI2             = 18;  {    [T]     unsigned short              }
  {$IFDEF BCB} {$EXTERNALSYM VT_UI4} {$ENDIF}
  VT_UI4             = 19;  {    [T]     unsigned short              }
  {$IFDEF BCB} {$EXTERNALSYM VT_I8} {$ENDIF}
  VT_I8              = 20;  {    [T][P]  signed 64-bit int           }
  {$IFDEF BCB} {$EXTERNALSYM VT_UI8} {$ENDIF}
  VT_UI8             = 21;  {    [T]     unsigned 64-bit int         }
  {$IFDEF BCB} {$EXTERNALSYM VT_INT} {$ENDIF}
  VT_INT             = 22;  {    [T]     signed machine int          }
  {$IFDEF BCB} {$EXTERNALSYM VT_UINT} {$ENDIF}
  VT_UINT            = 23;  {    [T]     unsigned machine int        }
  {$IFDEF BCB} {$EXTERNALSYM VT_VOID} {$ENDIF}
  VT_VOID            = 24;  {    [T]     C style void                }
  {$IFDEF BCB} {$EXTERNALSYM VT_HRESULT} {$ENDIF}
  VT_HRESULT         = 25;  {    [T]                                 }
  {$IFDEF BCB} {$EXTERNALSYM VT_PTR} {$ENDIF}
  VT_PTR             = 26;  {    [T]     pointer type                }
  {$IFDEF BCB} {$EXTERNALSYM VT_SAFEARRAY} {$ENDIF}
  VT_SAFEARRAY       = 27;  {    [T]     (use VT_ARRAY in VARIANT)   }
  {$IFDEF BCB} {$EXTERNALSYM VT_CARRAY} {$ENDIF}
  VT_CARRAY          = 28;  {    [T]     C style array               }
  {$IFDEF BCB} {$EXTERNALSYM VT_USERDEFINED} {$ENDIF}
  VT_USERDEFINED     = 29;  {    [T]     user defined type          }
  {$IFDEF BCB} {$EXTERNALSYM VT_LPSTR} {$ENDIF}
  VT_LPSTR           = 30;  {    [T][P]  null terminated string      }
  {$IFDEF BCB} {$EXTERNALSYM VT_LPWSTR} {$ENDIF}
  VT_LPWSTR          = 31;  {    [T][P]  wide null terminated string }

  {$IFDEF BCB} {$EXTERNALSYM VT_FILETIME} {$ENDIF}
  VT_FILETIME        = 64;  {       [P]  FILETIME                    }
  {$IFDEF BCB} {$EXTERNALSYM VT_BLOB} {$ENDIF}
  VT_BLOB            = 65;  {       [P]  Length prefixed bytes       }
  {$IFDEF BCB} {$EXTERNALSYM VT_STREAM} {$ENDIF}
  VT_STREAM          = 66;  {       [P]  Name of the stream follows  }
  {$IFDEF BCB} {$EXTERNALSYM VT_STORAGE} {$ENDIF}
  VT_STORAGE         = 67;  {       [P]  Name of the storage follows }
  {$IFDEF BCB} {$EXTERNALSYM VT_STREAMED_OBJECT} {$ENDIF}
  VT_STREAMED_OBJECT = 68;  {       [P]  Stream contains an object   }
  {$IFDEF BCB} {$EXTERNALSYM VT_STORED_OBJECT} {$ENDIF}
  VT_STORED_OBJECT   = 69;  {       [P]  Storage contains an object  }
  {$IFDEF BCB} {$EXTERNALSYM VT_BLOB_OBJECT} {$ENDIF}
  VT_BLOB_OBJECT     = 70;  {       [P]  Blob contains an object     }
  {$IFDEF BCB} {$EXTERNALSYM VT_CF} {$ENDIF}
  VT_CF              = 71;  {       [P]  Clipboard format            }
  {$IFDEF BCB} {$EXTERNALSYM VT_CLSID} {$ENDIF}
  VT_CLSID           = 72;  {       [P]  A Class ID                  }

  {$IFDEF BCB} {$EXTERNALSYM VT_VECTOR} {$ENDIF}
  VT_VECTOR       = $1000;  {       [P]  simple counted array        }
  {$IFDEF BCB} {$EXTERNALSYM VT_ARRAY} {$ENDIF}
  VT_ARRAY        = $2000;  { [V]        SAFEARRAY*                  }
  {$IFDEF BCB} {$EXTERNALSYM VT_BYREF} {$ENDIF}
  VT_BYREF        = $4000;  { [V]                                    }
  {$IFDEF BCB} {$EXTERNALSYM VT_RESERVED} {$ENDIF}
  VT_RESERVED     = $8000;

  {$IFDEF BCB} {$EXTERNALSYM TKIND_ENUM} {$ENDIF}
  TKIND_ENUM      = 0;
  {$IFDEF BCB} {$EXTERNALSYM TKIND_RECORD} {$ENDIF}
  TKIND_RECORD    = 1;
  {$IFDEF BCB} {$EXTERNALSYM TKIND_MODULE} {$ENDIF}
  TKIND_MODULE    = 2;
  {$IFDEF BCB} {$EXTERNALSYM TKIND_INTERFACE} {$ENDIF}
  TKIND_INTERFACE = 3;
  {$IFDEF BCB} {$EXTERNALSYM TKIND_DISPATCH} {$ENDIF}
  TKIND_DISPATCH  = 4;
  {$IFDEF BCB} {$EXTERNALSYM TKIND_COCLASS} {$ENDIF}
  TKIND_COCLASS   = 5;
  {$IFDEF BCB} {$EXTERNALSYM TKIND_ALIAS} {$ENDIF}
  TKIND_ALIAS     = 6;
  {$IFDEF BCB} {$EXTERNALSYM TKIND_UNION} {$ENDIF}
  TKIND_UNION     = 7;
  {$IFDEF BCB} {$EXTERNALSYM TKIND_MAX} {$ENDIF}
  TKIND_MAX       = 8;

  {$IFDEF BCB} {$EXTERNALSYM CC_CDECL} {$ENDIF}
  CC_CDECL     = 1;
  {$IFDEF BCB} {$EXTERNALSYM CC_PASCAL} {$ENDIF}
  CC_PASCAL    = 2;
  {$IFDEF BCB} {$EXTERNALSYM CC_MACPASCAL} {$ENDIF}
  CC_MACPASCAL = 3;
  {$IFDEF BCB} {$EXTERNALSYM CC_STDCALL} {$ENDIF}
  CC_STDCALL   = 4;
  {$IFDEF BCB} {$EXTERNALSYM CC_RESERVED} {$ENDIF}
  CC_RESERVED  = 5;
  {$IFDEF BCB} {$EXTERNALSYM CC_SYSCALL} {$ENDIF}
  CC_SYSCALL   = 6;
  {$IFDEF BCB} {$EXTERNALSYM CC_MPWCDECL} {$ENDIF}
  CC_MPWCDECL  = 7;
  {$IFDEF BCB} {$EXTERNALSYM CC_MPWPASCAL} {$ENDIF}
  CC_MPWPASCAL = 8;
  {$IFDEF BCB} {$EXTERNALSYM CC_MAX} {$ENDIF}
  CC_MAX       = 9;

  {$IFDEF BCB} {$EXTERNALSYM FUNC_VIRTUAL} {$ENDIF}
  FUNC_VIRTUAL     = 0;
  {$IFDEF BCB} {$EXTERNALSYM FUNC_PUREVIRTUAL} {$ENDIF}
  FUNC_PUREVIRTUAL = 1;
  {$IFDEF BCB} {$EXTERNALSYM FUNC_NONVIRTUAL} {$ENDIF}
  FUNC_NONVIRTUAL  = 2;
  {$IFDEF BCB} {$EXTERNALSYM FUNC_STATIC} {$ENDIF}
  FUNC_STATIC      = 3;
  {$IFDEF BCB} {$EXTERNALSYM FUNC_DISPATCH} {$ENDIF}
  FUNC_DISPATCH    = 4;

  {$IFDEF BCB} {$EXTERNALSYM INVOKE_FUNC} {$ENDIF}
  INVOKE_FUNC           = 1;
  {$IFDEF BCB} {$EXTERNALSYM INVOKE_PROPERTYGET} {$ENDIF}
  INVOKE_PROPERTYGET    = 2;
  {$IFDEF BCB} {$EXTERNALSYM INVOKE_PROPERTYPUT} {$ENDIF}
  INVOKE_PROPERTYPUT    = 4;
  {$IFDEF BCB} {$EXTERNALSYM INVOKE_PROPERTYPUTREF} {$ENDIF}
  INVOKE_PROPERTYPUTREF = 8;

  {$IFDEF BCB} {$EXTERNALSYM VAR_PERINSTANCE} {$ENDIF}
  VAR_PERINSTANCE = 0;
  {$IFDEF BCB} {$EXTERNALSYM VAR_STATIC} {$ENDIF}
  VAR_STATIC      = 1;
  {$IFDEF BCB} {$EXTERNALSYM VAR_CONST} {$ENDIF}
  VAR_CONST       = 2;
  {$IFDEF BCB} {$EXTERNALSYM VAR_DISPATCH} {$ENDIF}
  VAR_DISPATCH    = 3;

  {$IFDEF BCB} {$EXTERNALSYM IMPLTYPEFLAG_FDEFAULT} {$ENDIF}
  IMPLTYPEFLAG_FDEFAULT    = 1;
  {$IFDEF BCB} {$EXTERNALSYM IMPLTYPEFLAG_FSOURCE} {$ENDIF}
  IMPLTYPEFLAG_FSOURCE     = 2;
  {$IFDEF BCB} {$EXTERNALSYM IMPLTYPEFLAG_FRESTRICTED} {$ENDIF}
  IMPLTYPEFLAG_FRESTRICTED = 4;

  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FAPPOBJECT} {$ENDIF}
  TYPEFLAG_FAPPOBJECT   = $0001;
  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FCANCREATE} {$ENDIF}
  TYPEFLAG_FCANCREATE   = $0002;
  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FLICENSED} {$ENDIF}
  TYPEFLAG_FLICENSED    = $0004;
  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FPREDECLID} {$ENDIF}
  TYPEFLAG_FPREDECLID   = $0008;
  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FHIDDEN} {$ENDIF}
  TYPEFLAG_FHIDDEN    = $0010;
  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FCONTROL} {$ENDIF}
  TYPEFLAG_FCONTROL   = $0020;
  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FDUAL} {$ENDIF}
  TYPEFLAG_FDUAL    = $0040;
  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FNONEXTENSIBLE} {$ENDIF}
  TYPEFLAG_FNONEXTENSIBLE = $0080;
  {$IFDEF BCB} {$EXTERNALSYM TYPEFLAG_FOLEAUTOMATION} {$ENDIF}
  TYPEFLAG_FOLEAUTOMATION = $0100;

  {$IFDEF BCB} {$EXTERNALSYM FUNCFLAG_FRESTRICTED} {$ENDIF}
  FUNCFLAG_FRESTRICTED  = $0001;
  {$IFDEF BCB} {$EXTERNALSYM FUNCFLAG_FSOURCE} {$ENDIF}
  FUNCFLAG_FSOURCE  = $0002;
  {$IFDEF BCB} {$EXTERNALSYM FUNCFLAG_FBINDABLE} {$ENDIF}
  FUNCFLAG_FBINDABLE  = $0004;
  {$IFDEF BCB} {$EXTERNALSYM FUNCFLAG_FREQUESTEDIT} {$ENDIF}
  FUNCFLAG_FREQUESTEDIT = $0008;
  {$IFDEF BCB} {$EXTERNALSYM FUNCFLAG_FDISPLAYBIND} {$ENDIF}
  FUNCFLAG_FDISPLAYBIND = $0010;
  {$IFDEF BCB} {$EXTERNALSYM FUNCFLAG_FDEFAULTBIND} {$ENDIF}
  FUNCFLAG_FDEFAULTBIND = $0020;
  {$IFDEF BCB} {$EXTERNALSYM FUNCFLAG_FHIDDEN} {$ENDIF}
  FUNCFLAG_FHIDDEN  = $0040;

  {$IFDEF BCB} {$EXTERNALSYM VARFLAG_FREADONLY} {$ENDIF}
  VARFLAG_FREADONLY    = $0001;
  {$IFDEF BCB} {$EXTERNALSYM VARFLAG_FSOURCE} {$ENDIF}
  VARFLAG_FSOURCE      = $0002;
  {$IFDEF BCB} {$EXTERNALSYM VARFLAG_FBINDABLE} {$ENDIF}
  VARFLAG_FBINDABLE    = $0004;
  {$IFDEF BCB} {$EXTERNALSYM VARFLAG_FREQUESTEDIT} {$ENDIF}
  VARFLAG_FREQUESTEDIT = $0008;
  {$IFDEF BCB} {$EXTERNALSYM VARFLAG_FDISPLAYBIND} {$ENDIF}
  VARFLAG_FDISPLAYBIND = $0010;
  {$IFDEF BCB} {$EXTERNALSYM VARFLAG_FDEFAULTBIND} {$ENDIF}
  VARFLAG_FDEFAULTBIND = $0020;
  {$IFDEF BCB} {$EXTERNALSYM VARFLAG_FHIDDEN} {$ENDIF}
  VARFLAG_FHIDDEN      = $0040;

  {$IFDEF BCB} {$EXTERNALSYM DISPID_VALUE} {$ENDIF}
  DISPID_VALUE       = 0;
  {$IFDEF BCB} {$EXTERNALSYM DISPID_UNKNOWN} {$ENDIF}
  DISPID_UNKNOWN     = -1;
  {$IFDEF BCB} {$EXTERNALSYM DISPID_PROPERTYPUT} {$ENDIF}
  DISPID_PROPERTYPUT = -3;
  {$IFDEF BCB} {$EXTERNALSYM DISPID_NEWENUM} {$ENDIF}
  DISPID_NEWENUM     = -4;
  {$IFDEF BCB} {$EXTERNALSYM DISPID_EVALUATE} {$ENDIF}
  DISPID_EVALUATE    = -5;
  {$IFDEF BCB} {$EXTERNALSYM DISPID_CONSTRUCTOR} {$ENDIF}
  DISPID_CONSTRUCTOR = -6;
  {$IFDEF BCB} {$EXTERNALSYM DISPID_DESTRUCTOR} {$ENDIF}
  DISPID_DESTRUCTOR  = -7;
  {$IFDEF BCB} {$EXTERNALSYM DISPID_COLLECT} {$ENDIF}
  DISPID_COLLECT     = -8;

  {$IFDEF BCB} {$EXTERNALSYM DESCKIND_NONE} {$ENDIF}
  DESCKIND_NONE = 0;
  {$IFDEF BCB} {$EXTERNALSYM DESCKIND_FUNCDESC} {$ENDIF}
  DESCKIND_FUNCDESC = 1;
  {$IFDEF BCB} {$EXTERNALSYM DESCKIND_VARDESC} {$ENDIF}
  DESCKIND_VARDESC = 2;
  {$IFDEF BCB} {$EXTERNALSYM DESCKIND_TYPECOMP} {$ENDIF}
  DESCKIND_TYPECOMP = 3;
  {$IFDEF BCB} {$EXTERNALSYM DESCKIND_IMPLICITAPPOBJ} {$ENDIF}
  DESCKIND_IMPLICITAPPOBJ = 4;
  {$IFDEF BCB} {$EXTERNALSYM DESCKIND_MAX} {$ENDIF}
  DESCKIND_MAX = 5;

  {$IFDEF BCB} {$EXTERNALSYM SYS_WIN16} {$ENDIF}
  SYS_WIN16 = 0;
  {$IFDEF BCB} {$EXTERNALSYM SYS_WIN32} {$ENDIF}
  SYS_WIN32 = 1;
  {$IFDEF BCB} {$EXTERNALSYM SYS_MAC} {$ENDIF}
  SYS_MAC   = 2;

  {$IFDEF BCB} {$EXTERNALSYM LIBFLAG_FRESTRICTED} {$ENDIF}
  LIBFLAG_FRESTRICTED = 1;
  {$IFDEF BCB} {$EXTERNALSYM LIBFLAG_FCONTROL} {$ENDIF}
  LIBFLAG_FCONTROL    = 2;
  {$IFDEF BCB} {$EXTERNALSYM LIBFLAG_FHIDDEN} {$ENDIF}
  LIBFLAG_FHIDDEN     = 4;

  {$IFDEF BCB} {$EXTERNALSYM STDOLE_MAJORVERNUM} {$ENDIF}
  STDOLE_MAJORVERNUM = 1;
  {$IFDEF BCB} {$EXTERNALSYM STDOLE_MINORVERNUM} {$ENDIF}
  STDOLE_MINORVERNUM = 0;

  {$IFDEF BCB} {$EXTERNALSYM STDOLE_LCID} {$ENDIF}
  STDOLE_LCID = 0;

  {$IFDEF BCB} {$EXTERNALSYM VARIANT_NOVALUEPROP} {$ENDIF}
  VARIANT_NOVALUEPROP = 1;

  {$IFDEF BCB} {$EXTERNALSYM VAR_TIMEVALUEONLY} {$ENDIF}
  VAR_TIMEVALUEONLY = 1;
  {$IFDEF BCB} {$EXTERNALSYM VAR_DATEVALUEONLY} {$ENDIF}
  VAR_DATEVALUEONLY = 2;

  {$IFDEF BCB} {$EXTERNALSYM MEMBERID_NIL} {$ENDIF}
  MEMBERID_NIL = DISPID_UNKNOWN;

  {$IFDEF BCB} {$EXTERNALSYM ID_DEFAULTINST} {$ENDIF}
  ID_DEFAULTINST = -2;

  {$IFDEF BCB} {$EXTERNALSYM IDLFLAG_NONE} {$ENDIF}
  IDLFLAG_NONE    = 0;
  {$IFDEF BCB} {$EXTERNALSYM IDLFLAG_FIN} {$ENDIF}
  IDLFLAG_FIN     = 1;
  {$IFDEF BCB} {$EXTERNALSYM IDLFLAG_FOUT} {$ENDIF}
  IDLFLAG_FOUT    = 2;
  {$IFDEF BCB} {$EXTERNALSYM IDLFLAG_FLCID} {$ENDIF}
  IDLFLAG_FLCID   = 4;
  {$IFDEF BCB} {$EXTERNALSYM IDLFLAG_FRETVAL} {$ENDIF}
  IDLFLAG_FRETVAL = 8;

  {$IFDEF BCB} {$EXTERNALSYM DISPATCH_METHOD} {$ENDIF}
  DISPATCH_METHOD         = 1;
  {$IFDEF BCB} {$EXTERNALSYM DISPATCH_PROPERTYGET} {$ENDIF}
  DISPATCH_PROPERTYGET    = 2;
  {$IFDEF BCB} {$EXTERNALSYM DISPATCH_PROPERTYPUT} {$ENDIF}
  DISPATCH_PROPERTYPUT    = 4;
  {$IFDEF BCB} {$EXTERNALSYM DISPATCH_PROPERTYPUTREF} {$ENDIF}
  DISPATCH_PROPERTYPUTREF = 8;

  {$IFDEF BCB} {$EXTERNALSYM OLEIVERB_PRIMARY} {$ENDIF}
  OLEIVERB_PRIMARY          = 0;
  {$IFDEF BCB} {$EXTERNALSYM OLEIVERB_SHOW} {$ENDIF}
  OLEIVERB_SHOW             = -1;
  {$IFDEF BCB} {$EXTERNALSYM OLEIVERB_OPEN} {$ENDIF}
  OLEIVERB_OPEN             = -2;
  {$IFDEF BCB} {$EXTERNALSYM OLEIVERB_HIDE} {$ENDIF}
  OLEIVERB_HIDE             = -3;
  {$IFDEF BCB} {$EXTERNALSYM OLEIVERB_UIACTIVATE} {$ENDIF}
  OLEIVERB_UIACTIVATE       = -4;
  {$IFDEF BCB} {$EXTERNALSYM OLEIVERB_INPLACEACTIVATE} {$ENDIF}
  OLEIVERB_INPLACEACTIVATE  = -5;
  {$IFDEF BCB} {$EXTERNALSYM OLEIVERB_DISCARDUNDOSTATE} {$ENDIF}
  OLEIVERB_DISCARDUNDOSTATE = -6;

  {$IFDEF BCB} {$EXTERNALSYM EMBDHLP_INPROC_HANDLER} {$ENDIF}
  EMBDHLP_INPROC_HANDLER = $00000000;
  {$IFDEF BCB} {$EXTERNALSYM EMBDHLP_INPROC_SERVER} {$ENDIF}
  EMBDHLP_INPROC_SERVER  = $00000001;
  {$IFDEF BCB} {$EXTERNALSYM EMBDHLP_CREATENOW} {$ENDIF}
  EMBDHLP_CREATENOW      = $00000000;
  {$IFDEF BCB} {$EXTERNALSYM EMBDHLP_DELAYCREATE} {$ENDIF}
  EMBDHLP_DELAYCREATE    = $00010000;

  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_NODATACACHE} {$ENDIF}
  UPDFCACHE_NODATACACHE = 1;
  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_ONSAVECACHE} {$ENDIF}
  UPDFCACHE_ONSAVECACHE = 2;
  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_ONSTOPCACHE} {$ENDIF}
  UPDFCACHE_ONSTOPCACHE = 4;
  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_NORMALCACHE} {$ENDIF}
  UPDFCACHE_NORMALCACHE = 8;
  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_IFBLANK} {$ENDIF}
  UPDFCACHE_IFBLANK     = $10;
  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_ONLYIFBLANK} {$ENDIF}
  UPDFCACHE_ONLYIFBLANK = $80000000;

  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_IFBLANKORONSAVECACHE} {$ENDIF}
  UPDFCACHE_IFBLANKORONSAVECACHE = UPDFCACHE_IFBLANK or UPDFCACHE_ONSAVECACHE;
  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_ALL} {$ENDIF}
  UPDFCACHE_ALL                  = not UPDFCACHE_ONLYIFBLANK;
  {$IFDEF BCB} {$EXTERNALSYM UPDFCACHE_ALLBUTNODATACACHE} {$ENDIF}
  UPDFCACHE_ALLBUTNODATACACHE    = UPDFCACHE_ALL and not UPDFCACHE_NODATACACHE;

  {$IFDEF BCB} {$EXTERNALSYM DISCARDCACHE_SAVEIFDIRTY} {$ENDIF}
  DISCARDCACHE_SAVEIFDIRTY = 0;
  {$IFDEF BCB} {$EXTERNALSYM DISCARDCACHE_NOSAVE} {$ENDIF}
  DISCARDCACHE_NOSAVE      = 1;

  {$IFDEF BCB} {$EXTERNALSYM OLEGETMONIKER_ONLYIFTHERE} {$ENDIF}
  OLEGETMONIKER_ONLYIFTHERE = 1;
  {$IFDEF BCB} {$EXTERNALSYM OLEGETMONIKER_FORCEASSIGN} {$ENDIF}
  OLEGETMONIKER_FORCEASSIGN = 2;
  {$IFDEF BCB} {$EXTERNALSYM OLEGETMONIKER_UNASSIGN} {$ENDIF}
  OLEGETMONIKER_UNASSIGN    = 3;
  {$IFDEF BCB} {$EXTERNALSYM OLEGETMONIKER_TEMPFORUSER} {$ENDIF}
  OLEGETMONIKER_TEMPFORUSER = 4;

  {$IFDEF BCB} {$EXTERNALSYM OLEWHICHMK_CONTAINER} {$ENDIF}
  OLEWHICHMK_CONTAINER = 1;
  {$IFDEF BCB} {$EXTERNALSYM OLEWHICHMK_OBJREL} {$ENDIF}
  OLEWHICHMK_OBJREL    = 2;
  {$IFDEF BCB} {$EXTERNALSYM OLEWHICHMK_OBJFULL} {$ENDIF}
  OLEWHICHMK_OBJFULL   = 3;

  {$IFDEF BCB} {$EXTERNALSYM USERCLASSTYPE_FULL} {$ENDIF}
  USERCLASSTYPE_FULL    = 1;
  {$IFDEF BCB} {$EXTERNALSYM USERCLASSTYPE_SHORT} {$ENDIF}
  USERCLASSTYPE_SHORT   = 2;
  {$IFDEF BCB} {$EXTERNALSYM USERCLASSTYPE_APPNAME} {$ENDIF}
  USERCLASSTYPE_APPNAME = 3;

  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_RECOMPOSEONRESIZE} {$ENDIF}
  OLEMISC_RECOMPOSEONRESIZE        = 1;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_ONLYICONIC} {$ENDIF}
  OLEMISC_ONLYICONIC                 = 2;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_INSERTNOTREPLACE} {$ENDIF}
  OLEMISC_INSERTNOTREPLACE         = 4;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_STATIC} {$ENDIF}
  OLEMISC_STATIC                 = 8;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_CANTLINKINSIDE} {$ENDIF}
  OLEMISC_CANTLINKINSIDE         = 16;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_CANLINKBYOLE1} {$ENDIF}
  OLEMISC_CANLINKBYOLE1                = 32;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_ISLINKOBJECT} {$ENDIF}
  OLEMISC_ISLINKOBJECT                 = 64;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_INSIDEOUT} {$ENDIF}
  OLEMISC_INSIDEOUT                = 128;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_ACTIVATEWHENVISIBLE} {$ENDIF}
  OLEMISC_ACTIVATEWHENVISIBLE        = 256;
  {$IFDEF BCB} {$EXTERNALSYM OLEMISC_RENDERINGISDEVICEINDEPENDENT} {$ENDIF}
  OLEMISC_RENDERINGISDEVICEINDEPENDENT = 512;

  {$IFDEF BCB} {$EXTERNALSYM OLECLOSE_SAVEIFDIRTY} {$ENDIF}
  OLECLOSE_SAVEIFDIRTY = 0;
  {$IFDEF BCB} {$EXTERNALSYM OLECLOSE_NOSAVE} {$ENDIF}
  OLECLOSE_NOSAVE      = 1;
  {$IFDEF BCB} {$EXTERNALSYM OLECLOSE_PROMPTSAVE} {$ENDIF}
  OLECLOSE_PROMPTSAVE  = 2;

  {$IFDEF BCB} {$EXTERNALSYM OLERENDER_NONE} {$ENDIF}
  OLERENDER_NONE   = 0;
  {$IFDEF BCB} {$EXTERNALSYM OLERENDER_DRAW} {$ENDIF}
  OLERENDER_DRAW   = 1;
  {$IFDEF BCB} {$EXTERNALSYM OLERENDER_FORMAT} {$ENDIF}
  OLERENDER_FORMAT = 2;
  {$IFDEF BCB} {$EXTERNALSYM OLERENDER_ASIS} {$ENDIF}
  OLERENDER_ASIS   = 3;

  {$IFDEF BCB} {$EXTERNALSYM OLEUPDATE_ALWAYS} {$ENDIF}
  OLEUPDATE_ALWAYS = 1;
  {$IFDEF BCB} {$EXTERNALSYM OLEUPDATE_ONCALL} {$ENDIF}
  OLEUPDATE_ONCALL = 3;

  {$IFDEF BCB} {$EXTERNALSYM OLELINKBIND_EVENIFCLASSDIFF} {$ENDIF}
  OLELINKBIND_EVENIFCLASSDIFF = 1;

  {$IFDEF BCB} {$EXTERNALSYM BINDSPEED_INDEFINITE} {$ENDIF}
  BINDSPEED_INDEFINITE = 1;
  {$IFDEF BCB} {$EXTERNALSYM BINDSPEED_MODERATE} {$ENDIF}
  BINDSPEED_MODERATE   = 2;
  {$IFDEF BCB} {$EXTERNALSYM BINDSPEED_IMMEDIATE} {$ENDIF}
  BINDSPEED_IMMEDIATE  = 3;

  {$IFDEF BCB} {$EXTERNALSYM OLECONTF_EMBEDDINGS} {$ENDIF}
  OLECONTF_EMBEDDINGS  = 1;
  {$IFDEF BCB} {$EXTERNALSYM OLECONTF_LINKS} {$ENDIF}
  OLECONTF_LINKS   = 2;
  {$IFDEF BCB} {$EXTERNALSYM OLECONTF_OTHERS} {$ENDIF}
  OLECONTF_OTHERS  = 4;
  {$IFDEF BCB} {$EXTERNALSYM OLECONTF_ONLYUSER} {$ENDIF}
  OLECONTF_ONLYUSER  = 8;
  {$IFDEF BCB} {$EXTERNALSYM OLECONTF_ONLYIFRUNNING} {$ENDIF}
  OLECONTF_ONLYIFRUNNING = 16;

  {$IFDEF BCB} {$EXTERNALSYM DROPEFFECT_NONE} {$ENDIF}
  DROPEFFECT_NONE   = 0;
  {$IFDEF BCB} {$EXTERNALSYM DROPEFFECT_COPY} {$ENDIF}
  DROPEFFECT_COPY   = 1;
  {$IFDEF BCB} {$EXTERNALSYM DROPEFFECT_MOVE} {$ENDIF}
  DROPEFFECT_MOVE   = 2;
  {$IFDEF BCB} {$EXTERNALSYM DROPEFFECT_LINK} {$ENDIF}
  DROPEFFECT_LINK   = 4;
  {$IFDEF BCB} {$EXTERNALSYM DROPEFFECT_SCROLL} {$ENDIF}
  DROPEFFECT_SCROLL = $80000000;

  {$IFDEF BCB} {$EXTERNALSYM DD_DEFSCROLLINSET} {$ENDIF}
  DD_DEFSCROLLINSET    = 11;
  {$IFDEF BCB} {$EXTERNALSYM DD_DEFSCROLLDELAY} {$ENDIF}
  DD_DEFSCROLLDELAY    = 50;
  {$IFDEF BCB} {$EXTERNALSYM DD_DEFSCROLLINTERVAL} {$ENDIF}
  DD_DEFSCROLLINTERVAL = 50;
  {$IFDEF BCB} {$EXTERNALSYM DD_DEFDRAGDELAY} {$ENDIF}
  DD_DEFDRAGDELAY      = 200;
  {$IFDEF BCB} {$EXTERNALSYM DD_DEFDRAGMINDIST} {$ENDIF}
  DD_DEFDRAGMINDIST    = 2;

  {$IFDEF BCB} {$EXTERNALSYM OLEVERBATTRIB_NEVERDIRTIES} {$ENDIF}
  OLEVERBATTRIB_NEVERDIRTIES    = 1;
  {$IFDEF BCB} {$EXTERNALSYM OLEVERBATTRIB_ONCONTAINERMENU} {$ENDIF}
  OLEVERBATTRIB_ONCONTAINERMENU = 2;

type

{ Result code }

  HResult = Longint;

  PResultList = ^TResultList;
  TResultList = array[0..65535] of HResult;

{ OLE character and string types }

  TOleChar = WideChar;
  POleStr = PWideChar;

  POleStrList = ^TOleStrList;
  TOleStrList = array[0..65535] of POleStr;

{ 64-bit large integer }

  Largeint = Comp;

{ Globally unique ID }

  PGUID = ^TGUID;
  TGUID = record
    D1: Longint;
    D2: Word;
    D3: Word;
    D4: array[0..7] of Byte;
  end;

{ Interface ID }

  PIID = PGUID;
  TIID = TGUID;

{ Class ID }

  PCLSID = PGUID;
  TCLSID = TGUID;

{ Object ID }

  PObjectID = ^TObjectID;
  {$IFDEF BCB} {$EXTERNALSYM _OBJECTID} {$ENDIF}
  _OBJECTID = record
    Lineage: TGUID;
    Uniquifier: Longint;
  end;
  TObjectID = _OBJECTID;
  {$IFDEF BCB} {$EXTERNALSYM OBJECTID} {$ENDIF}
  OBJECTID = _OBJECTID;

{ Locale ID }

  TLCID = Longint;

{ Forward declarations }

  {$IFDEF BCB} {$EXTERNALSYM IStream} {$ENDIF}
  IStream = class;
  {$IFDEF BCB} {$EXTERNALSYM IRunningObjectTable } {$ENDIF}
  IRunningObjectTable = class;
  {$IFDEF BCB} {$EXTERNALSYM IEnumString } {$ENDIF}
  IEnumString = class;
  {$IFDEF BCB} {$EXTERNALSYM IMoniker} {$ENDIF}
  IMoniker = class;
  {$IFDEF BCB} {$EXTERNALSYM IAdviseSink} {$ENDIF}
  IAdviseSink = class;
  {$IFDEF BCB} {$EXTERNALSYM IDispatch } {$ENDIF}
  IDispatch = class;
  {$IFDEF BCB} {$EXTERNALSYM ITypeInfo} {$ENDIF}
  ITypeInfo = class;
  {$IFDEF BCB} {$EXTERNALSYM ITypeComp } {$ENDIF}
  ITypeComp = class;
  {$IFDEF BCB} {$EXTERNALSYM ITypeLib} {$ENDIF}
  ITypeLib = class;
  {$IFDEF BCB} {$EXTERNALSYM IEnumOleVerb } {$ENDIF}
  IEnumOleVerb = class;
  {$IFDEF BCB} {$EXTERNALSYM IOleInPlaceActiveObject} {$ENDIF}
  IOleInPlaceActiveObject = class;

{ IUnknown interface }
  //{$IFDEF BCB} {$EXTERNALSYM IUnknown } {$ENDIF}
  IUnknown = class
  public
    function QueryInterface(const iid: TIID; var obj): HResult; virtual; stdcall; abstract;
    function AddRef: Longint; virtual; stdcall; abstract;
    function Release: Longint; virtual; stdcall; abstract;
  end;

{ IClassFactory interface }

  {$IFDEF BCB} {$EXTERNALSYM IClassFactory } {$ENDIF}
  IClassFactory = class(IUnknown)
  public
    function CreateInstance(unkOuter: IUnknown; const iid: TIID;
      var obj): HResult; virtual; stdcall; abstract;
    function LockServer(fLock: BOOL): HResult; virtual; stdcall; abstract;
  end;

{ IMarshal interface }

  {$IFDEF BCB} {$EXTERNALSYM IMarshal } {$ENDIF}
  IMarshal = class(IUnknown)
  public
    function GetUnmarshalClass(const iid: TIID; pv: Pointer;
      dwDestContext: Longint; pvDestContext: Pointer; mshlflags: Longint;
      var cid: TCLSID): HResult; virtual; stdcall; abstract;
    function GetMarshalSizeMax(const iid: TIID; pv: Pointer;
      dwDestContext: Longint; pvDestContext: Pointer; mshlflags: Longint;
      var size: Longint): HResult; virtual; stdcall; abstract;
    function MarshalInterface(stm: IStream; const iid: TIID; pv: Pointer;
      dwDestContext: Longint; pvDestContext: Pointer;
      mshlflags: Longint): HResult; virtual; stdcall; abstract;
    function UnmarshalInterface(stm: IStream; const iid: TIID;
      var pv): HResult; virtual; stdcall; abstract;
    function ReleaseMarshalData(stm: IStream): HResult;
      virtual; stdcall; abstract;
    function DisconnectObject(dwReserved: Longint): HResult;
      virtual; stdcall; abstract;
  end;

{ IMalloc interface }

  {$IFDEF BCB} {$EXTERNALSYM IMalloc} {$ENDIF}
  IMalloc = class(IUnknown)
  public
    function Alloc(cb: Longint): Pointer; virtual; stdcall; abstract;
    function Realloc(pv: Pointer; cb: Longint): Pointer; virtual; stdcall; abstract;
    procedure Free(pv: Pointer); virtual; stdcall; abstract;
    function GetSize(pv: Pointer): Longint; virtual; stdcall; abstract;
    function DidAlloc(pv: Pointer): Integer; virtual; stdcall; abstract;
    procedure HeapMinimize; virtual; stdcall; abstract;
  end;

{ IMallocSpy interface }

  {$IFDEF BCB} {$EXTERNALSYM IMallocSpy } {$ENDIF}
  IMallocSpy = class(IUnknown)
  public
    function PreAlloc(cbRequest: Longint): Longint; virtual; stdcall; abstract;
    function PostAlloc(pActual: Pointer): Pointer; virtual; stdcall; abstract;
    function PreFree(pRequest: Pointer; fSpyed: BOOL): Pointer; virtual; stdcall; abstract;
    procedure PostFree(fSpyed: BOOL); virtual; stdcall; abstract;
    function PreRealloc(pRequest: Pointer; cbRequest: Longint;
      var ppNewRequest: Pointer; fSpyed: BOOL): Longint; virtual; stdcall; abstract;
    function PostRealloc(pActual: Pointer; fSpyed: BOOL): Pointer; virtual; stdcall; abstract;
    function PreGetSize(pRequest: Pointer; fSpyed: BOOL): Pointer; virtual; stdcall; abstract;
    function PostGetSize(pActual: Pointer; fSpyed: BOOL): Longint; virtual; stdcall; abstract;
    function PostDidAlloc(pRequest: Pointer; fSpyed: BOOL; fActual: Integer): Integer; virtual; stdcall; abstract;
    procedure PreHeapMinimize; virtual; stdcall; abstract;
    procedure PostHeapMinimize; virtual; stdcall; abstract;
  end;

{ IStdMarshalInfo interface }

  {$IFDEF BCB} {$EXTERNALSYM IStdMarshalInfo } {$ENDIF}
  IStdMarshalInfo = class(IUnknown)
  public
    function GetClassForHandler(dwDestContext: Longint; pvDestContext: Pointer;
      var clsid: TCLSID): HResult; virtual; stdcall; abstract;
  end;

{ IExternalConnection interface }

  {$IFDEF BCB} {$EXTERNALSYM IExternalConnection } {$ENDIF}
  IExternalConnection = class(IUnknown)
  public
    function AddConnection(extconn: Longint; reserved: Longint): Longint;
      virtual; stdcall; abstract;
    function ReleaseConnection(extconn: Longint; reserved: Longint;
      fLastReleaseCloses: BOOL): Longint; virtual; stdcall; abstract;
  end;

{ IWeakRef interface }

  {$IFDEF BCB} {$EXTERNALSYM IWeakRef } {$ENDIF}
  IWeakRef = class(IUnknown)
  public
    function ChangeWeakCount(delta: Longint): Longint; virtual; stdcall; abstract;
    function ReleaseKeepAlive(unkReleased: IUnknown;
      reserved: Longint): Longint; virtual; stdcall; abstract;
  end;

{ IEnumUnknown interface } 

  {$IFDEF BCB} {$EXTERNALSYM IEnumUnknown } {$ENDIF}
  IEnumUnknown = class(IUnknown)
  public
    function Next(celt: Longint; var elt;
      pceltFetched: PLongint): HResult; virtual; stdcall; abstract;
    function Skip(celt: Longint): HResult; virtual; stdcall; abstract;
    function Reset: HResult; virtual; stdcall; abstract;
    function Clone(var enm: IEnumUnknown): HResult; virtual; stdcall; abstract;
  end;

{ IBindCtx interface }

  PBindOpts = ^TBindOpts;
  {$IFDEF BCB} {$EXTERNALSYM tagBIND_OPTS} {$ENDIF}
  tagBIND_OPTS = record
    cbStruct: Longint;
    grfFlags: Longint;
    grfMode: Longint;
    dwTickCountDeadline: Longint;
  end;
  TBindOpts = tagBIND_OPTS;
  {$IFDEF BCB} {$EXTERNALSYM BIND_OPTS} {$ENDIF}
  BIND_OPTS = tagBIND_OPTS;

  {$IFDEF BCB} {$EXTERNALSYM IBindCtx } {$ENDIF}
  IBindCtx = class(IUnknown)
  public
    function RegisterObjectBound(unk: IUnknown): HResult; virtual; stdcall; abstract;
    function RevokeObjectBound(unk: IUnknown): HResult; virtual; stdcall; abstract;
    function ReleaseBoundObjects: HResult; virtual; stdcall; abstract;
    function SetBindOptions(var bindopts: TBindOpts): HResult; virtual; stdcall; abstract;
    function GetBindOptions(var bindopts: TBindOpts): HResult; virtual; stdcall; abstract;
    function GetRunningObjectTable(var rot: IRunningObjectTable): HResult;
      virtual; stdcall; abstract;
    function RegisterObjectParam(pszKey: POleStr; unk: IUnknown): HResult;
      virtual; stdcall; abstract;
    function GetObjectParam(pszKey: POleStr; var unk: IUnknown): HResult;
      virtual; stdcall; abstract;
    function EnumObjectParam(var Enum: IEnumString): HResult; virtual; stdcall; abstract;
    function RevokeObjectParam(pszKey: POleStr): HResult; virtual; stdcall; abstract;
  end;

{ IEnumMoniker interface }

  {$IFDEF BCB} {$EXTERNALSYM IEnumMoniker } {$ENDIF}
  IEnumMoniker = class(IUnknown)
  public
    function Next(celt: Longint; var elt;
      pceltFetched: PLongint): HResult; virtual; stdcall; abstract;
    function Skip(celt: Longint): HResult; virtual; stdcall; abstract;
    function Reset: HResult; virtual; stdcall; abstract;
    function Clone(var enm: IEnumMoniker): HResult; virtual; stdcall; abstract;
  end;

{ IRunnableObject interface }

  {$IFDEF BCB} {$EXTERNALSYM IRunnableObject } {$ENDIF}
  IRunnableObject = class(IUnknown)
  public
    function GetRunningClass(var clsid: TCLSID): HResult; virtual; stdcall; abstract;
    function Run(bc: IBindCtx): HResult; virtual; stdcall; abstract;
    function IsRunning: BOOL; virtual; stdcall; abstract;
    function LockRunning(fLock: BOOL; fLastUnlockCloses: BOOL): HResult;
      virtual; stdcall; abstract;
    function SetContainedObject(fContained: BOOL): HResult; virtual; stdcall; abstract;
  end;

{ IRunningObjectTable interface }

  {$IFDEF BCB} {$EXTERNALSYM IRunningObjectTable } {$ENDIF}
  IRunningObjectTable = class(IUnknown)
  public
    function Register(grfFlags: Longint; var unkObject: IUnknown;
      mkObjectName: IMoniker; var dwRegister: Longint): HResult; virtual; stdcall; abstract;
    function Revoke(dwRegister: Longint): HResult; virtual; stdcall; abstract;
    function IsRunning(mkObjectName: IMoniker): HResult; virtual; stdcall; abstract;
    function GetObject(mkObjectName: IMoniker;
      var unkObject: IUnknown): HResult; virtual; stdcall; abstract;
    function NoteChangeTime(dwRegister: Longint;
      var filetime: TFileTime): HResult; virtual; stdcall; abstract;
    function GetTimeOfLastChange(mkObjectName: IMoniker;
      var filetime: TFileTime): HResult; virtual; stdcall; abstract;
    function EnumRunning(var enumMoniker: IEnumMoniker): HResult; virtual; stdcall; abstract;
  end;

{ IPersist interface }

  {$IFDEF BCB} {$EXTERNALSYM IPersist } {$ENDIF}
  IPersist = class(IUnknown)
  public
    function GetClassID(var classID: TCLSID): HResult; virtual; stdcall; abstract;
  end;

{ IPersistStream interface }

  {$IFDEF BCB} {$EXTERNALSYM IPersistStream } {$ENDIF}
  IPersistStream = class(IPersist)
  public
    function IsDirty: HResult; virtual; stdcall; abstract;
    function Load(stm: IStream): HResult; virtual; stdcall; abstract;
    function Save(stm: IStream; fClearDirty: BOOL): HResult; virtual; stdcall; abstract;
    function GetSizeMax(var cbSize: Largeint): HResult; virtual; stdcall; abstract;
  end;

{ IMoniker interface }

  {$IFDEF BCB} {$EXTERNALSYM IMoniker} {$ENDIF}
  IMoniker = class(IPersistStream)
  public
    function BindToObject(bc: IBindCtx; mkToLeft: IMoniker;
      const iidResult: TIID; var vResult): HResult; virtual; stdcall; abstract;
    function BindToStorage(bc: IBindCtx; mkToLeft: IMoniker;
      const iid: TIID; var vObj): HResult; virtual; stdcall; abstract;
    function Reduce(bc: IBindCtx; dwReduceHowFar: Longint;
      var mkToLeft: IMoniker; var mkReduced: IMoniker): HResult; virtual; stdcall; abstract;
    function ComposeWith(mkRight: IMoniker; fOnlyIfNotGeneric: BOOL;
      var mkComposite: IMoniker): HResult; virtual; stdcall; abstract;
    function Enum(fForward: BOOL; var enumMoniker: IEnumMoniker): HResult;
      virtual; stdcall; abstract;
    function IsEqual(mkOtherMoniker: IMoniker): HResult; virtual; stdcall; abstract;
    function Hash(var dwHash: Longint): HResult; virtual; stdcall; abstract;
    function IsRunning(bc: IBindCtx; mkToLeft: IMoniker;
      mkNewlyRunning: IMoniker): HResult; virtual; stdcall; abstract;
    function GetTimeOfLastChange(bc: IBindCtx; mkToLeft: IMoniker;
      var filetime: TFileTime): HResult; virtual; stdcall; abstract;
    function Inverse(var mk: IMoniker): HResult; virtual; stdcall; abstract;
    function CommonPrefixWith(mkOther: IMoniker;
      var mkPrefix: IMoniker): HResult; virtual; stdcall; abstract;
    function RelativePathTo(mkOther: IMoniker;
      var mkRelPath: IMoniker): HResult; virtual; stdcall; abstract;
    function GetDisplayName(bc: IBindCtx; mkToLeft: IMoniker;
      var pszDisplayName: POleStr): HResult; virtual; stdcall; abstract;
    function ParseDisplayName(bc: IBindCtx; mkToLeft: IMoniker;
      pszDisplayName: POleStr; var chEaten: Longint;
      var mkOut: IMoniker): HResult; virtual; stdcall; abstract;
    function IsSystemMoniker(var dwMksys: Longint): HResult; virtual; stdcall; abstract;
  end;

{ IEnumString interface }

  {$IFDEF BCB} {$EXTERNALSYM IEnumString } {$ENDIF}
  IEnumString = class(IUnknown)
  public
    function Next(celt: Longint; var elt;
      pceltFetched: PLongint): HResult; virtual; stdcall; abstract;
    function Skip(celt: Longint): HResult; virtual; stdcall; abstract;
    function Reset: HResult; virtual; stdcall; abstract;
    function Clone(var enm: IEnumString): HResult; virtual; stdcall; abstract;
  end;

{ IStream interface }

  PStatStg = ^TStatStg;
  {$IFDEF BCB} {$EXTERNALSYM tagSTATSTG} {$ENDIF}
  tagSTATSTG = record
    pwcsName: POleStr;
    dwType: Longint;
    cbSize: Largeint;
    mtime: TFileTime;
    ctime: TFileTime;
    atime: TFileTime;
    grfMode: Longint;
    grfLocksSupported: Longint;
    clsid: TCLSID;
    grfStateBits: Longint;
    reserved: Longint;
  end;
  TStatStg = tagSTATSTG;
  {$IFDEF BCB} {$EXTERNALSYM STATSTG} {$ENDIF}
  STATSTG = tagSTATSTG;

  {$IFDEF BCB} {$EXTERNALSYM IStream} {$ENDIF}
  IStream = class(IUnknown)
  public
    function Read(pv: Pointer; cb: Longint; pcbRead: PLongint): HResult;
      virtual; stdcall; abstract;
    function Write(pv: Pointer; cb: Longint; pcbWritten: PLongint): HResult;
      virtual; stdcall; abstract;
    function Seek(dlibMove: Largeint; dwOrigin: Longint;
      var libNewPosition: Largeint): HResult; virtual; stdcall; abstract;
    function SetSize(libNewSize: Largeint): HResult; virtual; stdcall; abstract;
    function CopyTo(stm: IStream; cb: Largeint; var cbRead: Largeint;
      var cbWritten: Largeint): HResult; virtual; stdcall; abstract;
    function Commit(grfCommitFlags: Longint): HResult; virtual; stdcall; abstract;
    function Revert: HResult; virtual; stdcall; abstract;
    function LockRegion(libOffset: Largeint; cb: Largeint;
      dwLockType: Longint): HResult; virtual; stdcall; abstract;
    function UnlockRegion(libOffset: Largeint; cb: Largeint;
      dwLockType: Longint): HResult; virtual; stdcall; abstract;
    function Stat(var statstg: TStatStg; grfStatFlag: Longint): HResult;
      virtual; stdcall; abstract;
    function Clone(var stm: IStream): HResult; virtual; stdcall; abstract;
  end;

{ IEnumStatStg interface }

  {$IFDEF BCB} {$EXTERNALSYM IEnumStatStg } {$ENDIF}
  IEnumStatStg = class(IUnknown)
  public
    function Next(celt: Longint; var elt;
      pceltFetched: PLongint): HResult; virtual; stdcall; abstract;
    function Skip(celt: Longint): HResult; virtual; stdcall; abstract;
    function Reset: HResult; virtual; stdcall; abstract;
    function Clone(var enm: IEnumStatStg): HResult; virtual; stdcall; abstract;
  end;

{ IStorage interface }

  TSNB = ^POleStr;

  {$IFDEF BCB} {$EXTERNALSYM IStorage} {$ENDIF}
  IStorage = class(IUnknown)
  public
    function CreateStream(pwcsName: POleStr; grfMode: Longint; reserved1: Longint;
      reserved2: Longint; var stm: IStream): HResult; virtual; stdcall; abstract;
    function OpenStream(pwcsName: POleStr; reserved1: Pointer; grfMode: Longint;
      reserved2: Longint; var stm: IStream): HResult; virtual; stdcall; abstract;
    function CreateStorage(pwcsName: POleStr; grfMode: Longint;
      dwStgFmt: Longint; reserved2: Longint; var stg: IStorage): HResult;
      virtual; stdcall; abstract;
    function OpenStorage(pwcsName: POleStr; stgPriority: IStorage;
      grfMode: Longint; snbExclude: TSNB; reserved: Longint;
      var stg: IStorage): HResult; virtual; stdcall; abstract;
    function CopyTo(ciidExclude: Longint; rgiidExclude: PIID;
      snbExclude: TSNB; stgDest: IStorage): HResult; virtual; stdcall; abstract;
    function MoveElementTo(pwcsName: POleStr; stgDest: IStorage;
      pwcsNewName: POleStr; grfFlags: Longint): HResult; virtual; stdcall; abstract;
    function Commit(grfCommitFlags: Longint): HResult; virtual; stdcall; abstract;
    function Revert: HResult; virtual; stdcall; abstract;
    function EnumElements(reserved1: Longint; reserved2: Pointer; reserved3: Longint;
      var enm: IEnumStatStg): HResult; virtual; stdcall; abstract;
    function DestroyElement(pwcsName: POleStr): HResult; virtual; stdcall; abstract;
    function RenameElement(pwcsOldName: POleStr;
      pwcsNewName: POleStr): HResult; virtual; stdcall; abstract;
    function SetElementTimes(pwcsName: POleStr; const ctime: TFileTime;
      const atime: TFileTime; const mtime: TFileTime): HResult;
      virtual; stdcall; abstract;
    function SetClass(const clsid: TCLSID): HResult; virtual; stdcall; abstract;
    function SetStateBits(grfStateBits: Longint; grfMask: Longint): HResult;
      virtual; stdcall; abstract;
    function Stat(var statstg: TStatStg; grfStatFlag: Longint): HResult;
      virtual; stdcall; abstract;
  end;

{ IPersistFile interface }

  {$IFDEF BCB} {$EXTERNALSYM IPersistFile } {$ENDIF}
  IPersistFile = class(IPersist)
  public
    function IsDirty: HResult; virtual; stdcall; abstract;
    function Load(pszFileName: POleStr; dwMode: Longint): HResult;
      virtual; stdcall; abstract;
    function Save(pszFileName: POleStr; fRemember: BOOL): HResult;
      virtual; stdcall; abstract;
    function SaveCompleted(pszFileName: POleStr): HResult;
      virtual; stdcall; abstract;
    function GetCurFile(var pszFileName: POleStr): HResult;
      virtual; stdcall; abstract;
  end;

{ IPersistStorage interface }

  {$IFDEF BCB} {$EXTERNALSYM IPersistStorage } {$ENDIF}
  IPersistStorage = class(IPersist)
  public
    function IsDirty: HResult; virtual; stdcall; abstract;
    function InitNew(stg: IStorage): HResult; virtual; stdcall; abstract;
    function Load(stg: IStorage): HResult; virtual; stdcall; abstract;
    function Save(stgSave: IStorage; fSameAsLoad: BOOL): HResult;
      virtual; stdcall; abstract;
    function SaveCompleted(stgNew: IStorage): HResult; virtual; stdcall; abstract;
    function HandsOffStorage: HResult; virtual; stdcall; abstract;
  end;

{ ILockBytes interface }

  {$IFDEF BCB} {$EXTERNALSYM ILockBytes} {$ENDIF}
  ILockBytes = class(IUnknown)
  public
    function ReadAt(ulOffset: Largeint; pv: Pointer; cb: Longint;
      pcbRead: PLongint): HResult; virtual; stdcall; abstract;
    function WriteAt(ulOffset: Largeint; pv: Pointer; cb: Longint;
      pcbWritten: PLongint): HResult; virtual; stdcall; abstract;
    function Flush: HResult; virtual; stdcall; abstract;
    function SetSize(cb: Largeint): HResult; virtual; stdcall; abstract;
    function LockRegion(libOffset: Largeint; cb: Largeint;
      dwLockType: Longint): HResult; virtual; stdcall; abstract;
    function UnlockRegion(libOffset: Largeint; cb: Largeint;
      dwLockType: Longint): HResult; virtual; stdcall; abstract;
    function Stat(var statstg: TStatStg; grfStatFlag: Longint): HResult;
      virtual; stdcall; abstract;
  end;

{ IEnumFormatEtc interface }

  PDVTargetDevice = ^TDVTargetDevice;
  {$IFDEF BCB} {$EXTERNALSYM tagDVTARGETDEVICE} {$ENDIF}
  tagDVTARGETDEVICE = record
    tdSize: Longint;
    tdDriverNameOffset: Word;
    tdDeviceNameOffset: Word;
    tdPortNameOffset: Word;
    tdExtDevmodeOffset: Word;
    tdData: record end;
  end;
  TDVTargetDevice = tagDVTARGETDEVICE;
  {$IFDEF BCB} {$EXTERNALSYM DVTARGETDEVICE} {$ENDIF}
  DVTARGETDEVICE = tagDVTARGETDEVICE;

  PClipFormat = ^TClipFormat;
  TClipFormat = Word;

  PFormatEtc = ^TFormatEtc;
  {$IFDEF BCB} {$EXTERNALSYM tagFORMATETC} {$ENDIF}
  tagFORMATETC = record
    cfFormat: TClipFormat;
    ptd: PDVTargetDevice;
    dwAspect: Longint;
    lindex: Longint;
    tymed: Longint;
  end;
  TFormatEtc = tagFORMATETC;
  {$IFDEF BCB} {$EXTERNALSYM FORMATETC} {$ENDIF}
  FORMATETC = tagFORMATETC;

  {$IFDEF BCB} {$EXTERNALSYM IEnumFormatEtc } {$ENDIF}
  IEnumFormatEtc = class(IUnknown)
  public
    function Next(celt: Longint; var elt;
      pceltFetched: PLongint): HResult; virtual; stdcall; abstract;
    function Skip(celt: Longint): HResult; virtual; stdcall; abstract;
    function Reset: HResult; virtual; stdcall; abstract;
    function Clone(var Enum: IEnumFormatEtc): HResult; virtual; stdcall; abstract;
  end;

{ IEnumStatData interface }

  PStatData = ^TStatData;
  {$IFDEF BCB} {$EXTERNALSYM tagSTATDATA} {$ENDIF}
  tagSTATDATA = record
    formatetc: TFormatEtc;
    advf: Longint;
    advSink: IAdviseSink;
    dwConnection: Longint;
  end;
  TStatData = tagSTATDATA;
  {$IFDEF BCB} {$EXTERNALSYM STATDATA} {$ENDIF}
  STATDATA = tagSTATDATA;

  {$IFDEF BCB} {$EXTERNALSYM IEnumStatData } {$ENDIF}
  IEnumStatData = class(IUnknown)
  public
    function Next(celt: Longint; var elt;
      pceltFetched: PLongint): HResult; virtual; stdcall; abstract;
    function Skip(celt: Longint): HResult; virtual; stdcall; abstract;
    function Reset: HResult; virtual; stdcall; abstract;
    function Clone(var Enum: IEnumStatData): HResult; virtual; stdcall; abstract;
  end;

{ IRootStorage interface }

  {$IFDEF BCB} {$EXTERNALSYM IRootStorage } {$ENDIF}
  IRootStorage = class(IUnknown)
  public
    function SwitchToFile(pszFile: POleStr): HResult; virtual; stdcall; abstract;
  end;

{ IAdviseSink interface }

  PRemStgMedium = ^TRemStgMedium;
  {$IFDEF BCB} {$EXTERNALSYM tagRemSTGMEDIUM} {$ENDIF}
  tagRemSTGMEDIUM = record
    tymed: Longint;
    dwHandleType: Longint;
    pData: Longint;
    pUnkForRelease: Longint;
    cbData: Longint;
    data: record end;
  end;
  TRemStgMedium = tagRemSTGMEDIUM;
  {$IFDEF BCB} {$EXTERNALSYM RemSTGMEDIUM} {$ENDIF}
  RemSTGMEDIUM = tagRemSTGMEDIUM;

  PStgMedium = ^TStgMedium;
  {$IFDEF BCB} {$EXTERNALSYM tagSTGMEDIUM} {$ENDIF}
  tagSTGMEDIUM = record
    tymed: Longint;
    case Integer of
      0: (hBitmap: HBitmap; unkForRelease: IUnknown);
      1: (hMetaFilePict: THandle);
      2: (hEnhMetaFile: THandle);
      3: (hGlobal: HGlobal);
      4: (lpszFileName: POleStr);
      5: (stm: IStream);
      6: (stg: IStorage);
  end;
  TStgMedium = tagSTGMEDIUM;
  {$IFDEF BCB} {$EXTERNALSYM STGMEDIUM} {$ENDIF}
  STGMEDIUM = tagSTGMEDIUM;

  {$IFDEF BCB} {$EXTERNALSYM IAdviseSink} {$ENDIF}
  IAdviseSink = class(IUnknown)
  public
    procedure OnDataChange(var formatetc: TFormatEtc; var stgmed: TStgMedium);
      virtual; stdcall; abstract;
    procedure OnViewChange(dwAspect: Longint; lindex: Longint);
      virtual; stdcall; abstract;
    procedure OnRename(mk: IMoniker); virtual; stdcall; abstract;
    procedure OnSave; virtual; stdcall; abstract;
    procedure OnClose; virtual; stdcall; abstract;
  end;

{ IAdviseSink2 interface }

  {$IFDEF BCB} {$EXTERNALSYM IAdviseSink2 } {$ENDIF}
  IAdviseSink2 = class(IAdviseSink)
  public
    procedure OnLinkSrcChange(mk: IMoniker); virtual; stdcall; abstract;
  end;

{ IDataObject interface }

  {$IFDEF BCB} {$EXTERNALSYM IDataObject} {$ENDIF}
  IDataObject = class(IUnknown)
  public
    function GetData(var formatetcIn: TFormatEtc; var medium: TStgMedium):
      HResult; virtual; stdcall; abstract;
    function GetDataHere(var formatetc: TFormatEtc; var medium: TStgMedium):
      HResult; virtual; stdcall; abstract;
    function QueryGetData(var formatetc: TFormatEtc): HResult;
      virtual; stdcall; abstract;
    function GetCanonicalFormatEtc(var formatetc: TFormatEtc;
      var formatetcOut: TFormatEtc): HResult; virtual; stdcall; abstract;
    function SetData(var formatetc: TFormatEtc; var medium: TStgMedium;
      fRelease: BOOL): HResult; virtual; stdcall; abstract;
    function EnumFormatEtc(dwDirection: Longint; var enumFormatEtc:
      IEnumFormatEtc): HResult; virtual; stdcall; abstract;
    function DAdvise(var formatetc: TFormatEtc; advf: Longint;
      advSink: IAdviseSink; var dwConnection: Longint): HResult; virtual; stdcall; abstract;
    function DUnadvise(dwConnection: Longint): HResult; virtual; stdcall; abstract;
    function EnumDAdvise(var enumAdvise: IEnumStatData): HResult;
      virtual; stdcall; abstract;
  end;

{ IDataAdviseHolder interface }

  {$IFDEF BCB} {$EXTERNALSYM IDataAdviseHolder } {$ENDIF}
  IDataAdviseHolder = class(IUnknown)
  public
    function Advise(dataObject: IDataObject; var fetc: TFormatEtc;
      advf: Longint; advise: IAdviseSink; var pdwConnection: Longint): HResult;
      virtual; stdcall; abstract;
    function Unadvise(dwConnection: Longint): HResult; virtual; stdcall; abstract;
    function EnumAdvise(var enumAdvise: IEnumStatData): HResult; virtual; stdcall; abstract;
    function SendOnDataChange(dataObject: IDataObject; dwReserved: Longint;
      advf: Longint): HResult; virtual; stdcall; abstract;
  end;

{ IMessageFilter interface }

  PInterfaceInfo = ^TInterfaceInfo;
  {$IFDEF BCB} {$EXTERNALSYM tagINTERFACEINFO} {$ENDIF}
  tagINTERFACEINFO = record
    unk: IUnknown;
    iid: TIID;
    wMethod: Word;
  end;
  TInterfaceInfo = tagINTERFACEINFO;
  {$IFDEF BCB} {$EXTERNALSYM INTERFACEINFO} {$ENDIF}
  INTERFACEINFO = tagINTERFACEINFO;

  {$IFDEF BCB} {$EXTERNALSYM IMessageFilter } {$ENDIF}
  IMessageFilter = class(IUnknown)
  public
    function HandleInComingCall(dwCallType: Longint; htaskCaller: HTask;
      dwTickCount: Longint; lpInterfaceInfo: PInterfaceInfo): Longint;
      virtual; stdcall; abstract;
    function RetryRejectedCall(htaskCallee: HTask; dwTickCount: Longint;
      dwRejectType: Longint): Longint; virtual; stdcall; abstract;
    function MessagePending(htaskCallee: HTask; dwTickCount: Longint;
      dwPendingType: Longint): Longint; virtual; stdcall; abstract;
  end;

{ IRpcChannelBuffer interface }

  TRpcOleDataRep = Longint;

  PRpcOleMessage = ^TRpcOleMessage;
  {$IFDEF BCB} {$EXTERNALSYM tagRPCOLEMESSAGE} {$ENDIF}
  tagRPCOLEMESSAGE = record
    reserved1: Pointer;
    dataRepresentation: TRpcOleDataRep;
    Buffer: Pointer;
    cbBuffer: Longint;
    iMethod: Longint;
    reserved2: array[0..4] of Pointer;
    rpcFlags: Longint;
  end;
  TRpcOleMessage = tagRPCOLEMESSAGE;
  {$IFDEF BCB} {$EXTERNALSYM RPCOLEMESSAGE} {$ENDIF}
  RPCOLEMESSAGE = tagRPCOLEMESSAGE;

  {$IFDEF BCB} {$EXTERNALSYM IRpcChannelBuffer } {$ENDIF}
  IRpcChannelBuffer = class(IUnknown)
  public
    function GetBuffer(var message: TRpcOleMessage; iid: TIID): HResult;
      virtual; stdcall; abstract;
    function SendReceive(var message: TRpcOleMessage;
      var status: Longint): HResult; virtual; stdcall; abstract;
    function FreeBuffer(var message: TRpcOleMessage): HResult;
      virtual; stdcall; abstract;
    function GetDestCtx(var dwDestContext: Longint;
      var pvDestContext): HResult; virtual; stdcall; abstract;
    function IsConnected: HResult; virtual; stdcall; abstract;
  end;

{ IRpcProxyBuffer interface }

  {$IFDEF BCB} {$EXTERNALSYM IRpcProxyBuffer } {$ENDIF}
  IRpcProxyBuffer = class(IUnknown)
  public
    function Connect(rpcChannelBuffer: IRpcChannelBuffer): HResult;
      virtual; stdcall; abstract;
    procedure Disconnect; virtual; stdcall; abstract;
  end;

{ IRpcStubBuffer interface }

  {$IFDEF BCB} {$EXTERNALSYM IRpcStubBuffer } {$ENDIF}
  IRpcStubBuffer = class(IUnknown)
  public
    function Connect(unkServer: IUnknown): HResult; virtual; stdcall; abstract;
    procedure Disconnect; virtual; stdcall; abstract;
    function Invoke(var rpcmsg: TRpcOleMessage; rpcChannelBuffer:
      IRpcChannelBuffer): HResult; virtual; stdcall; abstract;
    function IsIIDSupported(const iid: TIID): IRpcStubBuffer;
      virtual; stdcall; abstract;
    function CountRefs: Longint; virtual; stdcall; abstract;
    function DebugServerQueryInterface(var pv): HResult;
      virtual; stdcall; abstract;
    procedure DebugServerRelease(pv: Pointer); virtual; stdcall; abstract;
  end;

{ IPSFactoryBuffer interface }

  {$IFDEF BCB} {$EXTERNALSYM IPSFactoryBuffer } {$ENDIF}
  IPSFactoryBuffer = class(IUnknown)
  public
    function CreateProxy(unkOuter: IUnknown; const iid: TIID;
      var proxy: IRpcProxyBuffer; var pv): HResult; virtual; stdcall; abstract;
    function CreateStub(const iid: TIID; unkServer: IUnknown;
      var stub: IRpcStubBuffer): HResult; virtual; stdcall; abstract;
  end;

{ Automation types }

  PBStr = ^TBStr;
  TBStr = POleStr;

  PBStrList = ^TBStrList;
  TBStrList = array[0..65535] of TBStr;

  PBlob = ^TBlob;
  {$IFDEF BCB} {$EXTERNALSYM tagBLOB} {$ENDIF}
  tagBLOB = record
    cbSize: Longint;
    pBlobData: Pointer;
  end;
  {$IFDEF BCB} {$EXTERNALSYM TBlob} {$ENDIF}
  TBlob = tagBLOB;
  {$IFDEF BCB} {$EXTERNALSYM BLOB} {$ENDIF}
  BLOB = tagBLOB;

  PClipData = ^TClipData;
  {$IFDEF BCB} {$EXTERNALSYM tagCLIPDATA} {$ENDIF}
  tagCLIPDATA = record
    cbSize: Longint;
    ulClipFmt: Longint;
    pClipData: Pointer;
  end;
  TClipData = tagCLIPDATA;
  {$IFDEF BCB} {$EXTERNALSYM CLIPDATA} {$ENDIF}
  CLIPDATA = tagCLIPDATA;

  PSafeArrayBound = ^TSafeArrayBound;
  {$IFDEF BCB} {$EXTERNALSYM tagSAFEARRAYBOUND} {$ENDIF}
  tagSAFEARRAYBOUND = record
    cElements: Longint;
    lLbound: Longint;
  end;
  TSafeArrayBound = tagSAFEARRAYBOUND;
  {$IFDEF BCB} {$EXTERNALSYM SAFEARRAYBOUND} {$ENDIF}
  SAFEARRAYBOUND = tagSAFEARRAYBOUND;

  PSafeArray = ^TSafeArray;
  {$IFDEF BCB} {$EXTERNALSYM tagSAFEARRAY} {$ENDIF}
  tagSAFEARRAY = record
    cDims: Word;
    fFeatures: Word;
    cbElements: Longint;
    cLocks: Longint;
    pvData: Pointer;
    rgsabound: array[0..0] of TSafeArrayBound;
  end;
  TSafeArray = tagSAFEARRAY;
  {$IFDEF BCB} {$EXTERNALSYM SAFEARRAY} {$ENDIF}
  SAFEARRAY = tagSAFEARRAY;

  TOleDate = Double;

  TCurrency = Comp;

  TOleBool = WordBool;

  TVarType = Word;

  PVariantArg = ^TVariantArg;
  {$IFDEF BCB} {$EXTERNALSYM tagVARIANT} {$ENDIF}
  tagVARIANT = record
    vt: TVarType;
    wReserved1: Word;
    wReserved2: Word;
    wReserved3: Word;
    case Integer of
      VT_UI1:                  (bVal: Byte);
      VT_I2:                   (iVal: Smallint);
      VT_I4:                   (lVal: Longint);
      VT_R4:                   (fltVal: Single);
      VT_R8:                   (dblVal: Double);
      VT_BOOL:                 (vbool: TOleBool);
      VT_ERROR:                (scode: HResult);
      VT_CY:                   (cyVal: TCurrency);
      VT_DATE:                 (date: TOleDate);
      VT_BSTR:                 (bstrVal: TBStr);
      VT_UNKNOWN:              (unkVal: IUnknown);
      VT_DISPATCH:             (dispVal: IDispatch);
      VT_ARRAY:                (parray: PSafeArray);
      VT_BYREF or VT_UI1:      (pbVal: ^Byte);
      VT_BYREF or VT_I2:       (piVal: ^Smallint);
      VT_BYREF or VT_I4:       (plVal: ^Longint);
      VT_BYREF or VT_R4:       (pfltVal: ^Single);
      VT_BYREF or VT_R8:       (pdblVal: ^Double);
      VT_BYREF or VT_BOOL:     (pbool: ^TOleBool);
      VT_BYREF or VT_ERROR:    (pscode: ^HResult);
      VT_BYREF or VT_CY:       (pcyVal: ^TCurrency);
      VT_BYREF or VT_DATE:     (pdate: ^TOleDate);
      VT_BYREF or VT_BSTR:     (pbstrVal: PBStr);
      VT_BYREF or VT_UNKNOWN:  (punkVal: ^IUnknown);
      VT_BYREF or VT_DISPATCH: (pdispVal: ^IDispatch);
      VT_BYREF or VT_ARRAY:    (pparray: ^PSafeArray);
      VT_BYREF or VT_VARIANT:  (pvarVal: PVariant);
      VT_BYREF:                (byRef: Pointer);
  end;
  TVariantArg = tagVARIANT;
  {$IFDEF BCB} {$EXTERNALSYM VARIANTARG} {$ENDIF}
  VARIANTARG = tagVARIANT;

  PVariantArgList = ^TVariantArgList;
  TVariantArgList = array[0..65535] of TVariantArg;

  TDispID = Longint;

  PDispIDList = ^TDispIDList;
  TDispIDList = array[0..65535] of TDispID;

  TMemberID = Longint;

  PMemberIDList = ^TMemberIDList;
  TMemberIDList = array[0..65535] of TMemberID;

  TPropID = Longint;

  HRefType = Longint;

  TTypeKind = Longint;

  PArrayDesc = ^TArrayDesc;

  PTypeDesc= ^TTypeDesc;
  {$IFDEF BCB} {$EXTERNALSYM tagTYPEDESC} {$ENDIF}
  tagTYPEDESC = record
    case Integer of
      VT_PTR:         (ptdesc: PTypeDesc; vt: TVarType);
      VT_CARRAY:      (padesc: PArrayDesc);
      VT_USERDEFINED: (hreftype: HRefType);
  end;
  TTypeDesc = tagTYPEDESC;
  {$IFDEF BCB} {$EXTERNALSYM TYPEDESC} {$ENDIF}
  TYPEDESC = tagTYPEDESC;

  {$IFDEF BCB} {$EXTERNALSYM tagARRAYDESC} {$ENDIF}
  tagARRAYDESC = record
    tdescElem: TTypeDesc;
    cDims: Word;
    rgbounds: array[0..0] of TSafeArrayBound;
  end;
  TArrayDesc = tagARRAYDESC;
  {$IFDEF BCB} {$EXTERNALSYM ARRAYDESC} {$ENDIF}
  ARRAYDESC = tagARRAYDESC;

  PIDLDesc = ^TIDLDesc;
  {$IFDEF BCB} {$EXTERNALSYM tagIDLDESC} {$ENDIF}
  tagIDLDESC = record
    dwReserved: Longint;
    wIDLFlags: Word;
  end;
  TIDLDesc = tagIDLDESC;
  {$IFDEF BCB} {$EXTERNALSYM IDLDESC} {$ENDIF}
  IDLDESC = tagIDLDESC;

  PElemDesc = ^TElemDesc;
  {$IFDEF BCB} {$EXTERNALSYM tagELEMDESC} {$ENDIF}
  tagELEMDESC = record
    tdesc: TTypeDesc;
    idldesc: TIDLDesc;
  end;
  TElemDesc = tagELEMDESC;
  {$IFDEF BCB} {$EXTERNALSYM ELEMDESC} {$ENDIF}
  ELEMDESC = tagELEMDESC;

  PElemDescList = ^TElemDescList;
  TElemDescList = array[0..65535] of TElemDesc;

  PTypeAttr = ^TTypeAttr;
  {$IFDEF BCB} {$EXTERNALSYM tagTYPEATTR} {$ENDIF}
  tagTYPEATTR = record
    guid: TGUID;
    lcid: TLCID;
    dwReserved: Longint;
    memidConstructor: TMemberID;
    memidDestructor: TMemberID;
    lpstrSchema: POleStr;
    cbSizeInstance: Longint;
    typekind: TTypeKind;
    cFuncs: Word;
    cVars: Word;
    cImplTypes: Word;
    cbSizeVft: Word;
    cbAlignment: Word;
    wTypeFlags: Word;
    wMajorVerNum: Word;
    wMinorVerNum: Word;
    tdescAlias: TTypeDesc;
    idldescType: TIDLDesc;
  end;
  TTypeAttr = tagTYPEATTR;
  {$IFDEF BCB} {$EXTERNALSYM TYPEATTR} {$ENDIF}
  TYPEATTR = tagTYPEATTR;

  PDispParams = ^TDispParams;
  {$IFDEF BCB} {$EXTERNALSYM tagDISPPARAMS} {$ENDIF}
  tagDISPPARAMS = record
    rgvarg: PVariantArgList;
    rgdispidNamedArgs: PDispIDList;
    cArgs: Longint;
    cNamedArgs: Longint;
  end;
  TDispParams = tagDISPPARAMS;
  {$IFDEF BCB} {$EXTERNALSYM DISPPARAMS} {$ENDIF}
  DISPPARAMS = tagDISPPARAMS;

  PExcepInfo = ^TExcepInfo;

  TFNDeferredFillIn = function(ExInfo: PExcepInfo): HResult stdcall;

  {$IFDEF BCB} {$EXTERNALSYM tagEXCEPINFO} {$ENDIF}
  tagEXCEPINFO = record
    wCode: Word;
    wReserved: Word;
    bstrSource: TBStr;
    bstrDescription: TBStr;
    bstrHelpFile: TBStr;
    dwHelpContext: Longint;
    pvReserved: Pointer;
    pfnDeferredFillIn: TFNDeferredFillIn;
    scode: HResult;
  end;
  TExcepInfo = tagEXCEPINFO;
  {$IFDEF BCB} {$EXTERNALSYM EXCEPINFO} {$ENDIF}
  EXCEPINFO = tagEXCEPINFO;

  TFuncKind = Longint;
  TInvokeKind = Longint;
  TCallConv = Longint;

  PFuncDesc = ^TFuncDesc;
  {$IFDEF BCB} {$EXTERNALSYM tagFUNCDESC} {$ENDIF}
  tagFUNCDESC = record
    memid: TMemberID;
    lprgscode: PResultList;
    lprgelemdescParam: PElemDescList;
    funckind: TFuncKind;
    invkind: TInvokeKind;
    callconv: TCallConv;
    cParams: Smallint;
    cParamsOpt: Smallint;
    oVft: Smallint;
    cScodes: Smallint;
    elemdescFunc: TElemDesc;
    wFuncFlags: Word;
  end;
  TFuncDesc = tagFUNCDESC;
  {$IFDEF BCB} {$EXTERNALSYM FUNCDESC} {$ENDIF}
  FUNCDESC = tagFUNCDESC;

  TVarKind = Longint;

  PVarDesc = ^TVarDesc;
  {$IFDEF BCB} {$EXTERNALSYM tagVARDESC} {$ENDIF}
  tagVARDESC = record
    memid: TMemberID;
    lpstrSchema: POleStr;
    case Integer of
      VAR_PERINSTANCE: (
        oInst: Longint;
        elemdescVar: TElemDesc;
        wVarFlags: Word;
        varkind: TVarKind);
      VAR_CONST: (
        lpvarValue: PVariant);
  end;
  TVarDesc = tagVARDESC;
  {$IFDEF BCB} {$EXTERNALSYM VARDESC} {$ENDIF}
  VARDESC = tagVARDESC;

{ ICreateTypeInfo interface }

  {$IFDEF BCB} {$EXTERNALSYM ICreateTypeInfo } {$ENDIF}
  ICreateTypeInfo = class(IUnknown)
  public
    function SetGuid(const guid: TGUID): HResult; virtual; stdcall; abstract;
    function SetTypeFlags(uTypeFlags: Integer): HResult; virtual; stdcall; abstract;
    function SetDocString(pstrDoc: POleStr): HResult; virtual; stdcall; abstract;
    function SetHelpContext(dwHelpContext: Longint): HResult; virtual; stdcall; abstract;
    function SetVersion(wMajorVerNum: Word; wMinorVerNum: Word): HResult;
      virtual; stdcall; abstract;
    function AddRefTypeInfo(tinfo: ITypeInfo; var reftype: HRefType): HResult;
      virtual; stdcall; abstract;
    function AddFuncDesc(index: Integer; var funcdesc: TFuncDesc): HResult;
      virtual; stdcall; abstract;
    function AddImplType(index: Integer; reftype: HRefType): HResult;
      virtual; stdcall; abstract;
    function SetImplTypeFlags(index: Integer; impltypeflags: Integer): HResult;
      virtual; stdcall; abstract;
    function SetAlignment(cbAlignment: Word): HResult; virtual; stdcall; abstract;
    function SetSchema(lpstrSchema: POleStr): HResult; virtual; stdcall; abstract;
    function AddVarDesc(index: Integer; var vardesc: TVarDesc): HResult;
      virtual; stdcall; abstract;
    function SetFuncAndParamNames(index: Integer; rgszNames: POleStrList;
      cNames: Integer): HResult; virtual; stdcall; abstract;
    function SetVarName(index: Integer; szName: POleStr): HResult; virtual; stdcall; abstract;
    function SetTypeDescAlias(var descAlias: TTypeDesc): HResult; virtual; stdcall; abstract;
    function DefineFuncAsDllEntry(index: Integer; szDllName: POleStr;
      szProcName: POleStr): HResult; virtual; stdcall; abstract;
    function SetFuncDocString(index: Integer; szDocString: POleStr): HResult;
      virtual; stdcall; abstract;
    function SetVarDocString(index: Integer; szDocString: POleStr): HResult;
      virtual; stdcall; abstract;
    function SetFuncHelpContext(index: Integer; dwHelpContext: Longint): HResult;
      virtual; stdcall; abstract;
    function SetVarHelpContext(index: Integer; dwHelpContext: Longint): HResult;
      virtual; stdcall; abstract;
    function SetMops(index: Integer; bstrMops: TBStr): HResult; virtual; stdcall; abstract;
    function SetTypeIdldesc(var idldesc: TIDLDesc): HResult; virtual; stdcall; abstract;
    function LayOut: HResult; virtual; stdcall; abstract;
  end;

{ ICreateTypeLib interface }

  {$IFDEF BCB} {$EXTERNALSYM ICreateTypeLib } {$ENDIF}
  ICreateTypeLib = class(IUnknown)
  public
    function CreateTypeInfo(szName: POleStr; tkind: TTypeKind;
      var ictinfo: ICreateTypeInfo): HResult; virtual; stdcall; abstract;
    function SetName(szName: POleStr): HResult; virtual; stdcall; abstract;
    function SetVersion(wMajorVerNum: Word; wMinorVerNum: Word): HResult; virtual; stdcall; abstract;
    function SetGuid(const guid: TGUID): HResult; virtual; stdcall; abstract;
    function SetDocString(szDoc: POleStr): HResult; virtual; stdcall; abstract;
    function SetHelpFileName(szHelpFileName: POleStr): HResult; virtual; stdcall; abstract;
    function SetHelpContext(dwHelpContext: Longint): HResult; virtual; stdcall; abstract;
    function SetLcid(lcid: TLCID): HResult; virtual; stdcall; abstract;
    function SetLibFlags(uLibFlags: Integer): HResult; virtual; stdcall; abstract;
    function SaveAllChanges: HResult; virtual; stdcall; abstract;
  end;

{ IDispatch interface }

  {$IFDEF BCB} {$EXTERNALSYM IDispatch } {$ENDIF}
  IDispatch = class(IUnknown)
  public
    function GetTypeInfoCount(var ctinfo: Integer): HResult; virtual; stdcall; abstract;
    function GetTypeInfo(itinfo: Integer; lcid: TLCID; var tinfo: ITypeInfo): HResult; virtual; stdcall; abstract;
    function GetIDsOfNames(const iid: TIID; rgszNames: POleStrList;
      cNames: Integer; lcid: TLCID; rgdispid: PDispIDList): HResult; virtual; stdcall; abstract;
    function Invoke(dispIDMember: TDispID; const iid: TIID; lcid: TLCID;
      flags: Word; var dispParams: TDispParams; varResult: PVariant;
      excepInfo: PExcepInfo; argErr: PInteger): HResult; virtual; stdcall; abstract;
  end;

{ IEnumVariant interface }

  {$IFDEF BCB} {$EXTERNALSYM IEnumVariant } {$ENDIF}
  IEnumVariant = class(IUnknown)
  public
    function Next(celt: Longint; var elt;
      var pceltFetched: Longint): HResult; virtual; stdcall; abstract;
    function Skip(celt: Longint): HResult; virtual; stdcall; abstract;
    function Reset: HResult; virtual; stdcall; abstract;
    function Clone(var Enum: IEnumVariant): HResult; virtual; stdcall; abstract;
  end;

{ ITypeComp interface }

  TDescKind = Longint;

  PBindPtr = ^TBindPtr;
  {$IFDEF BCB} {$EXTERNALSYM tagBINDPTR} {$ENDIF}
  tagBINDPTR = record
    case Integer of
      0: (lpfuncdesc: PFuncDesc);
      1: (lpvardesc: PVarDesc);
      2: (lptcomp: ITypeComp);
  end;
  TBindPtr = tagBINDPTR;
  {$IFDEF BCB} {$EXTERNALSYM BINDPTR} {$ENDIF}
  BINDPTR = tagBINDPTR;

  {$IFDEF BCB} {$EXTERNALSYM ITypeComp } {$ENDIF}
  ITypeComp = class(IUnknown)
  public
    function Bind(szName: POleStr; lHashVal: Longint; wflags: Word;
      var tinfo: ITypeInfo; var desckind: TDescKind;
      var bindptr: TBindPtr): HResult; virtual; stdcall; abstract;
    function BindType(szName: POleStr; lHashVal: Longint;
      var tinfo: ITypeInfo; var tcomp: ITypeComp): HResult;
      virtual; stdcall; abstract;
  end;

{ ITypeInfo interface }

  {$IFDEF BCB} {$EXTERNALSYM ITypeInfo} {$ENDIF}
  ITypeInfo = class(IUnknown)
  public
    function GetTypeAttr(var ptypeattr: PTypeAttr): HResult; virtual; stdcall; abstract;
    function GetTypeComp(var tcomp: ITypeComp): HResult; virtual; stdcall; abstract;
    function GetFuncDesc(index: Integer; var pfuncdesc: PFuncDesc): HResult;
      virtual; stdcall; abstract;
    function GetVarDesc(index: Integer; var pvardesc: PVarDesc): HResult;
      virtual; stdcall; abstract;
    function GetNames(memid: TMemberID; rgbstrNames: PBStrList;
      cMaxNames: Integer; var cNames: Integer): HResult; virtual; stdcall; abstract;
    function GetRefTypeOfImplType(index: Integer; var reftype: HRefType): HResult;
      virtual; stdcall; abstract;
    function GetImplTypeFlags(index: Integer; var impltypeflags: Integer): HResult;
      virtual; stdcall; abstract;
    function GetIDsOfNames(rgpszNames: POleStrList; cNames: Integer;
      rgmemid: PMemberIDList): HResult; virtual; stdcall; abstract;
    function Invoke(pvInstance: Pointer; memid: TMemberID; flags: Word;
      var dispParams: TDispParams; varResult: PVariant;
      excepInfo: PExcepInfo; argErr: PInteger): HResult; virtual; stdcall; abstract;
    function GetDocumentation(memid: TMemberID; pbstrName: PBStr;
      pbstrDocString: PBStr; pdwHelpContext: PLongint;
      pbstrHelpFile: PBStr): HResult; virtual; stdcall; abstract;
    function GetDllEntry(memid: TMemberID; invkind: TInvokeKind;
      var bstrDllName: TBStr; var bstrName: TBStr; var wOrdinal: Word): HResult;
      virtual; stdcall; abstract;
    function GetRefTypeInfo(reftype: HRefType; var tinfo: ITypeInfo): HResult;
      virtual; stdcall; abstract;
    function AddressOfMember(memid: TMemberID; invkind: TInvokeKind;
      var ppv: Pointer): HResult; virtual; stdcall; abstract;
    function CreateInstance(unkOuter: IUnknown; const iid: TIID;
      var vObj): HResult; virtual; stdcall; abstract;
    function GetMops(memid: TMemberID; var bstrMops: TBStr): HResult;
      virtual; stdcall; abstract;
    function GetContainingTypeLib(var tlib: ITypeLib; var pindex: Integer): HResult;
      virtual; stdcall; abstract;
    procedure ReleaseTypeAttr(ptypeattr: PTypeAttr); virtual; stdcall; abstract;
    procedure ReleaseFuncDesc(pfuncdesc: PFuncDesc); virtual; stdcall; abstract;
    procedure ReleaseVarDesc(pvardesc: PVarDesc); virtual; stdcall; abstract;
  end;

{ ITypeLib interface }

  TSysKind = Longint;

  PTLibAttr = ^TTLibAttr;
  {$IFDEF BCB} {$EXTERNALSYM tagTLIBATTR} {$ENDIF}
  tagTLIBATTR = record
    guid: TGUID;
    lcid: TLCID;
    syskind: TSysKind;
    wMajorVerNum: Word;
    wMinorVerNum: Word;
    wLibFlags: Word;
  end;
  TTLibAttr = tagTLIBATTR;
  {$IFDEF BCB} {$EXTERNALSYM TLIBATTR} {$ENDIF}
  TLIBATTR = tagTLIBATTR;

  PTypeInfoList = ^TTypeInfoList;
  TTypeInfoList = array[0..65535] of ITypeInfo;

  {$IFDEF BCB} {$EXTERNALSYM ITypeLib} {$ENDIF}
  ITypeLib = class(IUnknown)
  public
    function GetTypeInfoCount: Integer; virtual; stdcall; abstract;
    function GetTypeInfo(index: Integer; var tinfo: ITypeInfo): HResult; virtual; stdcall; abstract;
    function GetTypeInfoType(index: Integer; var tkind: TTypeKind): HResult;
      virtual; stdcall; abstract;
    function GetTypeInfoOfGuid(const guid: TGUID; var tinfo: ITypeInfo): HResult;
      virtual; stdcall; abstract;
    function GetLibAttr(var ptlibattr: PTLibAttr): HResult; virtual; stdcall; abstract;
    function GetTypeComp(var tcomp: ITypeComp): HResult; virtual; stdcall; abstract;
    function GetDocumentation(index: Integer; pbstrName: PBStr;
      pbstrDocString: PBStr; pdwHelpContext: PLongint;
      pbstrHelpFile: PBStr): HResult; virtual; stdcall; abstract;
    function IsName(szNameBuf: POleStr; lHashVal: Longint; var fName: BOOL): HResult;
      virtual; stdcall; abstract;
    function FindName(szNameBuf: POleStr; lHashVal: Longint;
      rgptinfo: PTypeInfoList; rgmemid: PMemberIDList;
      var pcFound: Word): HResult; virtual; stdcall; abstract;
    procedure ReleaseTLibAttr(ptlibattr: PTLibAttr); virtual; stdcall; abstract;
  end;

{ IErrorInfo interface }

  {$IFDEF BCB} {$EXTERNALSYM IErrorInfo } {$ENDIF}
  IErrorInfo = class(IUnknown)
  public
    function GetGUID(var guid: TGUID): HResult; virtual; stdcall; abstract;
    function GetSource(var bstrSource: TBStr): HResult; virtual; stdcall; abstract;
    function GetDescription(var bstrDescription: TBStr): HResult; virtual; stdcall; abstract;
    function GetHelpFile(var bstrHelpFile: TBStr): HResult; virtual; stdcall; abstract;
    function GetHelpContext(var dwHelpContext: Longint): HResult; virtual; stdcall; abstract;
  end;

{ ICreateErrorInfo interface }

  {$IFDEF BCB} {$EXTERNALSYM ICreateErrorInfo } {$ENDIF}
  ICreateErrorInfo = class(IUnknown)
  public
    function SetGUID(const guid: TGUID): HResult; virtual; stdcall; abstract;
    function SetSource(szSource: POleStr): HResult; virtual; stdcall; abstract;
    function SetDescription(szDescription: POleStr): HResult; virtual; stdcall; abstract;
    function SetHelpFile(szHelpFile: POleStr): HResult; virtual; stdcall; abstract;
    function SetHelpContext(dwHelpContext: Longint): HResult; virtual; stdcall; abstract;
  end;

{ ISupportErrorInfo interface }

  {$IFDEF BCB} {$EXTERNALSYM ISupportErrorInfo } {$ENDIF}
  ISupportErrorInfo = class(IUnknown)
  public
    function InterfaceSupportsErrorInfo(const iid: TIID): HResult; virtual; stdcall; abstract;
  end;

{ IDispatch implementation support }

  PParamData = ^TParamData;
  {$IFDEF BCB} {$EXTERNALSYM tagPARAMDATA} {$ENDIF}
  tagPARAMDATA = record
    szName: POleStr;
    vt: TVarType;
  end;
  TParamData = tagPARAMDATA;
  {$IFDEF BCB} {$EXTERNALSYM PARAMDATA} {$ENDIF}
  PARAMDATA = tagPARAMDATA;

  PParamDataList = ^TParamDataList;
  TParamDataList = array[0..65535] of TParamData;

  PMethodData = ^TMethodData;
  {$IFDEF BCB} {$EXTERNALSYM tagMETHODDATA} {$ENDIF}
  tagMETHODDATA = record
    szName: POleStr;
    ppdata: PParamDataList;
    dispid: TDispID;
    iMeth: Integer;
    cc: TCallConv;
    cArgs: Integer;
    wFlags: Word;
    vtReturn: TVarType;
  end;
  TMethodData = tagMETHODDATA;
  {$IFDEF BCB} {$EXTERNALSYM METHODDATA} {$ENDIF}
  METHODDATA = tagMETHODDATA;

  PMethodDataList = ^TMethodDataList;
  TMethodDataList = array[0..65535] of TMethodData;

  PInterfaceData = ^TInterfaceData;
  {$IFDEF BCB} {$EXTERNALSYM tagINTERFACEDATA} {$ENDIF}
  tagINTERFACEDATA = record
    pmethdata: PMethodDataList;
    cMembers: Integer;
  end;
  TInterfaceData = tagINTERFACEDATA;
  {$IFDEF BCB} {$EXTERNALSYM INTERFACEDATA} {$ENDIF}
  INTERFACEDATA = tagINTERFACEDATA;

{ IOleAdviseHolder interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleAdviseHolder} {$ENDIF}
  IOleAdviseHolder = class(IUnknown)
  public
    function Advise(advise: IAdviseSink; var dwConnection: Longint): HResult;
      virtual; stdcall; abstract;
    function Unadvise(dwConnection: Longint): HResult; virtual; stdcall; abstract;
    function EnumAdvise(var enumAdvise: IEnumStatData): HResult; virtual; stdcall; abstract;
    function SendOnRename(mk: IMoniker): HResult; virtual; stdcall; abstract;
    function SendOnSave: HResult; virtual; stdcall; abstract;
    function SendOnClose: HResult; virtual; stdcall; abstract;
  end;

{ IOleCache interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleCache } {$ENDIF}
  IOleCache = class(IUnknown)
  public
    function Cache(var formatetc: TFormatEtc; advf: Longint;
      var dwConnection: Longint): HResult; virtual; stdcall; abstract;
    function Uncache(dwConnection: Longint): HResult; virtual; stdcall; abstract;
    function EnumCache(var enumStatData: IEnumStatData): HResult;
      virtual; stdcall; abstract;
    function InitCache(dataObject: IDataObject): HResult; virtual; stdcall; abstract;
    function SetData(var formatetc: TFormatEtc; var medium: TStgMedium;
      fRelease: BOOL): HResult; virtual; stdcall; abstract;
  end;

{ IOleCache2 interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleCache2 } {$ENDIF}
  IOleCache2 = class(IOleCache)
  public
    function UpdateCache(dataObject: IDataObject; grfUpdf: Longint;
      pReserved: Pointer): HResult; virtual; stdcall; abstract;
    function DiscardCache(dwDiscardOptions: Longint): HResult; virtual; stdcall; abstract;
  end;

{ IOleCacheControl interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleCacheControl } {$ENDIF}
  IOleCacheControl = class(IUnknown)
  public
    function OnRun(dataObject: IDataObject): HResult; virtual; stdcall; abstract;
    function OnStop: HResult; virtual; stdcall; abstract;
  end;

{ IParseDisplayName interface }

  {$IFDEF BCB} {$EXTERNALSYM IParseDisplayName } {$ENDIF}
  IParseDisplayName = class(IUnknown)
  public
    function ParseDisplayName(bc: IBindCtx; pszDisplayName: POleStr;
      var chEaten: Longint; var mkOut: IMoniker): HResult; virtual; stdcall; abstract;
  end;

{ IOleContainer interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleContainer} {$ENDIF}
  IOleContainer = class(IParseDisplayName)
  public
    function EnumObjects(grfFlags: Longint; var Enum: IEnumUnknown): HResult;
      virtual; stdcall; abstract;
    function LockContainer(fLock: BOOL): HResult; virtual; stdcall; abstract;
  end;

{ IOleClientSite interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleClientSite} {$ENDIF}
  IOleClientSite = class(IUnknown)
  public
    function SaveObject: HResult; virtual; stdcall; abstract;
    function GetMoniker(dwAssign: Longint; dwWhichMoniker: Longint;
      var mk: IMoniker): HResult; virtual; stdcall; abstract;
    function GetContainer(var container: IOleContainer): HResult; virtual; stdcall; abstract;
    function ShowObject: HResult; virtual; stdcall; abstract;
    function OnShowWindow(fShow: BOOL): HResult; virtual; stdcall; abstract;
    function RequestNewObjectLayout: HResult; virtual; stdcall; abstract;
  end;

{ IOleObject interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleObject} {$ENDIF}
  IOleObject = class(IUnknown)
  public
    function SetClientSite(clientSite: IOleClientSite): HResult;
      virtual; stdcall; abstract;
    function GetClientSite(var clientSite: IOleClientSite): HResult;
      virtual; stdcall; abstract;
    function SetHostNames(szContainerApp: POleStr;
      szContainerObj: POleStr): HResult; virtual; stdcall; abstract;
    function Close(dwSaveOption: Longint): HResult; virtual; stdcall; abstract;
    function SetMoniker(dwWhichMoniker: Longint; mk: IMoniker): HResult;
      virtual; stdcall; abstract;
    function GetMoniker(dwAssign: Longint; dwWhichMoniker: Longint;
      var mk: IMoniker): HResult; virtual; stdcall; abstract;
    function InitFromData(dataObject: IDataObject; fCreation: BOOL;
      dwReserved: Longint): HResult; virtual; stdcall; abstract;
    function GetClipboardData(dwReserved: Longint;
      var dataObject: IDataObject): HResult; virtual; stdcall; abstract;
    function DoVerb(iVerb: Longint; msg: PMsg; activeSite: IOleClientSite;
      lindex: Longint; hwndParent: HWND; const posRect: TRect): HResult;
      virtual; stdcall; abstract;
    function EnumVerbs(var enumOleVerb: IEnumOleVerb): HResult; virtual; stdcall; abstract;
    function Update: HResult; virtual; stdcall; abstract;
    function IsUpToDate: HResult; virtual; stdcall; abstract;
    function GetUserClassID(var clsid: TCLSID): HResult; virtual; stdcall; abstract;
    function GetUserType(dwFormOfType: Longint; var pszUserType: POleStr): HResult;
      virtual; stdcall; abstract;
    function SetExtent(dwDrawAspect: Longint; const size: TPoint): HResult;
      virtual; stdcall; abstract;
    function GetExtent(dwDrawAspect: Longint; var size: TPoint): HResult;
      virtual; stdcall; abstract;
    function Advise(advSink: IAdviseSink; var dwConnection: Longint): HResult;
      virtual; stdcall; abstract;
    function Unadvise(dwConnection: Longint): HResult; virtual; stdcall; abstract;
    function EnumAdvise(var enumAdvise: IEnumStatData): HResult; virtual; stdcall; abstract;
    function GetMiscStatus(dwAspect: Longint; var dwStatus: Longint): HResult;
      virtual; stdcall; abstract;
    function SetColorScheme(var logpal: TLogPalette): HResult; virtual; stdcall; abstract;
  end;

{ OLE types }

  PObjectDescriptor = ^TObjectDescriptor;
  {$IFDEF BCB} {$EXTERNALSYM tagOBJECTDESCRIPTOR} {$ENDIF}
  tagOBJECTDESCRIPTOR = record
    cbSize: Longint;
    clsid: TCLSID;
    dwDrawAspect: Longint;
    size: TPoint;
    point: TPoint;
    dwStatus: Longint;
    dwFullUserTypeName: Longint;
    dwSrcOfCopy: Longint;
  end;
  TObjectDescriptor = tagOBJECTDESCRIPTOR;
  {$IFDEF BCB} {$EXTERNALSYM OBJECTDESCRIPTOR} {$ENDIF}
  OBJECTDESCRIPTOR = tagOBJECTDESCRIPTOR;

  PLinkSrcDescriptor = PObjectDescriptor;
  TLinkSrcDescriptor = TObjectDescriptor;

{ IOleWindow interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleWindow } {$ENDIF}
  IOleWindow = class(IUnknown)
  public
    function GetWindow(var wnd: HWnd): HResult; virtual; stdcall; abstract;
    function ContextSensitiveHelp(fEnterMode: BOOL): HResult; virtual; stdcall; abstract;
  end;

{ IOleLink interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleLink } {$ENDIF}
  IOleLink = class(IUnknown)
  public
    function SetUpdateOptions(dwUpdateOpt: Longint): HResult;
      virtual; stdcall; abstract;
    function GetUpdateOptions(var dwUpdateOpt: Longint): HResult; virtual; stdcall; abstract;
    function SetSourceMoniker(mk: IMoniker; const clsid: TCLSID): HResult;
      virtual; stdcall; abstract;
    function GetSourceMoniker(var mk: IMoniker): HResult; virtual; stdcall; abstract;
    function SetSourceDisplayName(pszDisplayName: POleStr): HResult;
      virtual; stdcall; abstract;
    function GetSourceDisplayName(var pszDisplayName: POleStr): HResult;
      virtual; stdcall; abstract;
    function BindToSource(bindflags: Longint; bc: IBindCtx): HResult;
      virtual; stdcall; abstract;
    function BindIfRunning: HResult; virtual; stdcall; abstract;
    function GetBoundSource(var unk: IUnknown): HResult; virtual; stdcall; abstract;
    function UnbindSource: HResult; virtual; stdcall; abstract;
    function Update(bc: IBindCtx): HResult; virtual; stdcall; abstract;
  end;

{ IOleItemContainer interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleItemContainer } {$ENDIF}
  IOleItemContainer = class(IOleContainer)
  public
    function GetObject(pszItem: POleStr; dwSpeedNeeded: Longint;
      bc: IBindCtx; const iid: TIID; var vObject): HResult; virtual; stdcall; abstract;
    function GetObjectStorage(pszItem: POleStr; bc: IBindCtx;
      const iid: TIID; var vStorage): HResult; virtual; stdcall; abstract;
    function IsRunning(pszItem: POleStr): HResult; virtual; stdcall; abstract;
  end;

{ IOleInPlaceUIWindow interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleInPlaceUIWindow} {$ENDIF}
  IOleInPlaceUIWindow = class(IOleWindow)
  public
    function GetBorder(var rectBorder: TRect): HResult; virtual; stdcall; abstract;
    function RequestBorderSpace(const borderwidths: TRect): HResult; virtual; stdcall; abstract;
    function SetBorderSpace(pborderwidths: PRect): HResult; virtual; stdcall; abstract;
    function SetActiveObject(activeObject: IOleInPlaceActiveObject;
      pszObjName: POleStr): HResult; virtual; stdcall; abstract;
  end;

{ IOleInPlaceActiveObject interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleInPlaceActiveObject} {$ENDIF}
  IOleInPlaceActiveObject = class(IOleWindow)
  public
    function TranslateAccelerator(var msg: TMsg): HResult; virtual; stdcall; abstract;
    function OnFrameWindowActivate(fActivate: BOOL): HResult; virtual; stdcall; abstract;
    function OnDocWindowActivate(fActivate: BOOL): HResult; virtual; stdcall; abstract;
    function ResizeBorder(const rcBorder: TRect; uiWindow: IOleInPlaceUIWindow;
      fFrameWindow: BOOL): HResult; virtual; stdcall; abstract;
    function EnableModeless(fEnable: BOOL): HResult; virtual; stdcall; abstract;
  end;

{ IOleInPlaceFrame interface }

  POleInPlaceFrameInfo = ^TOleInPlaceFrameInfo;
  {$IFDEF BCB} {$EXTERNALSYM tagOIFI} {$ENDIF}
  tagOIFI = record
    cb: Integer;
    fMDIApp: BOOL;
    hwndFrame: HWND;
    haccel: HAccel;
    cAccelEntries: Integer;
  end;
  TOleInPlaceFrameInfo = tagOIFI;
  {$IFDEF BCB} {$EXTERNALSYM OLEINPLACEFRAMEINFO} {$ENDIF}
  OLEINPLACEFRAMEINFO = tagOIFI;

  POleMenuGroupWidths = ^TOleMenuGroupWidths;
  {$IFDEF BCB} {$EXTERNALSYM tagOleMenuGroupWidths} {$ENDIF}
  tagOleMenuGroupWidths = record
    width: array[0..5] of Longint;
  end;
  TOleMenuGroupWidths = tagOleMenuGroupWidths;
  {$IFDEF BCB} {$EXTERNALSYM OLEMENUGROUPWIDTHS} {$ENDIF}
  OLEMENUGROUPWIDTHS = tagOleMenuGroupWidths;

  {$IFDEF BCB} {$EXTERNALSYM IOleInPlaceFrame} {$ENDIF}
  IOleInPlaceFrame = class(IOleInPlaceUIWindow)
  public
    function InsertMenus(hmenuShared: HMenu;
      var menuWidths: TOleMenuGroupWidths): HResult; virtual; stdcall; abstract;
    function SetMenu(hmenuShared: HMenu; holemenu: HMenu;
      hwndActiveObject: HWnd): HResult; virtual; stdcall; abstract;
    function RemoveMenus(hmenuShared: HMenu): HResult; virtual; stdcall; abstract;
    function SetStatusText(pszStatusText: POleStr): HResult; virtual; stdcall; abstract;
    function EnableModeless(fEnable: BOOL): HResult; virtual; stdcall; abstract;
    function TranslateAccelerator(var msg: TMsg; wID: Word): HResult; virtual; stdcall; abstract;
  end;

{ IOleInPlaceObject interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleInPlaceObject} {$ENDIF}
  IOleInPlaceObject = class(IOleWindow)
  public
    function InPlaceDeactivate: HResult; virtual; stdcall; abstract;
    function UIDeactivate: HResult; virtual; stdcall; abstract;
    function SetObjectRects(const rcPosRect: TRect;
      const rcClipRect: TRect): HResult; virtual; stdcall; abstract;
    function ReactivateAndUndo: HResult; virtual; stdcall; abstract;
  end;

{ IOleInPlaceSite interface }

  {$IFDEF BCB} {$EXTERNALSYM IOleInPlaceSite} {$ENDIF}
  IOleInPlaceSite = class(IOleWindow)
  public
    function CanInPlaceActivate: HResult; virtual; stdcall; abstract;
    function OnInPlaceActivate: HResult; virtual; stdcall; abstract;
    function OnUIActivate: HResult; virtual; stdcall; abstract;
    function GetWindowContext(var frame: IOleInPlaceFrame;
      var doc: IOleInPlaceUIWindow; var rcPosRect: TRect;
      var rcClipRect: TRect; var frameInfo: TOleInPlaceFrameInfo): HResult;
      virtual; stdcall; abstract;
    function Scroll(scrollExtent: TPoint): HResult; virtual; stdcall; abstract;
    function OnUIDeactivate(fUndoable: BOOL): HResult; virtual; stdcall; abstract;
    function OnInPlaceDeactivate: HResult; virtual; stdcall; abstract;
    function DiscardUndoState: HResult; virtual; stdcall; abstract;
    function DeactivateAndUndo: HResult; virtual; stdcall; abstract;
    function OnPosRectChange(const rcPosRect: TRect): HResult; virtual; stdcall; abstract;
  end;

{ IViewObject interface }

  TContinueFunc = function(dwContinue: Longint): BOOL stdcall;

  {$IFDEF BCB} {$EXTERNALSYM IViewObject } {$ENDIF}
  IViewObject = class(IUnknown)
  public
    function Draw(dwDrawAspect: Longint; lindex: Longint; pvAspect: Pointer;
      ptd: PDVTargetDevice; hicTargetDev: HDC; hdcDraw: HDC;
      prcBounds: PRect; prcWBounds: PRect; fnContinue: TContinueFunc;
      dwContinue: Longint): HResult; virtual; stdcall; abstract;
    function GetColorSet(dwDrawAspect: Longint; lindex: Longint;
      pvAspect: Pointer; ptd: PDVTargetDevice; hicTargetDev: HDC;
      var colorSet: PLogPalette): HResult; virtual; stdcall; abstract;
    function Freeze(dwDrawAspect: Longint; lindex: Longint; pvAspect: Pointer;
      var dwFreeze: Longint): HResult; virtual; stdcall; abstract;
    function Unfreeze(dwFreeze: Longint): HResult; virtual; stdcall; abstract;
    function SetAdvise(aspects: Longint; advf: Longint;
      advSink: IAdviseSink): HResult; virtual; stdcall; abstract;
    function GetAdvise(pAspects: PLongint; pAdvf: PLongint;
      var advSink: IAdviseSink): HResult; virtual; stdcall; abstract;
  end;

{ IViewObject2 interface }

  {$IFDEF BCB} {$EXTERNALSYM IViewObject2 } {$ENDIF}
  IViewObject2 = class(IViewObject)
  public
    function GetExtent(dwDrawAspect: Longint; lindex: Longint;
      ptd: PDVTargetDevice; var size: TPoint): HResult; virtual; stdcall; abstract;
  end;

{ IDropSource interface }

  {$IFDEF BCB} {$EXTERNALSYM IDropSource } {$ENDIF}
  IDropSource = class(IUnknown)
  public
    function QueryContinueDrag(fEscapePressed: BOOL;
      grfKeyState: Longint): HResult; virtual; stdcall; abstract;
    function GiveFeedback(dwEffect: Longint): HResult; virtual; stdcall;  abstract;
  end;

{ IDropTarget interface }

  {$IFDEF BCB} {$EXTERNALSYM IDropTarget } {$ENDIF}
  IDropTarget = class(IUnknown)
  public
    function DragEnter(dataObj: IDataObject; grfKeyState: Longint;
      pt: TPoint; var dwEffect: Longint): HResult; virtual; stdcall; abstract;
    function DragOver(grfKeyState: Longint; pt: TPoint;
      var dwEffect: Longint): HResult; virtual; stdcall; abstract;
    function DragLeave: HResult; virtual; stdcall; abstract;
    function Drop(dataObj: IDataObject; grfKeyState: Longint; pt: TPoint;
      var dwEffect: Longint): HResult; virtual; stdcall; abstract;
  end;

{ IEnumOleVerb interface }

  POleVerb = ^TOleVerb;
  {$IFDEF BCB} {$EXTERNALSYM tagOLEVERB} {$ENDIF}
  tagOLEVERB = record
    lVerb: Longint;
    lpszVerbName: POleStr;
    fuFlags: Longint;
    grfAttribs: Longint;
  end;
  TOleVerb = tagOLEVERB;
  {$IFDEF BCB} {$EXTERNALSYM OLEVERB} {$ENDIF}
  OLEVERB = tagOLEVERB;

  {$IFDEF BCB} {$EXTERNALSYM IEnumOleVerb } {$ENDIF}
  IEnumOleVerb = class(IUnknown)
  public
    function Next(celt: Longint; var elt;
      pceltFetched: PLongint): HResult; virtual; stdcall; abstract;
    function Skip(celt: Longint): HResult; virtual; stdcall; abstract;
    function Reset: HResult; virtual; stdcall; abstract;
    function Clone(var enm: IEnumOleVerb): HResult; virtual; stdcall; abstract;
  end;

  {$IFDEF BCB} {$EXTERNALSYM IOleDocumentView} {$ENDIF}
  IOleDocumentView = class(IUnknown)
  public
    function SetInPlaceSite(Site: IOleInPlaceSite):HResult; virtual; stdcall; abstract;
    function GetInPlaceSite(var Site: IOleInPlaceSite):HResult; virtual; stdcall; abstract;
    function GetDocument(var P: IUnknown):HResult; virtual; stdcall; abstract;
    function SetRect(const View: TRECT):HResult; virtual; stdcall; abstract;
    function GetRect(var View: TRECT):HResult; virtual; stdcall; abstract;
    function SetRectComplex(const View, HScroll, VScroll, SizeBox):HResult; virtual; stdcall; abstract;
    function Show(fShow: BOOL):HResult; virtual; stdcall; abstract;
    function UIActivate(fUIActivate: BOOL):HResult; virtual; stdcall; abstract;
    function Open:HResult; virtual; stdcall; abstract;
    function CloseView(dwReserved: DWORD):HResult; virtual; stdcall; abstract;
    function SaveViewState(pstm: IStream):HResult; virtual; stdcall; abstract;
    function ApplyViewState(pstm: IStream):HResult; virtual; stdcall; abstract;
    function Clone(NewSite: IOleInPlaceSite; var NewView: IOleDocumentView):HResult; virtual; stdcall; abstract;
  end;

  {$IFDEF BCB} {$EXTERNALSYM IEnumOleDocumentViews } {$ENDIF}
  IEnumOleDocumentViews = class(IUnknown)
  public
    function Next(Count: Longint; var View: IOleDocumentView; var Fetched: Longint):HResult; virtual; stdcall; abstract;
    function Skip(Count: Longint):HResult; virtual; stdcall; abstract;
    function Reset:HResult; virtual; stdcall; abstract;
    function Clone(var Enum: IEnumOleDocumentViews):HResult; virtual; stdcall; abstract;
  end;

  {$IFDEF BCB} {$EXTERNALSYM IOleDocument } {$ENDIF}
  IOleDocument = class(IUnknown)
  public
    function CreateView(Site: IOleInPlaceSite; Stream: IStream; rsrvd: DWORD;
      var View: IOleDocumentView):HResult; virtual; stdcall; abstract;
    function GetDocMiscStatus(var Status: DWORD):HResult; virtual; stdcall; abstract;
    function EnumViews(var Enum: IEnumOleDocumentViews;
      var View: IOleDocumentView):HResult; virtual; stdcall; abstract;
  end;

  {$IFDEF BCB} {$EXTERNALSYM IOleDocumentSite } {$ENDIF}
  IOleDocumentSite = class(IUnknown)
  public
    function ActivateMe(View: IOleDocumentView): HRESULT; virtual; stdcall; abstract;
  end;


const

{ Standard GUIDs }

  {$IFDEF BCB} {$EXTERNALSYM GUID_NULL} {$ENDIF}
  GUID_NULL: TGUID = (
    D1:$00000000;D2:$0000;D3:$0000;D4:($00,$00,$00,$00,$00,$00,$00,$00));
  {$IFDEF BCB} {$EXTERNALSYM IID_IUnknown} {$ENDIF}
  IID_IUnknown: TGUID = (
    D1:$00000000;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IClassFactory} {$ENDIF}
  IID_IClassFactory: TGUID = (
    D1:$00000001;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IMarshal} {$ENDIF}
  IID_IMarshal: TGUID = (
    D1:$00000003;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IMalloc} {$ENDIF}
  IID_IMalloc: TGUID = (
    D1:$00000002;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IStdMarshalInfo} {$ENDIF}
  IID_IStdMarshalInfo: TGUID = (
    D1:$00000018;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IExternalConnection} {$ENDIF}
  IID_IExternalConnection: TGUID = (
    D1:$00000019;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumUnknown} {$ENDIF}
  IID_IEnumUnknown: TGUID = (
    D1:$00000100;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IBindCtx} {$ENDIF}
  IID_IBindCtx: TGUID = (
    D1:$0000000E;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumMoniker} {$ENDIF}
  IID_IEnumMoniker: TGUID = (
    D1:$00000102;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IRunnableObject} {$ENDIF}
  IID_IRunnableObject: TGUID = (
    D1:$00000126;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IRunningObjectTable} {$ENDIF}
  IID_IRunningObjectTable: TGUID = (
    D1:$00000010;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IPersist} {$ENDIF}
  IID_IPersist: TGUID = (
    D1:$0000010C;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IPersistStream} {$ENDIF}
  IID_IPersistStream: TGUID = (
    D1:$00000109;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IMoniker} {$ENDIF}
  IID_IMoniker: TGUID = (
    D1:$0000000F;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumString} {$ENDIF}
  IID_IEnumString: TGUID = (
    D1:$00000101;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IStream} {$ENDIF}
  IID_IStream: TGUID = (
    D1:$0000000C;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumStatStg} {$ENDIF}
  IID_IEnumStatStg: TGUID = (
    D1:$0000000D;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IStorage} {$ENDIF}
  IID_IStorage: TGUID = (
    D1:$0000000B;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IPersistFile} {$ENDIF}
  IID_IPersistFile: TGUID = (
    D1:$0000010B;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IPersistStorage} {$ENDIF}
  IID_IPersistStorage: TGUID = (
    D1:$0000010A;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_ILockBytes} {$ENDIF}
  IID_ILockBytes: TGUID = (
    D1:$0000000A;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumFormatEtc} {$ENDIF}
  IID_IEnumFormatEtc: TGUID = (
    D1:$00000103;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumStatData} {$ENDIF}
  IID_IEnumStatData: TGUID = (
    D1:$00000105;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IRootStorage} {$ENDIF}
  IID_IRootStorage: TGUID = (
    D1:$00000012;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IAdviseSink} {$ENDIF}
  IID_IAdviseSink: TGUID = (
    D1:$0000010F;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IAdviseSink2} {$ENDIF}
  IID_IAdviseSink2: TGUID = (
    D1:$00000125;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IDataObject} {$ENDIF}
  IID_IDataObject: TGUID = (
    D1:$0000010E;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IDataAdviseHolder} {$ENDIF}
  IID_IDataAdviseHolder: TGUID = (
    D1:$00000110;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IMessageFilter} {$ENDIF}
  IID_IMessageFilter: TGUID = (
    D1:$00000016;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IRpcChannelBuffer} {$ENDIF}
  IID_IRpcChannelBuffer: TGUID = (
    D1:$D5F56B60;D2:$593B;D3:$101A;D4:($B5,$69,$08,$00,$2B,$2D,$BF,$7A));
  {$IFDEF BCB} {$EXTERNALSYM IID_IRpcProxyBuffer} {$ENDIF}
  IID_IRpcProxyBuffer: TGUID = (
    D1:$D5F56A34;D2:$593B;D3:$101A;D4:($B5,$69,$08,$00,$2B,$2D,$BF,$7A));
  {$IFDEF BCB} {$EXTERNALSYM IID_IRpcStubBuffer} {$ENDIF}
  IID_IRpcStubBuffer: TGUID = (
    D1:$D5F56AFC;D2:$593B;D3:$101A;D4:($B5,$69,$08,$00,$2B,$2D,$BF,$7A));
  {$IFDEF BCB} {$EXTERNALSYM IID_IPSFactoryBuffer} {$ENDIF}
  IID_IPSFactoryBuffer: TGUID = (
    D1:$D5F569D0;D2:$593B;D3:$101A;D4:($B5,$69,$08,$00,$2B,$2D,$BF,$7A));
  {$IFDEF BCB} {$EXTERNALSYM IID_ICreateTypeInfo} {$ENDIF}
  IID_ICreateTypeInfo: TGUID = (
    D1:$00020405;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_ICreateTypeLib} {$ENDIF}
  IID_ICreateTypeLib: TGUID = (
    D1:$00020406;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IDispatch} {$ENDIF}
  IID_IDispatch: TGUID = (
    D1:$00020400;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumVariant} {$ENDIF}
  IID_IEnumVariant: TGUID = (
    D1:$00020404;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_ITypeComp} {$ENDIF}
  IID_ITypeComp: TGUID = (
    D1:$00020403;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_ITypeInfo} {$ENDIF}
  IID_ITypeInfo: TGUID = (
    D1:$00020401;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_ITypeLib} {$ENDIF}
  IID_ITypeLib: TGUID = (
    D1:$00020402;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IErrorInfo} {$ENDIF}
  IID_IErrorInfo: TGUID = (
    D1:$1CF2B120;D2:$547D;D3:$101B;D4:($8E,$65,$08,$00,$2B,$2B,$D1,$19));
  {$IFDEF BCB} {$EXTERNALSYM IID_ICreateErrorInfo} {$ENDIF}
  IID_ICreateErrorInfo: TGUID = (
    D1:$22F03340;D2:$547D;D3:$101B;D4:($8E,$65,$08,$00,$2B,$2B,$D1,$19));
  {$IFDEF BCB} {$EXTERNALSYM IID_ISupportErrorInfo} {$ENDIF}
  IID_ISupportErrorInfo: TGUID = (
    D1:$DF0B3D60;D2:$548F;D3:$101B;D4:($8E,$65,$08,$00,$2B,$2B,$D1,$19));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleAdviseHolder} {$ENDIF}
  IID_IOleAdviseHolder: TGUID = (
    D1:$00000111;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleCache} {$ENDIF}
  IID_IOleCache: TGUID = (
    D1:$0000011E;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleCache2} {$ENDIF}
  IID_IOleCache2: TGUID = (
    D1:$00000128;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleCacheControl} {$ENDIF}
  IID_IOleCacheControl: TGUID = (
    D1:$00000129;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IParseDisplayName} {$ENDIF}
  IID_IParseDisplayName: TGUID = (
    D1:$0000011A;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleContainer} {$ENDIF}
  IID_IOleContainer: TGUID = (
    D1:$0000011B;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleClientSite} {$ENDIF}
  IID_IOleClientSite: TGUID = (
    D1:$00000118;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleObject} {$ENDIF}
  IID_IOleObject: TGUID = (
    D1:$00000112;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleWindow} {$ENDIF}
  IID_IOleWindow: TGUID = (
    D1:$00000114;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleLink} {$ENDIF}
  IID_IOleLink: TGUID = (
    D1:$0000011D;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleItemContainer} {$ENDIF}
  IID_IOleItemContainer: TGUID = (
    D1:$0000011C;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleInPlaceUIWindow} {$ENDIF}
  IID_IOleInPlaceUIWindow: TGUID = (
    D1:$00000115;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleInPlaceActiveObject} {$ENDIF}
  IID_IOleInPlaceActiveObject: TGUID = (
    D1:$00000117;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleInPlaceFrame} {$ENDIF}
  IID_IOleInPlaceFrame: TGUID = (
    D1:$00000116;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleInPlaceObject} {$ENDIF}
  IID_IOleInPlaceObject: TGUID = (
    D1:$00000113;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleInPlaceSite} {$ENDIF}
  IID_IOleInPlaceSite: TGUID = (
    D1:$00000119;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IViewObject} {$ENDIF}
  IID_IViewObject: TGUID = (
    D1:$0000010D;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IViewObject2} {$ENDIF}
  IID_IViewObject2: TGUID = (
    D1:$00000127;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IDropSource} {$ENDIF}
  IID_IDropSource: TGUID = (
    D1:$00000121;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IDropTarget} {$ENDIF}
  IID_IDropTarget: TGUID = (
    D1:$00000122;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumOleVerb} {$ENDIF}
  IID_IEnumOleVerb: TGUID = (
    D1:$00000104;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));

{ Additional GUIDs }

  {$IFDEF BCB} {$EXTERNALSYM IID_IRpcChannel} {$ENDIF}
  IID_IRpcChannel: TGUID = (
    D1:$00000004;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IRpcStub} {$ENDIF}
  IID_IRpcStub: TGUID = (
    D1:$00000005;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IStubManager} {$ENDIF}
  IID_IStubManager: TGUID = (
    D1:$00000006;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IRpcProxy} {$ENDIF}
  IID_IRpcProxy: TGUID = (
    D1:$00000007;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IProxyManager} {$ENDIF}
  IID_IProxyManager: TGUID = (
    D1:$00000008;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IPSFactory} {$ENDIF}
  IID_IPSFactory: TGUID = (
    D1:$00000009;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IInternalMoniker} {$ENDIF}
  IID_IInternalMoniker: TGUID = (
    D1:$00000011;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM CLSID_StdMarshal} {$ENDIF}
  CLSID_StdMarshal: TGUID = (
    D1:$00000017;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumGeneric} {$ENDIF}
  IID_IEnumGeneric: TGUID = (
    D1:$00000106;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumHolder} {$ENDIF}
  IID_IEnumHolder: TGUID = (
    D1:$00000107;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IEnumCallback} {$ENDIF}
  IID_IEnumCallback: TGUID = (
    D1:$00000108;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleManager} {$ENDIF}
  IID_IOleManager: TGUID = (
    D1:$0000011F;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOlePresObj} {$ENDIF}
  IID_IOlePresObj: TGUID = (
    D1:$00000120;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IDebug} {$ENDIF}
  IID_IDebug: TGUID = (
    D1:$00000123;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$IFDEF BCB} {$EXTERNALSYM IID_IDebugStream} {$ENDIF}
  IID_IDebugStream: TGUID = (
    D1:$00000124;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));

  {$IFDEF BCB} {$EXTERNALSYM IID_IOleDocument} {$ENDIF}
  IID_IOleDocument: TGUID = (
    D1:$b722bcc5;D2:$4e68;D3:$101b;D4:($a2,$bc,$00,$aa,$00,$40,$47,$70));
  {$IFDEF BCB} {$EXTERNALSYM IID_IOleDocumentSite} {$ENDIF}
  IID_IOleDocumentSite: TGUID = (
    D1:$b722bcc7;D2:$4e68;D3:$101b;D4:($a2,$bc,$00,$aa,$00,$40,$47,$70));


{ HResult manipulation routines }

function Succeeded(Res: HResult): Boolean;
function Failed(Res: HResult): Boolean;
function ResultCode(Res: HResult): Integer;
function ResultFacility(Res: HResult): Integer;
function ResultSeverity(Res: HResult): Integer;
{$IFDEF BCB} {$EXTERNALSYM MakeResult} {$ENDIF}
function MakeResult(Severity, Facility, Code: Integer): HResult;

{ GUID functions }

{$IFDEF BCB} {$EXTERNALSYM IsEqualGUID} {$ENDIF}
function IsEqualGUID(const guid1, guid2: TGUID): Boolean; stdcall;
{$IFDEF BCB} {$EXTERNALSYM IsEqualIID} {$ENDIF}
function IsEqualIID(const iid1, iid2: TIID): Boolean; stdcall;
{$IFDEF BCB} {$EXTERNALSYM IsEqualCLSID} {$ENDIF}
function IsEqualCLSID(const clsid1, clsid2: TCLSID): Boolean; stdcall;

{ Standard object API functions }

{$IFDEF BCB} {$EXTERNALSYM CoBuildVersion} {$ENDIF}
function CoBuildVersion: Longint; stdcall;

{ Init/Uninit }

{$IFDEF BCB} {$EXTERNALSYM CoInitialize} {$ENDIF}
function CoInitialize(pvReserved: Pointer): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoUninitialize} {$ENDIF}
procedure CoUninitialize; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoGetMalloc} {$ENDIF}
function CoGetMalloc(dwMemContext: Longint; var malloc: IMalloc): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoGetCurrentProcess} {$ENDIF}
function CoGetCurrentProcess: Longint; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoRegisterMallocSpy} {$ENDIF}
function CoRegisterMallocSpy(mallocSpy: IMallocSpy): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoRevokeMallocSpy} {$ENDIF}
function CoRevokeMallocSpy: HResult stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoCreateStandardMalloc} {$ENDIF}
function CoCreateStandardMalloc(memctx: Longint; var malloc: IMalloc): HResult; stdcall;

{ Register, revoke, and get class objects }

{$IFDEF BCB} {$EXTERNALSYM CoGetClassObject} {$ENDIF}
function CoGetClassObject(const clsid: TCLSID; dwClsContext: Longint;
  pvReserved: Pointer; const iid: TIID; var pv): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoRegisterClassObject} {$ENDIF}
function CoRegisterClassObject(const clsid: TCLSID; unk: IUnknown;
  dwClsContext: Longint; flags: Longint; var dwRegister: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoRevokeClassObject} {$ENDIF}
function CoRevokeClassObject(dwRegister: Longint): HResult; stdcall;

{ Marshaling interface pointers }

{$IFDEF BCB} {$EXTERNALSYM CoGetMarshalSizeMax} {$ENDIF}
function CoGetMarshalSizeMax(var ulSize: Longint; const iid: TIID;
  unk: IUnknown; dwDestContext: Longint; pvDestContext: Pointer;
  mshlflags: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoMarshalInterface} {$ENDIF}
function CoMarshalInterface(stm: IStream; const iid: TIID; unk: IUnknown;
  dwDestContext: Longint; pvDestContext: Pointer;
  mshlflags: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoUnmarshalInterface} {$ENDIF}
function CoUnmarshalInterface(stm: IStream; const iid: TIID;
  var pv): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoMarshalHResult} {$ENDIF}
function CoMarshalHResult(stm: IStream; result: HResult): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoUnmarshalHResult} {$ENDIF}
function CoUnmarshalHResult(stm: IStream; var result: HResult): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoReleaseMarshalData} {$ENDIF}
function CoReleaseMarshalData(stm: IStream): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoDisconnectObject} {$ENDIF}
function CoDisconnectObject(unk: IUnknown; dwReserved: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoLockObjectExternal} {$ENDIF}
function CoLockObjectExternal(unk: IUnknown; fLock: BOOL;
  fLastUnlockReleases: BOOL): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoGetStandardMarshal} {$ENDIF}
function CoGetStandardMarshal(const iid: TIID; unk: IUnknown;
  dwDestContext: Longint; pvDestContext: Pointer; mshlflags: Longint;
  var marshal: IMarshal): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM CoIsHandlerConnected} {$ENDIF}
function CoIsHandlerConnected(unk: IUnknown): BOOL; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoHasStrongExternalConnections} {$ENDIF}
function CoHasStrongExternalConnections(unk: IUnknown): BOOL; stdcall;

{ Apartment model inter-thread interface passing helpers }

{$IFDEF BCB} {$EXTERNALSYM CoMarshalInterThreadInterfaceInStream} {$ENDIF}
function CoMarshalInterThreadInterfaceInStream(const iid: TIID;
  unk: IUnknown; var stm: IStream): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoGetInterfaceAndReleaseStream} {$ENDIF}
function CoGetInterfaceAndReleaseStream(stm: IStream; const iid: TIID;
  var pv): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoCreateFreeThreadedMarshaler} {$ENDIF}
function CoCreateFreeThreadedMarshaler(unkOuter: IUnknown;
  var unkMarshal: IUnknown): HResult; stdcall;

{ DLL loading helpers; keeps track of ref counts and unloads all on exit }

{$IFDEF BCB} {$EXTERNALSYM CoLoadLibrary} {$ENDIF}
function CoLoadLibrary(pszLibName: POleStr; bAutoFree: BOOL): THandle; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoFreeLibrary} {$ENDIF}
procedure CoFreeLibrary(hInst: THandle); stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoFreeAllLibraries} {$ENDIF}
procedure CoFreeAllLibraries; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoFreeUnusedLibraries} {$ENDIF}
procedure CoFreeUnusedLibraries; stdcall;

{ Helper for creating instances }

{$IFDEF BCB} {$EXTERNALSYM CoCreateInstance} {$ENDIF}
function CoCreateInstance(const clsid: TCLSID; unkOuter: IUnknown;
  dwClsContext: Longint; const iid: TIID; var pv): HResult; stdcall;

{ Other helpers }

{$IFDEF BCB} {$EXTERNALSYM StringFromCLSID} {$ENDIF}
function StringFromCLSID(const clsid: TCLSID; var psz: POleStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CLSIDFromString} {$ENDIF}
function CLSIDFromString(psz: POleStr; var clsid: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM StringFromIID} {$ENDIF}
function StringFromIID(const iid: TIID; var psz: POleStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM IIDFromString} {$ENDIF}
function IIDFromString(psz: POleStr; var iid: TIID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoIsOle1Class} {$ENDIF}
function CoIsOle1Class(const clsid: TCLSID): BOOL; stdcall;
{$IFDEF BCB} {$EXTERNALSYM ProgIDFromCLSID} {$ENDIF}
function ProgIDFromCLSID(const clsid: TCLSID; var pszProgID: POleStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CLSIDFromProgID} {$ENDIF}
function CLSIDFromProgID(pszProgID: POleStr; var clsid: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM StringFromGUID2} {$ENDIF}
function StringFromGUID2(const guid: TGUID; psz: POleStr; cbMax: Integer): Integer; stdcall;

{$IFDEF BCB} {$EXTERNALSYM CoCreateGuid} {$ENDIF}
function CoCreateGuid(var guid: TGUID): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM CoFileTimeToDosDateTime} {$ENDIF}
function CoFileTimeToDosDateTime(var filetime: TFileTime; var dosDate: Word;
  var dosTime: Word): BOOL; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoDosDateTimeToFileTime} {$ENDIF}
function CoDosDateTimeToFileTime(nDosDate: Word; nDosTime: Word;
  var filetime: TFileTime): BOOL; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoFileTimeNow} {$ENDIF}
function CoFileTimeNow(var filetime: TFileTime): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoRegisterMessageFilter} {$ENDIF}
function CoRegisterMessageFilter(messageFilter: IMessageFilter;
  var pMessageFilter: IMessageFilter): HResult; stdcall;

{ TreatAs APIs }

{$IFDEF BCB} {$EXTERNALSYM CoGetTreatAsClass} {$ENDIF}
function CoGetTreatAsClass(const clsidOld: TCLSID; var clsidNew: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoTreatAsClass} {$ENDIF}
function CoTreatAsClass(const clsidOld: TCLSID; const clsidNew: TCLSID): HResult; stdcall;

{ The server DLLs must define their DllGetClassObject and DllCanUnloadNow
  to match these; the typedefs are located here to ensure all are changed at
  the same time }

type
  TDLLGetClassObject = function(const clsid: TCLSID; const iid: TIID;
    var pv): HResult stdcall;
  TDLLCanUnloadNow = function: HResult stdcall;

{ Default memory allocation }

{$IFDEF BCB} {$EXTERNALSYM CoTaskMemAlloc} {$ENDIF}
function CoTaskMemAlloc(cb: Longint): Pointer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoTaskMemRealloc} {$ENDIF}
function CoTaskMemRealloc(pv: Pointer; cb: Longint): Pointer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CoTaskMemFree} {$ENDIF}
procedure CoTaskMemFree(pv: Pointer); stdcall;

{ DV APIs }

{$IFDEF BCB} {$EXTERNALSYM CreateDataAdviseHolder} {$ENDIF}
function CreateDataAdviseHolder(var DAHolder: IDataAdviseHolder): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateDataCache} {$ENDIF}
function CreateDataCache(unkOuter: IUnknown; const clsid: TCLSID;
  const iid: TIID; var pv): HResult; stdcall;

{ Storage API prototypes }

{$IFDEF BCB} {$EXTERNALSYM StgCreateDocfile} {$ENDIF}
function StgCreateDocfile(pwcsName: POleStr; grfMode: Longint;
  reserved: Longint; var stgOpen: IStorage): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM StgCreateDocfileOnILockBytes} {$ENDIF}
function StgCreateDocfileOnILockBytes(lkbyt: ILockBytes; grfMode: Longint;
  reserved: Longint; var stgOpen: IStorage): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM StgOpenStorage} {$ENDIF}
function StgOpenStorage(pwcsName: POleStr; stgPriority: IStorage;
  grfMode: Longint; snbExclude: TSNB; reserved: Longint;
  var stgOpen: IStorage): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM StgOpenStorageOnILockBytes} {$ENDIF}
function StgOpenStorageOnILockBytes(lkbyt: ILockBytes; stgPriority: IStorage;
  grfMode: Longint; snbExclude: TSNB; reserved: Longint;
  var stgOpen: IStorage): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM StgIsStorageFile} {$ENDIF}
function StgIsStorageFile(pwcsName: POleStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM StgIsStorageILockBytes} {$ENDIF}
function StgIsStorageILockBytes(lkbyt: ILockBytes): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM StgSetTimes} {$ENDIF}
function StgSetTimes(pszName: POleStr; const ctime: TFileTime;
  const atime: TFileTime; const mtime: TFileTime): HResult; stdcall;

{ Moniker APIs }

{$IFDEF BCB} {$EXTERNALSYM BindMoniker} {$ENDIF}
function BindMoniker(mk: IMoniker; grfOpt: Longint; const iidResult: TIID;
  var pvResult): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM MkParseDisplayName} {$ENDIF}
function MkParseDisplayName(bc: IBindCtx; szUserName: POleStr;
  var chEaten: Longint; var mk: IMoniker): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM MonikerRelativePathTo} {$ENDIF}
function MonikerRelativePathTo(mkSrc: IMoniker; mkDest: IMoniker;
  var mkRelPath: IMoniker; dwReserved: BOOL): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM MonikerCommonPrefixWith} {$ENDIF}
function MonikerCommonPrefixWith(mkThis: IMoniker; mkOther: IMoniker;
  var mkCommon: IMoniker): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateBindCtx} {$ENDIF}
function CreateBindCtx(reserved: Longint; var bc: IBindCtx): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateGenericComposite} {$ENDIF}
function CreateGenericComposite(mkFirst: IMoniker; mkRest: IMoniker;
  var mkComposite: IMoniker): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM GetClassFile} {$ENDIF}
function GetClassFile(szFilename: POleStr; var clsid: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateFileMoniker} {$ENDIF}
function CreateFileMoniker(pszPathName: POleStr; var mk: IMoniker): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateItemMoniker} {$ENDIF}
function CreateItemMoniker(pszDelim: POleStr; pszItem: POleStr;
  var mk: IMoniker): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateAntiMoniker} {$ENDIF}
function CreateAntiMoniker(var mk: IMoniker): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreatePointerMoniker} {$ENDIF}
function CreatePointerMoniker(unk: IUnknown; var mk: IMoniker): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM GetRunningObjectTable} {$ENDIF}
function GetRunningObjectTable(reserved: Longint;
  var rot: IRunningObjectTable): HResult; stdcall;

{ TBStr API }

{$IFDEF BCB} {$EXTERNALSYM SysAllocString} {$ENDIF}
function SysAllocString(psz: POleStr): TBStr; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SysReAllocString} {$ENDIF}
function SysReAllocString(var bstr: TBStr; psz: POleStr): Integer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SysAllocStringLen} {$ENDIF}
function SysAllocStringLen(psz: POleStr; len: Integer): TBStr; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SysReAllocStringLen} {$ENDIF}
function SysReAllocStringLen(var bstr: TBStr; psz: POleStr;
  len: Integer): Integer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SysFreeString} {$ENDIF}
procedure SysFreeString(bstr: TBStr); stdcall;
{$IFDEF BCB} {$EXTERNALSYM SysStringLen} {$ENDIF}
function SysStringLen(bstr: TBStr): Integer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SysStringByteLen} {$ENDIF}
function SysStringByteLen(bstr: TBStr): Integer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SysAllocStringByteLen} {$ENDIF}
function SysAllocStringByteLen(psz: PChar; len: Integer): TBStr; stdcall;

{ Time API }

{$IFDEF BCB} {$EXTERNALSYM DosDateTimeToVariantTime} {$ENDIF}
function DosDateTimeToVariantTime(wDosDate, wDosTime: Word;
  var vtime: TOleDate): Integer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VariantTimeToDosDateTime} {$ENDIF}
function VariantTimeToDosDateTime(vtime: TOleDate; var wDosDate,
  wDosTime: Word): Integer; stdcall;

{ SafeArray API }

{$IFDEF BCB} {$EXTERNALSYM SafeArrayAllocDescriptor} {$ENDIF}
function SafeArrayAllocDescriptor(cDims: Integer; var psaOut: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayAllocData} {$ENDIF}
function SafeArrayAllocData(psa: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayCreate} {$ENDIF}
function SafeArrayCreate(vt: TVarType; cDims: Integer; const rgsabound): PSafeArray; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayDestroyDescriptor} {$ENDIF}
function SafeArrayDestroyDescriptor(psa: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayDestroyData} {$ENDIF}
function SafeArrayDestroyData(psa: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayDestroy} {$ENDIF}
function SafeArrayDestroy(psa: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayRedim} {$ENDIF}
function SafeArrayRedim(psa: PSafeArray; var saboundNew: TSafeArrayBound): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetDim} {$ENDIF}
function SafeArrayGetDim(psa: PSafeArray): Integer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetElemsize} {$ENDIF}
function SafeArrayGetElemsize(psa: PSafeArray): Integer; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetUBound} {$ENDIF}
function SafeArrayGetUBound(psa: PSafeArray; nDim: Integer; var lUbound: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetLBound} {$ENDIF}
function SafeArrayGetLBound(psa: PSafeArray; nDim: Integer; var lLbound: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayLock} {$ENDIF}
function SafeArrayLock(psa: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayUnlock} {$ENDIF}
function SafeArrayUnlock(psa: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayAccessData} {$ENDIF}
function SafeArrayAccessData(psa: PSafeArray; var pvData: Pointer): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayUnaccessData} {$ENDIF}
function SafeArrayUnaccessData(psa: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetElement} {$ENDIF}
function SafeArrayGetElement(psa: PSafeArray; const rgIndices; var pv): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayPutElement} {$ENDIF}
function SafeArrayPutElement(psa: PSafeArray; const rgIndices; const pv): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayCopy} {$ENDIF}
function SafeArrayCopy(psa: PSafeArray; var psaOut: PSafeArray): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SafeArrayPtrOfIndex} {$ENDIF}
function SafeArrayPtrOfIndex(psa: PSafeArray; var rgIndices; var pvData: Pointer): HResult; stdcall;

{ Variant API }

{$IFDEF BCB} {$EXTERNALSYM VariantInit} {$ENDIF}
procedure VariantInit(var varg: Variant); stdcall;
{$IFDEF BCB} {$EXTERNALSYM VariantClear} {$ENDIF}
function VariantClear(var varg: Variant): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VariantCopy} {$ENDIF}
function VariantCopy(var vargDest: Variant; const vargSrc: Variant): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VariantCopyInd} {$ENDIF}
function VariantCopyInd(var varDest: Variant; const vargSrc: Variant): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VariantChangeType} {$ENDIF}
function VariantChangeType(var vargDest: Variant; const vargSrc: Variant;
  wFlags: Word; vt: TVarType): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VariantChangeTypeEx} {$ENDIF}
function VariantChangeTypeEx(var vargDest: Variant; const vargSrc: Variant;
  lcid: TLCID; wFlags: Word; vt: TVarType): HResult; stdcall;

{ VarType coercion API }

{ Note: The routines that convert from a string are defined
  to take a POleStr rather than a TBStr because no allocation is
  required, and this makes the routines a bit more generic.
  They may of course still be passed a TBStr as the strIn param. }

{ Any of the coersion functions that converts either from or to a string
  takes an additional lcid and dwFlags arguments. The lcid argument allows
  locale specific parsing to occur.  The dwFlags allow additional function
  specific condition to occur.  All function that accept the dwFlags argument
  can include either 0 or LOCALE_NOUSEROVERRIDE flag. In addition, the
  VarDateFromStr functions also accepts the VAR_TIMEVALUEONLY and
  VAR_DATEVALUEONLY flags }

{$IFDEF BCB} {$EXTERNALSYM VarUI1FromI2} {$ENDIF}
function VarUI1FromI2(sIn: Smallint; var bOut: Byte): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromI4} {$ENDIF}
function VarUI1FromI4(lIn: Longint; var bOut: Byte): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromR4} {$ENDIF}
function VarUI1FromR4(fltIn: Single; var bOut: Byte): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromR8} {$ENDIF}
function VarUI1FromR8(dblIn: Double; var bOut: Byte): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromCy} {$ENDIF}
function VarUI1FromCy(cyIn: TCurrency; var bOut: Byte): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromDate} {$ENDIF}
function VarUI1FromDate(dateIn: TOleDate; var bOut: Byte): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromStr} {$ENDIF}
function VarUI1FromStr(strIn: TBStr; lcid: TLCID; dwFlags: Longint; var bOut: Byte): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromDisp} {$ENDIF}
function VarUI1FromDisp(dispIn: IDispatch; lcid: TLCID; var bOut: Byte): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromBool} {$ENDIF}
function VarUI1FromBool(boolIn: TOleBool; var bOut: Byte): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM VarI2FromUI1} {$ENDIF}
function VarI2FromUI1(bIn: Byte; var sOut: Smallint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI2FromI4} {$ENDIF}
function VarI2FromI4(lIn: Longint; var sOut: Smallint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI2FromR4} {$ENDIF}
function VarI2FromR4(fltIn: Single; var sOut: Smallint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI2FromR8} {$ENDIF}
function VarI2FromR8(dblIn: Double; var sOut: Smallint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI2FromCy} {$ENDIF}
function VarI2FromCy(cyIn: TCurrency; var sOut: Smallint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI2FromDate} {$ENDIF}
function VarI2FromDate(dateIn: TOleDate; var sOut: Smallint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI2FromStr} {$ENDIF}
function VarI2FromStr(strIn: TBStr; lcid: TLCID; dwFlags: Longint; var sOut: Smallint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI2FromDisp} {$ENDIF}
function VarI2FromDisp(dispIn: IDispatch; lcid: TLCID; var sOut: Smallint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI2FromBool} {$ENDIF}
function VarI2FromBool(boolIn: TOleBool; var sOut: Smallint): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM VarI4FromUI1} {$ENDIF}
function VarI4FromUI1(bIn: Byte; var lOut: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI4FromI2} {$ENDIF}
function VarI4FromI2(sIn: Smallint; var lOut: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI4FromR4} {$ENDIF}
function VarI4FromR4(fltIn: Single; var lOut: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI4FromR8} {$ENDIF}
function VarI4FromR8(dblIn: Double; var lOut: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI4FromCy} {$ENDIF}
function VarI4FromCy(cyIn: TCurrency; var lOut: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI4FromDate} {$ENDIF}
function VarI4FromDate(dateIn: TOleDate; var lOut: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI4FromStr} {$ENDIF}
function VarI4FromStr(strIn: TBStr; lcid: TLCID; dwFlags: Longint; var lOut: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI4FromDisp} {$ENDIF}
function VarI4FromDisp(dispIn: IDispatch; lcid: TLCID; var lOut: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarI4FromBool} {$ENDIF}
function VarI4FromBool(boolIn: TOleBool; var lOut: Longint): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM VarR4FromUI1} {$ENDIF}
function VarR4FromUI1(bIn: Byte; var fltOut: Single): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR4FromI2} {$ENDIF}
function VarR4FromI2(sIn: Smallint; var fltOut: Single): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR4FromI4} {$ENDIF}
function VarR4FromI4(lIn: Longint; var fltOut: Single): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR4FromR8} {$ENDIF}
function VarR4FromR8(dblIn: Double; var fltOut: Single): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR4FromCy} {$ENDIF}
function VarR4FromCy(cyIn: TCurrency; var fltOut: Single): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR4FromDate} {$ENDIF}
function VarR4FromDate(dateIn: TOleDate; var fltOut: Single): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR4FromStr} {$ENDIF}
function VarR4FromStr(strIn: TBStr; lcid: TLCID; dwFlags: Longint; var fltOut: Single): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR4FromDisp} {$ENDIF}
function VarR4FromDisp(dispIn: IDispatch; lcid: TLCID; var fltOut: Single): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR4FromBool} {$ENDIF}
function VarR4FromBool(boolIn: TOleBool; var fltOut: Single): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM VarR8FromUI1} {$ENDIF}
function VarR8FromUI1(bIn: Byte; var dblOut: Double): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR8FromI2} {$ENDIF}
function VarR8FromI2(sIn: Smallint; var dblOut: Double): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR8FromI4} {$ENDIF}
function VarR8FromI4(lIn: Longint; var dblOut: Double): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR8FromR4} {$ENDIF}
function VarR8FromR4(fltIn: Single; var dblOut: Double): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR8FromCy} {$ENDIF}
function VarR8FromCy(cyIn: TCurrency; var dblOut: Double): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR8FromDate} {$ENDIF}
function VarR8FromDate(dateIn: TOleDate; var dblOut: Double): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR8FromStr} {$ENDIF}
function VarR8FromStr(strIn: TBStr; lcid: TLCID; dwFlags: Longint; var dblOut: Double): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR8FromDisp} {$ENDIF}
function VarR8FromDisp(dispIn: IDispatch; lcid: TLCID; var dblOut: Double): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarR8FromBool} {$ENDIF}
function VarR8FromBool(boolIn: TOleBool; var dblOut: Double): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM VarDateFromUI1} {$ENDIF}
function VarDateFromUI1(bIn: Byte; var dateOut: TOleDate): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarDateFromI2} {$ENDIF}
function VarDateFromI2(sIn: Smallint; var dateOut: TOleDate): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarDateFromI4} {$ENDIF}
function VarDateFromI4(lIn: Longint; var dateOut: TOleDate): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarDateFromR4} {$ENDIF}
function VarDateFromR4(fltIn: Single; var dateOut: TOleDate): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarDateFromR8} {$ENDIF}
function VarDateFromR8(dblIn: Double; var dateOut: TOleDate): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarDateFromCy} {$ENDIF}
function VarDateFromCy(cyIn: TCurrency; var dateOut: TOleDate): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarDateFromStr} {$ENDIF}
function VarDateFromStr(strIn: TBStr; lcid: TLCID; dwFlags: Longint; var dateOut: TOleDate): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarDateFromDisp} {$ENDIF}
function VarDateFromDisp(dispIn: IDispatch; lcid: TLCID; var dateOut: TOleDate): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarDateFromBool} {$ENDIF}
function VarDateFromBool(boolIn: TOleBool; var dateOut: TOleDate): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM VarCyFromUI1} {$ENDIF}
function VarCyFromUI1(bIn: Byte; var cyOut: TCurrency): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarCyFromI2} {$ENDIF}
function VarCyFromI2(sIn: Smallint; var cyOut: TCurrency): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarCyFromI4} {$ENDIF}
function VarCyFromI4(lIn: Longint; var cyOut: TCurrency): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarCyFromR4} {$ENDIF}
function VarCyFromR4(fltIn: Single; var cyOut: TCurrency): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarCyFromR8} {$ENDIF}
function VarCyFromR8(dblIn: Double; var cyOut: TCurrency): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarCyFromDate} {$ENDIF}
function VarCyFromDate(dateIn: TOleDate; var cyOut: TCurrency): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarCyFromStr} {$ENDIF}
function VarCyFromStr(strIn: TBStr; lcid: TLCID; dwFlags: Longint; var cyOut: TCurrency): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarCyFromDisp} {$ENDIF}
function VarCyFromDisp(dispIn: IDispatch; lcid: TLCID; var cyOut: TCurrency): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarCyFromBool} {$ENDIF}
function VarCyFromBool(boolIn: TOleBool; var cyOut: TCurrency): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM VarBStrFromUI1} {$ENDIF}
function VarBStrFromUI1(bVal: Byte; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromI2} {$ENDIF}
function VarBStrFromI2(iVal: Smallint; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromI4} {$ENDIF}
function VarBStrFromI4(lIn: Longint; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromR4} {$ENDIF}
function VarBStrFromR4(fltIn: Single; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromR8} {$ENDIF}
function VarBStrFromR8(dblIn: Double; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromCy} {$ENDIF}
function VarBStrFromCy(cyIn: TCurrency; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromDate} {$ENDIF}
function VarBStrFromDate(dateIn: TOleDate; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromDisp} {$ENDIF}
function VarBStrFromDisp(dispIn: IDispatch; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromBool} {$ENDIF}
function VarBStrFromBool(boolIn: TOleBool; lcid: TLCID; dwFlags: Longint; var bstrOut: TBStr): HResult; stdcall;

{$IFDEF BCB} {$EXTERNALSYM VarBoolFromUI1} {$ENDIF}
function VarBoolFromUI1(bIn: Byte; var boolOut: TOleBool): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromI2} {$ENDIF}
function VarBoolFromI2(sIn: Smallint; var boolOut: TOleBool): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromI4} {$ENDIF}
function VarBoolFromI4(lIn: Longint; var boolOut: TOleBool): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromR4} {$ENDIF}
function VarBoolFromR4(fltIn: Single; var boolOut: TOleBool): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromR8} {$ENDIF}
function VarBoolFromR8(dblIn: Double; var boolOut: TOleBool): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromDate} {$ENDIF}
function VarBoolFromDate(dateIn: TOleDate; var boolOut: TOleBool): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromCy} {$ENDIF}
function VarBoolFromCy(cyIn: TCurrency; var boolOut: TOleBool): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromStr} {$ENDIF}
function VarBoolFromStr(strIn: TBStr; lcid: TLCID; dwFlags: Longint; var boolOut: TOleBool): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromDisp} {$ENDIF}
function VarBoolFromDisp(dispIn: IDispatch; lcid: TLCID; var boolOut: TOleBool): HResult; stdcall;

{ TypeInfo API }

{$IFDEF BCB} {$EXTERNALSYM LHashValOfNameSys} {$ENDIF}
function LHashValOfNameSys(syskind: TSysKind; lcid: TLCID;
  szName: POleStr): Longint; stdcall;
{$IFDEF BCB} {$EXTERNALSYM LHashValOfNameSysA} {$ENDIF}
function LHashValOfNameSysA(syskind: TSysKind; lcid: TLCID;
  szName: PChar): Longint; stdcall;

{$IFDEF BCB} {$EXTERNALSYM LHashValOfName} {$ENDIF}
function LHashValOfName(lcid: TLCID; szName: POleStr): Longint;
{$IFDEF BCB} {$EXTERNALSYM WHashValOfLHashVal} {$ENDIF}
function WHashValOfLHashVal(lhashval: Longint): Word;
{$IFDEF BCB} {$EXTERNALSYM IsHashValCompatible} {$ENDIF}
function IsHashValCompatible(lhashval1, lhashval2: Longint): Boolean;

{$IFDEF BCB} {$EXTERNALSYM LoadTypeLib} {$ENDIF}
function LoadTypeLib(szFile: POleStr; var tlib: ITypeLib): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM LoadRegTypeLib} {$ENDIF}
function LoadRegTypeLib(const guid: TGUID; wVerMajor, wVerMinor: Word;
  lcid: TLCID; var tlib: ITypeLib): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM QueryPathOfRegTypeLib} {$ENDIF}
function QueryPathOfRegTypeLib(const guid: TGUID; wMaj, wMin: Word;
  lcid: TLCID; var bstrPathName: TBStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM RegisterTypeLib} {$ENDIF}
function RegisterTypeLib(tlib: ITypeLib; szFullPath, szHelpDir: POleStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateTypeLib} {$ENDIF}
function CreateTypeLib(syskind: TSysKind; szFile: POleStr;
  var ctlib: ICreateTypeLib): HResult; stdcall;

{ IDispatch implementation support }

{$IFDEF BCB} {$EXTERNALSYM DispGetParam} {$ENDIF}
function DispGetParam(var dispparams: TDispParams; position: Integer;
  vtTarg: TVarType; var varResult: Variant; var puArgErr: Integer): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM DispGetIDsOfNames} {$ENDIF}
function DispGetIDsOfNames(tinfo: ITypeInfo; var rgszNames; cNames: Integer;
  var rgdispid): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM DispInvoke} {$ENDIF}
function DispInvoke(This: Pointer; tinfo: ITypeInfo; dispidMember: TDispID;
  wFlags: Word; var params: TDispParams; var varResult: Variant;
  var excepinfo: TExcepInfo; var puArgErr: Integer): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateDispTypeInfo} {$ENDIF}
function CreateDispTypeInfo(var idata: TInterfaceData; lcid: TLCID;
  var tinfo: ITypeInfo): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateStdDispatch} {$ENDIF}
function CreateStdDispatch(unkOuter: IUnknown; pvThis: Pointer;
  tinfo: ITypeInfo; var unkStdDisp: IUnknown): HResult; stdcall;

{ Active object registration API }

{$IFDEF BCB} {$EXTERNALSYM RegisterActiveObject} {$ENDIF}
function RegisterActiveObject(unk: IUnknown; const clsid: TCLSID;
  dwFlags: Longint; var dwRegister: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM RevokeActiveObject} {$ENDIF}
function RevokeActiveObject(dwRegister: Longint; pvReserved: Pointer): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM GetActiveObject} {$ENDIF}
function GetActiveObject(const clsid: TCLSID; pvReserved: Pointer;
  var unk: IUnknown): HResult; stdcall;

{ ErrorInfo API }

{$IFDEF BCB} {$EXTERNALSYM SetErrorInfo} {$ENDIF}
function SetErrorInfo(dwReserved: Longint; errinfo: IErrorInfo): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM GetErrorInfo} {$ENDIF}
function GetErrorInfo(dwReserved: Longint; var errinfo: IErrorInfo): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateErrorInfo} {$ENDIF}
function CreateErrorInfo(var errinfo: ICreateErrorInfo): HResult; stdcall;

{ Misc API }

{$IFDEF BCB} {$EXTERNALSYM OaBuildVersion} {$ENDIF}
function OaBuildVersion: Longint; stdcall;

{ OLE API prototypes }

{$IFDEF BCB} {$EXTERNALSYM OleBuildVersion} {$ENDIF}
function OleBuildVersion: HResult; stdcall;

{ helper functions }

{$IFDEF BCB} {$EXTERNALSYM ReadClassStg} {$ENDIF}
function ReadClassStg(stg: IStorage; var clsid: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM WriteClassStg} {$ENDIF}
function WriteClassStg(stg: IStorage; const clsid: TIID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM ReadClassStm} {$ENDIF}
function ReadClassStm(stm: IStream; var clsid: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM WriteClassStm} {$ENDIF}
function WriteClassStm(stm: IStream; const clsid: TIID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM WriteFmtUserTypeStg} {$ENDIF}
function WriteFmtUserTypeStg(stg: IStorage; cf: TClipFormat;
  pszUserType: POleStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM ReadFmtUserTypeStg} {$ENDIF}
function ReadFmtUserTypeStg(stg: IStorage; var cf: TClipFormat;
  var pszUserType: POleStr): HResult; stdcall;

{ Initialization and termination }

{$IFDEF BCB} {$EXTERNALSYM OleInitialize} {$ENDIF}
function OleInitialize(pwReserved: Pointer): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleUninitialize} {$ENDIF}
procedure OleUninitialize; stdcall;

{ APIs to query whether (Embedded/Linked) object can be created from
  the data object }

{$IFDEF BCB} {$EXTERNALSYM OleQueryLinkFromData} {$ENDIF}
function OleQueryLinkFromData(srcDataObject: IDataObject): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleQueryCreateFromData} {$ENDIF}
function OleQueryCreateFromData(srcDataObject: IDataObject): HResult; stdcall;

{ Object creation APIs }

{$IFDEF BCB} {$EXTERNALSYM OleCreate} {$ENDIF}
function OleCreate(const clsid: TCLSID; const iid: TIID; renderopt: Longint;
  formatEtc: PFormatEtc; clientSite: IOleClientSite;
  stg: IStorage; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleCreateFromData} {$ENDIF}
function OleCreateFromData(srcDataObj: IDataObject; const iid: TIID;
  renderopt: Longint; formatEtc: PFormatEtc; clientSite: IOleClientSite;
  stg: IStorage; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleCreateLinkFromData} {$ENDIF}
function OleCreateLinkFromData(srcDataObj: IDataObject; const iid: TIID;
  renderopt: Longint; formatEtc: PFormatEtc; clientSite: IOleClientSite;
  stg: IStorage; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleCreateStaticFromData} {$ENDIF}
function OleCreateStaticFromData(srcDataObj: IDataObject; const iid: TIID;
  renderopt: Longint; formatEtc: PFormatEtc; clientSite: IOleClientSite;
  stg: IStorage; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleCreateLink} {$ENDIF}
function OleCreateLink(mkLinkSrc: IMoniker; const iid: TIID;
  renderopt: Longint; formatEtc: PFormatEtc; clientSite: IOleClientSite;
  stg: IStorage; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleCreateLinkToFile} {$ENDIF}
function OleCreateLinkToFile(pszFileName: POleStr; const iid: TIID;
  renderopt: Longint; formatEtc: PFormatEtc; clientSite: IOleClientSite;
  stg: IStorage; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleCreateFromFile} {$ENDIF}
function OleCreateFromFile(const clsid: TCLSID; pszFileName: POleStr;
  const iid: TIID; renderopt: Longint; formatEtc: PFormatEtc;
  clientSite: IOleClientSite; stg: IStorage; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleLoad} {$ENDIF}
function OleLoad(stg: IStorage; const iid: TIID; clientSite: IOleClientSite;
  var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleSave} {$ENDIF}
function OleSave(ps: IPersistStorage; stg: IStorage; fSameAsLoad: BOOL): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleLoadFromStream} {$ENDIF}
function OleLoadFromStream(stm: IStream; const iidInterface: TIID;
  var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleSaveToStream} {$ENDIF}
function OleSaveToStream(pstm: IPersistStream; stm: IStream): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleSetContainedObject} {$ENDIF}
function OleSetContainedObject(unknown: IUnknown; fContained: BOOL): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleNoteObjectVisible} {$ENDIF}
function OleNoteObjectVisible(unknown: IUnknown; fVisible: BOOL): HResult; stdcall;

{ DragDrop APIs }

{$IFDEF BCB} {$EXTERNALSYM RegisterDragDrop} {$ENDIF}
function RegisterDragDrop(wnd: HWnd; dropTarget: IDropTarget): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM RevokeDragDrop} {$ENDIF}
function RevokeDragDrop(wnd: HWnd): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM DoDragDrop} {$ENDIF}
function DoDragDrop(dataObj: IDataObject; dropSource: IDropSource;
  dwOKEffects: Longint; var dwEffect: Longint): HResult; stdcall;

{ Clipboard APIs }

{$IFDEF BCB} {$EXTERNALSYM OleSetClipboard} {$ENDIF}
function OleSetClipboard(dataObj: IDataObject): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleGetClipboard} {$ENDIF}
function OleGetClipboard(var dataObj: IDataObject): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleFlushClipboard} {$ENDIF}
function OleFlushClipboard: HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleIsCurrentClipboard} {$ENDIF}
function OleIsCurrentClipboard(dataObj: IDataObject): HResult; stdcall;

{ In-place editing APIs }

{$IFDEF BCB} {$EXTERNALSYM OleCreateMenuDescriptor} {$ENDIF}
function OleCreateMenuDescriptor(hmenuCombined: HMenu;
  var menuWidths: TOleMenuGroupWidths): HMenu; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleSetMenuDescriptor} {$ENDIF}
function OleSetMenuDescriptor(holemenu: HMenu; hwndFrame: HWnd;
  hwndActiveObject: HWnd; frame: IOleInPlaceFrame;
  activeObj: IOleInPlaceActiveObject): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleDestroyMenuDescriptor} {$ENDIF}
function OleDestroyMenuDescriptor(holemenu: HMenu): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleTranslateAccelerator} {$ENDIF}
function OleTranslateAccelerator(frame: IOleInPlaceFrame;
  var frameInfo: TOleInPlaceFrameInfo; msg: PMsg): HResult; stdcall;

{ Helper APIs }

{$IFDEF BCB} {$EXTERNALSYM OleDuplicateData} {$ENDIF}
function OleDuplicateData(hSrc: THandle; cfFormat: TClipFormat;
  uiFlags: Integer): THandle; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleDraw} {$ENDIF}
function OleDraw(unknown: IUnknown; dwAspect: Longint; hdcDraw: HDC;
  const rcBounds: TRect): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleRun} {$ENDIF}
function OleRun(unknown: IUnknown): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleIsRunning} {$ENDIF}
function OleIsRunning(obj: IOleObject): BOOL; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleLockRunning} {$ENDIF}
function OleLockRunning(unknown: IUnknown; fLock: BOOL;
  fLastUnlockCloses: BOOL): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM ReleaseStgMedium} {$ENDIF}
procedure ReleaseStgMedium(var medium: TStgMedium); stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateOleAdviseHolder} {$ENDIF}
function CreateOleAdviseHolder(var OAHolder: IOleAdviseHolder): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleCreateDefaultHandler} {$ENDIF}
function OleCreateDefaultHandler(const clsid: TCLSID; unkOuter: IUnknown;
  const iid: TIID; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleCreateEmbeddingHelper} {$ENDIF}
function OleCreateEmbeddingHelper(const clsid: TCLSID; unkOuter: IUnknown;
  flags: Longint; cf: IClassFactory; const iid: TIID; var vObj): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM IsAccelerator} {$ENDIF}
function IsAccelerator(accel: HAccel; cAccelEntries: Integer; msg: PMsg;
  var pwCmd: Word): BOOL; stdcall;

{ Icon extraction helper APIs }

{$IFDEF BCB} {$EXTERNALSYM OleGetIconOfFile} {$ENDIF}
function OleGetIconOfFile(pszPath: POleStr; fUseFileAsLabel: BOOL): HGlobal; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleGetIconOfClass} {$ENDIF}
function OleGetIconOfClass(const clsid: TCLSID; pszLabel: POleStr;
  fUseTypeAsLabel: BOOL): HGlobal; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleMetafilePictFromIconAndLabel} {$ENDIF}
function OleMetafilePictFromIconAndLabel(icon: HIcon; pszLabel: POleStr;
  pszSourceFile: POleStr; iIconIndex: Integer): HGlobal; stdcall;

{ Registration database helper APIs }

{$IFDEF BCB} {$EXTERNALSYM OleRegGetUserType} {$ENDIF}
function OleRegGetUserType(const clsid: TCLSID; dwFormOfType: Longint;
  var pszUserType: POleStr): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleRegGetMiscStatus} {$ENDIF}
function OleRegGetMiscStatus(const clsid: TCLSID; dwAspect: Longint;
  var dwStatus: Longint): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleRegEnumFormatEtc} {$ENDIF}
function OleRegEnumFormatEtc(const clsid: TCLSID; dwDirection: Longint;
  var Enum: IEnumFormatEtc): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleRegEnumVerbs} {$ENDIF}
function OleRegEnumVerbs(const clsid: TCLSID;
  var Enum: IEnumOleVerb): HResult; stdcall;

{ OLE 1.0 conversion APIs }

{$IFDEF BCB} {$EXTERNALSYM OleConvertIStorageToOLESTREAM} {$ENDIF}
function OleConvertIStorageToOLESTREAM(stg: IStorage;
  polestm: Pointer): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleConvertOLESTREAMToIStorage} {$ENDIF}
function OleConvertOLESTREAMToIStorage(polestm: Pointer; stg: IStorage;
  td: PDVTargetDevice): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleConvertIStorageToOLESTREAMEx} {$ENDIF}
function OleConvertIStorageToOLESTREAMEx(stg: IStorage; cfFormat: TClipFormat;
  lWidth: Longint; lHeight: Longint; dwSize: Longint; var medium: TStgMedium;
  polestm: Pointer): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleConvertOLESTREAMToIStorageEx} {$ENDIF}
function OleConvertOLESTREAMToIStorageEx(polestm: Pointer; stg: IStorage;
  var cfFormat: TClipFormat; var lWidth: Longint; var lHeight: Longint;
  var dwSize: Longint; var medium: TStgMedium): HResult; stdcall;

{ Storage utility APIs }

{$IFDEF BCB} {$EXTERNALSYM GetHGlobalFromILockBytes} {$ENDIF}
function GetHGlobalFromILockBytes(lkbyt: ILockBytes; var hglob: HGlobal): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateILockBytesOnHGlobal} {$ENDIF}
function CreateILockBytesOnHGlobal(hglob: HGlobal; fDeleteOnRelease: BOOL;
  var lkbyt: ILockBytes): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM GetHGlobalFromStream} {$ENDIF}
function GetHGlobalFromStream(stm: IStream; var hglob: HGlobal): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM CreateStreamOnHGlobal} {$ENDIF}
function CreateStreamOnHGlobal(hglob: HGlobal; fDeleteOnRelease: BOOL;
  var stm: IStream): HResult; stdcall;

{ ConvertTo APIs }

{$IFDEF BCB} {$EXTERNALSYM OleDoAutoConvert} {$ENDIF}
function OleDoAutoConvert(stg: IStorage; var clsidNew: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleGetAutoConvert} {$ENDIF}
function OleGetAutoConvert(const clsidOld: TCLSID; var clsidNew: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM OleSetAutoConvert} {$ENDIF}
function OleSetAutoConvert(const clsidOld: TCLSID; const clsidNew: TCLSID): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM GetConvertStg} {$ENDIF}
function GetConvertStg(stg: IStorage): HResult; stdcall;
{$IFDEF BCB} {$EXTERNALSYM SetConvertStg} {$ENDIF}
function SetConvertStg(stg: IStorage; fConvert: BOOL): HResult; stdcall;

implementation

const
  ole32    = 'ole32.dll';
  oleaut32 = 'oleaut32.dll';

{ Externals from ole32.dll }

{$IFDEF BCB} {$EXTERNALSYM IsEqualGUID} {$ENDIF}
function IsEqualGUID;                   external ole32 name 'IsEqualGUID';
{$IFDEF BCB} {$EXTERNALSYM IsEqualIID} {$ENDIF}
function IsEqualIID;                    external ole32 name 'IsEqualGUID';
{$IFDEF BCB} {$EXTERNALSYM IsEqualCLSID} {$ENDIF}
function IsEqualCLSID;                  external ole32 name 'IsEqualGUID';
{$IFDEF BCB} {$EXTERNALSYM CoBuildVersion} {$ENDIF}
function CoBuildVersion;                external ole32 name 'CoBuildVersion';
{$IFDEF BCB} {$EXTERNALSYM CoInitialize} {$ENDIF}
function CoInitialize;                  external ole32 name 'CoInitialize';
{$IFDEF BCB} {$EXTERNALSYM CoUninitialize} {$ENDIF}
procedure CoUninitialize;               external ole32 name 'CoUninitialize';
{$IFDEF BCB} {$EXTERNALSYM CoGetMalloc} {$ENDIF}
function CoGetMalloc;                   external ole32 name 'CoGetMalloc';
{$IFDEF BCB} {$EXTERNALSYM CoGetCurrentProcess} {$ENDIF}
function CoGetCurrentProcess;           external ole32 name 'CoGetCurrentProcess';
{$IFDEF BCB} {$EXTERNALSYM CoRegisterMallocSpy} {$ENDIF}
function CoRegisterMallocSpy;           external ole32 name 'CoRegisterMallocSpy';
{$IFDEF BCB} {$EXTERNALSYM CoRevokeMallocSpy} {$ENDIF}
function CoRevokeMallocSpy;             external ole32 name 'CoRevokeMallocSpy';
{$IFDEF BCB} {$EXTERNALSYM CoCreateStandardMalloc} {$ENDIF}
function CoCreateStandardMalloc;        external ole32 name 'CoCreateStandardMalloc';
{$IFDEF BCB} {$EXTERNALSYM CoGetClassObject} {$ENDIF}
function CoGetClassObject;              external ole32 name 'CoGetClassObject';
{$IFDEF BCB} {$EXTERNALSYM CoRegisterClassObject} {$ENDIF}
function CoRegisterClassObject;         external ole32 name 'CoRegisterClassObject';
{$IFDEF BCB} {$EXTERNALSYM CoRevokeClassObject} {$ENDIF}
function CoRevokeClassObject;           external ole32 name 'CoRevokeClassObject';
{$IFDEF BCB} {$EXTERNALSYM CoGetMarshalSizeMax} {$ENDIF}
function CoGetMarshalSizeMax;           external ole32 name 'CoGetMarshalSizeMax';
{$IFDEF BCB} {$EXTERNALSYM CoMarshalInterface} {$ENDIF}
function CoMarshalInterface;            external ole32 name 'CoMarshalInterface';
{$IFDEF BCB} {$EXTERNALSYM CoUnmarshalInterface} {$ENDIF}
function CoUnmarshalInterface;          external ole32 name 'CoUnmarshalInterface';
{$IFDEF BCB} {$EXTERNALSYM CoMarshalHResult} {$ENDIF}
function CoMarshalHResult;              external ole32 name 'CoMarshalHResult';
{$IFDEF BCB} {$EXTERNALSYM CoUnmarshalHResult} {$ENDIF}
function CoUnmarshalHResult;            external ole32 name 'CoUnmarshalHResult';
{$IFDEF BCB} {$EXTERNALSYM CoReleaseMarshalData} {$ENDIF}
function CoReleaseMarshalData;          external ole32 name 'CoReleaseMarshalData';
{$IFDEF BCB} {$EXTERNALSYM CoDisconnectObject} {$ENDIF}
function CoDisconnectObject;            external ole32 name 'CoDisconnectObject';
{$IFDEF BCB} {$EXTERNALSYM CoLockObjectExternal} {$ENDIF}
function CoLockObjectExternal;          external ole32 name 'CoLockObjectExternal';
{$IFDEF BCB} {$EXTERNALSYM CoGetStandardMarshal} {$ENDIF}
function CoGetStandardMarshal;          external ole32 name 'CoGetStandardMarshal';
{$IFDEF BCB} {$EXTERNALSYM CoIsHandlerConnected} {$ENDIF}
function CoIsHandlerConnected;          external ole32 name 'CoIsHandlerConnected';
{$IFDEF BCB} {$EXTERNALSYM CoHasStrongExternalConnections} {$ENDIF}
function CoHasStrongExternalConnections; external ole32 name 'CoHasStrongExternalConnections';
{$IFDEF BCB} {$EXTERNALSYM CoMarshalInterThreadInterfaceInStream} {$ENDIF}
function CoMarshalInterThreadInterfaceInStream; external ole32 name 'CoMarshalInterThreadInterfaceInStream';
{$IFDEF BCB} {$EXTERNALSYM CoGetInterfaceAndReleaseStream} {$ENDIF}
function CoGetInterfaceAndReleaseStream; external ole32 name 'CoGetInterfaceAndReleaseStream';
{$IFDEF BCB} {$EXTERNALSYM CoCreateFreeThreadedMarshaler} {$ENDIF}
function CoCreateFreeThreadedMarshaler; external ole32 name 'CoCreateFreeThreadedMarshaler';
{$IFDEF BCB} {$EXTERNALSYM CoLoadLibrary} {$ENDIF}
function CoLoadLibrary;                 external ole32 name 'CoLoadLibrary';
{$IFDEF BCB} {$EXTERNALSYM CoFreeLibrary} {$ENDIF}
procedure CoFreeLibrary;                external ole32 name 'CoFreeLibrary';
{$IFDEF BCB} {$EXTERNALSYM CoFreeAllLibraries} {$ENDIF}
procedure CoFreeAllLibraries;           external ole32 name 'CoFreeAllLibraries';
{$IFDEF BCB} {$EXTERNALSYM CoFreeUnusedLibraries} {$ENDIF}
procedure CoFreeUnusedLibraries;        external ole32 name 'CoFreeUnusedLibraries';
{$IFDEF BCB} {$EXTERNALSYM CoCreateInstance} {$ENDIF}
function CoCreateInstance;              external ole32 name 'CoCreateInstance';
{$IFDEF BCB} {$EXTERNALSYM StringFromCLSID} {$ENDIF}
function StringFromCLSID;               external ole32 name 'StringFromCLSID';
{$IFDEF BCB} {$EXTERNALSYM CLSIDFromString} {$ENDIF}
function CLSIDFromString;               external ole32 name 'CLSIDFromString';
{$IFDEF BCB} {$EXTERNALSYM StringFromIID} {$ENDIF}
function StringFromIID;                 external ole32 name 'StringFromIID';
{$IFDEF BCB} {$EXTERNALSYM IIDFromString} {$ENDIF}
function IIDFromString;                 external ole32 name 'IIDFromString';
{$IFDEF BCB} {$EXTERNALSYM CoIsOle1Class} {$ENDIF}
function CoIsOle1Class;                 external ole32 name 'CoIsOle1Class';
{$IFDEF BCB} {$EXTERNALSYM ProgIDFromCLSID} {$ENDIF}
function ProgIDFromCLSID;               external ole32 name 'ProgIDFromCLSID';
{$IFDEF BCB} {$EXTERNALSYM CLSIDFromProgID} {$ENDIF}
function CLSIDFromProgID;               external ole32 name 'CLSIDFromProgID';
{$IFDEF BCB} {$EXTERNALSYM StringFromGUID2} {$ENDIF}
function StringFromGUID2;               external ole32 name 'StringFromGUID2';
{$IFDEF BCB} {$EXTERNALSYM CoCreateGuid} {$ENDIF}
function CoCreateGuid;                  external ole32 name 'CoCreateGuid';
{$IFDEF BCB} {$EXTERNALSYM CoFileTimeToDosDateTime} {$ENDIF}
function CoFileTimeToDosDateTime;       external ole32 name 'CoFileTimeToDosDateTime';
{$IFDEF BCB} {$EXTERNALSYM CoDosDateTimeToFileTime} {$ENDIF}
function CoDosDateTimeToFileTime;       external ole32 name 'CoDosDateTimeToFileTime';
{$IFDEF BCB} {$EXTERNALSYM CoFileTimeNow} {$ENDIF}
function CoFileTimeNow;                 external ole32 name 'CoFileTimeNow';
{$IFDEF BCB} {$EXTERNALSYM CoRegisterMessageFilter} {$ENDIF}
function CoRegisterMessageFilter;       external ole32 name 'CoRegisterMessageFilter';
{$IFDEF BCB} {$EXTERNALSYM CoGetTreatAsClass} {$ENDIF}
function CoGetTreatAsClass;             external ole32 name 'CoGetTreatAsClass';
{$IFDEF BCB} {$EXTERNALSYM CoTreatAsClass} {$ENDIF}
function CoTreatAsClass;                external ole32 name 'CoTreatAsClass';
{$IFDEF BCB} {$EXTERNALSYM CoTaskMemAlloc} {$ENDIF}
function CoTaskMemAlloc;                external ole32 name 'CoTaskMemAlloc';
{$IFDEF BCB} {$EXTERNALSYM CoTaskMemRealloc} {$ENDIF}
function CoTaskMemRealloc;              external ole32 name 'CoTaskMemRealloc';
{$IFDEF BCB} {$EXTERNALSYM CoTaskMemFree} {$ENDIF}
procedure CoTaskMemFree;                external ole32 name 'CoTaskMemFree';
{$IFDEF BCB} {$EXTERNALSYM CreateDataAdviseHolder} {$ENDIF}
function CreateDataAdviseHolder;        external ole32 name 'CreateDataAdviseHolder';
{$IFDEF BCB} {$EXTERNALSYM CreateDataCache} {$ENDIF}
function CreateDataCache;               external ole32 name 'CreateDataCache';
{$IFDEF BCB} {$EXTERNALSYM StgCreateDocfile} {$ENDIF}
function StgCreateDocfile;              external ole32 name 'StgCreateDocfile';
{$IFDEF BCB} {$EXTERNALSYM StgCreateDocfileOnILockBytes} {$ENDIF}
function StgCreateDocfileOnILockBytes;  external ole32 name 'StgCreateDocfileOnILockBytes';
{$IFDEF BCB} {$EXTERNALSYM StgOpenStorage} {$ENDIF}
function StgOpenStorage;                external ole32 name 'StgOpenStorage';
{$IFDEF BCB} {$EXTERNALSYM StgOpenStorageOnILockBytes} {$ENDIF}
function StgOpenStorageOnILockBytes;    external ole32 name 'StgOpenStorageOnILockBytes';
{$IFDEF BCB} {$EXTERNALSYM StgIsStorageFile} {$ENDIF}
function StgIsStorageFile;              external ole32 name 'StgIsStorageFile';
{$IFDEF BCB} {$EXTERNALSYM StgIsStorageILockBytes} {$ENDIF}
function StgIsStorageILockBytes;        external ole32 name 'StgIsStorageILockBytes';
{$IFDEF BCB} {$EXTERNALSYM StgSetTimes} {$ENDIF}
function StgSetTimes;                   external ole32 name 'StgSetTimes';
{$IFDEF BCB} {$EXTERNALSYM BindMoniker} {$ENDIF}
function BindMoniker;                   external ole32 name 'BindMoniker';
{$IFDEF BCB} {$EXTERNALSYM MkParseDisplayName} {$ENDIF}
function MkParseDisplayName;            external ole32 name 'MkParseDisplayName';
{$IFDEF BCB} {$EXTERNALSYM MonikerRelativePathTo} {$ENDIF}
function MonikerRelativePathTo;         external ole32 name 'MonikerRelativePathTo';
{$IFDEF BCB} {$EXTERNALSYM MonikerCommonPrefixWith} {$ENDIF}
function MonikerCommonPrefixWith;       external ole32 name 'MonikerCommonPrefixWith';
{$IFDEF BCB} {$EXTERNALSYM CreateBindCtx} {$ENDIF}
function CreateBindCtx;                 external ole32 name 'CreateBindCtx';
{$IFDEF BCB} {$EXTERNALSYM CreateGenericComposite} {$ENDIF}
function CreateGenericComposite;        external ole32 name 'CreateGenericComposite';
{$IFDEF BCB} {$EXTERNALSYM GetClassFile} {$ENDIF}
function GetClassFile;                  external ole32 name 'GetClassFile';
{$IFDEF BCB} {$EXTERNALSYM CreateFileMoniker} {$ENDIF}
function CreateFileMoniker;             external ole32 name 'CreateFileMoniker';
{$IFDEF BCB} {$EXTERNALSYM CreateItemMoniker} {$ENDIF}
function CreateItemMoniker;             external ole32 name 'CreateItemMoniker';
{$IFDEF BCB} {$EXTERNALSYM CreateAntiMoniker} {$ENDIF}
function CreateAntiMoniker;             external ole32 name 'CreateAntiMoniker';
{$IFDEF BCB} {$EXTERNALSYM CreatePointerMoniker} {$ENDIF}
function CreatePointerMoniker;          external ole32 name 'CreatePointerMoniker';
{$IFDEF BCB} {$EXTERNALSYM GetRunningObjectTable} {$ENDIF}
function GetRunningObjectTable;         external ole32 name 'GetRunningObjectTable';
{$IFDEF BCB} {$EXTERNALSYM OleBuildVersion} {$ENDIF}
function OleBuildVersion;               external ole32 name 'OleBuildVersion';
{$IFDEF BCB} {$EXTERNALSYM ReadClassStg} {$ENDIF}
function ReadClassStg;                  external ole32 name 'ReadClassStg';
{$IFDEF BCB} {$EXTERNALSYM WriteClassStg} {$ENDIF}
function WriteClassStg;                 external ole32 name 'WriteClassStg';
{$IFDEF BCB} {$EXTERNALSYM ReadClassStm} {$ENDIF}
function ReadClassStm;                  external ole32 name 'ReadClassStm';
{$IFDEF BCB} {$EXTERNALSYM WriteClassStm} {$ENDIF}
function WriteClassStm;                 external ole32 name 'WriteClassStm';
{$IFDEF BCB} {$EXTERNALSYM WriteFmtUserTypeStg} {$ENDIF}
function WriteFmtUserTypeStg;           external ole32 name 'WriteFmtUserTypeStg';
{$IFDEF BCB} {$EXTERNALSYM ReadFmtUserTypeStg} {$ENDIF}
function ReadFmtUserTypeStg;            external ole32 name 'ReadFmtUserTypeStg';
{$IFDEF BCB} {$EXTERNALSYM OleInitialize} {$ENDIF}
function OleInitialize;                 external ole32 name 'OleInitialize';
{$IFDEF BCB} {$EXTERNALSYM OleUninitialize} {$ENDIF}
procedure OleUninitialize;              external ole32 name 'OleUninitialize';
{$IFDEF BCB} {$EXTERNALSYM OleQueryLinkFromData} {$ENDIF}
function OleQueryLinkFromData;          external ole32 name 'OleQueryLinkFromData';
{$IFDEF BCB} {$EXTERNALSYM OleQueryCreateFromData} {$ENDIF}
function OleQueryCreateFromData;        external ole32 name 'OleQueryCreateFromData';
{$IFDEF BCB} {$EXTERNALSYM OleCreate} {$ENDIF}
function OleCreate;                     external ole32 name 'OleCreate';
{$IFDEF BCB} {$EXTERNALSYM OleCreateFromData} {$ENDIF}
function OleCreateFromData;             external ole32 name 'OleCreateFromData';
{$IFDEF BCB} {$EXTERNALSYM OleCreateLinkFromData} {$ENDIF}
function OleCreateLinkFromData;         external ole32 name 'OleCreateLinkFromData';
{$IFDEF BCB} {$EXTERNALSYM OleCreateStaticFromData} {$ENDIF}
function OleCreateStaticFromData;       external ole32 name 'OleCreateStaticFromData';
{$IFDEF BCB} {$EXTERNALSYM OleCreateLink} {$ENDIF}
function OleCreateLink;                 external ole32 name 'OleCreateLink';
{$IFDEF BCB} {$EXTERNALSYM OleCreateLinkToFile} {$ENDIF}
function OleCreateLinkToFile;           external ole32 name 'OleCreateLinkToFile';
{$IFDEF BCB} {$EXTERNALSYM OleCreateFromFile} {$ENDIF}
function OleCreateFromFile;             external ole32 name 'OleCreateFromFile';
{$IFDEF BCB} {$EXTERNALSYM OleLoad} {$ENDIF}
function OleLoad;                       external ole32 name 'OleLoad';
{$IFDEF BCB} {$EXTERNALSYM OleSave} {$ENDIF}
function OleSave;                       external ole32 name 'OleSave';
{$IFDEF BCB} {$EXTERNALSYM OleLoadFromStream} {$ENDIF}
function OleLoadFromStream;             external ole32 name 'OleLoadFromStream';
{$IFDEF BCB} {$EXTERNALSYM OleSaveToStream} {$ENDIF}
function OleSaveToStream;               external ole32 name 'OleSaveToStream';
{$IFDEF BCB} {$EXTERNALSYM OleSetContainedObject} {$ENDIF}
function OleSetContainedObject;         external ole32 name 'OleSetContainedObject';
{$IFDEF BCB} {$EXTERNALSYM OleNoteObjectVisible} {$ENDIF}
function OleNoteObjectVisible;          external ole32 name 'OleNoteObjectVisible';
{$IFDEF BCB} {$EXTERNALSYM RegisterDragDrop} {$ENDIF}
function RegisterDragDrop;              external ole32 name 'RegisterDragDrop';
{$IFDEF BCB} {$EXTERNALSYM RevokeDragDrop} {$ENDIF}
function RevokeDragDrop;                external ole32 name 'RevokeDragDrop';
{$IFDEF BCB} {$EXTERNALSYM DoDragDrop} {$ENDIF}
function DoDragDrop;                    external ole32 name 'DoDragDrop';
{$IFDEF BCB} {$EXTERNALSYM OleSetClipboard} {$ENDIF}
function OleSetClipboard;               external ole32 name 'OleSetClipboard';
{$IFDEF BCB} {$EXTERNALSYM OleGetClipboard} {$ENDIF}
function OleGetClipboard;               external ole32 name 'OleGetClipboard';
{$IFDEF BCB} {$EXTERNALSYM OleFlushClipboard} {$ENDIF}
function OleFlushClipboard ;            external ole32 name 'OleFlushClipboard';
{$IFDEF BCB} {$EXTERNALSYM OleIsCurrentClipboard} {$ENDIF}
function OleIsCurrentClipboard;         external ole32 name 'OleIsCurrentClipboard';
{$IFDEF BCB} {$EXTERNALSYM OleCreateMenuDescriptor} {$ENDIF}
function OleCreateMenuDescriptor;       external ole32 name 'OleCreateMenuDescriptor';
{$IFDEF BCB} {$EXTERNALSYM OleSetMenuDescriptor} {$ENDIF}
function OleSetMenuDescriptor;          external ole32 name 'OleSetMenuDescriptor';
{$IFDEF BCB} {$EXTERNALSYM OleDestroyMenuDescriptor} {$ENDIF}
function OleDestroyMenuDescriptor;      external ole32 name 'OleDestroyMenuDescriptor';
{$IFDEF BCB} {$EXTERNALSYM OleTranslateAccelerator} {$ENDIF}
function OleTranslateAccelerator;       external ole32 name 'OleTranslateAccelerator';
{$IFDEF BCB} {$EXTERNALSYM OleDuplicateData} {$ENDIF}
function OleDuplicateData;              external ole32 name 'OleDuplicateData';
{$IFDEF BCB} {$EXTERNALSYM OleDraw} {$ENDIF}
function OleDraw;                       external ole32 name 'OleDraw';
{$IFDEF BCB} {$EXTERNALSYM OleRun} {$ENDIF}
function OleRun;                        external ole32 name 'OleRun';
{$IFDEF BCB} {$EXTERNALSYM OleIsRunning} {$ENDIF}
function OleIsRunning;                  external ole32 name 'OleIsRunning';
{$IFDEF BCB} {$EXTERNALSYM OleLockRunning} {$ENDIF}
function OleLockRunning;                external ole32 name 'OleLockRunning';
{$IFDEF BCB} {$EXTERNALSYM ReleaseStgMedium} {$ENDIF}
procedure ReleaseStgMedium;             external ole32 name 'ReleaseStgMedium';
{$IFDEF BCB} {$EXTERNALSYM CreateOleAdviseHolder} {$ENDIF}
function CreateOleAdviseHolder;         external ole32 name 'CreateOleAdviseHolder';
{$IFDEF BCB} {$EXTERNALSYM OleCreateDefaultHandler} {$ENDIF}
function OleCreateDefaultHandler;       external ole32 name 'OleCreateDefaultHandler';
{$IFDEF BCB} {$EXTERNALSYM OleCreateEmbeddingHelper} {$ENDIF}
function OleCreateEmbeddingHelper;      external ole32 name 'OleCreateEmbeddingHelper';
{$IFDEF BCB} {$EXTERNALSYM IsAccelerator} {$ENDIF}
function IsAccelerator;                 external ole32 name 'IsAccelerator';
{$IFDEF BCB} {$EXTERNALSYM OleGetIconOfFile} {$ENDIF}
function OleGetIconOfFile;              external ole32 name 'OleGetIconOfFile';
{$IFDEF BCB} {$EXTERNALSYM OleGetIconOfClass} {$ENDIF}
function OleGetIconOfClass;             external ole32 name 'OleGetIconOfClass';
{$IFDEF BCB} {$EXTERNALSYM OleMetafilePictFromIconAndLabel} {$ENDIF}
function OleMetafilePictFromIconAndLabel; external ole32 name 'OleMetafilePictFromIconAndLabel';
{$IFDEF BCB} {$EXTERNALSYM OleRegGetUserType} {$ENDIF}
function OleRegGetUserType;             external ole32 name 'OleRegGetUserType';
{$IFDEF BCB} {$EXTERNALSYM OleRegGetMiscStatus} {$ENDIF}
function OleRegGetMiscStatus;           external ole32 name 'OleRegGetMiscStatus';
{$IFDEF BCB} {$EXTERNALSYM OleRegEnumFormatEtc} {$ENDIF}
function OleRegEnumFormatEtc;           external ole32 name 'OleRegEnumFormatEtc';
{$IFDEF BCB} {$EXTERNALSYM OleRegEnumVerbs} {$ENDIF}
function OleRegEnumVerbs;               external ole32 name 'OleRegEnumVerbs';
{$IFDEF BCB} {$EXTERNALSYM OleConvertIStorageToOLESTREAM} {$ENDIF}
function OleConvertIStorageToOLESTREAM; external ole32 name 'OleConvertIStorageToOLESTREAM';
{$IFDEF BCB} {$EXTERNALSYM OleConvertOLESTREAMToIStorage} {$ENDIF}
function OleConvertOLESTREAMToIStorage; external ole32 name 'OleConvertOLESTREAMToIStorage';
{$IFDEF BCB} {$EXTERNALSYM OleConvertIStorageToOLESTREAMEx} {$ENDIF}
function OleConvertIStorageToOLESTREAMEx; external ole32 name 'OleConvertIStorageToOLESTREAMEx';
{$IFDEF BCB} {$EXTERNALSYM OleConvertOLESTREAMToIStorageEx} {$ENDIF}
function OleConvertOLESTREAMToIStorageEx; external ole32 name 'OleConvertOLESTREAMToIStorageEx';
{$IFDEF BCB} {$EXTERNALSYM GetHGlobalFromILockBytes} {$ENDIF}
function GetHGlobalFromILockBytes;      external ole32 name 'GetHGlobalFromILockBytes';
{$IFDEF BCB} {$EXTERNALSYM CreateILockBytesOnHGlobal} {$ENDIF}
function CreateILockBytesOnHGlobal;     external ole32 name 'CreateILockBytesOnHGlobal';
{$IFDEF BCB} {$EXTERNALSYM GetHGlobalFromStream} {$ENDIF}
function GetHGlobalFromStream;          external ole32 name 'GetHGlobalFromStream';
{$IFDEF BCB} {$EXTERNALSYM CreateStreamOnHGlobal} {$ENDIF}
function CreateStreamOnHGlobal;         external ole32 name 'CreateStreamOnHGlobal';
{$IFDEF BCB} {$EXTERNALSYM OleDoAutoConvert} {$ENDIF}
function OleDoAutoConvert;              external ole32 name 'OleDoAutoConvert';
{$IFDEF BCB} {$EXTERNALSYM OleGetAutoConvert} {$ENDIF}
function OleGetAutoConvert;             external ole32 name 'OleGetAutoConvert';
{$IFDEF BCB} {$EXTERNALSYM OleSetAutoConvert} {$ENDIF}
function OleSetAutoConvert;             external ole32 name 'OleSetAutoConvert';
{$IFDEF BCB} {$EXTERNALSYM GetConvertStg} {$ENDIF}
function GetConvertStg;                 external ole32 name 'GetConvertStg';
{$IFDEF BCB} {$EXTERNALSYM SetConvertStg} {$ENDIF}
function SetConvertStg;                 external ole32 name 'SetConvertStg';

{ Externals from oleaut32.dll }

{$IFDEF BCB} {$EXTERNALSYM SysAllocString} {$ENDIF}
function SysAllocString;                external oleaut32 name 'SysAllocString';
{$IFDEF BCB} {$EXTERNALSYM SysReAllocString} {$ENDIF}
function SysReAllocString;              external oleaut32 name 'SysReAllocString';
{$IFDEF BCB} {$EXTERNALSYM SysAllocStringLen} {$ENDIF}
function SysAllocStringLen;             external oleaut32 name 'SysAllocStringLen';
{$IFDEF BCB} {$EXTERNALSYM SysReAllocStringLen} {$ENDIF}
function SysReAllocStringLen;           external oleaut32 name 'SysReAllocStringLen';
procedure SysFreeString;                external oleaut32 name 'SysFreeString';
{$IFDEF BCB} {$EXTERNALSYM SysStringLen} {$ENDIF}
function SysStringLen;                  external oleaut32 name 'SysStringLen';
{$IFDEF BCB} {$EXTERNALSYM SysStringByteLen} {$ENDIF}
function SysStringByteLen;              external oleaut32 name 'SysStringByteLen';
{$IFDEF BCB} {$EXTERNALSYM SysAllocStringByteLen} {$ENDIF}
function SysAllocStringByteLen;         external oleaut32 name 'SysAllocStringByteLen';
{$IFDEF BCB} {$EXTERNALSYM DosDateTimeToVariantTime} {$ENDIF}
function DosDateTimeToVariantTime;      external oleaut32 name 'DosDateTimeToVariantTime';
{$IFDEF BCB} {$EXTERNALSYM VariantTimeToDosDateTime} {$ENDIF}
function VariantTimeToDosDateTime;      external oleaut32 name 'VariantTimeToDosDateTime';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayAllocDescriptor} {$ENDIF}
function SafeArrayAllocDescriptor;      external oleaut32 name 'SafeArrayAllocDescriptor';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayAllocData} {$ENDIF}
function SafeArrayAllocData;            external oleaut32 name 'SafeArrayAllocData';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayCreate} {$ENDIF}
function SafeArrayCreate;               external oleaut32 name 'SafeArrayCreate';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayDestroyDescriptor} {$ENDIF}
function SafeArrayDestroyDescriptor;    external oleaut32 name 'SafeArrayDestroyDescriptor';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayDestroyData} {$ENDIF}
function SafeArrayDestroyData;          external oleaut32 name 'SafeArrayDestroyData';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayDestroy} {$ENDIF}
function SafeArrayDestroy;              external oleaut32 name 'SafeArrayDestroy';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayRedim} {$ENDIF}
function SafeArrayRedim;                external oleaut32 name 'SafeArrayRedim';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetDim} {$ENDIF}
function SafeArrayGetDim;               external oleaut32 name 'SafeArrayGetDim';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetElemsize} {$ENDIF}
function SafeArrayGetElemsize;          external oleaut32 name 'SafeArrayGetElemsize';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetUBound} {$ENDIF}
function SafeArrayGetUBound;            external oleaut32 name 'SafeArrayGetUBound';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetLBound} {$ENDIF}
function SafeArrayGetLBound;            external oleaut32 name 'SafeArrayGetLBound';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayLock} {$ENDIF}
function SafeArrayLock;                 external oleaut32 name 'SafeArrayLock';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayUnlock} {$ENDIF}
function SafeArrayUnlock;               external oleaut32 name 'SafeArrayUnlock';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayAccessData} {$ENDIF}
function SafeArrayAccessData;           external oleaut32 name 'SafeArrayAccessData';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayUnaccessData} {$ENDIF}
function SafeArrayUnaccessData;         external oleaut32 name 'SafeArrayUnaccessData';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayGetElement} {$ENDIF}
function SafeArrayGetElement;           external oleaut32 name 'SafeArrayGetElement';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayPutElement} {$ENDIF}
function SafeArrayPutElement;           external oleaut32 name 'SafeArrayPutElement';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayCopy} {$ENDIF}
function SafeArrayCopy;                 external oleaut32 name 'SafeArrayCopy';
{$IFDEF BCB} {$EXTERNALSYM SafeArrayPtrOfIndex} {$ENDIF}
function SafeArrayPtrOfIndex;           external oleaut32 name 'SafeArrayPtrOfIndex';
{$IFDEF BCB} {$EXTERNALSYM VariantInit} {$ENDIF}
procedure VariantInit;                  external oleaut32 name 'VariantInit';
{$IFDEF BCB} {$EXTERNALSYM VariantClear} {$ENDIF}
function VariantClear;                  external oleaut32 name 'VariantClear';
{$IFDEF BCB} {$EXTERNALSYM VariantCopy} {$ENDIF}
function VariantCopy;                   external oleaut32 name 'VariantCopy';
{$IFDEF BCB} {$EXTERNALSYM VariantCopyInd} {$ENDIF}
function VariantCopyInd;                external oleaut32 name 'VariantCopyInd';
{$IFDEF BCB} {$EXTERNALSYM VariantChangeType} {$ENDIF}
function VariantChangeType;             external oleaut32 name 'VariantChangeType';
{$IFDEF BCB} {$EXTERNALSYM VariantChangeTypeEx} {$ENDIF}
function VariantChangeTypeEx;           external oleaut32 name 'VariantChangeTypeEx';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromI2} {$ENDIF}
function VarUI1FromI2;                  external oleaut32 name 'VarUI1FromI2';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromI4} {$ENDIF}
function VarUI1FromI4;                  external oleaut32 name 'VarUI1FromI4';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromR4} {$ENDIF}
function VarUI1FromR4;                  external oleaut32 name 'VarUI1FromR4';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromR8} {$ENDIF}
function VarUI1FromR8;                  external oleaut32 name 'VarUI1FromR8';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromCy} {$ENDIF}
function VarUI1FromCy;                  external oleaut32 name 'VarUI1FromCy';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromDate} {$ENDIF}
function VarUI1FromDate;                external oleaut32 name 'VarUI1FromDate';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromStr} {$ENDIF}
function VarUI1FromStr;                 external oleaut32 name 'VarUI1FromStr';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromDisp} {$ENDIF}
function VarUI1FromDisp;                external oleaut32 name 'VarUI1FromDisp';
{$IFDEF BCB} {$EXTERNALSYM VarUI1FromBool} {$ENDIF}
function VarUI1FromBool;                external oleaut32 name 'VarUI1FromBool';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromUI1} {$ENDIF}
function VarI2FromUI1;                  external oleaut32 name 'VarI2FromUI1';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromI4} {$ENDIF}
function VarI2FromI4;                   external oleaut32 name 'VarI2FromI4';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromR4} {$ENDIF}
function VarI2FromR4;                   external oleaut32 name 'VarI2FromR4';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromR8} {$ENDIF}
function VarI2FromR8;                   external oleaut32 name 'VarI2FromR8';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromCy} {$ENDIF}
function VarI2FromCy;                   external oleaut32 name 'VarI2FromCy';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromDate} {$ENDIF}
function VarI2FromDate;                 external oleaut32 name 'VarI2FromDate';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromStr} {$ENDIF}
function VarI2FromStr;                  external oleaut32 name 'VarI2FromStr';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromDisp} {$ENDIF}
function VarI2FromDisp;                 external oleaut32 name 'VarI2FromDisp';
{$IFDEF BCB} {$EXTERNALSYM VarI2FromBool} {$ENDIF}
function VarI2FromBool;                 external oleaut32 name 'VarI2FromBool';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromUI1} {$ENDIF}
function VarI4FromUI1;                  external oleaut32 name 'VarI4FromUI1';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromI2} {$ENDIF}
function VarI4FromI2;                   external oleaut32 name 'VarI4FromI2';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromR4} {$ENDIF}
function VarI4FromR4;                   external oleaut32 name 'VarI4FromR4';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromR8} {$ENDIF}
function VarI4FromR8;                   external oleaut32 name 'VarI4FromR8';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromCy} {$ENDIF}
function VarI4FromCy;                   external oleaut32 name 'VarI4FromCy';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromDate} {$ENDIF}
function VarI4FromDate;                 external oleaut32 name 'VarI4FromDate';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromStr} {$ENDIF}
function VarI4FromStr;                  external oleaut32 name 'VarI4FromStr';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromDisp} {$ENDIF}
function VarI4FromDisp;                 external oleaut32 name 'VarI4FromDisp';
{$IFDEF BCB} {$EXTERNALSYM VarI4FromBool} {$ENDIF}
function VarI4FromBool;                 external oleaut32 name 'VarI4FromBool';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromUI1} {$ENDIF}
function VarR4FromUI1;                  external oleaut32 name 'VarR4FromUI1';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromI2} {$ENDIF}
function VarR4FromI2;                   external oleaut32 name 'VarR4FromI2';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromI4} {$ENDIF}
function VarR4FromI4;                   external oleaut32 name 'VarR4FromI4';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromR8} {$ENDIF}
function VarR4FromR8;                   external oleaut32 name 'VarR4FromR8';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromCy} {$ENDIF}
function VarR4FromCy;                   external oleaut32 name 'VarR4FromCy';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromDate} {$ENDIF}
function VarR4FromDate;                 external oleaut32 name 'VarR4FromDate';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromStr} {$ENDIF}
function VarR4FromStr;                  external oleaut32 name 'VarR4FromStr';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromDisp} {$ENDIF}
function VarR4FromDisp;                 external oleaut32 name 'VarR4FromDisp';
{$IFDEF BCB} {$EXTERNALSYM VarR4FromBool} {$ENDIF}
function VarR4FromBool;                 external oleaut32 name 'VarR4FromBool';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromUI1} {$ENDIF}
function VarR8FromUI1;                  external oleaut32 name 'VarR8FromUI1';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromI2} {$ENDIF}
function VarR8FromI2;                   external oleaut32 name 'VarR8FromI2';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromI4} {$ENDIF}
function VarR8FromI4;                   external oleaut32 name 'VarR8FromI4';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromR4} {$ENDIF}
function VarR8FromR4;                   external oleaut32 name 'VarR8FromR4';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromCy} {$ENDIF}
function VarR8FromCy;                   external oleaut32 name 'VarR8FromCy';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromDate} {$ENDIF}
function VarR8FromDate;                 external oleaut32 name 'VarR8FromDate';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromStr} {$ENDIF}
function VarR8FromStr;                  external oleaut32 name 'VarR8FromStr';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromDisp} {$ENDIF}
function VarR8FromDisp;                 external oleaut32 name 'VarR8FromDisp';
{$IFDEF BCB} {$EXTERNALSYM VarR8FromBool} {$ENDIF}
function VarR8FromBool;                 external oleaut32 name 'VarR8FromBool';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromUI1} {$ENDIF}
function VarDateFromUI1;                external oleaut32 name 'VarDateFromUI1';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromI2} {$ENDIF}
function VarDateFromI2;                 external oleaut32 name 'VarDateFromI2';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromI4} {$ENDIF}
function VarDateFromI4;                 external oleaut32 name 'VarDateFromI4';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromR4} {$ENDIF}
function VarDateFromR4;                 external oleaut32 name 'VarDateFromR4';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromR8} {$ENDIF}
function VarDateFromR8;                 external oleaut32 name 'VarDateFromR8';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromCy} {$ENDIF}
function VarDateFromCy;                 external oleaut32 name 'VarDateFromCy';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromStr} {$ENDIF}
function VarDateFromStr;                external oleaut32 name 'VarDateFromStr';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromDisp} {$ENDIF}
function VarDateFromDisp;               external oleaut32 name 'VarDateFromDisp';
{$IFDEF BCB} {$EXTERNALSYM VarDateFromBool} {$ENDIF}
function VarDateFromBool;               external oleaut32 name 'VarDateFromBool';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromUI1} {$ENDIF}
function VarCyFromUI1;                  external oleaut32 name 'VarCyFromUI1';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromI2} {$ENDIF}
function VarCyFromI2;                   external oleaut32 name 'VarCyFromI2';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromI4} {$ENDIF}
function VarCyFromI4;                   external oleaut32 name 'VarCyFromI4';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromR4} {$ENDIF}
function VarCyFromR4;                   external oleaut32 name 'VarCyFromR4';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromR8} {$ENDIF}
function VarCyFromR8;                   external oleaut32 name 'VarCyFromR8';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromDate} {$ENDIF}
function VarCyFromDate;                 external oleaut32 name 'VarCyFromDate';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromStr} {$ENDIF}
function VarCyFromStr;                  external oleaut32 name 'VarCyFromStr';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromDisp} {$ENDIF}
function VarCyFromDisp;                 external oleaut32 name 'VarCyFromDisp';
{$IFDEF BCB} {$EXTERNALSYM VarCyFromBool} {$ENDIF}
function VarCyFromBool;                 external oleaut32 name 'VarCyFromBool';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromUI1} {$ENDIF}
function VarBStrFromUI1;                external oleaut32 name 'VarBStrFromUI1';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromI2} {$ENDIF}
function VarBStrFromI2;                 external oleaut32 name 'VarBStrFromI2';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromI4} {$ENDIF}
function VarBStrFromI4;                 external oleaut32 name 'VarBStrFromI4';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromR4} {$ENDIF}
function VarBStrFromR4;                 external oleaut32 name 'VarBStrFromR4';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromR8} {$ENDIF}
function VarBStrFromR8;                 external oleaut32 name 'VarBStrFromR8';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromCy} {$ENDIF}
function VarBStrFromCy;                 external oleaut32 name 'VarBStrFromCy';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromDate} {$ENDIF}
function VarBStrFromDate;               external oleaut32 name 'VarBStrFromDate';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromDisp} {$ENDIF}
function VarBStrFromDisp;               external oleaut32 name 'VarBStrFromDisp';
{$IFDEF BCB} {$EXTERNALSYM VarBStrFromBool} {$ENDIF}
function VarBStrFromBool;               external oleaut32 name 'VarBStrFromBool';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromUI1} {$ENDIF}
function VarBoolFromUI1;                external oleaut32 name 'VarBoolFromUI1';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromI2} {$ENDIF}
function VarBoolFromI2;                 external oleaut32 name 'VarBoolFromI2';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromI4} {$ENDIF}
function VarBoolFromI4;                 external oleaut32 name 'VarBoolFromI4';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromR4} {$ENDIF}
function VarBoolFromR4;                 external oleaut32 name 'VarBoolFromR4';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromR8} {$ENDIF}
function VarBoolFromR8;                 external oleaut32 name 'VarBoolFromR8';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromDate} {$ENDIF}
function VarBoolFromDate;               external oleaut32 name 'VarBoolFromDate';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromCy} {$ENDIF}
function VarBoolFromCy;                 external oleaut32 name 'VarBoolFromCy';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromStr} {$ENDIF}
function VarBoolFromStr;                external oleaut32 name 'VarBoolFromStr';
{$IFDEF BCB} {$EXTERNALSYM VarBoolFromDisp} {$ENDIF}
function VarBoolFromDisp;               external oleaut32 name 'VarBoolFromDisp';
{$IFDEF BCB} {$EXTERNALSYM LHashValOfNameSys} {$ENDIF}
function LHashValOfNameSys;             external oleaut32 name 'LHashValOfNameSys';
{$IFDEF BCB} {$EXTERNALSYM LHashValOfNameSysA} {$ENDIF}
function LHashValOfNameSysA;            external oleaut32 name 'LHashValOfNameSysA';
{$IFDEF BCB} {$EXTERNALSYM LoadTypeLib} {$ENDIF}
function LoadTypeLib;                   external oleaut32 name 'LoadTypeLib';
{$IFDEF BCB} {$EXTERNALSYM LoadRegTypeLib} {$ENDIF}
function LoadRegTypeLib;                external oleaut32 name 'LoadRegTypeLib';
{$IFDEF BCB} {$EXTERNALSYM QueryPathOfRegTypeLib} {$ENDIF}
function QueryPathOfRegTypeLib;         external oleaut32 name 'QueryPathOfRegTypeLib';
{$IFDEF BCB} {$EXTERNALSYM RegisterTypeLib} {$ENDIF}
function RegisterTypeLib;               external oleaut32 name 'RegisterTypeLib';
{$IFDEF BCB} {$EXTERNALSYM CreateTypeLib} {$ENDIF}
function CreateTypeLib;                 external oleaut32 name 'CreateTypeLib';
{$IFDEF BCB} {$EXTERNALSYM DispGetParam} {$ENDIF}
function DispGetParam;                  external oleaut32 name 'DispGetParam';
{$IFDEF BCB} {$EXTERNALSYM DispGetIDsOfNames} {$ENDIF}
function DispGetIDsOfNames;             external oleaut32 name 'DispGetIDsOfNames';
{$IFDEF BCB} {$EXTERNALSYM DispInvoke} {$ENDIF}
function DispInvoke;                    external oleaut32 name 'DispInvoke';
{$IFDEF BCB} {$EXTERNALSYM CreateDispTypeInfo} {$ENDIF}
function CreateDispTypeInfo;            external oleaut32 name 'CreateDispTypeInfo';
{$IFDEF BCB} {$EXTERNALSYM CreateStdDispatch} {$ENDIF}
function CreateStdDispatch;             external oleaut32 name 'CreateStdDispatch';
{$IFDEF BCB} {$EXTERNALSYM RegisterActiveObject} {$ENDIF}
function RegisterActiveObject;          external oleaut32 name 'RegisterActiveObject';
{$IFDEF BCB} {$EXTERNALSYM RevokeActiveObject} {$ENDIF}
function RevokeActiveObject;            external oleaut32 name 'RevokeActiveObject';
{$IFDEF BCB} {$EXTERNALSYM GetActiveObject} {$ENDIF}
function GetActiveObject;               external oleaut32 name 'GetActiveObject';
{$IFDEF BCB} {$EXTERNALSYM SetErrorInfo} {$ENDIF}
function SetErrorInfo;                  external oleaut32 name 'SetErrorInfo';
{$IFDEF BCB} {$EXTERNALSYM GetErrorInfo} {$ENDIF}
function GetErrorInfo;                  external oleaut32 name 'GetErrorInfo';
{$IFDEF BCB} {$EXTERNALSYM CreateErrorInfo} {$ENDIF}
function CreateErrorInfo;               external oleaut32 name 'CreateErrorInfo';
{$IFDEF BCB} {$EXTERNALSYM OaBuildVersion} {$ENDIF}
function OaBuildVersion;                external oleaut32 name 'OaBuildVersion';

{ Helper functions }

function Succeeded(Res: HResult): Boolean;
begin
  Result := Res >= 0;
end;

function Failed(Res: HResult): Boolean;
begin
  Result := Res < 0;
end;

function ResultCode(Res: HResult): Integer;
begin
  Result := Res and $0000FFFF;
end;

function ResultFacility(Res: HResult): Integer;
begin
  Result := (Res shr 16) and $00001FFF;
end;

function ResultSeverity(Res: HResult): Integer;
begin
  Result := Res shr 31;
end;

{$IFDEF BCB} {$EXTERNALSYM MakeResult} {$ENDIF}
function MakeResult(Severity, Facility, Code: Integer): HResult;
begin
  Result := (Severity shl 31) or (Facility shl 16) or Code;
end;

{$IFDEF BCB} {$EXTERNALSYM LHashValOfName} {$ENDIF}
function LHashValOfName(lcid: TLCID; szName: POleStr): Longint;
begin
  Result := LHashValOfNameSys(SYS_WIN32, lcid, szName);
end;

{$IFDEF BCB} {$EXTERNALSYM WHashValOfLHashVal} {$ENDIF}
function WHashValOfLHashVal(lhashval: Longint): Word;
begin
  Result := lhashval and $0000FFFF;
end;

{$IFDEF BCB} {$EXTERNALSYM IsHashValCompatible} {$ENDIF}
function IsHashValCompatible(lhashval1, lhashval2: Longint): Boolean;
begin
  Result := lhashval1 and $00FF0000 = lhashval2 and $00FF0000;
end;

end.
