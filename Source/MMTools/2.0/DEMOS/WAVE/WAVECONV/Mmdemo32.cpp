//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("Mmdemo32.res");
USEFORMNS("Unit1.pas", Unit1, MainForm);
USEFORMNS("Unit2.pas", Unit2, FmtDialog);
USEFORMNS("Unit3.pas", Unit3, CvtProgress);
USEFORMNS("Unit4.pas", Unit4, SaveProgress);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TMainForm), &MainForm);
                 Application->CreateForm(__classid(TFmtDialog), &FmtDialog);
                 Application->CreateForm(__classid(TCvtProgress), &CvtProgress);
                 Application->CreateForm(__classid(TSaveProgress), &SaveProgress);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
