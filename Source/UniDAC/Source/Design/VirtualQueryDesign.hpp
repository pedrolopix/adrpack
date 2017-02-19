// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'VirtualQueryDesign.pas' rev: 6.00

#ifndef VirtualQueryDesignHPP
#define VirtualQueryDesignHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <VirtualQuery.hpp>	// Pascal unit
#include <DADesign.hpp>	// Pascal unit
#include <CRDesign.hpp>	// Pascal unit
#include <CRTypes.hpp>	// Pascal unit
#include <DesignEditors.hpp>	// Pascal unit
#include <DesignIntf.hpp>	// Pascal unit
#include <DB.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Virtualquerydesign
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TVirtualQueryEditor;
class PASCALIMPLEMENTATION TVirtualQueryEditor : public Dadesign::TDAComponentEditor 
{
	typedef Dadesign::TDAComponentEditor inherited;
	
protected:
	virtual void __fastcall InitVerbs(void);
public:
	#pragma option push -w-inl
	/* TDAComponentEditor.Create */ inline __fastcall virtual TVirtualQueryEditor(Classes::TComponent* AComponent, Designintf::_di_IDesigner ADesigner) : Dadesign::TDAComponentEditor(AComponent, ADesigner) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TVirtualQueryEditor(void) { }
	#pragma option pop
	
};


class DELPHICLASS TSourceDataSetProperty;
class PASCALIMPLEMENTATION TSourceDataSetProperty : public Designeditors::TComponentProperty 
{
	typedef Designeditors::TComponentProperty inherited;
	
private:
	Classes::TGetStrProc FCheckProc;
	Virtualquery::TCustomVirtualQuery* FQuery;
	void __fastcall CheckComponent(const AnsiString Value);
	
public:
	virtual void __fastcall GetValues(Classes::TGetStrProc Proc);
public:
	#pragma option push -w-inl
	/* TPropertyEditor.Create */ inline __fastcall virtual TSourceDataSetProperty(const Designintf::_di_IDesigner ADesigner, int APropCount) : Designeditors::TComponentProperty(ADesigner, APropCount) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TPropertyEditor.Destroy */ inline __fastcall virtual ~TSourceDataSetProperty(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------
extern PACKAGE void __fastcall Register(void);

}	/* namespace Virtualquerydesign */
using namespace Virtualquerydesign;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// VirtualQueryDesign
