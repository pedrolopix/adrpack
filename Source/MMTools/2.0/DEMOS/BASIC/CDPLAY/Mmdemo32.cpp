//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("Mmdemo32.res");
USEFORMNS("Main.pas", Main, MainForm);
USEFORMNS("Preferc.pas", Preferc, Preferences);
USEFORMNS("Settings.pas", Settings, PlaySettings);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TMainForm), &MainForm);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
