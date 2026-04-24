object FrmPrtObsoleteCondition: TFrmPrtObsoleteCondition
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3619#3634#3618#3591#3634#3609#3612#3641#3657#3611#3656#3623#3618#3607#3637#3656#3652#3617#3656#3617#3634#3605#3636#3604#3605#3656#3629#3650#3619#3591#3614#3618#3634#3610#3634#3621#3648#3585#3636#3609' 5 '#3611#3637
  ClientHeight = 109
  ClientWidth = 380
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
  object b_ok: TcxButton
    Left = 85
    Top = 68
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 1
  end
  object b_cancel: TcxButton
    Left = 204
    Top = 68
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 2
  end
  object cxLabel1: TcxLabel
    Left = 133
    Top = 28
    Caption = #3619#3632#3618#3632#3648#3623#3621#3634' :'
  end
  object se_time: TcxSpinEdit
    Left = 188
    Top = 27
    TabOrder = 0
    Value = 5
    Width = 41
  end
end
