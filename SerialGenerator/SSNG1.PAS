unit ssng1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls;

type
  TfrmSSNG = class(TForm)
    edtCN: TEdit;
    edtHDD: TEdit;
    edtDate: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    btnGenerate: TButton;
    btnGetHDD: TButton;
    btnTest: TButton;
    edtSN: TEdit;
    Memo1: TMemo;
    DateTimePicker1: TDateTimePicker;
    Label5: TLabel;
    DateTimePicker2: TDateTimePicker;
    Label6: TLabel;
    edtPassword: TEdit;
    procedure btnGetHDDClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnGenerateClick(Sender: TObject);
    procedure btnTestClick(Sender: TObject);
    procedure DateTimePicker2Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSSNG: TfrmSSNG;

implementation

uses wcrypt;

{$R *.DFM}

function SerialCheck(vSN, vCN, vHDD, vDate : String) : Boolean;
var SZ1, SZ2, vPlain : String;
begin
    frmSSNG.Memo1.Lines.Add('vDate : '+vDate);
    frmSSNG.Memo1.Lines.Add('Plain vSN : '+vSN);

  If NOT SimpleDecrypt(vSN, vPlain) then vPlain := 'Wrong CRC';
  vSN := vPlain;
    frmSSNG.Memo1.Lines.Add('Decrypted vSN : '+vSN);

  SZ1 := Copy(vSN,Length(vSN)-5,6); {Date}
    frmSSNG.Memo1.Lines.Add('Decrypted SZ1 : '+SZ1);

  SZ2 := Copy(vSN,1,Length(vSN)-6);      {vCN+vHDD}
    frmSSNG.Memo1.Lines.Add('Decrypted SZ2 : '+SZ2);

  SerialCheck := (vDate <= SZ1) AND (SZ2 = vCN+vHDD);
end;

procedure TfrmSSNG.btnGetHDDClick(Sender: TObject);
var
  a, b : dword;
  Buffer  : array [0..255] of char;
  W : Dword;
begin
  try
    if GetVolumeInformation('c:\', Buffer, Length(Buffer), @Tag , a, b, nil, 0) then
      begin
         W := Tag;
         edtHDD.Text := IntToStr(W);
      end
  except
    on E: Exception do MessageDlg(E.Message,mtError,[mbOk],0);
  end;
end;

procedure TfrmSSNG.FormCreate(Sender: TObject);
begin
   Memo1.Clear;
   btnGetHDDClick(Self);
   edtDate.Text := FormatDateTime('yyyymm',Date);
end;

function ShiftString(St : String; ShiftCount : Integer) : String;
var XiS : Integer;
begin
   If Length(St) > 0 then
     For XiS := 1 to Length(St) do
       St[XiS] := Chr(Ord(St[XiS])-ShiftCount);
   ShiftString := St;
end;

procedure TfrmSSNG.btnGenerateClick(Sender: TObject);
begin
  If edtPassword.Text = ShiftString('43573',3) then
    edtSN.Text := SimpleEncrypt(Trim(edtCN.Text)+Trim(edtHDD.Text)+Trim(edtDate.Text))
  else
    edtSN.Text := 'Wrong Password';

  // the password is '10240'

end;

procedure TfrmSSNG.btnTestClick(Sender: TObject);
begin
  If SerialCheck(Trim(edtSN.Text), Trim(edtCN.Text), Trim(edtHDD.Text), FormatDateTime('yyyymm',DateTimePicker1.Date)) then
    Memo1.Lines.Add('Test Victoriously Succeed :)')
  else
    Memo1.Lines.Add('Test Failed Miserably! :(')
end;

procedure TfrmSSNG.DateTimePicker2Change(Sender: TObject);
begin
  edtDate.Text := FormatDateTime('yyyymm',DateTimePicker2.Date)
end;

end.
