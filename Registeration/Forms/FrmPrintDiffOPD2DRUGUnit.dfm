object FrmPrintDiffOPD2DRUG: TFrmPrintDiffOPD2DRUG
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #3619#3634#3618#3591#3634#3609#3619#3632#3618#3632#3648#3623#3621#3634#3619#3629#3588#3629#3618#3592#3634#3585' OPD '#3652#3611#3627#3657#3629#3591#3618#3634
  ClientHeight = 133
  ClientWidth = 424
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
  object Label1: TLabel
    Left = 45
    Top = 29
    Width = 20
    Height = 13
    Caption = #3623#3633#3609#3607#3637#3656
  end
  object Label2: TLabel
    Left = 203
    Top = 29
    Width = 31
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656
  end
  object de_date: TcxDateEdit
    Left = 73
    Top = 25
    Properties.SaveTime = False
    Properties.ShowTime = False
    Properties.OnChange = de_datePropertiesChange
    TabOrder = 0
    Width = 121
  end
  object de_todate: TcxDateEdit
    Left = 242
    Top = 24
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object b_ok: TcxButton
    Left = 110
    Top = 80
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    ModalResult = 1
    TabOrder = 2
  end
  object b_cancel: TcxButton
    Left = 233
    Top = 80
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
end
