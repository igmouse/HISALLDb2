object frmDrugExecptMonth: TfrmDrugExecptMonth
  Left = 0
  Top = 0
  BorderStyle = bsSizeToolWin
  Caption = '24. '#3619#3634#3618#3591#3634#3609#3618#3634#3609#3629#3585#3610#3633#3597#3594#3637#3618#3634#3627#3621#3633#3585#3648#3611#3655#3609#3619#3634#3618#3648#3604#3639#3629#3609
  ClientHeight = 122
  ClientWidth = 324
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
  object cbMonth: TcxComboBox
    Left = 102
    Top = 28
    Properties.DropDownListStyle = lsEditFixedList
    Properties.Items.Strings = (
      #3617#3585#3619#3634#3588#3617
      #3585#3640#3617#3616#3634#3614#3633#3609#3608#3660
      #3617#3637#3609#3634#3588#3617
      #3648#3617#3625#3634#3618#3609
      #3614#3620#3625#3616#3634#3588#3617
      #3617#3636#3606#3640#3609#3634#3618#3609
      #3585#3619#3585#3598#3634#3588#3617
      #3626#3636#3591#3627#3634#3588#3617
      #3585#3633#3609#3618#3634#3618#3609
      #3605#3640#3621#3634#3588#3617
      #3614#3620#3624#3592#3636#3585#3634#3618#3609
      #3608#3633#3609#3623#3634#3588#3617)
    TabOrder = 0
    Text = #3617#3585#3619#3634#3588#3617
    Width = 68
  end
  object cxLabel1: TcxLabel
    Left = 60
    Top = 29
    Caption = #3648#3604#3639#3629#3609' :'
  end
  object b_cancel: TcxButton
    Left = 186
    Top = 72
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 2
  end
  object b_ok: TcxButton
    Left = 71
    Top = 72
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 3
  end
  object cxLabel2: TcxLabel
    Left = 180
    Top = 29
    Caption = #3611#3637' :'
  end
  object seYear: TcxSpinEdit
    Left = 204
    Top = 28
    Properties.MaxValue = 2600.000000000000000000
    Properties.MinValue = 2546.000000000000000000
    TabOrder = 5
    Value = 2550
    Width = 57
  end
end
