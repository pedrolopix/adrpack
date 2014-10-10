//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("MMdemo32.res");
USEFORMNS("CDConfig.pas", Cdconfig, ConfigDlg);
USEFORMNS("CDCopy.pas", Cdcopy, CopyDlg);
USEFORMNS("CDISRC.pas", Cdisrc, CDISRCDlg);
USEFORMNS("CDMain.pas", Cdmain, CDMainForm);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TCDMainForm), &CDMainForm);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
