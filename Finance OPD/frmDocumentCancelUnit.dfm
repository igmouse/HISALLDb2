object FrmDocumentCancel: TFrmDocumentCancel
  Left = 0
  Top = 0
  Caption = '42. '#3648#3629#3585#3626#3634#3619#3607#3637#3656#3618#3585#3648#3621#3636#3585#3586#3657#3634#3617#3648#3623#3621#3634
  ClientHeight = 161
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
  object d_start: TcxDateEdit
    Left = 75
    Top = 40
    Properties.ShowTime = False
    TabOrder = 0
    Width = 121
  end
  object cxLabel1: TcxLabel
    Left = 45
    Top = 41
    Caption = #3623#3633#3609#3607#3637#3656
  end
  object cxLabel2: TcxLabel
    Left = 205
    Top = 41
    Caption = #3606#3638#3591
  end
  object d_end: TcxDateEdit
    Left = 235
    Top = 40
    Properties.ShowTime = False
    TabOrder = 3
    Width = 121
  end
  object b_ok: TcxButton
    Left = 96
    Top = 96
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 4
  end
  object b_cancel: TcxButton
    Left = 235
    Top = 96
    Width = 75
    Height = 25
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 5
  end
end
