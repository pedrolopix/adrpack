//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("mmtools_c4.res");
USEUNIT("MMTools.pas");
USEPACKAGE("vcl40.bpi");
USEPACKAGE("vclx40.bpi");
//---------------------------------------------------------------------------
#pragma package(smart_init)
//---------------------------------------------------------------------------
//   Package-Quelle.
//---------------------------------------------------------------------------
int WINAPI DllEntryPoint(HINSTANCE hinst, unsigned long reason, void*)
{
    return 1;
}
//---------------------------------------------------------------------------
