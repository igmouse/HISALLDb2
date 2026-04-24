object FrmFinanceReport331: TFrmFinanceReport331
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = '33. Summary Finnace Reports'
  ClientHeight = 124
  ClientWidth = 412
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
    Left = 43
    Top = 40
    Width = 27
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 207
    Top = 40
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object de_date: TcxDateEdit
    Left = 80
    Top = 37
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 121
  end
  object de_dateto: TcxDateEdit
    Left = 250
    Top = 37
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object b_ok: TcxButton
    Left = 104
    Top = 77
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 2
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 232
    Top = 77
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
  object cb_checkdischange: TcxCheckBox
    Left = 76
    Top = 8
    Caption = #3618#3585#3648#3621#3636#3585
    TabOrder = 4
    Transparent = True
    Width = 69
  end
end
