object AboutBox: TAboutBox
  Left = 200
  Top = 120
  Caption = 'About'
  ClientHeight = 230
  ClientWidth = 360
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  BorderStyle = bsDialog
  Position = poScreenCenter
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 344
    Height = 180
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 0
    object ProgramIcon: TImage
      Left = 12
      Top = 12
      Width = 48
      Height = 48
      Cursor = crHandPoint
      OnClick = ProgramIconClick
    end
    object ProductName: TLabel
      Left = 76
      Top = 14
      Width = 126
      Height = 13
      Caption = 'Warnet Billing Server'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Version: TLabel
      Left = 76
      Top = 34
      Width = 186
      Height = 13
      Caption = 'Version 0.5.1 alpha (Juli 2001)'
    end
    object Label1: TLabel
      Left = 76
      Top = 54
      Width = 216
      Height = 13
      Caption = 'Arief Wahyu Nugraha (AWN), 2000-2001'
    end
    object Label2: TLabel
      Left = 76
      Top = 74
      Width = 156
      Height = 13
      Caption = 'Mozilla Public License 2.0'
    end
    object Label77: TLabel
      Left = 12
      Top = 104
      Width = 60
      Height = 13
      Caption = 'Homepage :'
    end
    object Label78: TLabel
      Left = 76
      Top = 104
      Width = 150
      Height = 13
      Caption = 'http://dekatmu.tripod.com'
      Cursor = crHandPoint
      OnClick = Label78Click
    end
    object lblSerial: TLabel
      Left = 12
      Top = 128
      Width = 78
      Height = 13
      Caption = 'Serial Number'
    end
    object Label3: TLabel
      Left = 12
      Top = 152
      Width = 168
      Height = 13
      Caption = 'Provided as-is, no warranty.'
    end
  end
  object OKButton: TButton
    Left = 142
    Top = 196
    Width = 75
    Height = 25
    Caption = 'OK'
    Cancel = True
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
end
