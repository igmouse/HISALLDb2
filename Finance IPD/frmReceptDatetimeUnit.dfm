object FrmReceptDateTime: TFrmReceptDateTime
  Left = 0
  Top = 0
  BorderStyle = bsSizeToolWin
  Caption = #3623#3633#3609#3648#3623#3621#3634#3619#3633#3610#3648#3591#3636#3609
  ClientHeight = 138
  ClientWidth = 349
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
  object dt_datetime: TcxDateEdit
    Left = 80
    Top = 32
    Properties.Kind = ckDateTime
    TabOrder = 0
    Width = 187
  end
  object b_ok: TcxButton
    Left = 80
    Top = 80
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 1
  end
  object cxButton2: TcxButton
    Left = 192
    Top = 80
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 2
  end
end
