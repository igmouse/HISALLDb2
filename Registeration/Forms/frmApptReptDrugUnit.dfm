object frmApptReptDrug: TfrmApptReptDrug
  Left = 0
  Top = 0
  BorderStyle = bsSizeToolWin
  Caption = '35. '#3619#3634#3618#3591#3634#3609' '#3609#3633#3604#3626#3633#3656#3591#3618#3634
  ClientHeight = 105
  ClientWidth = 352
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 16
  object Label1: TLabel
    Left = 69
    Top = 20
    Width = 48
    Height = 16
    Caption = #3609#3633#3604#3623#3633#3609#3607#3637#3656' :'
  end
  object b_ok: TcxButton
    Left = 74
    Top = 59
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 0
  end
  object b_cancel: TcxButton
    Left = 193
    Top = 59
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 1
  end
  object de_start: TcxDateEdit
    Left = 124
    Top = 17
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 2
    Width = 121
  end
end
