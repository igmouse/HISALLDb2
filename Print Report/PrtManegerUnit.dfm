object ManegerFrm: TManegerFrm
  Left = 420
  Top = 212
  Caption = 'Daily '#3612#3641#3657#3629#3635#3609#3623#3618#3585#3634#3619
  ClientHeight = 86
  ClientWidth = 253
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 38
    Top = 22
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object de_date: TcxDateEdit
    Left = 68
    Top = 19
    TabOrder = 0
    Width = 152
  end
  object b_cancel: TcxButton
    Left = 144
    Top = 56
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 2
  end
  object b_ok: TcxButton
    Left = 47
    Top = 56
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 1
  end
end
