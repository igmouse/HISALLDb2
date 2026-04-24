object fraFinanceChack: TfraFinanceChack
  Left = 0
  Top = 0
  Width = 636
  Height = 401
  TabOrder = 0
  object g_head: TcxGrid
    Left = 0
    Top = 0
    Width = 193
    Height = 365
    Align = alLeft
    TabOrder = 0
    LookAndFeel.Kind = lfOffice11
    object g_headDBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
    end
    object g_headLevel1: TcxGridLevel
      GridView = g_headDBTableView1
    end
  end
  object g_detail: TcxGrid
    Left = 201
    Top = 0
    Width = 435
    Height = 365
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfOffice11
    object g_detailDBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
    end
    object g_detailLevel1: TcxGridLevel
      GridView = g_detailDBTableView1
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 193
    Top = 0
    Width = 8
    Height = 365
    HotZoneClassName = 'TcxSimpleStyle'
    Control = g_head
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 365
    Width = 636
    Height = 36
    ActivePage = cxTabSheet1
    Align = alBottom
    HideTabs = True
    LookAndFeel.Kind = lfOffice11
    TabOrder = 3
    ClientRectBottom = 32
    ClientRectLeft = 2
    ClientRectRight = 632
    ClientRectTop = 2
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object b_print: TcxButton
        Left = 433
        Top = 6
        Width = 103
        Height = 25
        Caption = 'Print'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 0
      end
      object b_close: TcxButton
        Left = 556
        Top = 5
        Width = 75
        Height = 25
        Caption = 'Close'
        LookAndFeel.Kind = lfOffice11
        TabOrder = 1
      end
    end
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 89
    Top = 90
  end
  object ds_head: TDataSource
    DataSet = cds_head
    Left = 173
    Top = 90
  end
  object cds_detail: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 335
    Top = 186
  end
  object ds_detail: TDataSource
    DataSet = cds_detail
    Left = 392
    Top = 188
  end
end
