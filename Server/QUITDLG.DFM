object OKRightDlg: TOKRightDlg
  Left = 200
  Top = 120
  Caption = 'Warnet Billing Server'
  ClientHeight = 120
  ClientWidth = 330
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
  object Bevel1: TBevel
    Left = 8
    Top = 8
    Width = 218
    Height = 104
    Shape = bsFrame
  end
  object Image1: TImage
    Left = 16
    Top = 16
    Width = 32
    Height = 32
  end
  object Memo1: TMemo
    Left = 56
    Top = 16
    Width = 162
    Height = 88
    BorderStyle = bsNone
    Color = clBtnFace
    Lines.Strings = (
      'Keluar dari Warnet Billing Server?')
    ReadOnly = True
    TabOrder = 2
  end
  object OKBtn: TButton
    Left = 240
    Top = 8
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelBtn: TButton
    Left = 240
    Top = 38
    Width = 75
    Height = 25
    Caption = 'Cancel'
    Cancel = True
    ModalResult = 2
    TabOrder = 1
  end
end
