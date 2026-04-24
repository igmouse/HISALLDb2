object frmScanInformation: TfrmScanInformation
  Left = 0
  Top = 0
  Caption = 'frmScanInformation'
  ClientHeight = 119
  ClientWidth = 278
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxTextEdit1: TcxTextEdit
    Left = 92
    Top = 17
    TabOrder = 0
    Text = 'cxTextEdit1'
    Width = 121
  end
  object cxTextEdit2: TcxTextEdit
    Left = 92
    Top = 44
    TabOrder = 1
    Text = 'cxTextEdit1'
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
    Left = 55
    Top = 77
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 4
  end
  object bCancel: TcxButton
    Left = 157
    Top = 77
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 5
  end
end
