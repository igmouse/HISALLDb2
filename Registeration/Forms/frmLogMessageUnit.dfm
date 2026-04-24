object frmLogMessage: TfrmLogMessage
  Left = 0
  Top = 0
  BorderStyle = bsSizeToolWin
  Caption = '34. '#3619#3634#3618#3591#3634#3609' Log Message'
  ClientHeight = 105
  ClientWidth = 406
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
    Left = 45
    Top = 20
    Width = 45
    Height = 13
    Caption = #3592#3634#3585#3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 211
    Top = 21
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object b_ok: TcxButton
    Left = 114
    Top = 59
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 0
  end
  object b_cancel: TcxButton
    Left = 233
    Top = 59
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 1
  end
  object de_end: TcxDateEdit
    Left = 253
    Top = 17
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 2
    Width = 121
  end
  object de_start: TcxDateEdit
    Left = 84
    Top = 17
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 3
    Width = 121
  end
end
