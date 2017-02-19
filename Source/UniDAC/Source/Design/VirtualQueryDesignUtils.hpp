// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'VirtualQueryDesignUtils.pas' rev: 6.00

#ifndef VirtualQueryDesignUtilsHPP
#define VirtualQueryDesignUtilsHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <DADesignUtils.hpp>	// Pascal unit
#include <DBAccess.hpp>	// Pascal unit
#include <CRDataTypeMap.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Virtualquerydesignutils
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TVirtualDesignUtils;
class PASCALIMPLEMENTATION TVirtualDesignUtils : public Dadesignutils::TDADesignUtils 
{
	typedef Dadesignutils::TDADesignUtils inherited;
	
public:
	/* virtual class method */ virtual AnsiString __fastcall GetProjectName(TMetaClass* vmt);
	/* virtual class method */ virtual TMetaClass* __fastcall GetConverterManagerClass(TMetaClass* vmt);
public:
	#pragma option push -w-inl
	/* TObject.Create */ inline __fastcall TVirtualDesignUtils(void) : Dadesignutils::TDADesignUtils() { }
	#pragma option pop
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TVirtualDesignUtils(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Virtualquerydesignutils */
using namespace Virtualquerydesignutils;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// VirtualQueryDesignUtils
