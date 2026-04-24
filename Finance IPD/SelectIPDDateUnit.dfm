object frmIPDSearchDate: TfrmIPDSearchDate
  Left = 548
  Top = 220
  BorderStyle = bsDialog
  Caption = #3648#3621#3639#3629#3585#3623#3633#3609#3607#3637#3656#3648#3585#3655#3610#3648#3591#3636#3609
  ClientHeight = 127
  ClientWidth = 395
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object cxDateEdit1: TcxDateEdit
    Left = 64
    Top = 42
    TabOrder = 0
    Width = 119
  end
  object cxDateEdit2: TcxDateEdit
    Left = 212
    Top = 41
    TabOrder = 1
    Width = 119
  end
  object b_ok: TcxButton
    Left = 105
    Top = 77
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 2
  end
  object b_cancel: TcxButton
    Left = 219
    Top = 77
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    TabOrder = 3
  end
  object cb_all: TcxCheckBox
    Left = 60
    Top = 11
    Caption = #3607#3633#3657#3591#3627#3617#3604
    State = cbsChecked
    TabOrder = 4
    Transparent = True
    Width = 121
  end
end
