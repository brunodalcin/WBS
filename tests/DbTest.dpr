program DbTest;
{ Adds, changes and deletes a record in each table that has a screen, and stores a session, as wServer does.
  Works on a copy: DbTest FILE.MDB }
{$APPTYPE CONSOLE}
uses
  System.SysUtils, System.DateUtils, System.IOUtils, Data.DB, FireDAC.Comp.Client, FireDAC.ConsoleUI.Wait,
  wdatabase in '..\Server\wdatabase.pas',
  wsession in '..\Server\wsession.pas';

var
  Bad: Integer = 0;
  Connection: TFDConnection;

procedure Check(Good: Boolean; const What: string);
begin
  if Good then
    WriteLn('ok   ', What)
  else
  begin
    WriteLn('BAD  ', What);
    Inc(Bad);
  end;
end;

procedure Crud(const Table: string; const Names, Values, Changed: TArray<string>);
var
  T: TFDTable;
  I, Id, Before: Integer;

  procedure Reopen;
  begin
    Connection.Connected := False;
    Connection.Connected := True;
    T.Active := True;
  end;

  function Same(const Want: TArray<string>): Boolean;
  var
    N: Integer;
  begin
    Result := True;
    for N := 0 to High(Names) do
      Result := Result and (T.FieldByName(Names[N]).AsString = Want[N]) and (T.FieldByName(Names[N]).IsNull = (Want[N] = ''));
  end;

begin
  T := TFDTable.Create(nil);
  try
    T.Connection := Connection;
    T.TableName := Table;
    T.IndexFieldNames := 'ID';
    Reopen;
    T.Last;
    Before := T.RecordCount;
    T.Insert;
    for I := 0 to High(Names) do
      T.FieldByName(Names[I]).AsString := Values[I];
    T.Post;
    Reopen;
    T.Last;
    Id := T.FieldByName('ID').AsInteger;
    Check((T.RecordCount = Before + 1) and Same(Values), Table + ': add');
    T.Edit;
    for I := 0 to High(Names) do
      T.FieldByName(Names[I]).AsString := Changed[I];
    T.Post;
    Reopen;
    Check(T.Locate('ID', Id, []) and Same(Changed), Table + ': change');
    T.Delete;
    Reopen;
    T.Last;
    Check((T.RecordCount = Before) and not T.Locate('ID', Id, []), Table + ': delete');
  finally
    T.Free;
  end;
end;

procedure Sessions;
var
  Q: TFDQuery;
  Day: TDateTime;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := Connection;
    Day := EncodeDate(2026, 5, 12);      // 12 May, or 5 December for who reads the month first
    Check(RevenueOf(Q, Day) = 0, 'revenue of a day with no session');
    StoreSession(Q, Day + EncodeTime(15, 4, 24, 0), '14:03:35', '61', 'JOS'#$00C9, 7, '5083');
    StoreSession(Q, Day + EncodeTime(23, 59, 59, 0), '', '1', 'O''NEIL', 20, '2000');
    Check(RevenueOf(Q, Day) = 7083, 'revenue of the day');
    Check(RevenueOf(Q, EncodeDate(2026, 12, 5)) = 0, 'day and month not swapped');
    Q.Close;
    Q.SQL.Text := 'SELECT * FROM TX_INTERNET ORDER BY ID';
    Q.Open;
    Q.Last;
    Q.Prior;
    Check(Q.FieldByName('USERNAME').AsString = 'JOS'#$00C9, 'accents in the name');
    Check(FormatDateTime('yyyy-mm-dd hh:nn:ss', Q.FieldByName('TXSTART').AsDateTime) = '1899-12-30 14:03:35',
      'time stored without a day, as the records of 2001');
    Check(FormatDateTime('yyyy-mm-dd hh:nn:ss', Q.FieldByName('TXDATE').AsDateTime) = '2026-05-12 00:00:00', 'date');
  finally
    Q.Free;
  end;
end;

procedure Logins;
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := Connection;
    Check(FindLogin(Q, 'MS_USER', 'ADMIN', 'ADMIN') and (Q.FieldByName('GRANT').AsString = 'ADM'), 'login of the operator');
    Check(not FindLogin(Q, 'MS_USER', 'ADMIN', 'x'), 'wrong password');
    Check(FindLogin(Q, 'MS_MEMBER', 'VIP', 'VIP') and (Q.FieldByName('MEMBERTYPE').AsString = 'V'), 'login of a member');
    Check(not FindLogin(Q, 'MS_USER', 'ADMIN', ''' OR ''1''=''1'), 'SQL in the password');
  finally
    Q.Free;
  end;
end;

var
  Copied: string;
begin
  try
    Copied := TPath.GetTempFileName;
    TFile.Copy(ParamStr(1), Copied, True);
    SetupDatabase(Copied);
    Connection := TFDConnection.Create(nil);
    try
      Connection.ConnectionDefName := ConnectionName;
      Connection.LoginPrompt := False;
      Connection.Connected := True;
      Logins;
      Crud('MS_MEMBER', ['USERNAME', 'PASSWORD', 'MEMBERTYPE', 'STATUS', 'NAME', 'CITY'],
        ['JOS'#$00C9, 'SENHA', 'M', 'E', '', 'Bras'#$00ED'lia'], ['JOSE', 'X', 'V', 'D', 'Jos'#$00E9, '']);
      Crud('MS_COST', ['MBRTYPE', 'TRXTYPE', 'TRXDESC', 'TRXCOST', 'TRXMINCOST', 'TRXFREECOST'],
        ['V', 'DSK', 'Disket', '2250', '0', '0'], ['V', 'DSK', '', '1', '2', '3']);
      Crud('MS_COMPUTER', ['COMPUTERNUMBER', 'COMPUTERNAME', 'IPADDRESS', 'STATUS'],
        ['2', 'PC02', '192.168.0.2', 'E'], ['3', 'PC03', '192.168.0.3', 'D']);
      Crud('MS_USER', ['USERNAME', 'PASSWORD', 'GRANT', 'STATUS'],
        ['OPR3', 'OPR3', 'OPR', 'E'], ['OPR4', 'P', 'ADM', 'D']);
      Sessions;
    finally
      Connection.Free;
      TFile.Delete(Copied);
    end;
  except
    on E: Exception do
    begin
      WriteLn('BAD  ', E.ClassName, ': ', E.Message);
      Inc(Bad);
    end;
  end;
  WriteLn(Bad, ' bad');
  if Bad > 0 then
    Halt(1);
end.
