object Form5: TForm5
  Left = 285
  Top = 135
  Width = 480
  Height = 316
  Caption = 'Form5'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 294
    Top = 14
    Width = 31
    Height = 13
    Caption = 'Label1'
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 82
    Width = 472
    Height = 205
    Align = alBottom
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object ComboBox1: TComboBox
    Left = 14
    Top = 10
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
    OnChange = ComboBox1Change
  end
  object ComboBox2: TComboBox
    Left = 163
    Top = 10
    Width = 102
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 2
    OnChange = ComboBox1Change
    Items.Strings = (
      '2004'
      '2005'
      '2006'
      '2007')
  end
  object Button1: TButton
    Left = 368
    Top = 18
    Width = 75
    Height = 25
    Caption = 'Load Dll test'
    TabOrder = 3
    OnClick = Button1Click
  end
  object ClientDataSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection1
    Left = 138
    Top = 112
  end
  object DataSource1: TDataSource
    DataSet = ClientDataSet1
    Left = 207
    Top = 112
  end
  object SocketConnection1: TSocketConnection
    ServerGUID = '{9DCA27BD-67CA-4D4D-A609-576310C4F2F1}'
    ServerName = 'AppRegServ.Data'
    Host = '127.0.0.1'
    Port = 8888
    Left = 53
    Top = 112
  end
end
