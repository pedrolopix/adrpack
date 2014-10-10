//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("Mmtools_C3.res");
USEPACKAGE("vcl35.bpi");
USEPACKAGE("VCLX35.bpi");
USEUNIT("MMTools.pas");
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
