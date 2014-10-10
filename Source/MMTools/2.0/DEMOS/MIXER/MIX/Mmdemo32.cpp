//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("Mmdemo32.res");
USEFORMNS("fmAdd.pas", Fmadd, AddPropsForm);
USEFORMNS("fmMain.pas", Fmmain, MainForm);
USEFORMNS("fmProps.pas", Fmprops, PropertiesForm);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TAddPropsForm), &AddPropsForm);
                 Application->CreateForm(__classid(TMainForm), &MainForm);
                 Application->CreateForm(__classid(TPropertiesForm), &PropertiesForm);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
