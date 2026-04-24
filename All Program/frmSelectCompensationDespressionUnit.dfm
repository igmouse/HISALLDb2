object frmSelectCompensationDespression: TfrmSelectCompensationDespression
  Left = 0
  Top = 0
  Caption = #3648#3621#3639#3629#3585
  ClientHeight = 219
  ClientWidth = 393
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxGrid1: TcxGrid
    Left = 0
    Top = 0
    Width = 393
    Height = 175
    Align = alClient
    Font.Charset = THAI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object cxGrid1DBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.HideFocusRectOnExit = False
      OptionsSelection.InvertSelect = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592#3623#3633#3609#3649#3619#3585
        DataBinding.FieldName = 'OUT_VT_DATE'
        HeaderAlignmentHorz = taCenter
        Width = 205
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 175
    Width = 393
    Height = 44
    ActivePage = cxTabSheet1
    Align = alBottom
    HideTabs = True
    TabOrder = 1
    ClientRectBottom = 44
    ClientRectRight = 393
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object bAdd: TcxButton
        Left = 5
        Top = 5
        Width = 80
        Height = 34
        Caption = #3648#3614#3636#3656#3617
        TabOrder = 0
        Font.Charset = THAI_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object bClose: TcxButton
        Left = 457
        Top = 6
        Width = 75
        Height = 21
        Cancel = True
        Caption = #3611#3636#3604
        TabOrder = 1
      end
    end
  end
  object cds: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 122
    Top = 49
  end
  object ds: TDataSource
    DataSet = cds
    Left = 141
    Top = 67
  end
end
