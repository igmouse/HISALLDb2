object frmOPDPT: TfrmOPDPT
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3619#3634#3618#3591#3634#3609#3585#3634#3619#3619#3633#3585#3625#3634#3612#3641#3657#3611#3656#3623#3618#3609#3629#3585
  ClientHeight = 112
  ClientWidth = 389
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 23
    Top = 25
    Width = 38
    Height = 13
    Caption = #3592#3634#3585#3623#3633#3609#3607#3637#3656
  end
  object Label2: TLabel
    Left = 196
    Top = 27
    Width = 31
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656
  end
  object de_start: TcxDateEdit
    Left = 68
    Top = 22
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 121
  end
  object de_end: TcxDateEdit
    Left = 237
    Top = 22
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object b_ok: TcxButton
    Left = 98
    Top = 64
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 2
  end
  object b_cancel: TcxButton
    Left = 217
    Top = 64
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
end
