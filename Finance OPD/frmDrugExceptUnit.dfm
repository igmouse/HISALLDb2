object frmDrugExcept: TfrmDrugExcept
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = '23. '#3619#3634#3618#3591#3634#3609#3618#3634#3609#3629#3585#3610#3633#3597#3594#3637#3618#3634#3627#3621#3633#3585
  ClientHeight = 114
  ClientWidth = 395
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
  object Label3: TLabel
    Left = 38
    Top = 28
    Width = 53
    Height = 13
    Alignment = taRightJustify
    Caption = #3605#3633#3657#3591#3649#3605#3656#3623#3633#3609#3607#3637#3656' :'
  end
  object Label4: TLabel
    Left = 207
    Top = 29
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object de_start_date: TcxDateEdit
    Left = 95
    Top = 25
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 101
  end
  object de_end_date: TcxDateEdit
    Left = 250
    Top = 25
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 101
  end
  object b_ok: TcxButton
    Left = 100
    Top = 66
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 2
    OnClick = b_okClick
  end
  object b_cancel: TcxButton
    Left = 215
    Top = 66
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 3
  end
end
