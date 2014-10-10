//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop
USERES("mxProtector_c5.res");
USEPACKAGE("vcl50.bpi");
USEPACKAGE("vclx50.bpi");
USEUNIT("mxProtector.pas");
USEFORMNS("mxProtectorAbout.pas", Mxprotectorabout, frm_AboutBox);
USEUNIT("mxProtectorReg.pas");
USERES("mxProtectorReg.dcr");
//---------------------------------------------------------------------------
#pragma package(smart_init)
//---------------------------------------------------------------------------

//   Package source.
//---------------------------------------------------------------------------

#pragma argsused
int WINAPI DllEntryPoint(HINSTANCE hinst, unsigned long reason, void*)
{
return 1;
}
//---------------------------------------------------------------------------
