program WireTest;
{ Compares the migrated routines with expected.txt, which the routines of 2001 wrote (see Baseline.dpr). }
{$APPTYPE CONSOLE}
uses
  System.SysUtils,
  wcrypt in '..\Shared\wcrypt.pas';

type
  TBytes1252 = type AnsiString(1252);

function Hex(const S: RawByteString): string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to Length(S) do
    Result := Result + IntToHex(Ord(S[I]), 2);
end;

function Bytes(const H: string): TBytes1252;
var
  I: Integer;
begin
  SetLength(Result, Length(H) div 2);
  for I := 1 to Length(Result) do
    Result[I] := AnsiChar(StrToInt('$' + Copy(H, I * 2 - 1, 2)));
end;

var
  F: TextFile;
  Line, Plain, Got: string;
  Part: TArray<string>;
  Count, Bad: Integer;
begin
  Count := 0;
  Bad := 0;
  AssignFile(F, ParamStr(1));
  Reset(F);
  while not Eof(F) do
  begin
    ReadLn(F, Line);
    if Line = '' then
      Continue;
    Part := Line.Split([' ']);
    case Part[0][1] of
      'E': Got := Hex(Encrypt(string(Bytes(Part[1]))));
      'D': Got := Hex(TBytes1252(Decrypt(AnsiString(Bytes(Part[1])))));
      'S': Got := Hex(TBytes1252(SimpleEncrypt(string(Bytes(Part[1])))));
      'U': if SimpleDecrypt(string(Bytes(Part[1])), Plain) then
             Got := Hex(TBytes1252(Plain))
           else
             Got := Hex(TBytes1252('Wrong CRC'));
    end;
    Inc(Count);
    if Got <> Part[2] then
    begin
      Inc(Bad);
      WriteLn('DIFFERENT ', Line, ' got ', Got);
    end;
  end;
  CloseFile(F);
  WriteLn(Count - Bad, ' of ', Count, ' as in 2001');
  if (Bad > 0) or (Count = 0) then
    Halt(1);
end.
