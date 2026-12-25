object wClientForm: TwClientForm
  Left = 200
  Top = 120
  Caption = 'Warnet Billing Client'
  ClientHeight = 440
  ClientWidth = 640
  Color = clTeal
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  BorderIcons = []
  BorderStyle = bsNone
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  object Panel1: TPanel
    Left = 60
    Top = 20
    Width = 520
    Height = 400
    TabOrder = 0
    object Bevel2: TBevel
      Left = 8
      Top = 48
      Width = 504
      Height = 4
      Shape = bsTopLine
    end
    object Bevel5: TBevel
      Left = 8
      Top = 140
      Width = 504
      Height = 4
      Shape = bsTopLine
    end
    object Bevel3: TBevel
      Left = 8
      Top = 216
      Width = 504
      Height = 4
      Shape = bsTopLine
    end
    object Label4: TLabel
      Left = 12
      Top = 16
      Width = 126
      Height = 13
      Caption = 'Warnet Billing System'
      Cursor = crHandPoint
      OnClick = Label4Click
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDateTime: TLabel
      Left = 330
      Top = 16
      Width = 6
      Height = 13
      Caption = '-'
    end
    object Label1: TLabel
      Left = 12
      Top = 64
      Width = 48
      Height = 13
      Caption = 'Username'
    end
    object edtUserName: TEdit
      Left = 90
      Top = 60
      Width = 150
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
    end
    object Label2: TLabel
      Left = 12
      Top = 90
      Width = 48
      Height = 13
      Caption = 'Password'
      OnClick = Label2Click
    end
    object edtPassword: TEdit
      Left = 90
      Top = 86
      Width = 150
      Height = 21
      CharCase = ecUpperCase
      PasswordChar = '*'
      TabOrder = 1
    end
    object Label3: TLabel
      Left = 12
      Top = 116
      Width = 30
      Height = 13
      Caption = 'Akses'
    end
    object edtMembership: TEdit
      Left = 90
      Top = 112
      Width = 150
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object btnConnect: TButton
      Left = 270
      Top = 60
      Width = 110
      Height = 30
      Caption = '&Mulai'
      Default = True
      TabOrder = 3
      OnClick = btnConnectClick
    end
    object btnDisconnect: TButton
      Left = 390
      Top = 60
      Width = 110
      Height = 30
      Caption = '&Selesai'
      Enabled = False
      TabOrder = 4
      OnClick = btnDisconnectClick
    end
    object btnMinimize: TButton
      Left = 270
      Top = 100
      Width = 110
      Height = 30
      Caption = 'Mi&nimize'
      Enabled = False
      TabOrder = 5
      OnClick = btnMinimizeClick
    end
    object btnExit: TButton
      Left = 390
      Top = 100
      Width = 110
      Height = 30
      Caption = 'E&xit'
      Visible = False
      TabOrder = 6
      OnClick = btnExitClick
    end
    object StaticText1: TStaticText
      Left = 12
      Top = 156
      Width = 50
      Height = 17
      Caption = 'Waktu'
      TabOrder = 20
    end
    object txtJam: TStaticText
      Left = 90
      Top = 156
      Width = 24
      Height = 17
      Caption = '00'
      TabOrder = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object StaticText2: TStaticText
      Left = 118
      Top = 156
      Width = 30
      Height = 17
      Caption = 'jam'
      TabOrder = 20
    end
    object txtMenit: TStaticText
      Left = 160
      Top = 156
      Width = 24
      Height = 17
      Caption = '00'
      TabOrder = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object StaticText4: TStaticText
      Left = 188
      Top = 156
      Width = 40
      Height = 17
      Caption = 'menit'
      TabOrder = 20
    end
    object StaticText3: TStaticText
      Left = 12
      Top = 184
      Width = 50
      Height = 17
      Caption = 'Biaya'
      TabOrder = 20
    end
    object StaticText5: TStaticText
      Left = 90
      Top = 184
      Width = 24
      Height = 17
      Caption = 'Rp.'
      TabOrder = 20
    end
    object txtBiaya: TStaticText
      Left = 118
      Top = 184
      Width = 100
      Height = 17
      Caption = '0'
      TabOrder = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object StaticText6: TStaticText
      Left = 390
      Top = 184
      Width = 110
      Height = 17
      Caption = 'Line / Akses / Billing'
      TabOrder = 20
    end
    object shpLine: TShape
      Left = 392
      Top = 154
      Width = 24
      Height = 24
      Shape = stCircle
    end
    object shpAkses: TShape
      Left = 426
      Top = 154
      Width = 24
      Height = 24
      Shape = stCircle
    end
    object shpBilling: TShape
      Left = 460
      Top = 154
      Width = 24
      Height = 24
      Shape = stCircle
    end
    object Memo1: TMemo
      Left = 8
      Top = 226
      Width = 504
      Height = 40
      ReadOnly = True
      TabOrder = 7
      OnKeyDown = Memo1KeyDown
    end
    object Memo2: TMemo
      Left = 8
      Top = 272
      Width = 504
      Height = 120
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 8
      WordWrap = False
    end
  end
  object ClientSocket: TClientSocket
    Active = False
    ClientType = ctNonBlocking
    Port = 1024
    OnConnect = ClientSocketConnect
    OnDisconnect = ClientSocketDisconnect
    OnRead = ClientSocketRead
    OnError = ClientSocketError
    Left = 8
    Top = 8
  end
  object Timer1: TTimer
    Interval = 60000
    OnTimer = Timer1Timer
    Left = 8
    Top = 40
  end
  object Timer2: TTimer
    Enabled = False
    Interval = 500
    OnTimer = Timer2Timer
    Left = 8
    Top = 72
  end
  object tmrDateTime: TTimer
    OnTimer = tmrDateTimeTimer
    Left = 8
    Top = 104
  end
end
