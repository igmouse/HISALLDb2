object FrmIcd10Top10ByYear: TFrmIcd10Top10ByYear
  Left = 0
  Top = 0
  Caption = 'IPD 10 '#3629#3633#3609#3604#3633#3610#3650#3619#3588#3611#3619#3632#3592#3635#3611#3637
  ClientHeight = 122
  ClientWidth = 328
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 16
  object cb_year: TcxComboBox
    Left = 146
    Top = 32
    Properties.DropDownListStyle = lsEditFixedList
    Properties.Items.Strings = (
      '2558'
      '2559'
      '2560'
      '2561'
      '2562'
      '2563'
      '2564'
      '2565')
    TabOrder = 0
    Text = '2560'
    Width = 81
  end
  object cxLabel1: TcxLabel
    Left = 89
    Top = 33
    Caption = #3611#3619#3632#3592#3635#3611#3637' :'
  end
  object b_ok: TcxButton
    Left = 74
    Top = 73
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 2
  end
  object b_cancel: TcxButton
    Left = 180
    Top = 73
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
end
