object frmPassword: TfrmPassword
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Password'
  ClientHeight = 117
  ClientWidth = 247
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
  object e_user: TcxTextEdit
    Left = 91
    Top = 15
    TabOrder = 0
    Width = 121
  end
  object e_password: TcxTextEdit
    Left = 91
    Top = 42
    Properties.EchoMode = eemPassword
    TabOrder = 1
    Width = 121
  end
  object cxLabel1: TcxLabel
    Left = 61
    Top = 16
    Caption = #3612#3641#3657#3651#3594#3657' :'
    Transparent = True
  end
  object cxLabel2: TcxLabel
    Left = 42
    Top = 43
    Caption = #3619#3627#3633#3626#3612#3656#3634#3609' :'
    Transparent = True
  end
  object bOk: TcxButton
    Left = 36
    Top = 76
    Width = 75
    Height = 22
    Caption = #3605#3585#3621#3591
    TabOrder = 2
    OnClick = bOkClick
  end
  object bCancel: TcxButton
    Left = 137
    Top = 76
    Width = 75
    Height = 22
    Caption = #3618#3585#3648#3621#3636#3585
    ModalResult = 2
    TabOrder = 4
  end
  object cds_check: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 24
    Top = 5
  end
end
