//---------------------------------------------------------------------------
#include <vcl.h>
#include <stdio.h>
#include <stdlib.h>
#pragma hdrstop

#include "Unit1.h"
#include "MMSystem.h"
#include "windowsx.h"
//---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma link "MMACMDlg"
#pragma link "MMDSPObj"
#pragma link "MMObj"
#pragma link "MMWave"
#pragma link "MMPCMSup"
#pragma link "MMWavIn"
#pragma link "MMWavOut"
#pragma link "MMDIBCv"
#pragma link "MMLevel"
#pragma link "MMRingBf"
#pragma link "MMConect"
#pragma resource "*.dfm"

TForm1 *Form1;

PACMConvert FPACMConvert;
char* FDstBuffer;
char* FSrcBuffer;


PWAVEFORMATEX pWaveFormatPCM, pWaveFormatMP3;

FILE
 *FTemp;


//---------------------------------------------------------------------------
__fastcall TForm1::TForm1(TComponent* Owner): TForm(Owner)
{
}

//---------------------------------------------------------------------------
void __fastcall TForm1::btnStartRecClick(TObject *Sender)
{
 // Open Destination Buffer
 FTemp=fopen("c:\\TEMP.WAK", "wb");


 pWaveFormatPCM=(PWAVEFORMATEX)GlobalAllocPtr(GPTR, sizeof(WAVEFORMATEX));

 pWaveFormatPCM->wFormatTag=1;
 pWaveFormatPCM->nChannels=1;
 pWaveFormatPCM->nSamplesPerSec=22050;
 pWaveFormatPCM->nAvgBytesPerSec=44100;
 pWaveFormatPCM->nBlockAlign=2;
 pWaveFormatPCM->wBitsPerSample=16;
 pWaveFormatPCM->cbSize=0;

 if (CheckBoxUseMP3->Checked)
  {
   // Prepare conversion Instance only if MP3 compression is selected
   pWaveFormatMP3=(PWAVEFORMATEX)GlobalAllocPtr(GPTR, sizeof(WAVEFORMATEX)+12);

   pWaveFormatMP3->wFormatTag=85;
   pWaveFormatMP3->nChannels=1;
   pWaveFormatMP3->nSamplesPerSec=22050;
   pWaveFormatMP3->nAvgBytesPerSec=4000;
   pWaveFormatMP3->nBlockAlign=1;
   pWaveFormatMP3->wBitsPerSample=0;
   pWaveFormatMP3->cbSize=12;
   ((byte*)pWaveFormatMP3)[18]=0x01;
   ((byte*)pWaveFormatMP3)[19]=0x00;
   ((byte*)pWaveFormatMP3)[20]=0x02;
   ((byte*)pWaveFormatMP3)[21]=0x00;
   ((byte*)pWaveFormatMP3)[22]=0x00;
   ((byte*)pWaveFormatMP3)[23]=0x00;
   ((byte*)pWaveFormatMP3)[24]=0x68;
   ((byte*)pWaveFormatMP3)[25]=0x00;
   ((byte*)pWaveFormatMP3)[26]=0x01;
   ((byte*)pWaveFormatMP3)[27]=0x00;
   ((byte*)pWaveFormatMP3)[28]=0x71;
   ((byte*)pWaveFormatMP3)[29]=0x05;

    // alloc a buffer for conversion
    FSrcBuffer = (char*)GlobalAllocPtr(GPTR, 4096);

    // setup our conversion instance from PCM to MP3
    FPACMConvert = acmBeginConvert(pWaveFormatPCM, pWaveFormatMP3, FSrcBuffer,4096,True);
    if (FPACMConvert == NULL)
          throw Exception("Unable to convert to destination format");

    // The destination buffer is allocated from acmBeginConvert
    FDstBuffer = FPACMConvert->lpDstBuffer;
  }


 btnStartRec->Enabled   = False;
 btnStopRec->Enabled    = True;
 CheckBoxUseMP3->Enabled   = False;

 WaveIn1->Start();

}
//---------------------------------------------------------------------------
void __fastcall TForm1::btnStopRecClick(TObject *Sender)
{
 fclose(FTemp);

 WaveIn1->Stop();
 WaveIn1->Close();

 GlobalFreePtr (pWaveFormatPCM);

 if (CheckBoxUseMP3->Checked)
  {
   acmDoneConvert(FPACMConvert);
   GlobalFreePtr(FSrcBuffer);

   GlobalFreePtr (pWaveFormatMP3);
  }

 btnStartRec->Enabled   = True;
 btnStopRec->Enabled    = False;
 CheckBoxUseMP3->Enabled   = True;
}

//---------------------------------------------------------------------------
void __fastcall TForm1::WaveIn1BufferReady(TObject *Sender,
      PWaveHdr lpWaveHdr)
{

   if (CheckBoxUseMP3->Checked)
    {
     // Convert and write MP3 buffer

     // copy PCM buffer to source conversion buffer
     CopyMemory(FSrcBuffer,lpWaveHdr->lpData, lpWaveHdr->dwBytesRecorded);

     // do the conversion
     unsigned long nConvert = acmDoConvert(FPACMConvert, lpWaveHdr->dwBytesRecorded);

     if (nConvert > 0)
      {
       // Write MP3 Data
       fwrite(FDstBuffer,1, nConvert, FTemp);

       // BUGBUG: update the bytes you have read from the conversion buffer
       FPACMConvert->dwBytesRead = nConvert;
      }
    }
   else
    {
     // Write PCM Data
     fwrite(lpWaveHdr->lpData,1, lpWaveHdr->dwBytesRecorded, FTemp);
    }
}
//---------------------------------------------------------------------------

void __fastcall TForm1::WaveOut1BufferLoad(TObject *Sender,
      PWaveHdr lpWaveHdr, bool &MoreBuffers)
{
 int c;
 unsigned long n,nBytes;


 if (CheckBoxUseMP3->Checked)
 {

   nBytes = lpWaveHdr->dwBufferLength;
   while (nBytes > 0)
   {
       n = (FPACMConvert->dwBytesConverted-FPACMConvert->dwBytesRead);
       if (n > 0)
       {
           if (n > nBytes) n = nBytes;
           CopyMemory(lpWaveHdr->lpData, FDstBuffer,n);
           FPACMConvert->dwBytesRead -= n;
           lpWaveHdr->dwBytesRecorded += n;
           nBytes -= n;
           if (nBytes = 0) break;
       }

       // read MP3 Data
       n = fread(FSrcBuffer,1, FPACMConvert->dwSrcBufferSize, FTemp);
       if (n > 0)
       {
          n = acmDoConvert(FPACMConvert, n);
       }
       else
       {
          break;
       }
   }

   if (lpWaveHdr->dwBytesRecorded < lpWaveHdr->dwBufferLength)
   {
      // we need at least 4 bytes in the buffer
      if (lpWaveHdr->dwBytesRecorded < 4)
      {
        for (int c=0; c<4; c++)
             lpWaveHdr->lpData[c]=0;
        lpWaveHdr->dwBytesRecorded = 4;
      }
      MoreBuffers=false;
   }
 }
 else
 {
   // read PCM Data
   n = fread(lpWaveHdr->lpData,1, lpWaveHdr->dwBufferLength, FTemp);
   if (n < lpWaveHdr->dwBufferLength)
   {
      // we need at least 4 bytes in the buffer
      if (n < 4)
      {
        for (int c=0; c<4; c++)
             lpWaveHdr->lpData[c]=0;
        n = 4;
      }
      MoreBuffers=false;
   }
   else
   {
    MoreBuffers=true;
   }
   lpWaveHdr->dwBytesRecorded = n;
 }
 return;
}

//---------------------------------------------------------------------------
void __fastcall TForm1::btnStartPlayClick(TObject *Sender)
{
 // Open Destination Buffer
 FTemp=fopen("c:\\TEMP.WAK", "rb");


 pWaveFormatPCM=(PWAVEFORMATEX)GlobalAllocPtr(GPTR, sizeof(WAVEFORMATEX));

 pWaveFormatPCM->wFormatTag=1;
 pWaveFormatPCM->nChannels=1;
 pWaveFormatPCM->nSamplesPerSec=22050;
 pWaveFormatPCM->nAvgBytesPerSec=44100;
 pWaveFormatPCM->nBlockAlign=2;
 pWaveFormatPCM->wBitsPerSample=16;
 pWaveFormatPCM->cbSize=0;

 if (CheckBoxUseMP3->Checked)
  {
   // Prepare conversion Instance only if MP3 compression is selected

   pWaveFormatMP3=(PWAVEFORMATEX)GlobalAllocPtr(GPTR, sizeof(WAVEFORMATEX)+12);

   pWaveFormatMP3->wFormatTag=85;
   pWaveFormatMP3->nChannels=1;
   pWaveFormatMP3->nSamplesPerSec=22050;
   pWaveFormatMP3->nAvgBytesPerSec=4000;
   pWaveFormatMP3->nBlockAlign=1;
   pWaveFormatMP3->wBitsPerSample=0;
   pWaveFormatMP3->cbSize=12;
   ((byte*)pWaveFormatMP3)[18]=0x01;
   ((byte*)pWaveFormatMP3)[19]=0x00;
   ((byte*)pWaveFormatMP3)[20]=0x02;
   ((byte*)pWaveFormatMP3)[21]=0x00;
   ((byte*)pWaveFormatMP3)[22]=0x00;
   ((byte*)pWaveFormatMP3)[23]=0x00;
   ((byte*)pWaveFormatMP3)[24]=0x68;
   ((byte*)pWaveFormatMP3)[25]=0x00;
   ((byte*)pWaveFormatMP3)[26]=0x01;
   ((byte*)pWaveFormatMP3)[27]=0x00;
   ((byte*)pWaveFormatMP3)[28]=0x71;
   ((byte*)pWaveFormatMP3)[29]=0x05;

    // alloc a buffer for conversion
    FSrcBuffer = (char*)GlobalAllocPtr(GPTR, 4096);

    // setup our conversion instance from MP3 to PCM
    FPACMConvert = acmBeginConvert(pWaveFormatMP3,pWaveFormatPCM,FSrcBuffer,4096,True);
    if (FPACMConvert == NULL)
          throw Exception("Unable to convert to destination format");

    // The destination buffer is allocated from acmBeginConvert
    FDstBuffer = FPACMConvert->lpDstBuffer;
  }

 btnStartPlay->Enabled   = False;
 btnStopPlay->Enabled    = True;

 CheckBoxUseMP3->Enabled = False;

 WaveOut1->PWaveFormat = pWaveFormatPCM;
 WaveOut1->Start();

}
//---------------------------------------------------------------------------

void __fastcall TForm1::btnStopPlayClick(TObject *Sender)
{
 WaveOut1->Stop();
 WaveOut1->Close();

 GlobalFreePtr (pWaveFormatPCM);

 if (CheckBoxUseMP3->Checked)
  {
   acmDoneConvert(FPACMConvert);
   GlobalFreePtr(FSrcBuffer);

   GlobalFreePtr (pWaveFormatMP3);
  }

 fclose(FTemp);

 btnStartPlay->Enabled   = True;
 btnStopPlay->Enabled    = False;

 CheckBoxUseMP3->Enabled = True;

}
//---------------------------------------------------------------------------


