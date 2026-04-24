object frmScanInformation: TfrmScanInformation
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Scan Information'
  ClientHeight = 124
  ClientWidth = 281
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object eHN: TcxTextEdit
    Left = 92
    Top = 17
    TabOrder = 0
    Text = 'eHN'
    Width = 121
  end
  object eAN: TcxTextEdit
    Left = 92
    Top = 44
    TabOrder = 1
    Text = 'eAN'
    Width = 121
  end
  object cxLabel1: TcxLabel
    Left = 61
    Top = 17
    Caption = 'HN :'
  end
  object cxLabel2: TcxLabel
    Left = 61
    Top = 44
    Caption = 'AN :'
  end
  object bOk: TcxButton
    Left = 52
    Top = 83
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 2
  end
  object bCancel: TcxButton
    Left = 154
    Top = 83
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
end
