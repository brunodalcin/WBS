object wServerForm: TwServerForm
  Left = 200
  Top = 120
  Caption = 'Warnet Billing Server'
  ClientHeight = 668
  ClientWidth = 1002
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Menu = MainMenu1
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  object gbClient01: TGroupBox
    Left = 8
    Top = 4
    Width = 192
    Height = 122
    Caption = 'CLIENT01'
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edtMulai01: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label2: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edtWaktu01: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label3: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edtBiaya01: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine01: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label4: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc01: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label5: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill01: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label6: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg01: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset01: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans01: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl01: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl01Click
    end
    object btnKill01: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill01Click
    end
    object btnSetup01: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup01Click
    end
  end
  object gbClient02: TGroupBox
    Left = 206
    Top = 4
    Width = 192
    Height = 122
    Caption = 'CLIENT02'
    TabOrder = 1
    object Label8: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai02: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label9: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu02: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label10: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya02: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine02: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label11: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc02: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label12: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill02: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label13: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg02: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset02: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans02: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl02: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl02Click
    end
    object btnKill02: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill02Click
    end
    object btnSetup02: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup02Click
    end
  end
  object gbClient03: TGroupBox
    Left = 404
    Top = 4
    Width = 192
    Height = 122
    Caption = 'CLIENT03'
    TabOrder = 2
    object Label14: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai03: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label15: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu03: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label16: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya03: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine03: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label17: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc03: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label18: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill03: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label19: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg03: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset03: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans03: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl03: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl03Click
    end
    object btnKill03: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill03Click
    end
    object btnSetup03: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup03Click
    end
  end
  object gbClient04: TGroupBox
    Left = 602
    Top = 4
    Width = 192
    Height = 122
    Caption = 'CLIENT04'
    TabOrder = 3
    object Label32: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai04: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label33: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu04: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label34: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya04: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine04: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label35: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc04: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label36: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill04: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label37: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg04: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset04: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans04: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl04: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl04Click
    end
    object btnKill04: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill04Click
    end
    object btnSetup04: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup04Click
    end
  end
  object gbClient05: TGroupBox
    Left = 800
    Top = 4
    Width = 192
    Height = 122
    Caption = 'CLIENT05'
    TabOrder = 4
    object Label26: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai05: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label27: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu05: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label28: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya05: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine05: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label29: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc05: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label30: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill05: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label31: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg05: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset05: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans05: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl05: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl05Click
    end
    object btnKill05: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill05Click
    end
    object btnSetup05: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup05Click
    end
  end
  object gbClient06: TGroupBox
    Left = 8
    Top = 130
    Width = 192
    Height = 122
    Caption = 'CLIENT06'
    TabOrder = 5
    object Label20: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai06: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label21: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu06: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label22: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya06: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine06: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label23: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc06: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label24: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill06: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label25: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg06: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset06: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans06: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl06: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl06Click
    end
    object btnKill06: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill06Click
    end
    object btnSetup06: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup06Click
    end
  end
  object gbClient07: TGroupBox
    Left = 206
    Top = 130
    Width = 192
    Height = 122
    Caption = 'CLIENT07'
    TabOrder = 6
    object Label50: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai07: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label51: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu07: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label52: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya07: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine07: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label53: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc07: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label54: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill07: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label55: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg07: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset07: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans07: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl07: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl07Click
    end
    object btnKill07: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill07Click
    end
    object btnSetup07: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup07Click
    end
  end
  object gbClient08: TGroupBox
    Left = 404
    Top = 130
    Width = 192
    Height = 122
    Caption = 'CLIENT08'
    TabOrder = 7
    object Label44: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai08: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label45: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu08: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label46: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya08: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine08: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label47: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc08: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label48: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill08: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label49: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg08: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset08: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans08: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl08: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl08Click
    end
    object btnKill08: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill08Click
    end
    object btnSetup08: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup08Click
    end
  end
  object gbClient09: TGroupBox
    Left = 602
    Top = 130
    Width = 192
    Height = 122
    Caption = 'CLIENT09'
    TabOrder = 8
    object Label38: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai09: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label39: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu09: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label40: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya09: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine09: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label41: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc09: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label42: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill09: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label43: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg09: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset09: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans09: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl09: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl09Click
    end
    object btnKill09: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill09Click
    end
    object btnSetup09: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup09Click
    end
  end
  object gbClient10: TGroupBox
    Left = 800
    Top = 130
    Width = 192
    Height = 122
    Caption = 'CLIENT10'
    TabOrder = 9
    object Label68: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai10: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label69: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu10: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label70: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya10: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine10: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label71: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc10: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label72: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill10: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label73: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg10: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset10: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans10: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl10: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl10Click
    end
    object btnKill10: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill10Click
    end
    object btnSetup10: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup10Click
    end
  end
  object gbClient11: TGroupBox
    Left = 8
    Top = 256
    Width = 192
    Height = 122
    Caption = 'CLIENT11'
    TabOrder = 10
    object Label62: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai11: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label63: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu11: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label64: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya11: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine11: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label65: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc11: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label66: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill11: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label67: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg11: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset11: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans11: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl11: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl11Click
    end
    object btnKill11: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill11Click
    end
    object btnSetup11: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup11Click
    end
  end
  object gbClient12: TGroupBox
    Left = 206
    Top = 256
    Width = 192
    Height = 122
    Caption = 'CLIENT12'
    TabOrder = 11
    object Label56: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai12: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label57: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu12: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label58: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya12: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine12: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label59: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc12: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label60: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill12: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label61: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg12: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset12: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans12: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl12: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
      OnClick = btnDisabl12Click
    end
    object btnKill12: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
      OnClick = btnKill12Click
    end
    object btnSetup12: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
      OnClick = btnSetup12Click
    end
  end
  object gbClient13: TGroupBox
    Left = 404
    Top = 256
    Width = 192
    Height = 122
    Caption = 'CLIENT13'
    TabOrder = 12
    object Label77: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai13: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label78: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu13: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label79: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya13: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine13: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label80: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc13: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label81: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill13: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label82: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg13: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset13: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans13: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl13: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
    end
    object btnKill13: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
    end
    object btnSetup13: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
    end
  end
  object gbClient14: TGroupBox
    Left = 602
    Top = 256
    Width = 192
    Height = 122
    Caption = 'CLIENT14'
    TabOrder = 13
    object Label83: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai14: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label84: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu14: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label85: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya14: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine14: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label86: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc14: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label87: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill14: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label88: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg14: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset14: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans14: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl14: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
    end
    object btnKill14: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
    end
    object btnSetup14: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
    end
  end
  object gbClient15: TGroupBox
    Left = 800
    Top = 256
    Width = 192
    Height = 122
    Caption = 'CLIENT15'
    TabOrder = 14
    object Label89: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai15: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label90: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu15: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label91: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya15: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine15: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label92: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc15: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label93: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill15: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label94: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg15: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset15: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans15: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl15: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
    end
    object btnKill15: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
    end
    object btnSetup15: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
    end
  end
  object gbClient16: TGroupBox
    Left = 8
    Top = 382
    Width = 192
    Height = 122
    Caption = 'CLIENT16'
    TabOrder = 15
    object Label95: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai16: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label96: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu16: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label97: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya16: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine16: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label98: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc16: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label99: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill16: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label100: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg16: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset16: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans16: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl16: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
    end
    object btnKill16: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
    end
    object btnSetup16: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
    end
  end
  object gbClient17: TGroupBox
    Left = 206
    Top = 382
    Width = 192
    Height = 122
    Caption = 'CLIENT17'
    TabOrder = 16
    object Label101: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai17: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label102: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu17: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label103: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya17: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine17: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label104: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc17: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label105: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill17: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label106: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg17: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset17: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans17: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl17: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
    end
    object btnKill17: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
    end
    object btnSetup17: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
    end
  end
  object gbClient18: TGroupBox
    Left = 404
    Top = 382
    Width = 192
    Height = 122
    Caption = 'CLIENT18'
    TabOrder = 17
    object Label107: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai18: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label108: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu18: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label109: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya18: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine18: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label110: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc18: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label111: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill18: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label112: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg18: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset18: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans18: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl18: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
    end
    object btnKill18: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
    end
    object btnSetup18: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
    end
  end
  object gbClient19: TGroupBox
    Left = 602
    Top = 382
    Width = 192
    Height = 122
    Caption = 'CLIENT19'
    TabOrder = 18
    object Label113: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai19: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label114: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu19: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label115: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya19: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine19: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label116: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc19: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label117: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill19: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label118: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg19: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset19: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans19: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl19: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
    end
    object btnKill19: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
    end
    object btnSetup19: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
    end
  end
  object gbClient20: TGroupBox
    Left = 800
    Top = 382
    Width = 192
    Height = 122
    Caption = 'CLIENT20'
    TabOrder = 19
    object Label119: TLabel
      Left = 8
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Mulai'
    end
    object edMulai20: TEdit
      Left = 44
      Top = 16
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Label120: TLabel
      Left = 8
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Waktu'
    end
    object edWaktu20: TEdit
      Left = 44
      Top = 38
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Label121: TLabel
      Left = 8
      Top = 64
      Width = 30
      Height = 13
      Caption = 'Biaya'
    end
    object edBiaya20: TEdit
      Left = 44
      Top = 60
      Width = 70
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object shpLine20: TShape
      Left = 126
      Top = 18
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label122: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = 'Line'
    end
    object shpAcc20: TShape
      Left = 126
      Top = 40
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label123: TLabel
      Left = 150
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object shpBill20: TShape
      Left = 126
      Top = 62
      Width = 17
      Height = 17
      Brush.Color = clNavy
      Shape = stCircle
    end
    object Label124: TLabel
      Left = 150
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Bill'
    end
    object btnMsg20: TButton
      Left = 6
      Top = 90
      Width = 30
      Height = 23
      Caption = 'MSG'
      TabOrder = 3
    end
    object btnReset20: TButton
      Left = 36
      Top = 90
      Width = 30
      Height = 23
      Caption = 'RST'
      TabOrder = 4
    end
    object btnTrans20: TButton
      Left = 66
      Top = 90
      Width = 30
      Height = 23
      Caption = 'TRX'
      TabOrder = 5
    end
    object btnDisabl20: TButton
      Left = 96
      Top = 90
      Width = 30
      Height = 23
      Caption = 'LCK'
      TabOrder = 6
    end
    object btnKill20: TButton
      Left = 126
      Top = 90
      Width = 30
      Height = 23
      Caption = 'KILL'
      TabOrder = 7
    end
    object btnSetup20: TButton
      Left = 156
      Top = 90
      Width = 30
      Height = 23
      Caption = 'INF'
      TabOrder = 8
    end
  end
  object Bevel1: TBevel
    Left = 8
    Top = 512
    Width = 984
    Height = 4
    Shape = bsTopLine
  end
  object gbGlobal: TGroupBox
    Left = 8
    Top = 518
    Width = 330
    Height = 142
    Caption = 'GLOBAL'
    TabOrder = 20
    object Label7: TLabel
      Left = 10
      Top = 20
      Width = 150
      Height = 13
      Caption = 'Pendapatan hari ini : Rp.'
    end
    object lblRevenue: TLabel
      Left = 150
      Top = 20
      Width = 24
      Height = 13
      Caption = '0,00'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label74: TLabel
      Left = 10
      Top = 42
      Width = 30
      Height = 13
      Caption = 'Print'
    end
    object lblPrint: TLabel
      Left = 50
      Top = 42
      Width = 6
      Height = 13
      Caption = '0'
    end
    object Label75: TLabel
      Left = 115
      Top = 42
      Width = 24
      Height = 13
      Caption = 'Scan'
    end
    object lblScan: TLabel
      Left = 155
      Top = 42
      Width = 6
      Height = 13
      Caption = '0'
    end
    object Label76: TLabel
      Left = 220
      Top = 42
      Width = 36
      Height = 13
      Caption = 'Disket'
    end
    object lblDisket: TLabel
      Left = 260
      Top = 42
      Width = 6
      Height = 13
      Caption = '0'
    end
    object btnBilling: TButton
      Left = 10
      Top = 66
      Width = 150
      Height = 28
      Caption = 'DISABLE BILL'
      TabOrder = 0
      OnClick = btnBillingClick
    end
    object btnBroadcast: TButton
      Left = 168
      Top = 66
      Width = 150
      Height = 28
      Caption = 'BROADCAST'
      TabOrder = 1
      OnClick = btnBroadcastClick
    end
    object btnReboot: TButton
      Left = 10
      Top = 100
      Width = 150
      Height = 28
      Caption = 'REBOOT'
      TabOrder = 2
      OnClick = btnRebootClick
    end
    object btnShutdown: TButton
      Left = 168
      Top = 100
      Width = 150
      Height = 28
      Caption = 'SHUTDOWN'
      TabOrder = 3
      OnClick = btnShutdownClick
    end
  end
  object memoBilling: TMemo
    Left = 346
    Top = 524
    Width = 318
    Height = 136
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 21
  end
  object Memo2: TMemo
    Left = 672
    Top = 524
    Width = 320
    Height = 106
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 22
    WordWrap = False
  end
  object Memo1: TMemo
    Left = 672
    Top = 636
    Width = 320
    Height = 24
    TabOrder = 23
    OnKeyDown = Memo1KeyDown
  end
  object MainMenu1: TMainMenu
    Left = 24
    Top = 24
    object mniAccess: TMenuItem
      Caption = '&Access'
      object mnuLogin: TMenuItem
        Caption = '&Login'
        OnClick = mnuLoginClick
      end
      object mnuLogout: TMenuItem
        Caption = 'Log&out'
        OnClick = mnuLogoutClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Caption = 'E&xit'
        OnClick = Exit1Click
      end
    end
    object mniMaintenance: TMenuItem
      Caption = '&Maintenance'
      object mnuMember: TMenuItem
        Caption = '&Member'
        OnClick = mnuMemberClick
      end
    end
    object mniControl: TMenuItem
      Caption = '&Control'
      object Broadcast1: TMenuItem
        Caption = '&Broadcast'
        OnClick = btnBroadcastClick
      end
      object SetHome1: TMenuItem
        Caption = 'Set &Home'
        OnClick = SetHome1Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Reboot1: TMenuItem
        Caption = '&Reboot'
        OnClick = btnRebootClick
      end
      object Shutdown1: TMenuItem
        Caption = '&Shutdown'
        OnClick = btnShutdownClick
      end
    end
    object mniReport: TMenuItem
      Caption = '&Report'
      object mnuTransaction: TMenuItem
        Caption = '&Transaction'
        OnClick = mnuTransactionClick
      end
      object mnuDailyRecapitulation: TMenuItem
        Caption = '&Daily Recapitulation'
        OnClick = mnuTransactionClick
      end
    end
    object mniSetting: TMenuItem
      Caption = '&Settings'
      object mnuUser: TMenuItem
        Caption = '&User'
        OnClick = mnuUserClick
      end
      object mnuComputer: TMenuItem
        Caption = '&Computer'
        OnClick = mnuComputerClick
      end
      object mnuCost: TMenuItem
        Caption = 'C&ost'
        OnClick = mnuCostClick
      end
    end
    object mnuHelp: TMenuItem
      Caption = '&Help'
      object mnuHelpContent: TMenuItem
        Caption = '&Content'
      end
      object mnuHomepage: TMenuItem
        Caption = '&Homepage'
        OnClick = mnuHomepageClick
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object mnuRegister: TMenuItem
        Caption = '&Register'
        OnClick = mnuRegisterClick
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object mnuAbout: TMenuItem
        Caption = '&About'
        OnClick = mnuAboutClick
      end
    end
  end
  object ServerSocket: TServerSocket
    Active = False
    Port = 1024
    ServerType = stNonBlocking
    OnAccept = ServerSocketAccept
    OnClientConnect = ServerSocketClientConnect
    OnClientDisconnect = ServerSocketClientDisconnect
    OnClientRead = ServerSocketClientRead
    Left = 56
    Top = 24
  end
  object Timer1: TTimer
    Interval = 29000
    OnTimer = Timer1Timer
    Left = 88
    Top = 24
  end
  object Timer2: TTimer
    Interval = 60000
    OnTimer = Timer2Timer
    Left = 120
    Top = 24
  end
  object tmrMemo2: TTimer
    Interval = 900000
    OnTimer = tmrMemo2Timer
    Left = 152
    Top = 24
  end
  object Database1: TDatabase
    AliasName = 'wServer'
    DatabaseName = 'wserver_db'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 24
    Top = 56
  end
  object Query1: TQuery
    DatabaseName = 'wserver_db'
    Left = 56
    Top = 56
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 88
    Top = 56
  end
  object dbX: TDatabase
    AliasName = 'wServer'
    DatabaseName = 'wserver_db_x'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 120
    Top = 56
  end
  object tblX: TTable
    DatabaseName = 'wserver_db_x'
    TableName = 'MS_SETUP'
    Left = 152
    Top = 56
  end
  object DataSource2: TDataSource
    DataSet = tblX
    Left = 184
    Top = 56
  end
end
