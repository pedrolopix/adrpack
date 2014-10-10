//---------------------------------------------------------------------------
#ifndef Unit1H
#define Unit1H
//---------------------------------------------------------------------------
#include <Classes.hpp>
#include <Controls.hpp>
#include <StdCtrls.hpp>
#include <Forms.hpp>
#include "MMACMDlg.hpp"
#include "MMDSPObj.hpp"
#include "MMObj.hpp"
#include "MMWave.hpp"
#include "MMACMSup.hpp"
#include "MMWavIn.hpp"
#include "MMWavOut.hpp"
#include "MMDIBCv.hpp"
#include "MMLevel.hpp"
#include "MMRingBf.hpp"
#include "MMConect.hpp"

//---------------------------------------------------------------------------
class TForm1 : public TForm
{
__published:	// IDE-managed Components
    TButton *btnStartRec;
    TButton *btnStopRec;
    TButton *btnStartPlay;
    TMMWaveIn *WaveIn1;
    TMMWaveOut *WaveOut1;
    TCheckBox *CheckBoxUseMP3;
    TButton *btnStopPlay;
        void __fastcall btnStartRecClick(TObject *Sender);
        void __fastcall btnStopRecClick(TObject *Sender);
    void __fastcall WaveIn1BufferReady(TObject *Sender,
          PWaveHdr lpWaveHdr);
    void __fastcall WaveOut1BufferLoad(TObject *Sender,
          PWaveHdr lpWaveHdr, bool &MoreBuffers);
    void __fastcall btnStartPlayClick(TObject *Sender);
    void __fastcall btnStopPlayClick(TObject *Sender);
    
private:	// User declarations
public:		// User declarations
        __fastcall TForm1(TComponent* Owner);

};
//---------------------------------------------------------------------------
extern PACKAGE TForm1 *Form1;
//---------------------------------------------------------------------------
#endif
