{ Verbatim from the 2001 sources: Client/MAIN.PAS (Encrypt, Decrypt) and SerialGenerator/SSNG1.PAS (the rest). }
function Encrypt(St : String) : String;
var XiS : Integer; StZ : String;
begin
  If Length(St)> 0 then For XiS := 1 to Length(St) do begin
      St[XiS] := Chr((Ord(St[XiS]) - 17) XOR $25);
  end;
  Encrypt := St;
end;

function Decrypt(St : String) : String;
var XiS : integer; StZ : String;
begin
  If Length(St)> 0 then For XiS := 1 to Length(St) do begin
    St[XiS] := Chr((Ord(St[XiS]) XOR $25) + 17);
  end;
  Decrypt := St;
end;

procedure SwapChar(Var St1, St2 : Char);
var ST : Char;
begin
   ST  := St1; St1 := St2; St2 := ST;
end;

function StringSwap(St : String) : String;
var XiS : Integer; StZ : String;
begin
  StZ := '';
  If Length(St) > 0 then For XiS := 1 to Length(St) do
    StZ := StZ + St[Length(St)-XiS+1];
  XiS := 1;
  repeat
      SwapChar(StZ[XiS],StZ[Length(StZ)-XiS+1]);
      Inc(XiS,4);
  until XiS > Length(StZ);
  StringSwap := StZ;
end;

function SimpleEncrypt(St : String) : String;
var XiS, CRC : Integer; St2 : String; StA, StB, StC, StD : Char;
begin
  St := StringSwap(St);
  If Length(St)> 0 then For XiS := 1 to Length(St) do begin
      St[XiS] := Chr(Ord(St[XiS]) + 20);
  end;
  // add 4 char as CRC

  CRC := 0;
  For XiS := 1 to Length(St) do
    CRC := CRC+Ord(St[XiS]);

  StA := Chr((CRC MOD 15)+53);
  StB := Chr((CRC MOD 17)+53);
  StC := Chr((CRC MOD 21)+53);
  StD := Chr((CRC MOD 23)+53);
  St2 := StA+StB+StC+StD;

  SimpleEncrypt := St+St2;
end;

function SimpleDecrypt(St : String) : String;
var XiS, CRC : integer; St2 : String; StA, StB, StC, StD : Char;
begin
  // check and remove 4 CRC char
  St2 := Copy(St,Length(St)-3,4);
  St  := Copy(St,1,Length(St)-4);

  CRC := 0;
  For XiS := 1 to Length(St) do
    CRC := CRC+Ord(St[XiS]);

  StA := Chr((CRC MOD 15)+53);
  StB := Chr((CRC MOD 17)+53);
  StC := Chr((CRC MOD 21)+53);
  StD := Chr((CRC MOD 23)+53);

  If St2 <> StA+StB+StC+StD then
    SimpleDecrypt := 'Wrong CRC'
  else
    begin
      St := StringSwap(St);
      If Length(St)> 0 then For XiS := 1 to Length(St) do begin
        St[XiS] := Chr(Ord(St[XiS]) - 20);
      end;
      SimpleDecrypt := St;
    end;
end;

