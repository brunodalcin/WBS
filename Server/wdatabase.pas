unit wdatabase;

{ Takes the place of the BDE alias and of the ODBC data source that had to be created by hand.
  The forms ask for the connection by name: ConnectionDefName = 'wServer'. }

interface

const
  ConnectionName = 'wServer';

{ The .mdb given with /db:FILE, or WSERVA1.MDB beside the program or in a folder above it. }
function DatabaseFile: string;

{ Call once, before any connection is opened. }
procedure SetupDatabase(const FileName: string);

implementation

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Def, FireDAC.Stan.Async, FireDAC.Stan.Option, FireDAC.Phys,
  FireDAC.Phys.MSAcc, FireDAC.Phys.MSAccDef, FireDAC.DApt, FireDAC.Comp.Client;

function DatabaseFile: string;
var
  Folder, Parent: string;
begin
  if FindCmdLineSwitch('db', Result) then
    Exit(ExpandFileName(Result));
  Folder := ExtractFileDir(ParamStr(0));
  repeat
    Result := IncludeTrailingPathDelimiter(Folder) + 'WSERVA1.MDB';
    if FileExists(Result) then
      Exit;
    Parent := ExtractFileDir(Folder);
    if Parent = Folder then
      Exit(IncludeTrailingPathDelimiter(ExtractFileDir(ParamStr(0))) + 'WSERVA1.MDB');
    Folder := Parent;
  until False;
end;

procedure SetupDatabase(const FileName: string);
var
  Params: TStringList;
begin
  { The BDE saved an empty text as NULL. FireDAC would save '', which Access refuses in most of these fields. }
  FDManager.FormatOptions.StrsEmpty2Null := True;
  Params := TStringList.Create;
  try
    Params.Values['Database'] := FileName;
    FDManager.AddConnectionDef(ConnectionName, 'MSAcc', Params);
  finally
    Params.Free;
  end;
end;

end.
