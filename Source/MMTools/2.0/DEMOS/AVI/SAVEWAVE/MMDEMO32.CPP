//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("MMDemo32.res");
USEFORMNS("Unit1.pas", Unit1, SaveForm);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TSaveForm), &SaveForm);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
