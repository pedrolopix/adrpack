//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("MMDemo32.res");
USEFORMNS("Unit1.pas", Unit1, MainForm);
USEFORMNS("Unit2.pas", Unit2, PreferencesForm);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TMainForm), &MainForm);
                 Application->CreateForm(__classid(TPreferencesForm), &PreferencesForm);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
