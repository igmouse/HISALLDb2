object frmGetSummaryReport: TfrmGetSummaryReport
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Summary Report'
  ClientHeight = 122
  ClientWidth = 380
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 21
    Top = 20
    Width = 45
    Height = 13
    Caption = #3592#3634#3585#3623#3633#3609#3607#3637#3656' :'
  end
  object Label2: TLabel
    Left = 172
    Top = 21
    Width = 38
    Height = 13
    Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656' :'
  end
  object de_start: TcxDateEdit
    Left = 70
    Top = 18
    TabOrder = 0
    Width = 99
  end
  object de_end: TcxDateEdit
    Left = 212
    Top = 18
    TabOrder = 1
    Width = 99
  end
  object b_cancel: TcxButton
    Left = 212
    Top = 75
    Width = 75
    Height = 25
    Cancel = True
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 2
  end
  object b_ok: TcxButton
    Left = 94
    Top = 75
    Width = 75
    Height = 25
    Caption = #3605#3585#3621#3591
    TabOrder = 3
    OnClick = b_okClick
  end
  object cb_preview: TcxCheckBox
    Left = 70
    Top = 48
    Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
    TabOrder = 4
    Transparent = True
    Width = 76
  end
  object cxCheckBox1: TcxCheckBox
    Left = 175
    Top = 48
    Caption = 'IPD'
    TabOrder = 5
    Transparent = True
    Visible = False
    Width = 58
  end
  object cds_An: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 27
    Top = 42
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 324
    Top = 49
  end
end
