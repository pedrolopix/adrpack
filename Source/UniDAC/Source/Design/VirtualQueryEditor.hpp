// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'VirtualQueryEditor.pas' rev: 6.00

#ifndef VirtualQueryEditorHPP
#define VirtualQueryEditorHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <CREditor.hpp>	// Pascal unit
#include <CRFrame.hpp>	// Pascal unit
#include <CRColFrame.hpp>	// Pascal unit
#include <DAQueryEditor.hpp>	// Pascal unit
#include <DAUpdateSQLFrame.hpp>	// Pascal unit
#include <DASQLGeneratorFrame.hpp>	// Pascal unit
#include <DAMacrosFrame.hpp>	// Pascal unit
#include <DAParamsFrame.hpp>	// Pascal unit
#include <DASQLFrame.hpp>	// Pascal unit
#include <DASQLComponentEditor.hpp>	// Pascal unit
#include <CRTabEditor.hpp>	// Pascal unit
#include <DBAccess.hpp>	// Pascal unit
#include <CRAccess.hpp>	// Pascal unit
#include <DBCtrls.hpp>	// Pascal unit
#include <DB.hpp>	// Pascal unit
#include <Buttons.hpp>	// Pascal unit
#include <ComCtrls.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <StdCtrls.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Virtualqueryeditor
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TVirtualSQLGeneratorFrame;
class PASCALIMPLEMENTATION TVirtualSQLGeneratorFrame : public Dasqlgeneratorframe::TDASQLGeneratorFrame 
{
	typedef Dasqlgeneratorframe::TDASQLGeneratorFrame inherited;
	
protected:
	virtual AnsiString __fastcall GenerateSQLforUpdTable(Craccess::TCRTableInfo* TableInfo, const Craccess::TKeyAndDataFields &KeyAndDataFields, const Dbaccess::TStatementType StatementType, const bool ModifiedFieldsOnly);
	
public:
	__fastcall virtual TVirtualSQLGeneratorFrame(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TScrollingWinControl.Destroy */ inline __fastcall virtual ~TVirtualSQLGeneratorFrame(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TVirtualSQLGeneratorFrame(HWND ParentWindow) : Dasqlgeneratorframe::TDASQLGeneratorFrame(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TVirtualUpdateSQLFrame;
class PASCALIMPLEMENTATION TVirtualUpdateSQLFrame : public Daupdatesqlframe::TDAUpdateSQLFrame 
{
	typedef Daupdatesqlframe::TDAUpdateSQLFrame inherited;
	
protected:
	virtual void __fastcall DoActivate(void);
public:
	#pragma option push -w-inl
	/* TDASQLFrame.Create */ inline __fastcall virtual TVirtualUpdateSQLFrame(Classes::TComponent* Owner) : Daupdatesqlframe::TDAUpdateSQLFrame(Owner) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TScrollingWinControl.Destroy */ inline __fastcall virtual ~TVirtualUpdateSQLFrame(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TVirtualUpdateSQLFrame(HWND ParentWindow) : Daupdatesqlframe::TDAUpdateSQLFrame(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TVirtualParamsFrame;
class PASCALIMPLEMENTATION TVirtualParamsFrame : public Daparamsframe::TDAParamsFrame 
{
	typedef Daparamsframe::TDAParamsFrame inherited;
	
public:
	__fastcall virtual TVirtualParamsFrame(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TScrollingWinControl.Destroy */ inline __fastcall virtual ~TVirtualParamsFrame(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TVirtualParamsFrame(HWND ParentWindow) : Daparamsframe::TDAParamsFrame(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TVirtualQueryEditorForm;
class PASCALIMPLEMENTATION TVirtualQueryEditorForm : public Daqueryeditor::TDAQueryEditorForm 
{
	typedef Daqueryeditor::TDAQueryEditorForm inherited;
	
protected:
	virtual void __fastcall DoInit(void);
	
public:
	__property Query ;
public:
	#pragma option push -w-inl
	/* TCRTabEditorForm.Create */ inline __fastcall virtual TVirtualQueryEditorForm(Classes::TComponent* Owner, TMetaClass* CRDesignUtilsClass) : Daqueryeditor::TDAQueryEditorForm(Owner, CRDesignUtilsClass) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TCustomForm.CreateNew */ inline __fastcall virtual TVirtualQueryEditorForm(Classes::TComponent* AOwner, int Dummy) : Daqueryeditor::TDAQueryEditorForm(AOwner, Dummy) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TCustomForm.Destroy */ inline __fastcall virtual ~TVirtualQueryEditorForm(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TVirtualQueryEditorForm(HWND ParentWindow) : Daqueryeditor::TDAQueryEditorForm(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Virtualqueryeditor */
using namespace Virtualqueryeditor;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// VirtualQueryEditor
