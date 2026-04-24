object Form1: TForm1
  Left = 418
  Top = 270
  Width = 519
  Height = 387
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 193
    Top = 66
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object BitBtn1: TBitBtn
    Left = 192
    Top = 119
    Width = 75
    Height = 25
    Caption = 'BitBtn1'
    TabOrder = 1
    OnClick = BitBtn1Click
  end
  object IdTCPClient1: TIdTCPClient
    MaxLineAction = maException
    ReadTimeout = 0
    Host = '200.1.1.62'
    Port = 9099
    Left = 58
    Top = 22
  end
  object SocketConnection1: TSocketConnection
    ServerGUID = '{9DCA27BD-67CA-4D4D-A609-576310C4F2F1}'
    ServerName = 'AppRegServ.Data'
    Host = 'server1'
    Port = 5555
    Left = 45
    Top = 86
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection1
    Left = 44
    Top = 145
  end
end
