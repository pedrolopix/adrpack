//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("MMDemo32.res");
USEFORMNS("Unit1.pas", Unit1, MainForm);
USEFORMNS("Unit1.pas", Unit1, Options);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TMainForm), &MainForm);
                 Application->CreateForm(__classid(TOptions), &Options);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
