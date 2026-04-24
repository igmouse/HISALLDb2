object FrmSummaryReport30: TFrmSummaryReport30
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = '30. Summary Report for Journie'
  ClientHeight = 105
  ClientWidth = 408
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
    Left = 37
    Top = 23
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 201
    Top = 23
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object de_date: TcxDateEdit
    Left = 74
    Top = 20
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 121
  end
  object de_dateto: TcxDateEdit
    Left = 244
    Top = 20
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object b_ok: TcxButton
    Left = 98
    Top = 58
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 2
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 226
    Top = 58
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
end
