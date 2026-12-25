program Baseline;
{ Records what the routines of 2001 do. Free Pascal compiles them with one byte per letter, as Delphi 5 did.
  In a Unicode Delphi the same program shows what breaks when nothing is changed. }
{$APPTYPE CONSOLE}
{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}
{$R-}{$Q-}
uses SysUtils;

type
{$IFDEF FPC}
  TWire = AnsiString;
{$ELSE}
  TWire = type AnsiString(1252);
{$ENDIF}

{$I original.inc}

function Hex(const S: TWire): string;
var I: Integer;
begin
  Result := '';
  for I := 1 to Length(S) do Result := Result + IntToHex(Ord(S[I]), 2);
end;

function Bytes(const H: string): TWire;
var I: Integer;
begin
  SetLength(Result, Length(H) div 2);
  for I := 1 to Length(Result) do Result[I] := AnsiChar(StrToInt('$' + Copy(H, I * 2 - 1, 2)));
end;

var
  F: TextFile;
  Line, Kind, Data: string;
begin
  AssignFile(F, ParamStr(1));
  Reset(F);
  while not Eof(F) do
  begin
    ReadLn(F, Line);
    if Line = '' then Continue;
    Kind := Copy(Line, 1, 1);
    Data := Copy(Line, 3, MaxInt);
    if Kind = 'E' then WriteLn(Line, ' ', Hex(TWire(Encrypt(string(Bytes(Data))))))
    else if Kind = 'D' then WriteLn(Line, ' ', Hex(TWire(Decrypt(string(Bytes(Data))))))
    else if Kind = 'S' then WriteLn(Line, ' ', Hex(TWire(SimpleEncrypt(string(Bytes(Data))))))
    else if Kind = 'U' then WriteLn(Line, ' ', Hex(TWire(SimpleDecrypt(string(Bytes(Data))))));
  end;
  CloseFile(F);
end.
