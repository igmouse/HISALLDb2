object frmPPItemized: TfrmPPItemized
  Left = 0
  Top = 0
  Caption = 'PP Itemized'
  ClientHeight = 532
  ClientWidth = 824
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 824
    Height = 60
    ActivePage = cxTabSheet1
    Align = alTop
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 60
    ClientRectRight = 824
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label54: TLabel
        Left = 185
        Top = 10
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'LHN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label32: TLabel
        Left = 194
        Top = 32
        Width = 19
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label11: TLabel
        Left = 312
        Top = 32
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = #3609#3634#3617#3626#3585#3640#3621' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label33: TLabel
        Left = 327
        Top = 13
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'GHN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object deVisit: TcxDateEdit
        Left = 80
        Top = 7
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 0
        Width = 97
      end
      object cxLabel1: TcxLabel
        Left = 7
        Top = 8
        Caption = #3623#3633#3609#3607#3637#3656#3614#3610#3649#3614#3607#3618#3660' :'
        Transparent = True
      end
      object bSearch: TcxButton
        Left = 457
        Top = 29
        Width = 67
        Height = 21
        Action = atSearch
        LookAndFeel.Kind = lfOffice11
        TabOrder = 6
      end
      object e_local_hn: TcxTextEdit
        Tag = 1
        Left = 215
        Top = 7
        Properties.MaxLength = 10
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Width = 94
      end
      object e_name: TcxTextEdit
        Tag = 1
        Left = 215
        Top = 29
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Width = 94
      end
      object e_surname: TcxTextEdit
        Tag = 1
        Left = 359
        Top = 29
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Width = 94
      end
      object e_hn: TcxTextEdit
        Tag = 1
        Left = 359
        Top = 7
        Properties.MaxLength = 10
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        Width = 94
      end
      object bClear: TcxButton
        Left = 527
        Top = 29
        Width = 67
        Height = 21
        Action = atClear
        LookAndFeel.Kind = lfOffice11
        TabOrder = 7
      end
    end
  end
  object dxStatusBar1: TdxStatusBar
    Left = 0
    Top = 512
    Width = 824
    Height = 20
    Panels = <>
    LookAndFeel.Kind = lfOffice11
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
  end
  object gMain: TcxGrid
    Left = 0
    Top = 60
    Width = 259
    Height = 452
    Align = alLeft
    TabOrder = 2
    LookAndFeel.Kind = lfStandard
    LookAndFeel.NativeStyle = False
    object gMainDBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsSearch
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object gMainDBTVCHN: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object gMainDBTVCName: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
        DataBinding.FieldName = 'ptname'
        HeaderAlignmentHorz = taCenter
        Width = 151
      end
    end
    object gMainLevel1: TcxGridLevel
      GridView = gMainDBTableView1
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 259
    Top = 60
    Width = 8
    Height = 452
    HotZoneClassName = 'TcxXPTaskBarStyle'
    Control = gMain
  end
  object Panel1: TPanel
    Left = 267
    Top = 60
    Width = 557
    Height = 452
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 4
    object cxPageControl2: TcxPageControl
      Left = 0
      Top = 0
      Width = 557
      Height = 37
      ActivePage = cxTabSheet2
      Align = alTop
      HideTabs = True
      TabOrder = 0
      ClientRectBottom = 37
      ClientRectRight = 557
      ClientRectTop = 0
      object cxTabSheet2: TcxTabSheet
        Caption = 'cxTabSheet2'
        ImageIndex = 0
        object deOuterVisitDate: TcxDateEdit
          Left = 65
          Top = 8
          Properties.SaveTime = False
          Properties.ShowTime = False
          TabOrder = 0
          Width = 121
        end
        object cxLabel2: TcxLabel
          Left = 10
          Top = 9
          Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592' :'
          Transparent = True
        end
        object cxButton1: TcxButton
          Left = 190
          Top = 8
          Width = 67
          Height = 21
          Caption = #3610#3633#3609#3607#3638#3585
          LookAndFeel.Kind = lfOffice11
          TabOrder = 2
          OnClick = cxButton1Click
        end
        object cxButton2: TcxButton
          Left = 259
          Top = 8
          Width = 67
          Height = 21
          Caption = #3621#3657#3634#3591#3588#3656#3634
          LookAndFeel.Kind = lfOffice11
          TabOrder = 3
        end
      end
    end
    object pcMain: TcxPageControl
      Left = 0
      Top = 37
      Width = 557
      Height = 415
      ActivePage = tsRisk
      Align = alClient
      TabOrder = 1
      ClientRectBottom = 415
      ClientRectRight = 557
      ClientRectTop = 24
      object tsRisk: TcxTabSheet
        Caption = #3588#3633#3604#3585#3619#3629#3591#3588#3623#3634#3617#3648#3626#3637#3618#3591
        ImageIndex = 0
        inline frameRiskFilter1: TframeRiskFilter
          Left = 0
          Top = 0
          Width = 557
          Height = 391
          Align = alClient
          TabOrder = 0
          ExplicitWidth = 557
          ExplicitHeight = 391
          inherited sbMain: THISScrollBox
            Width = 557
            Height = 391
            ExplicitWidth = 557
            ExplicitHeight = 391
            inherited Adv40: TPanel
              Top = 1750
              ExplicitTop = 1750
            end
          end
        end
      end
    end
  end
  object cdsSearch: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cdsSearchAfterScroll
    Left = 160
    Top = 123
  end
  object dsSearch: TDataSource
    DataSet = cdsSearch
    Left = 172
    Top = 137
  end
  object alMain: TActionList
    Left = 218
    Top = 123
    object atSearch: TAction
      Caption = #3588#3657#3609#3627#3634
      OnExecute = atSearchExecute
    end
    object atClear: TAction
      Caption = #3621#3657#3634#3591#3588#3656#3634
      OnExecute = atClearExecute
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 265
    Top = 142
    PixelsPerInch = 96
  end
end
