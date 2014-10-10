{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Fax.: +49 (0)351-8037944              =}
{=  Loewenstr.7a                = info@swiftsoft.de                     =}
{========================================================================}
{=  Actual versions on http://www.swiftsoft.de/mmtools.html             =}
{========================================================================}
{=  This code is for reference purposes only and may not be copied or   =}
{=  distributed in any format electronic or otherwise except one copy   =}
{=  for backup purposes.                                                =}
{=                                                                      =}
{=  No Delphi Component Kit or Component individually or in a collection=}
{=  subclassed or otherwise from the code in this unit, or associated   =}
{=  .pas, .dfm, .dcu, .asm or .obj files may be sold or distributed     =}
{=  without express permission from SwiftSoft.                          =}
{=                                                                      =}
{=  For more licence informations please refer to the associated        =}
{=  HelpFile.                                                           =}
{========================================================================}
{=  $Date: 08.09.98 - 11:53:22 $                                        =}
{========================================================================}
unit MMADPCM;

{$I COMPILER.INC}

interface

uses
    {$IFDEF WIN32}
    Windows,
    {$ELSE}
    WinProcs,
    WinTypes,
    {$ENDIF}
    SysUtils,
    MMSystem,
    MMObj,
    MMUtils,
    MMMulDiv,
    MMRegs,
    MMPCMSup;


function adpcmDecode4Bit(lpwfADPCM: PADPCMWaveFormat; lpwfPCM: PWaveFormatEx; pSrc, pDst: PChar; dwSrcLen: DWORD): DWORD;
function adpcmEncode4Bit(lpwfPCM: PWaveFormatEx; lpwfADPCM: PADPCMWaveFormat; pSrc, pDst: PChar; dwSrcLen: DWORD): DWORD;
function adpcmIsValidFormat(lpwfx: PWaveFormatEx): Boolean;
function adpcmBuildFormatHeader(lpwfxSrc, lpwfxDst: PWaveFormatEx; PCMBitLength,DestChannels,DestRate: integer): Boolean;

implementation

(*============================================================================*)
(*                                                                            *)
(*  constants used by the Microsoft 4 Bit ADPCM algorithm                     *)
(*                                                                            *)
(*  CAUTION: the code contained in this file assumes that the number of       *)
(*  channels will be no greater than 2! this is for minor optimization        *)
(*  purposes and would be very easy to change if >2 channels is required.     *)
(*  it also assumes that the PCM data will either be 8 or 16 bit.             *)
(*                                                                            *)
(*  the code to look out for looks 'similar' to this:                         *)
(*                                                                            *)
(*      PCM.BytesPerSample = (PCM.BitsPerSample >> 3) << (Channels >> 1);     *)
(*                                                                            *)
(*============================================================================*)
const
     MSADPCM_NUM_COEF     = 7;
     MSADPCM_MAX_CHANNELS = 2;

     MSADPCM_CSCALE       = 8;
     MSADPCM_PSCALE       = 8;
     MSADPCM_CSCALE_NUM   = 1 shl MSADPCM_CSCALE;
     MSADPCM_PSCALE_NUM   = 1 shl MSADPCM_PSCALE;

     MSADPCM_DELTA4_MIN   = 16;

     MSADPCM_OUTPUT4_MAX  = 7;
     MSADPCM_OUTPUT4_MIN  = -8;


(*  Fixed point Delta adaption table:                              *)
(*                                                                 *)
(*      Next Delta = Delta * gaiP4[ this output ] / MSADPCM_PSCALE *)
const
     gaiP4: array[0..15]of Smallint = (230, 230, 230, 230, 307, 409, 512, 614,
                                       768, 614, 512, 409, 307, 230, 230, 230);

{==============================================================================}
function adpcmDecode4Bit(lpwfADPCM: PADPCMWaveFormat; lpwfPCM: PWaveFormatEx; pSrc, pDst: PChar; dwSrcLen: DWORD): DWORD;
Label adpcmDecode4BitExit;
type
   PCoefSet = ^TCoefSet;
   TCoefSet = array[0..0] of TADPCMCOEFSET;
var
   iInput, iNextInput, iFirstNibble, iDelta: Smallint;
   lSamp, lPrediction: Longint;
   bPredictor, bPredictors, bChannels, bBitsPerSample, m: Byte;
   n, wSamplesPerBlock, wBlockHeaderBytes: Word;
   dwTotalPos, dwDecoded: DWORD;
   aiSamp1: array[0..MSADPCM_MAX_CHANNELS-1] of Smallint;
   aiSamp2: array[0..MSADPCM_MAX_CHANNELS-1] of Smallint;
   aiCoef1: array[0..MSADPCM_MAX_CHANNELS-1] of Smallint;
   aiCoef2: array[0..MSADPCM_MAX_CHANNELS-1] of Smallint;
   aiDelta: array[0..MSADPCM_MAX_CHANNELS-1] of Smallint;

   lpCoefSet: PCoefSet;

begin
   { put some commonly used info in more accessible variables and init }
   { the wBlockHeaderBytes, dwDecoded and dwTotalPos vars...           }
   lpCoefSet         := @lpwfADPCM^.aCoef[0];
   bPredictors       := lpwfADPCM^.wNumCoef;
   bChannels         := lpwfADPCM^.wfx.nChannels;
   bBitsPerSample    := lpwfPCM^.wBitsPerSample;
   wSamplesPerBlock  := lpwfADPCM^.wSamplesPerBlock;
   wBlockHeaderBytes := bChannels * 7;
   dwDecoded         := 0;
   dwTotalPos        := 0;

   { step through each byte of ADPCM data and decode it to the requested }
   { PCM format (8 or 16 bit).                                           }

   while (dwTotalPos < dwSrcLen) do
   begin
      { the first thing we need to do with each block of ADPCM data is    }
      { to read the header which consists of 7 bytes of data per channel. }
      { so our first check is to make sure that we have _at least_        }
      { enough input data for a complete ADPCM block header--if there     }
      { is not enough data for the header, then exit.                     }
      {                                                                   }
      { the header looks like this:                                       }
      {      1 byte predictor per channel                                 }
      {      2 byte delta per channel                                     }
      {      2 byte first sample per channel                              }
      {      2 byte second sample per channel                             }
      {                                                                   }
      { this gives us (7 * bChannels) bytes of header information. note   }
      { that as long as there is _at least_ (7 * bChannels) of header     }
      { info, we will grab the two samples from the header (and if no     }
      { data exists following the header we will exit in the decode       }
      { loop below).                                                      }
      inc(dwTotalPos,wBlockHeaderBytes);
      if (dwTotalPos > dwSrcLen) then
          goto adpcmDecode4BitExit;

      { grab and validate the predictor for each channel }
      for m := 0 to bChannels-1 do
      begin
         bPredictor := PByte(pSrc)^;
         inc(pSrc);
         if (bPredictor >=  bPredictors) then
         begin
            { the predictor is out of range--this is considered a      }
            { fatal error with the ADPCM data, so we fail by returning }
            { zero bytes decoded                                       }
            dwDecoded := 0;
            goto adpcmDecode4BitExit;
         end;

         { get the coefficients for the predictor index }
         aiCoef1[m] := lpCoefSet^[bPredictor].iCoef1;
         aiCoef2[m] := lpCoefSet^[bPredictor].iCoef2;
      end;

      { get the starting delta for each channel }
      for m := 0 to bChannels-1 do
      begin
         aiDelta[m] := PSmallint(pSrc)^;
         inc(pSrc,2);
      end;

      { get the sample just previous to the first encoded sample per channel }
      for m := 0 to bChannels-1 do
      begin
         aiSamp1[m] := PSmallint(pSrc)^;
         inc(pSrc,2);
      end;

      { get the sample previous to aiSamp1[x] per channel }
      for m := 0 to bChannels-1 do
      begin
         aiSamp2[m] := PSmallint(pSrc)^;
         inc(pSrc,2);
      end;

      { write out first 2 samples for each channel.                      }
      { NOTE: the samples are written to the destination PCM buffer      }
      { in the _reverse_ order that they are in the header block:        }
      { remember that aiSamp2[x] is the _previous_ sample to aiSamp1[x]. }
      if (bBitsPerSample = 8) then
      begin
         for m := 0 to bChannels-1 do
         begin
            PByte(pDst)^ := (aiSamp2[m] div 256) + 128;
            inc(pDst);
         end;
         for m := 0 to bChannels-1 do
         begin
            PByte(pDst)^ := (aiSamp1[m] div 256) + 128;
            inc(pDst);
         end;
      end
      else
      begin
         for m := 0 to bChannels-1 do
         begin
            PSmallint(pDst)^ := aiSamp2[m];
            inc(pDst,2);
         end;
         for m := 0 to bChannels-1 do
         begin
            PSmallint(pDst)^ := aiSamp1[m];
            inc(pDst,2);
         end;
      end;

      { we have decoded the first two samples for this block, so add }
      { two to our decoded count                                     }
      inc(dwDecoded,2);

      { we now need to decode the 'data' section of the ADPCM block.    }
      { this consists of packed 4 bit nibbles.                          }
      {                                                                 }
      { NOTE: we start our count for the number of data bytes to decode }
      { at 2 because we have already decoded the first 2 samples in     }
      { this block.                                                     }

      iFirstNibble := 1;
      for n := 2 to wSamplesPerBlock-1 do
      begin
         for m := 0 to bChannels-1 do
         begin
            if (iFirstNibble > 0) then
            begin
               { we need to grab the next byte to decode--make sure  }
               { that there is a byte for us to grab before continue }
               inc(dwTotalPos);
               if (dwTotalPos > dwSrcLen) then
                   goto adpcmDecode4BitExit;

               { grab the next two nibbles and create sign extended }
               { integers out of them:                              }
               {                                                    }
               { iInput is the first nibble to decode               }
               { iNextInput will be the next nibble decoded         }

               iNextInput   := PShortInt(pSrc)^;
               inc(pSrc);
               iInput       := Sar(iNextInput,4);
               { iNextInput := (iNextInput shl 12) shr 12); }
               asm
                  mov  ax, iNextInput
                  sal  ax, 12
                  sar  ax, 12
                  mov iNextInput, ax
               end;

               iFirstNibble := 0;
            end
            else
            begin
               { put the next sign extended nibble into iInput and }
               { decode it--also set iFirstNibble back to 1 so we  }
               { will read another byte from the source stream on  }
               { the next iteration...                             }

               iInput := iNextInput;
               iFirstNibble := 1;
            end;

            { compute the next Adaptive Scale Factor (ASF) and put }
            { this value in aiDelta for the current channel.       }

            iDelta := aiDelta[m];
            aiDelta[m] :=  Sar((gaiP4[iInput and 15] * Longint(iDelta)),MSADPCM_PSCALE);
            if (aiDelta[m] < MSADPCM_DELTA4_MIN) then
                aiDelta[m] := MSADPCM_DELTA4_MIN;

            { decode iInput (the sign extended 4 bit nibble)--there are     }
            { two steps to this:                                            }
            {                                                               }
            { 1.  predict the next sample using the previous two            }
            {     samples and the predictor coefficients:                   }
            {                                                               }
            {     Prediction = (aiSamp1[channel] * aiCoef1[channel] +       }
            {                   aiSamp2[channel] * aiCoef2[channel]) / 256; }
            {                                                               }
            { 2.  reconstruct the original PCM sample using the encoded     }
            {     sample (iInput), the Adaptive Scale Factor (aiDelta)      }
            {     and the prediction value computed in step 1 above.        }
            {                                                               }
            {     Sample = (iInput * aiDelta[channel]) + Prediction;        }

            lPrediction := Sar((Longint(aiSamp1[m]) * aiCoef1[m]) +
                               (Longint(aiSamp2[m]) * aiCoef2[m]),MSADPCM_CSCALE);
            lSamp := (Longint(iInput) * iDelta) + lPrediction;

            { now we need to clamp lSamp to [-32768..32767]--this value     }
            { will then be a valid 16 bit sample.                           }
            if (lSamp > 32767) then
                lSamp := 32767
            else if (lSamp < -32768) then
                lSamp := -32768;

            { lSamp contains the decoded iInput sample--now write it }
            { out to the destination buffer                          }

            if (bBitsPerSample = 8) then
            begin
               PByte(pDst)^ := (lSamp div 256) + 128;
               inc(pDst);
            end
            else
            begin
               PSmallint(pDst)^ := lSamp;
               inc(pDst,2);
            end;

            { ripple our previous samples down making the new aiSamp1 }
            { equal to the sample we just decoded                     }

            aiSamp2[m] := aiSamp1[m];
            aiSamp1[m] := lSamp;
         end;

         { we have decoded one more complete sample }
         inc(dwDecoded);
      end;
   end;

   { we're done decoding the input data. dwDecoded contains the number }
   { of complete _SAMPLES_ that were decoded. we need to return the    }
   { number of _BYTES_ decoded. so calculate the number of bytes per   }
   { sample and multiply that with dwDecoded...                        }

adpcmDecode4BitExit:
   Result := (dwDecoded * ((bBitsPerSample div 8) * bChannels));
end;

{==============================================================================}
function adpcmEncode4Bit_FirstDelta(iCoef1, iCoef2, iP5, iP4, iP3, iP2, iP1: Smallint): Smallint;
var
   lTotal: Longint;
   lTemp : Longint;

begin
   { use average of 3 predictions }
   lTemp  := ((Longint(iP5) * iCoef2) + (Longint(iP4) * iCoef1)) shr MSADPCM_CSCALE;
   if (lTemp > iP3) then
      lTotal := lTemp - iP3
   else
      lTotal := iP3 - lTemp;

   lTemp  := ((Longint(iP4) * iCoef2) + (Longint(iP3) * iCoef1)) shr MSADPCM_CSCALE;
   if (lTemp > iP2) then
      lTotal := lTotal + (lTemp - iP2)
   else
      lTotal := lTotal + (iP2 - lTemp);

   lTemp  := ((Longint(iP3) * iCoef2) + (Longint(iP2) * iCoef1)) shr MSADPCM_CSCALE;
   if (lTemp > iP1) then
      lTotal := lTotal + (lTemp - iP1)
   else
      lTotal := lTotal + (iP1 - lTemp);

   { optimal iDelta is 1/4 of prediction error }
   Result := lTotal div 12;
   if (Result < MSADPCM_DELTA4_MIN) then
       Result := MSADPCM_DELTA4_MIN;
end;

const
     ENCODE_DELTA_LOOKAHEAD = 5;

{==============================================================================}
function adpcmEncode4Bit(lpwfPCM: PWaveFormatEx; lpwfADPCM: PADPCMWaveFormat;
                         pSrc: PChar; pDst: PChar; dwSrcLen: DWORD): DWORD;
var
   lpSamplesBuf, lpSamples: Pchar;

    abBestPredictor: array[0..MSADPCM_MAX_CHANNELS-1] of Byte;

    adwTotalError: array[0..MSADPCM_NUM_COEF-1,0..MSADPCM_MAX_CHANNELS-1] of DWORD;

    aiSamples: array[0..ENCODE_DELTA_LOOKAHEAD-1,0..MSADPCM_MAX_CHANNELS-1] of Smallint;
    aiFirstDelta: array[0..MSADPCM_NUM_COEF-1,0..MSADPCM_MAX_CHANNELS-1] of Smallint;
    aiDelta: array[0..MSADPCM_MAX_CHANNELS-1] of Smallint;
    aiSamp1: array[0..MSADPCM_MAX_CHANNELS-1] of Smallint;
    aiSamp2: array[0..MSADPCM_MAX_CHANNELS-1] of Smallint;

    iCoef1,iCoef2,iSamp1,iSamp2,iDelta,iSample,iOutput: Smallint;

    lSamp: Longint;

    dw,dwTotalConverted,dwInputPos: DWORD;

    lError,lPrediction: Longint;

    wSamplesPerBlock,
    cbSample,
    wBlockHeaderBytes,
    wBlockSize,
    wNextWrite,
    wFirstNibble,
    n: Word;

    m,
    i,
    bChannels,
    bBitsPerSample: Byte;

begin
   { first copy some information into more accessible (cheaper and shorter) }
   { variables--and precompute some stuff...                                }
   wSamplesPerBlock    := lpwfADPCM^.wSamplesPerBlock;
   bChannels           := lpwfPCM^.nChannels;
   bBitsPerSample      := lpwfPCM^.wBitsPerSample;
   wBlockHeaderBytes   := bChannels * 7;
   dwInputPos          := 0;
   dwTotalConverted    := 0;

   { calculate the number of bytes per sample in the PCM data            }
   {                                                                     }
   { note: the following code works because we _know_ that we only deal  }
   { with 8 or 16 bits per sample PCM and 1 or 2 channels..              }

   cbSample := (bBitsPerSample div 8) * bChannels;

   { we allocate and use a small buffer (<64k) to hold an entire block of }
   { samples to be encoded. the reason for this is mainly because we      }
   { make 8 passes over the data per block and using huge pointers all    }
   { of the time is expensive. so we put it in a <64k chunk and eliminate }
   { the huge pointer stuff                                               }

   lpSamplesBuf := GlobalAllocPtr(GMEM_MOVEABLE or GMEM_SHARE, wSamplesPerBlock * cbSample);
   if (lpSamplesBuf = nil) then
   begin
      Result := 0;
      exit;
   end;

   { step through each block of PCM data and encode it to 4 bit ADPCM }

   while dwInputPos < dwSrcLen do
   begin
      { determine how much data we should encode for this block--this   }
      { will be wSamplesPerBlock until we hit the last chunk of PCM     }
      { data that will not fill a complete block. so on the last block  }
      { we only encode that amount of data remaining...                 }

      dw := (dwSrcLen - dwInputPos) div cbSample;
      wBlockSize := Min(wSamplesPerBlock, dw);

      if (wBlockSize <= 0) then
         break;

      { copy the samples that we will be encoding into our small data }
      { samples buffer (this is faster than doing huge pointer arith  }
      { all of the time)                                              }

      GlobalMoveMem(PChar(@pSrc[dwInputPos])^,lpSamplesBuf^, wBlockSize * cbSample);

      { find the optimal predictor for each channel: to do this, we  }
      { must step through and encode using each coefficient set (one }
      { at a time) and determine which one has the least error from  }
      { the original data. the one with the least error is then used }
      { for the final encode (the 8th pass done below).              }
      {                                                              }
      { NOTE: keeping the encoded data of the one that has the least }
      { error at all times is an obvious optimization that should be }
      { done. in this way, we only need to do 7 passes instead of 8. }

      for i := 0 to MSADPCM_NUM_COEF-1 do
      begin
         { reset pointer to beginning of our temporary small data }
         { samples buffer                                         }
         lpSamples := lpSamplesBuf;

         { copy the coefficient pair for the current coefficient set }
         { we are using into more convenient/cheaper variables       }

         iCoef1 := lpwfADPCM^.aCoef[i].iCoef1;
         iCoef2 := lpwfADPCM^.aCoef[i].iCoef2;

         { we need to choose the first iDelta--to do this, we need    }
         { to look at the first few samples. for convenience, we copy }
         { the first ENCODE_DELTA_LOOKAHEAD samples (converted to     }
         { 16 bit samples) into a temporary buffer                    }

         for n := 0 to ENCODE_DELTA_LOOKAHEAD-1 do
         begin
            for m := 0 to bChannels-1 do
            begin
               if (bBitsPerSample <> 8) then
               begin
                  iSample := PSmallint(lpSamples)^;
                  inc(lpSamples,2);
               end
               else
               begin
                  iSample := Smallint(PByte(lpSamples)^ - 128) shl 8;
                  inc(lpSamples);
               end;
               aiSamples[n][m] := iSample;
            end;
         end;

         { now choose the first iDelta and setup the first two samples   }
         { based on the 16 samples we copied from the source data above  }
         { for each channel                                              }
         for m := 0 to bChannels-1 do
         begin
            { reset total error calculation for new block }
            adwTotalError[i][m] := 0;

            { first 2 samples will come from real data--compute }
            { starting from there                               }

            aiSamp1[m] := aiSamples[1][m];
            aiSamp2[m] := aiSamples[0][m];

            { calculate initial iDelta }
            iDelta := adpcmEncode4Bit_FirstDelta(iCoef1, iCoef2,
                                                 aiSamples[0][m],
                                                 aiSamples[1][m],
                                                 aiSamples[2][m],
                                                 aiSamples[3][m],
                                                 aiSamples[4][m]);
            aiDelta[m] := iDelta;
            aiFirstDelta[i][m] := iDelta;
         end;

         { step over first two complete samples--we took care of them above }
         lpSamples := @lpSamplesBuf[cbSample*2];

         { now encode the rest of the PCM data in this block--note    }
         { we start 2 samples ahead because the first two samples are }
         { simply copied into the ADPCM block header...               }

         for n := 2 to wBlockSize-1 do
         begin
            { each channel gets encoded independently... obviously. }
            for m := 0 to bChannels-1 do
            begin
               { yes, copy into cheaper variables because we access them a lot }
               iSamp1 := aiSamp1[m];
               iSamp2 := aiSamp2[m];
               iDelta := aiDelta[m];

               { calculate the prediction based on the previous two samples }
               lPrediction := sar((Longint(iSamp1) * iCoef1 +
                                   Longint(iSamp2) * iCoef2),MSADPCM_CSCALE);

               { grab the sample (for the current channel) to encode }
               { from the source and convert it to a 16 bit data if  }
               { necessary                                           }

               if (bBitsPerSample <> 8) then
               begin
                  iSample := PSmallint(lpSamples)^;
                  inc(lpSamples,2);
               end
               else
               begin
                  iSample := Smallint(PByte(lpSamples)^ - 128) shl 8;
                  inc(lpSamples);
               end;

               { encode it }
               lError := iSample - lPrediction;
               iOutput := (lError div iDelta);
               if (iOutput > MSADPCM_OUTPUT4_MAX) then
                   iOutput := MSADPCM_OUTPUT4_MAX
               else if (iOutput < MSADPCM_OUTPUT4_MIN) then
                        iOutput := MSADPCM_OUTPUT4_MIN;

               lSamp := lPrediction + (Longint(iDelta) * iOutput);

               if (lSamp > 32767) then
                   lSamp := 32767
               else if (lSamp < -32768) then
                        lSamp := -32768;

               { compute the next iDelta }
               iDelta := sar((gaiP4[iOutput and 15] * Longint(iDelta)),MSADPCM_PSCALE);
               if (iDelta < MSADPCM_DELTA4_MIN) then
                   iDelta := MSADPCM_DELTA4_MIN;

               { save updated values for this channel back into the }
               { original arrays...                                 }

               aiDelta[m] := iDelta;
               aiSamp2[m] := iSamp1;
               aiSamp1[m] := lSamp;

               { keep a running status on the error for the current }
               { coefficient pair for this channel                  }

               lError := lSamp - iSample;
               inc(adwTotalError[i][m],sar(lError * lError,7));
            end;
         end;
      end;

      { WHEW! we have now made 7 passes over the data and calculated   }
      { the error for each--so it's time to find the one that produced }
      { the lowest error and use that predictor (this is for each      }
      { channel of course)                                             }
      for m := 0 to bChannels-1 do
      begin
         abBestPredictor[m] := 0;
         dw := adwTotalError[0][m];
         for i := 1 to MSADPCM_NUM_COEF-1 do
         begin
            if (adwTotalError[i][m] < dw) then
            begin
               abBestPredictor[m] := i;
               dw := adwTotalError[i][m];
            end;
         end;
      end;

      { reset pointer to beginning of our temporary samples buffer--     }
      { we're going to make our final pass on the data with the optimal  }
      { predictor that we found above                                    }

      lpSamples := lpSamplesBuf;

      { grab first iDelta from our precomputed first deltas that we  }
      { calculated above                                             }

      for m := 0 to bChannels-1 do
      begin
         i := abBestPredictor[m];
         aiDelta[m] := aiFirstDelta[i][m];
      end;

      { get the first two samples from the source data (so we can write  }
      { them into the ADPCM block header and use them in our prediction  }
      { calculation when encoding the rest of the data).                 }

      if (bBitsPerSample <> 8) then
      begin
         for m := 0 to bChannels-1 do
         begin
            aiSamp2[m] := PSmallint(lpSamples)^;
            inc(lpSamples,2);
         end;
         for m := 0 to bChannels-1 do
         begin
            aiSamp1[m] := PSmallint(lpSamples)^;
            inc(lpSamples,2);
         end;
      end
      else
      begin
         for m := 0 to bChannels-1 do
         begin
            aiSamp2[m] := (Smallint(PByte(lpSamples)^) - 128) shl 8;
            inc(lpSamples);
         end;
         for m := 0 to bChannels-1 do
         begin
            aiSamp1[m] := (Smallint(PByte(lpSamples)^) - 128) shl 8;
         end;
      end;

      { write the block header for the encoded data                     }
      {                                                                 }
      { the block header is composed of the following data:             }
      {      1 byte predictor per channel                               }
      {      2 byte delta per channel                                   }
      {      2 byte first sample per channel                            }
      {      2 byte second sample per channel                           }
      {                                                                 }
      {  this gives us (7 * bChannels) bytes of header information      }
      {  so first write the 1 byte predictor for each channel into the  }
      {  destination buffer                                             }
      for m := 0 to bChannels-1 do
      begin
         PByte(pDst)^ := abBestPredictor[m];
         inc(pDst);
      end;

      { now write the 2 byte delta per channel...  }
      for m := 0 to bChannels-1 do
      begin
         PSmallint(pDst)^ := aiDelta[m];
         inc(pDst,2);
      end;

      { finally, write the first two samples (2 bytes each per channel) }
      for m := 0 to bChannels-1 do
      begin
         PSmallint(pDst)^ := aiSamp1[m];
         inc(pDst,2);
      end;
      for m := 0 to bChannels-1 do
      begin
         PSmallint(pDst)^ := aiSamp2[m];
         inc(pDst,2);
      end;

      { the number of bytes that we have written to the destination   }
      { buffer is (7 * bChannels)--so add this to our total number of }
      { bytes written to the destination.. for our return value.      }

      inc(dwTotalConverted,wBlockHeaderBytes);

      { we have written the header for this block--now write the data    }
      { chunk (which consists of a bunch of encoded nibbles). note that  }
      { we start our count at 2 because we already wrote the first       }
      { two samples into the destination buffer as part of the header    }

      wFirstNibble := 1;
      for n := 2 to wBlockSize-1 do
      begin
         { each channel gets encoded independently... obviously. }
         for m := 0 to bChannels-1 do
         begin
            { use our chosen best predictor and grab the coefficient }
            { pair to use for this channel...                        }

            i := abBestPredictor[m];
            iCoef1 := lpwfADPCM^.aCoef[i].iCoef1;
            iCoef2 := lpwfADPCM^.aCoef[i].iCoef2;

            { copy into cheaper variables because we access them a lot }
            iSamp1 := aiSamp1[m];
            iSamp2 := aiSamp2[m];
            iDelta := aiDelta[m];

            { calculate the prediction based on the previous two samples }
            lPrediction := sar(Longint(iSamp1) * iCoef1 +
                               Longint(iSamp2) * iCoef2,MSADPCM_CSCALE);

            { grab the sample to encode--convert it to 16 bit data if }
            { necessary...                                            }
            if (bBitsPerSample <> 8) then
            begin
               iSample := PSmallint(lpSamples)^;
               inc(lpSamples,2);
            end
            else
            begin
               iSample := (Smallint(PByte(lpSamples)^) - 128) shl 8;
            end;

            { encode the sample }
            lError := iSample - lPrediction;
            iOutput := (lError div iDelta);
            if (iOutput > MSADPCM_OUTPUT4_MAX) then
                iOutput := MSADPCM_OUTPUT4_MAX
            else if (iOutput < MSADPCM_OUTPUT4_MIN) then
                     iOutput := MSADPCM_OUTPUT4_MIN;

            lSamp := lPrediction + (Longint(iDelta) * iOutput);

            if (lSamp > 32767) then
                lSamp := 32767
            else if (lSamp < -32768) then
                 lSamp := -32768;

            { compute the next iDelta }
            iDelta := sar((gaiP4[iOutput and 15] * Longint(iDelta)),MSADPCM_PSCALE);
            if (iDelta < MSADPCM_DELTA4_MIN) then
                iDelta := MSADPCM_DELTA4_MIN;

            { save updated values for this channel back into the }
            { original arrays...                                 }

            aiDelta[m] := iDelta;
            aiSamp2[m] := iSamp1;
            aiSamp1[m] := lSamp;

            { we have another nibble of encoded data--either combine   }
            { this with the previous nibble and write out a full       }
            { byte, or save this nibble for the next nibble to be      }
            { combined into a full byte and written to the destination }
            { buffer... uhg!                                           }
            if (wFirstNibble <> 0) then
            begin
               wNextWrite := sal(iOutput and 15,4);
               wFirstNibble := 0;
            end
            else
            begin
               PByte(pDst)^ := (wNextWrite or (iOutput and 15));
               inc(pDst);
               inc(dwTotalConverted);
               inc(wFirstNibble);
            end;
         end;
      end;
      inc(dwInputPos,wBlockSize * cbSample);
   end;

   { free the memory used for our small data buffer and return the number }
   { of bytes that we wrote into the destination buffer...                }

   GlobalFreePtr(lpSamplesBuf);

   Result := dwTotalConverted;
end;

(*============================================================================*)
(*                                                                            *)
(*  the code below provides 'support' routines for building/verifying ADPCM   *)
(*  headers, etc.                                                             *)
(*                                                                            *)
(*  the coefficient pairs that should be in the wave format header for        *)
(*  the Microsoft 4 Bit ADPCM algorithm. the code to copy the coefficients    *)
(*  into the wave format header is shown:                                     *)
(*                                                                            *)
(*      short gaiCoef1[] = { 256,  512,  0, 192, 240,  460,  392 };           *)
(*      short gaiCoef2[] = {   0, -256,  0,  64,   0, -208, -232 };           *)
(*                                                                            *)
(*      for (w = 0; w < MSADPCM_NUM_COEF; w++)                                *)
(*      {                                                                     *)
(*          lpwfADPCM->aCoef[w].iCoef1 = gaiCoef1[w];                         *)
(*          lpwfADPCM->aCoef[w].iCoef2 = gaiCoef2[w];                         *)
(*      }                                                                     *)
(*                                                                            *)
(*============================================================================*)
const
     gaiCoef1: array[0..6]of Smallint = (256,  512,  0, 192, 240,  460,  392);
     gaiCoef2: array[0..6]of Smallint = (0, -256,  0,  64,   0, -208, -232);

function adpcmIsValidFormat(lpwfx: PWaveFormatEx): Boolean;
var
   lpwfADPCM: PADPCMWaveFormat;
   w: WORD;

begin
   if (lpwfx = nil) or (lpwfx^.wFormatTag <> WAVE_FORMAT_ADPCM) or
      (lpwfx^.wBitsPerSample <> 4) or (lpwfx^.nChannels < 1) or
      (lpwfx^.nChannels > MSADPCM_MAX_CHANNELS) then
   begin
      Result := False;
      exit;
   end;

   { check coef's to see if it is Microsoft's standard 4 Bit ADPCM }
   lpwfADPCM := Pointer(lpwfx);
   if (lpwfADPCM^.wNumCoef <> MSADPCM_NUM_COEF) then
   begin
      Result := False;
      exit;
   end;

   for w := 0 to MSADPCM_NUM_COEF-1 do
   begin
      if (lpwfADPCM^.aCoef[w].iCoef1 <> gaiCoef1[w]) or
         (lpwfADPCM^.aCoef[w].iCoef2 <> gaiCoef2[w]) then
      begin
         Result := False;
         exit;
      end;
   end;
   Result := True;
end;

{==============================================================================}
function adpcmBuildFormatHeader(lpwfxSrc, lpwfxDst: PWaveFormatEx; PCMBitLength,DestChannels,DestRate: integer): Boolean;
var
   lpwfADPCM: PADPCMWaveFormat;
   wBlockAlign,
   wChannels,
   wSamplesPerSec,
   wBitsPerSample,
   wHeaderBytes,
   w: Word;
   dw: DWORD;

begin
   { if the source format is PCM, then build an ADPCM destination format }
   { header... assuming the PCM format header is valid.                  }

   if (lpwfxSrc^.wFormatTag = WAVE_FORMAT_PCM) then
   begin
      if not pcmIsValidFormat(lpwfxSrc) then
      begin
         Result := False;
         exit;
      end;

      lpwfADPCM := Pointer(lpwfxDst);

      if (DestChannels > 0) then
          wChannels := DestChannels
      else
          wChannels := lpwfxSrc^.nChannels;

      if (DestRate > 0) then
          wSamplesPerSec := DestRate
      else
          wSamplesPerSec := lpwfxSrc^.nSamplesPerSec;

      wBitsPerSample := 4;

      { fill in destination header with appropriate ADPCM stuff based }
      { on source PCM header...                                       }

      lpwfxDst^.wFormatTag     := WAVE_FORMAT_ADPCM;

      lpwfxDst^.nSamplesPerSec := wSamplesPerSec;
      lpwfxDst^.nChannels      := wChannels;
      lpwfxDst^.wBitsPerSample := wBitsPerSample;

      { choose a block alignment that makes sense for the sample rate  }
      { that the original PCM data is. basically, this needs to be     }
      { some reasonable number to allow efficient streaming, etc.      }
      {                                                                }
      { don't let block alignment get too small...                     }


      wBlockAlign := 256 * wChannels;
      if (wSamplesPerSec > 11025) then
          wBlockAlign := wBlockAlign * (wSamplesPerSec div 11000);

      lpwfxDst^.nBlockAlign := wBlockAlign;

      { compute that 'samples per block' that will be in the encoded   }
      { ADPCM data blocks. this is determined by subtracting out the   }
      { 'other info' contained in each block--a block is composed of   }
      {  a header followed by the encoded data.                        }
      {                                                                }
      { the block header is composed of the following data:            }
      {     1 byte predictor per channel                               }
      {     2 byte delta per channel                                   }
      {     2 byte first sample per channel                            }
      {     2 byte second sample per channel                           }
      {                                                                }
      { this gives us (7 * wChannels) bytes of header information that }
      { contains our first two full samples (so we add two below).     }

      wHeaderBytes := (7 * wChannels);

      w := (wBlockAlign - wHeaderBytes) * 8;
      lpwfADPCM^.wSamplesPerBlock := (w div (wBitsPerSample * wChannels)) + 2;

      { now compute the avg bytes per second (man this code bites!) }
      dw := ((Longint(wBitsPerSample) * wChannels *
                      Longint(lpwfxDst^.nSamplesPerSec)) div 8);

      lpwfxDst^.nAvgBytesPerSec := (dw + wHeaderBytes + ((dw div wBlockAlign) * wHeaderBytes));

      { fill in the cbSize field of the extended wave format header.    }
      { this number is the number of _EXTRA BYTES_ *after* the end      }
      { of the WAVEFORMATEX structure that are need for the compression }
      { format.                                                         }
      {                                                                 }
      { for Microsoft's 4 Bit ADPCM format, this number is 32:          }

      lpwfxDst^.cbSize := sizeof(TADPCMWAVEFORMAT) - sizeof(TWaveFormatEx) +
                                 ((MSADPCM_NUM_COEF-1) * sizeof(TADPCMCOEFSET));

      { copy the Microsoft 4 Bit ADPCM coef's into the header }
      lpwfADPCM^.wNumCoef := MSADPCM_NUM_COEF;

      for w := 0 to MSADPCM_NUM_COEF-1 do
      begin
         lpwfADPCM^.aCoef[w].iCoef1 := gaiCoef1[w];
         lpwfADPCM^.aCoef[w].iCoef2 := gaiCoef2[w];
      end;

      Result := True;
   end
   else if (lpwfxSrc^.wFormatTag = WAVE_FORMAT_ADPCM) then
   begin
      { if the source format is ADPCM, then build an appropriate PCM header }
      if not adpcmIsValidFormat(lpwfxSrc) then
      begin
         Result := False;
         exit;
      end;

      if (DestChannels > 0) then
          wChannels := DestChannels
      else
          wChannels := lpwfxSrc^.nChannels;

      if (DestRate > 0) then
          wSamplesPerSec := DestRate
      else
          wSamplesPerSec := lpwfxSrc^.nSamplesPerSec;

      if (PCMBitLength > 0) then
          wBitsPerSample := PCMBitLength
      else
          wBitsPerSample := 16;

      { fill in the info for our destination format... }
      pcmBuildWaveHeader(lpwfxDst,wBitsPerSample, wChannels, wSamplesPerSec);

      Result := True;
   end
   else Result := False;
end;

end.
