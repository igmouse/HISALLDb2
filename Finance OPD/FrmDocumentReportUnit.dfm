object FrmDocumentReport: TFrmDocumentReport
  Left = 0
  Top = 0
  Caption = '43. '#3626#3619#3640#3611#3648#3629#3585#3626#3634#3619#3626#3635#3588#3633#3597
  ClientHeight = 165
  ClientWidth = 291
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object rb_opd: TcxRadioButton
    Left = 93
    Top = 32
    Width = 57
    Height = 17
    Caption = 'OPD'
    Checked = True
    TabOrder = 0
    TabStop = True
    Transparent = True
  end
  object rb_ipd: TcxRadioButton
    Left = 168
    Top = 32
    Width = 46
    Height = 17
    Caption = 'IPD'
    TabOrder = 1
    Transparent = True
  end
  object d_date: TcxDateEdit
    Left = 93
    Top = 72
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 2
    Width = 121
  end
  object cxLabel1: TcxLabel
    Left = 56
    Top = 73
    Caption = #3623#3633#3609#3607#3637#3656' :'
  end
  object b_ok: TcxButton
    Left = 56
    Top = 117
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 4
  end
  object b_cancel: TcxButton
    Left = 181
    Top = 117
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 5
  end
end
