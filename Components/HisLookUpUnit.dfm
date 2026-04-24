object HisLookupFrm: THisLookupFrm
  Left = 416
  Top = 91
  AlphaBlend = True
  BorderIcons = []
  BorderStyle = bsNone
  ClientHeight = 163
  ClientWidth = 387
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Scaled = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDeactivate = FormDeactivate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 387
    Height = 163
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 1
    Color = clRed
    TabOrder = 0
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 1
      Width = 385
      Height = 50
      ActivePage = cxTabSheet1
      Align = alTop
      HideTabs = True
      LookAndFeel.Kind = lfOffice11
      TabOrder = 0
      ClientRectBottom = 46
      ClientRectLeft = 4
      ClientRectRight = 381
      ClientRectTop = 4
      object cxTabSheet1: TcxTabSheet
        Caption = 'cxTabSheet1'
        ImageIndex = 0
        object l_search: TLabel
          Left = 34
          Top = 5
          Width = 33
          Height = 13
          Alignment = taRightJustify
          Caption = #3588#3657#3609#3627#3634' :'
          Transparent = True
        end
        object l_search_by: TLabel
          Left = 30
          Top = 29
          Width = 37
          Height = 13
          Alignment = taRightJustify
          Caption = #3627#3634#3605#3634#3617' :'
          Transparent = True
        end
        object e_search: TcxTextEdit
          Left = 69
          Top = 3
          Style.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.Kind = lfOffice11
          TabOrder = 0
          Width = 221
        end
        object cb_serach_by: TcxComboBox
          Left = 69
          Top = 26
          Properties.DropDownListStyle = lsFixedList
          Style.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.Kind = lfOffice11
          TabOrder = 1
          Width = 221
        end
      end
    end
    object g_search: TcxGrid
      Left = 1
      Top = 51
      Width = 385
      Height = 103
      Align = alClient
      TabOrder = 1
      LookAndFeel.NativeStyle = False
      object g_searchDBTableView1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.GroupBySorting = True
        OptionsCustomize.GroupRowSizing = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsView.GroupByBox = False
        OptionsView.GroupRowStyle = grsOffice11
        OptionsView.Indicator = True
        Styles.Inactive = cxStyle1
        Styles.Selection = cxStyle1
        object g_searchDBTableView1Column1: TcxGridDBColumn
        end
      end
      object g_searchLevel1: TcxGridLevel
        GridView = g_searchDBTableView1
      end
    end
    object dxStatusBar1: TdxStatusBar
      Left = 1
      Top = 154
      Width = 385
      Height = 8
      Panels = <>
      PaintStyle = stpsOffice11
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 48
    Top = 96
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 12895487
      TextColor = clBlack
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 10
    Left = 329
    Top = 9
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = True
    Left = 81
    Top = 50
  end
end
