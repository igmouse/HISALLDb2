object Form8: TForm8
  Left = 267
  Top = 194
  Width = 696
  Height = 480
  Caption = 'Form8'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Memo1: TMemo
    Left = 10
    Top = 10
    Width = 399
    Height = 73
    Lines.Strings = (
      'Memo1')
    TabOrder = 0
  end
  object DBGrid1: TDBGrid
    Left = 10
    Top = 95
    Width = 668
    Height = 345
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Button1: TButton
    Left = 415
    Top = 58
    Width = 75
    Height = 25
    Caption = 'SQL'
    TabOrder = 2
  end
  object cxGrid1: TcxGrid
    Left = 58
    Top = 70
    Width = 250
    Height = 200
    TabOrder = 3
    object cxGrid1DBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object ds_source: TDataSource
    DataSet = cds_source
    Left = 174
    Top = 77
  end
  object cds_source: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 203
    Top = 102
  end
  object sc_connect: TSocketConnection
    ServerGUID = '{9DCA27BD-67CA-4D4D-A609-576310C4F2F1}'
    ServerName = 'AppRegServ.Data'
    Host = '200.1.1.2'
    Port = 5555
    Left = 288
    Top = 105
  end
end
