object frmReturnDeposit: TfrmReturnDeposit
  Left = 418
  Top = 200
  Caption = #3588#3639#3609#3648#3591#3636#3609#3613#3634#3585
  ClientHeight = 155
  ClientWidth = 384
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
  object Label1: TLabel
    Left = 107
    Top = 50
    Width = 58
    Height = 13
    Caption = #3588#3639#3609#3648#3591#3636#3609#3613#3634#3585' :'
  end
  object Label2: TLabel
    Left = 23
    Top = 12
    Width = 91
    Height = 13
    Caption = #3618#3629#3604#3607#3637#3656#3626#3634#3617#3634#3619#3606#3588#3639#3609#3652#3604#3657
  end
  object Label3: TLabel
    Left = 123
    Top = 12
    Width = 32
    Height = 13
    Caption = 'Label3'
  end
  object ce_return: TcxCurrencyEdit
    Left = 170
    Top = 47
    TabOrder = 0
    Width = 121
  end
  object b_cancel: TcxButton
    Left = 241
    Top = 88
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 1
  end
  object b_ok: TcxButton
    Left = 86
    Top = 89
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 2
  end
end
