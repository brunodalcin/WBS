unit wcrypt;

{ The scrambling that wClient, wServer and SSNG had each in a copy of its own.

  It works on the codes of single bytes. In 2001 a String had one byte per letter. Now a letter has two, so the
  arithmetic is done on AnsiString, and the bytes on the network and in the serial numbers stay those of 2001.
  tests/WireTest.dpr compares them with what the original routines give. }

interface

{ Text of the network protocol, in the code page of Windows. }
function Encrypt(const St: string): AnsiString;
function Decrypt(const St: AnsiString): string;

{ Serial numbers. They are kept as text in the database, and were always written in code page 1252. }
function SimpleEncrypt(const St: string): string;
function SimpleDecrypt(const St: string; out Plain: string): Boolean;

implementation

type
  TSerial = type AnsiString(1252);

function Encrypt(const St: string): AnsiString;
var
  I: Integer;
begin
  Result := AnsiString(St);
  for I := 1 to Length(Result) do
    Result[I] := AnsiChar(((Ord(Result[I]) - 17) xor $25) and $FF);
end;

function Decrypt(const St: AnsiString): string;
var
  I: Integer;
  Plain: AnsiString;
begin
  Plain := St;
  for I := 1 to Length(Plain) do
    Plain[I] := AnsiChar(((Ord(Plain[I]) xor $25) + 17) and $FF);
  Result := string(Plain);
end;

function StringSwap(const St: TSerial): TSerial;
var
  I: Integer;
  Other: AnsiChar;
begin
  Result := St;
  for I := 1 to Length(St) do
    Result[I] := St[Length(St) - I + 1];
  I := 1;
  while I <= Length(Result) do
  begin
    Other := Result[I];
    Result[I] := Result[Length(Result) - I + 1];
    Result[Length(Result) - I + 1] := Other;
    Inc(I, 4);
  end;
end;

function CheckLetters(const St: TSerial): TSerial;
var
  I, Sum: Integer;
begin
  Sum := 0;
  for I := 1 to Length(St) do
    Inc(Sum, Ord(St[I]));
  SetLength(Result, 4);
  Result[1] := AnsiChar(Sum mod 15 + 53);
  Result[2] := AnsiChar(Sum mod 17 + 53);
  Result[3] := AnsiChar(Sum mod 21 + 53);
  Result[4] := AnsiChar(Sum mod 23 + 53);
end;

function SimpleEncrypt(const St: string): string;
var
  I: Integer;
  Serial: TSerial;
begin
  Serial := StringSwap(TSerial(St));
  for I := 1 to Length(Serial) do
    Serial[I] := AnsiChar((Ord(Serial[I]) + 20) and $FF);
  Result := string(Serial) + string(CheckLetters(Serial));
end;

function SimpleDecrypt(const St: string; out Plain: string): Boolean;
var
  I: Integer;
  Serial, Letters: TSerial;
begin
  Plain := '';
  Serial := TSerial(St);
  Letters := Copy(Serial, Length(Serial) - 3, 4);
  Serial := Copy(Serial, 1, Length(Serial) - 4);
  Result := Letters = CheckLetters(Serial);
  if not Result then
    Exit;
  Serial := StringSwap(Serial);
  for I := 1 to Length(Serial) do
    Serial[I] := AnsiChar((Ord(Serial[I]) - 20) and $FF);
  Plain := string(Serial);
end;

end.
