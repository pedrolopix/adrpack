//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("Mmdemo32.res");
USEUNIT("SortThds.pas");
USEFORMNS("ThSort.pas", Thsort, ThreadSortForm);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TThreadSortForm), &ThreadSortForm);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
