unit wsession;

{ The queries of wServer that carry values. The original wrote dates, times and names into the SQL text:
  - Access reads #12/05/2001# as December 5, so on a Windows with the day first the session got the wrong date;
  - an apostrophe in a name broke the command, and SQL typed as a password opened the program;
  - FireDAC takes the colons of #15:04:24# for parameters.
  Parameters have none of these problems. }

interface

uses
  FireDAC.Comp.Client;

{ Leaves the query open on the record found. Table is MS_USER or MS_MEMBER. }
function FindLogin(Query: TFDQuery; const Table, UserName, Password: string): Boolean;

function RevenueOf(Query: TFDQuery; Day: TDateTime): Integer;

{ Started is the text shown on the screen. It is empty or 00:00 when nobody logged in. }
procedure StoreSession(Query: TFDQuery; Ended: TDateTime; const Started, Minutes, UserName: string;
  ComputerNumber: Integer; const Amount: string);

implementation

uses
  System.SysUtils, Data.DB, FireDAC.Stan.Param;

function FindLogin(Query: TFDQuery; const Table, UserName, Password: string): Boolean;
begin
  Query.Close;
  Query.SQL.Text := 'SELECT * FROM ' + Table + ' WHERE USERNAME = :USERNAME AND PASSWORD = :PASSWORD';
  Query.ParamByName('USERNAME').AsString := UserName;
  Query.ParamByName('PASSWORD').AsString := Password;
  Query.Open;
  Result := not Query.IsEmpty;
end;

function RevenueOf(Query: TFDQuery; Day: TDateTime): Integer;
begin
  Query.Close;
  Query.SQL.Text := 'SELECT SUM(AMOUNT) AS SUMAMOUNT FROM TX_INTERNET WHERE TXDATE = :TXDATE';
  Query.ParamByName('TXDATE').AsDateTime := Trunc(Day);
  Query.Open;
  Result := Query.FieldByName('SUMAMOUNT').AsInteger;
end;

procedure StoreSession(Query: TFDQuery; Ended: TDateTime; const Started, Minutes, UserName: string;
  ComputerNumber: Integer; const Amount: string);
begin
  Query.Close;
  Query.SQL.Text := 'INSERT INTO TX_INTERNET (TXNO, TXDATE, TXTIME, TXSTART, TXEND, DURATION, USERNAME, ' +
    'COMPUTERNO, AMOUNT) VALUES (1, :TXDATE, :TXTIME, :TXSTART, :TXEND, :DURATION, :USERNAME, :COMPUTERNO, :AMOUNT)';
  Query.ParamByName('TXDATE').AsDateTime := Trunc(Ended);
  Query.ParamByName('TXTIME').AsDateTime := Frac(Ended);
  Query.ParamByName('TXSTART').AsDateTime := Frac(StrToTimeDef(Started, 0));
  Query.ParamByName('TXEND').AsDateTime := Frac(Ended);
  Query.ParamByName('DURATION').AsInteger := StrToIntDef(Minutes, 0);
  Query.ParamByName('USERNAME').AsString := UserName;
  Query.ParamByName('COMPUTERNO').AsInteger := ComputerNumber;
  Query.ParamByName('AMOUNT').AsInteger := StrToIntDef(Amount, 0);
  Query.ExecSQL;
end;

end.
