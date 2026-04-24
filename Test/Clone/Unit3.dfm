object Form3: TForm3
  Left = 285
  Top = 131
  Width = 460
  Height = 307
  Caption = 'Form3'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 0
    Width = 227
    Height = 237
    Align = alLeft
    DataSource = ds_user
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Panel1: TPanel
    Left = 0
    Top = 237
    Width = 452
    Height = 41
    Align = alBottom
    TabOrder = 1
    object Label1: TLabel
      Left = 273
      Top = 18
      Width = 31
      Height = 13
      Caption = 'Label1'
    end
    object Button1: TButton
      Left = 6
      Top = 9
      Width = 83
      Height = 25
      Caption = 'clone update'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 99
      Top = 9
      Width = 122
      Height = 25
      Caption = 'clone not update'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 361
      Top = 5
      Width = 75
      Height = 25
      Caption = 'Button3'
      TabOrder = 2
      OnClick = Button3Click
    end
  end
  object DBGrid2: TDBGrid
    Left = 227
    Top = 0
    Width = 225
    Height = 237
    Align = alClient
    DataSource = ds_clone
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object sd_connect: TSocketConnection
    ServerGUID = '{9DCA27BD-67CA-4D4D-A609-576310C4F2F1}'
    ServerName = 'AppRegServ.Data'
    Host = 'server1'
    Port = 5555
    Left = 44
    Top = 22
  end
  object cds_user: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = sd_connect
    Left = 134
    Top = 21
  end
  object ds_user: TDataSource
    DataSet = cds_user
    Left = 198
    Top = 21
  end
  object cds_clone: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 130
    Top = 96
  end
  object ds_clone: TDataSource
    DataSet = cds_clone
    Left = 191
    Top = 98
  end
end
