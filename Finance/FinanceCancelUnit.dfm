object FrmFinanceCancel: TFrmFinanceCancel
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3618#3585#3648#3621#3636#3585#3648#3629#3585#3626#3634#3619
  ClientHeight = 124
  ClientWidth = 454
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object e_note: TcxTextEdit
    Left = 32
    Top = 39
    Properties.MaxLength = 255
    TabOrder = 0
    Width = 377
  end
  object cxLabel1: TcxLabel
    Left = 32
    Top = 9
    Caption = 'Note'
  end
  object b_ok: TcxButton
    Left = 112
    Top = 80
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 1
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 256
    Top = 80
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    TabOrder = 2
    OnClick = b_cancelClick
  end
end
