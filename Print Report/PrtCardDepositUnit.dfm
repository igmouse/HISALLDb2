object frmCardDeposit: TfrmCardDeposit
  Left = 376
  Top = 180
  Caption = 'Card '#3648#3591#3636#3609#3613#3634#3585
  ClientHeight = 147
  ClientWidth = 376
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 51
    Top = 51
    Width = 21
    Height = 13
    Caption = 'AN :'
  end
  object e_an: TcxTextEdit
    Left = 78
    Top = 48
    TabOrder = 0
    Width = 121
  end
  object rb_select_all: TcxRadioButton
    Left = 54
    Top = 18
    Width = 71
    Height = 17
    Caption = #3607#3633#3657#3591#3627#3617#3604
    Checked = True
    TabOrder = 1
    TabStop = True
  end
  object rb_select_an: TcxRadioButton
    Left = 151
    Top = 17
    Width = 71
    Height = 17
    Caption = #3648#3593#3614#3634#3632' AN'
    TabOrder = 2
  end
  object b_ok: TcxButton
    Left = 76
    Top = 89
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 3
  end
  object b_cancel: TcxButton
    Left = 226
    Top = 89
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 4
  end
end
