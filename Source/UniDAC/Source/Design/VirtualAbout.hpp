// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'VirtualAbout.pas' rev: 6.00

#ifndef VirtualAboutHPP
#define VirtualAboutHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <SysUtils.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <HelpUtils.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <Buttons.hpp>	// Pascal unit
#include <StdCtrls.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Virtualabout
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TVirtualDacAboutForm;
class PASCALIMPLEMENTATION TVirtualDacAboutForm : public Forms::TForm 
{
	typedef Forms::TForm inherited;
	
__published:
	Stdctrls::TButton* OKBtn;
	Extctrls::TImage* Image1;
	Stdctrls::TLabel* Label1;
	Stdctrls::TLabel* Label2;
	Stdctrls::TLabel* lbVersion;
	Stdctrls::TLabel* lbIDE;
	Stdctrls::TLabel* Label3;
	Stdctrls::TLabel* Label5;
	Stdctrls::TLabel* Label6;
	Stdctrls::TLabel* lbMail;
	Stdctrls::TLabel* lbWeb;
	Stdctrls::TLabel* Label4;
	Extctrls::TBevel* Bevel1;
	Stdctrls::TLabel* Label8;
	Stdctrls::TLabel* lblDBMonitorVer;
	Stdctrls::TLabel* lbForum;
	Stdctrls::TLabel* Label10;
	Stdctrls::TLabel* lbEdition;
	Extctrls::TBevel* Bevel2;
	void __fastcall FormShow(System::TObject* Sender);
	void __fastcall lbWebClick(System::TObject* Sender);
	void __fastcall lbMailClick(System::TObject* Sender);
	void __fastcall lbWebMouseMove(System::TObject* Sender, Classes::TShiftState Shift, int X, int Y);
	void __fastcall lbMailMouseMove(System::TObject* Sender, Classes::TShiftState Shift, int X, int Y);
	void __fastcall FormMouseMove(System::TObject* Sender, Classes::TShiftState Shift, int X, int Y);
	void __fastcall lbForumClick(System::TObject* Sender);
	void __fastcall lbForumMouseMove(System::TObject* Sender, Classes::TShiftState Shift, int X, int Y);
public:
	#pragma option push -w-inl
	/* TCustomForm.Create */ inline __fastcall virtual TVirtualDacAboutForm(Classes::TComponent* AOwner) : Forms::TForm(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TCustomForm.CreateNew */ inline __fastcall virtual TVirtualDacAboutForm(Classes::TComponent* AOwner, int Dummy) : Forms::TForm(AOwner, Dummy) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TCustomForm.Destroy */ inline __fastcall virtual ~TVirtualDacAboutForm(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TVirtualDacAboutForm(HWND ParentWindow) : Forms::TForm(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------
extern PACKAGE void __fastcall ShowAbout(void);

}	/* namespace Virtualabout */
using namespace Virtualabout;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// VirtualAbout
