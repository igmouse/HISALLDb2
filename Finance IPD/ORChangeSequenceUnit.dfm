object ORChangeSequenceFrm: TORChangeSequenceFrm
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3648#3621#3639#3629#3585#3621#3635#3604#3633#3610
  ClientHeight = 181
  ClientWidth = 433
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object RadioGroup1: TRadioGroup
    Left = 0
    Top = 0
    Width = 433
    Height = 58
    Align = alTop
    Caption = #3648#3621#3639#3629#3585#3621#3635#3604#3633#3610
    Columns = 3
    ItemIndex = 0
    Items.Strings = (
      #3611#3585#3605#3636
      '2+7'
      '2+8')
    TabOrder = 0
    OnClick = RadioGroup1Click
    ExplicitLeft = 8
    ExplicitTop = -1
    ExplicitWidth = 218
  end
  object b_print_or: TcxButton
    Left = 350
    Top = 147
    Width = 75
    Height = 26
    Caption = 'OK'
    LookAndFeel.Kind = lfOffice11
    TabOrder = 1
    OnClick = b_print_orClick
  end
  object LabeledEdit1: TLabeledEdit
    Left = 40
    Top = 80
    Width = 353
    Height = 24
    EditLabel.Width = 42
    EditLabel.Height = 16
    EditLabel.Caption = #3619#3627#3633#3626#3650#3619#3588
    TabOrder = 2
    OnKeyPress = LabeledEdit1KeyPress
  end
  object LabeledEdit2: TLabeledEdit
    Left = 40
    Top = 128
    Width = 145
    Height = 24
    EditLabel.Width = 53
    EditLabel.Height = 16
    EditLabel.Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
    TabOrder = 3
    OnKeyPress = LabeledEdit2KeyPress
  end
end
