//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("MMDemo32.res");
USEFORMNS("Unit1.pas", Unit1, Form1);
USEFORMNS("Unit2.pas", Unit2, FmtDialog);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TForm1), &Form1);
                 Application->CreateForm(__classid(TFmtDialog), &FmtDialog);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
