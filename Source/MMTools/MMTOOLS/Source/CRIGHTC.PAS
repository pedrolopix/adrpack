{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Tel.: +0351-8012255                   =}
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
{=  $Date: 20.01.1998 - 18:00:00 $                                      =}
{========================================================================}
Unit CRIGHTC;
{ Funktion: generiert mit Copygen.pas Cright }

{$I COMPILER.INC}

interface

const
     Copyrigt1:String[40]='Multimedia Tools for Delphi';
     Chiffrat1:String[40]='ˆ◊4W—C°í∫‰æ¬Ú+näË\§ü[∆#¿';
     CSumme1=037913;
     Copyrigt2:String[40]='©1995/97 SwiftSoft Ronald Dittrich';
     Chiffrat2:String[40]='ìa'+#26+'çLÚY†ÌŸ∑˝Óm|≈»éõ[“kÌ.(X˚ÒÛ€';
     CSumme2=058208;

function Copyright1: String;
function Copyright2: String;
function Modifiziert: Boolean;

implementation

var
   X : Longint;                           { generierte Pseudozufallszahl    }
   S : String;                            { bearbeitete Zeichenfolge        }

function Zufallsbits: Byte;               { Generator liefert 8 Zufallsbit  }
const
     A = 137;               { frei wÑhlbarer Parameter fÅr Zufallsgenerator }
     B = 117;                         { Konstanter Summand vermeidet Nullen }
     C = 32739;                 { Divisor vermeidet MultiplikationsÅberlauf }

begin                              { Zufallsgenerator nach Kongruenzmethode }
     X:=((X*A)+B)MOD C;
     Zufallsbits:=X MOD 256;               { 8 Zufallsbits herausschneiden }
end;

function Q1: String;                     { Bilde Chiffrat aus Copyright     }
var
   n: Byte;                        { Ordinalwert eines Zeichens im Chiffrat }
   i: integer;
begin
     X     := 4711;                   { Initialwert fÅr Ps.Zufallszahlengen }
     S     := '';                   { Initialisiere Chiffrat als Nullstring }

     for i := 1 to Length(Copyrigt1) do
     begin                   { Chiffriere byteweise nach Vernam-Algorithmus }
       	n:=Ord(Copyrigt1[i]) xor Zufallsbits;
        s:=s+Chr(n);                  { Bilde Chiffrat aus mehreren Zeichen }
     end;
     Q1:=s;                     { öbernahme Chiffrat als gen. Zeichenfolge }
end;

function Q2: String;                     { Bilde Chiffrat aus Copyright     }
var
   n: Byte;                        { Ordinalwert eines Zeichens im Chiffrat }
   i: integer;

begin
     X     := 4711;                   { Initialwert fÅr Ps.Zufallszahlengen }
     S     := '';                   { Initialisiere Chiffrat als Nullstring }

     for i := 1 to Length (Copyrigt2) do
     begin                   { Chiffriere byteweise nach Vernam-Algorithmus }
       	n:=Ord(Copyrigt2[i]) XOR Zufallsbits;
        s:=s+Chr(n);                  { Bilde Chiffrat aus mehreren Zeichen }
     end;
     Q2:=s;                     { öbernahme Chiffrat als gen. Zeichenfolge }
end;

function P1: Longint;         	     { Bildet PrÅfsumme P aus Copyright     }
Var
   Summe : Longint;                  { Hilfsvariable zur PrÅfsummenbildung }
   i     : integer;

begin
    Summe := 2205;                     { Init PrÅfsumme mit beliebigem Wert }
                                   { Bilde PrÅfsumme aus Original-Copyright }
    for i := 1 to Length (Copyrigt1) do
        Summe := Summe+I*Ord(Copyrigt1[i]);
    P1 := Summe;                    { öbergabe PrÅfsumme als Funktionswert }
end;

function P2: Longint;         	     { Bildet PrÅfsumme P aus Copyright     }
Var
   Summe : Longint;                  { Hilfsvariable zur PrÅfsummenbildung }
   i     : integer;

begin
    Summe := 2205;                     { Init PrÅfsumme mit beliebigem Wert }
                                   { Bilde PrÅfsumme aus Original-Copyright }
    for i := 1 to Length (Copyrigt2) do
        Summe := Summe+I*Ord(Copyrigt2[i]);
    P2 := Summe;                   { öbergabe PrÅfsumme als Funktionswert }
end;

function Copyright1: String;           { Bilde Schutzvermerk aus Chiffrat }
var
   n: Byte;                        { Ordinalwert eines Zeichens im Chiffrat }
   i: integer;

begin
     X     := 4711;                   { Initialwert fÅr Ps.Zufallszahlengen }
     S     := '';              { Initialisiere Schutzvermerk als Nullstring }

     for i := 1 to Length (Chiffrat1) do
     begin                   { Chiffriere byteweise nach Vernam-Algorithmus }
       	n:=Ord(Chiffrat1[i]) XOR Zufallsbits;
        s:=s+Chr(n);                { Bilde Schutztext aus mehreren Zeichen }
     end;
     CopyRight1:=s;          { öbernahme Schutztext als gen. Zeichenfolge }
end;

function Copyright2: String;           { Bilde Schutzvermerk aus Chiffrat }
var
   n: Byte;                        { Ordinalwert eines Zeichens im Chiffrat }
   i: integer;

begin
     X     := 4711;                   { Initialwert fÅr Ps.Zufallszahlengen }
     S     := '';              { Initialisiere Schutzvermerk als Nullstring }

     for i := 1 to Length (Chiffrat2) do
     begin                   { Chiffriere byteweise nach Vernam-Algorithmus }
       	n:=Ord(Chiffrat2[i]) XOR Zufallsbits;
        s:=s+Chr(n);                { Bilde Schutztext aus mehreren Zeichen }
     end;
     CopyRight2:=s;          { öbernahme Schutztext als gen. Zeichenfolge }
end;

function Modifiziert: Boolean;        { PrÅfroutine, ob Copyright in        }
                                      { Maschienenprogram modifiziert       }
begin
     modifiziert := ((Q1 <> Chiffrat1) OR (P1 <> Csumme1)) OR
                    ((Q2 <> Chiffrat2) OR (P2 <> Csumme2));
end;

end.
