//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("MMdemo32.res");
USEFORMNS("CDMain.pas", Cdmain, CDMainForm);
USEFORMNS("CDCopy.pas", Cdcopy, CopyDlg);
USEFORMNS("CDDB.pas", Cddb, CDDBDlg);
USEFORMNS("CDDBPro.pas", Cddbpro, CDDBProgress);
USEFORMNS("CDDBSel.pas", Cddbsel, CDDBSelectDlg);
USEFORMNS("CDISRC.pas", Cdisrc, CDISRCDlg);
USEFORMNS("CDConfig.pas", Cdconfig, ConfigDlg);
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
