object frmSpeedTime: TfrmSpeedTime
  Left = 636
  Top = 262
  BorderStyle = bsDialog
  Caption = 'Speed Time'
  ClientHeight = 129
  ClientWidth = 328
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 52
    Top = 25
    Width = 49
    Height = 13
    Caption = #3605#3633#3657#3591#3649#3605#3656#3648#3623#3621#3634
  end
  object Label2: TLabel
    Left = 67
    Top = 51
    Width = 34
    Height = 13
    Caption = #3606#3638#3591#3648#3623#3621#3634
  end
  object Label3: TLabel
    Left = 21
    Top = 76
    Width = 82
    Height = 13
    Caption = #3585#3636#3609#3648#3623#3621#3634#3585#3634#3619#3588#3657#3609#3627#3634
    Visible = False
  end
  object de_start: TcxDateEdit
    Left = 112
    Top = 21
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 161
  end
  object de_end: TcxDateEdit
    Left = 112
    Top = 47
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 161
  end
  object b_ok: TcxButton
    Left = 68
    Top = 86
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 2
  end
  object b_cancel: TcxButton
    Left = 188
    Top = 85
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
  object te_load: TcxSpinEdit
    Left = 112
    Top = 73
    TabOrder = 4
    Visible = False
    Width = 55
  end
end
