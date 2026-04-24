object FrmTimeFinance: TFrmTimeFinance
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3619#3634#3591#3634#3609#3623#3633#3609#3648#3623#3621#3634#3651#3609#3585#3634#3619#3648#3585#3655#3610#3648#3591#3636#3609
  ClientHeight = 137
  ClientWidth = 481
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
  object cxLabel1: TcxLabel
    Left = 76
    Top = 33
    Caption = #3623#3633#3609#3607#3637#3656
  end
  object de_start: TcxDateEdit
    Left = 106
    Top = 32
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object cxLabel2: TcxLabel
    Left = 241
    Top = 33
    Caption = #3606#3638#3591
  end
  object de_stop: TcxDateEdit
    Left = 270
    Top = 32
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 3
    Width = 121
  end
  object b_ok: TcxButton
    Left = 140
    Top = 76
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 4
  end
  object b_cancel: TcxButton
    Left = 270
    Top = 76
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 5
  end
end
