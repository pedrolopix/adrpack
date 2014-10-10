//---------------------------------------------------------------------------
#ifndef Unit1H
#define Unit1H
//---------------------------------------------------------------------------
#include <vcl\Classes.hpp>
#include <vcl\Controls.hpp>
#include <vcl\StdCtrls.hpp>
#include <vcl\Forms.hpp>
#include <vcl\ExtCtrls.hpp>
#include "MMLEDS.hpp"
#include "MMObj.hpp"
#include "MMSpectr.hpp"
#include "MMDIBCv.hpp"
#include "MMLevel.hpp"
#include "MMSwitch.hpp"
#include "MMWavIn.hpp"
#include "MMDSPObj.hpp"
#include "MMConect.hpp"
#include "MMDesign.hpp"
#include "MMHook.hpp"
//---------------------------------------------------------------------------
class TForm1 : public TForm
{
__published:	// IDE-managed Components
	TPanel *Panel1;
	TMMLED *MMLED1;
	TLabel *Label27;
	TMMLED *MMLED2;
	TLabel *Label28;
	TMMSpectrum *MMSpectrum2;
	TLabel *Label36;
	TLabel *lblPeak;
	TMMLED *MMLED3;
	TLabel *Label37;
	TMMLED *MMLED4;
	TLabel *Label38;
	TMMSpectrum *MMSpectrum1;
	TMMLevel *MMLevel1;
	TMMLevel *MMLevel2;
	TCheckBox *ckBFrames;
	TGroupBox *GroupBox1;
	TLabel *Kind;
	TLabel *Label1;
	TLabel *Label2;
	TLabel *Label3;
	TLabel *Label4;
	TLabel *Label5;
	TLabel *Label6;
	TLabel *Label7;
	TLabel *Label8;
	TLabel *Label9;
	TLabel *Label10;
	TLabel *Label11;
	TLabel *Label12;
	TLabel *Label13;
	TLabel *Label14;
	TLabel *Label15;
	TLabel *Label16;
	TLabel *Label17;
	TLabel *Label18;
	TLabel *Label19;
	TLabel *Label20;
	TLabel *Label21;
	TLabel *Label22;
	TLabel *Label23;
	TLabel *Label24;
	TLabel *Label25;
	TLabel *Label29;
	TLabel *Label30;
	TLabel *Label31;
	TLabel *Label32;
	TLabel *Label34;
	TLabel *Label35;
	TLabel *Label26;
	TLabel *Label33;
	TLabel *Label39;
	TLabel *Label40;
	TMMSwitch *MMSwitch1;
	TCheckBox *ckBDrawScale;
	TMMLEDSpin *MMLEDSpin1;
	TCheckBox *ckBDrawDoted;
	TMMSwitch *MMSwitch3;
	TCheckBox *ckBLogFreq;
	TCheckBox *ckBLogAmp;
	TMMSwitch *MMSwitch2;
	TMMSwitch *MMSwitch4;
	TMMLEDSpin *MMLEDSpin2;
	TMMLEDSpin *MMLEDSpin3;
	TMMLEDSpin *MMLEDSpin4;
	TMMLEDSpin *MMLEDSpin5;
	TCheckBox *ckBShowPeak;
	TMMLEDSpin *MMLEDSpin6;
	TMMLEDSpin *MMLEDSpin7;
	TCheckBox *ckBDrawInactive;
	TButton *StartButton;
	TButton *StopButton;
	TButton *ExitButton;
	TCheckBox *ckBGrid;
	TMMLEDSpin *MMLEDSpin8;
	TCheckBox *ckBLevels;
	TCheckBox *ckBPeak;
	TMMWaveIn *MMWaveIn1;
	TTimer *Timer1;
	TMMConnector *MMConnector1;
	TMMDesigner *MMDesigner1;
	void __fastcall StartButtonClick(TObject *Sender);
	void __fastcall StopButtonClick(TObject *Sender);
	void __fastcall ExitButtonClick(TObject *Sender);
	void __fastcall ckBLogFreqClick(TObject *Sender);
	void __fastcall ckBLogAmpClick(TObject *Sender);
	void __fastcall MMSwitch1Change(TObject *Sender);
	void __fastcall MMLEDSpin2UpClick(TObject *Sender);
	void __fastcall MMLEDSpin2DownClick(TObject *Sender);
	void __fastcall MMSwitch2Change(TObject *Sender);
	
	void __fastcall MMSwitch3Change(TObject *Sender);
	void __fastcall MMLEDSpin1Change(TObject *Sender);
	
	void __fastcall ckBDrawScaleClick(TObject *Sender);
	void __fastcall MMLEDSpin3UpClick(TObject *Sender);
	void __fastcall MMLEDSpin3DownClick(TObject *Sender);
	void __fastcall FormCreate(TObject *Sender);
	void __fastcall FormClose(TObject *Sender, TCloseAction &Action);
	void __fastcall MMConnector1Trigger(TObject *Sender);
	void __fastcall Timer1Timer(TObject *Sender);
	void __fastcall MMSpectrum1PcmOverflow(TObject *Sender);
	void __fastcall MMSpectrum1GainOverflow(TObject *Sender);
	void __fastcall ckBGridClick(TObject *Sender);
	void __fastcall MMSwitch4Change(TObject *Sender);
	void __fastcall MMLEDSpin4Change(TObject *Sender);
	void __fastcall MMLEDSpin8Change(TObject *Sender);
	void __fastcall MMLEDSpin5Change(TObject *Sender);
	void __fastcall ckBShowPeakClick(TObject *Sender);
	void __fastcall MMLEDSpin6UpClick(TObject *Sender);
	void __fastcall MMLEDSpin6DownClick(TObject *Sender);
	void __fastcall MMLEDSpin7Change(TObject *Sender);
	void __fastcall ckBDrawDotedClick(TObject *Sender);
	void __fastcall ckBDrawInactiveClick(TObject *Sender);
	void __fastcall ckBLevelsClick(TObject *Sender);
	
        
private:	// User declarations
public:		// User declarations
    Long OldRefreshCount;
    Boolean OverFlow;
	__fastcall TForm1(TComponent* Owner);
};
//---------------------------------------------------------------------------
extern TForm1 *Form1;
//---------------------------------------------------------------------------
#endif
