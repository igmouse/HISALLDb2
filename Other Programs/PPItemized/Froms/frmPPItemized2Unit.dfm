object frmPPItemized2: TfrmPPItemized2
  Left = 0
  Top = 0
  Caption = 'PP Itemized'
  ClientHeight = 562
  ClientWidth = 922
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 922
    Height = 60
    ActivePage = cxTabSheet1
    Align = alTop
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 59
    ClientRectLeft = 1
    ClientRectRight = 921
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label54: TLabel
        Left = 246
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
        Left = 255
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
        Left = 373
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
        Left = 388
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
      object cxLabel1: TcxLabel
        Left = 7
        Top = 8
        Caption = #3648#3621#3586#3610#3633#3605#3619#3611#3619#3632#3594#3634#3594#3609' :'
        Transparent = True
      end
      object bSearch: TcxButton
        Left = 520
        Top = 29
        Width = 67
        Height = 21
        Action = atSearch
        LookAndFeel.Kind = lfOffice11
        TabOrder = 2
      end
      object e_local_hn: TcxTextEdit
        Tag = 1
        Left = 276
        Top = 7
        Properties.MaxLength = 10
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Width = 94
      end
      object e_name: TcxTextEdit
        Tag = 1
        Left = 276
        Top = 29
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Width = 94
      end
      object e_surname: TcxTextEdit
        Tag = 1
        Left = 420
        Top = 29
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 5
        Width = 94
      end
      object e_hn: TcxTextEdit
        Tag = 1
        Left = 420
        Top = 7
        Properties.MaxLength = 10
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 6
        Width = 94
      end
      object bClear: TcxButton
        Left = 591
        Top = 29
        Width = 67
        Height = 21
        Action = atClear
        LookAndFeel.Kind = lfOffice11
        TabOrder = 7
      end
      object eIDCard: TcxTextEdit
        Left = 103
        Top = 7
        TabOrder = 0
        Width = 131
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 92
    Width = 922
    Height = 470
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 262
      Height = 470
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object gMain: TcxGrid
        Left = 0
        Top = 0
        Width = 262
        Height = 470
        Align = alClient
        TabOrder = 0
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
    end
    object Panel3: TPanel
      Left = 268
      Top = 0
      Width = 654
      Height = 470
      Align = alClient
      BevelOuter = bvNone
      Caption = 'Panel3'
      TabOrder = 1
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 0
        Width = 654
        Height = 30
        ActivePage = cxTabSheet2
        Align = alTop
        HideTabs = True
        TabOrder = 0
        ClientRectBottom = 29
        ClientRectLeft = 1
        ClientRectRight = 653
        ClientRectTop = 1
        object cxTabSheet2: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          object cxLabel2: TcxLabel
            Left = 14
            Top = 4
            Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592' :'
            Transparent = True
          end
          object deOuterVisitDate: TcxDateEdit
            Left = 68
            Top = 3
            Properties.SaveTime = False
            Properties.ShowTime = False
            TabOrder = 1
            Width = 108
          end
          object bSave: TcxButton
            Left = 178
            Top = 3
            Width = 67
            Height = 21
            Caption = #3610#3633#3609#3607#3638#3585
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
            OnClick = bSaveClick
          end
        end
      end
      object pcMain: TcxPageControl
        Left = 0
        Top = 30
        Width = 654
        Height = 440
        ActivePage = tsRiskFilter
        Align = alClient
        TabOrder = 1
        ClientRectBottom = 435
        ClientRectLeft = 2
        ClientRectRight = 649
        ClientRectTop = 24
        object tsRiskFilter: TcxTabSheet
          Caption = #3588#3633#3604#3585#3619#3629#3591#3588#3623#3634#3617#3648#3626#3637#3618#3591
          ImageIndex = 0
          inline frameRiskFilter1: TframeRiskFilter
            Left = 0
            Top = 0
            Width = 647
            Height = 411
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 647
            ExplicitHeight = 411
            inherited sbMain: THISScrollBox
              Width = 647
              Height = 411
              VertScrollBar.Position = 0
              ExplicitWidth = 647
              ExplicitHeight = 411
              inherited AdvToolPanel2: TAdvToolPanel
                Top = 129
                ExplicitTop = 129
              end
              inherited AdvToolPanel3: TAdvToolPanel
                Top = 255
                ExplicitTop = 255
              end
              inherited AdvToolPanel4: TAdvToolPanel
                Top = 722
                ExplicitTop = 722
              end
              inherited AdvToolPanel6: TAdvToolPanel
                Top = 997
                ExplicitTop = 997
              end
              inherited AdvToolPanel7: TAdvToolPanel
                Top = 1171
                ExplicitTop = 1171
              end
              inherited AdvToolPanel8: TAdvToolPanel
                Top = 1324
                ExplicitTop = 1324
              end
              inherited AdvToolPanel10: TAdvToolPanel
                Top = 1872
                ExplicitTop = 1872
              end
              inherited AdvToolPanel11: TAdvToolPanel
                Top = 2074
                ExplicitTop = 2074
              end
              inherited AdvToolPanel12: TAdvToolPanel
                Top = 2218
                ExplicitTop = 2218
              end
              inherited AdvToolPanel5: TAdvToolPanel
                Top = 864
                ExplicitTop = 864
              end
              inherited AdvToolPanel1: TAdvToolPanel
                Top = 2
                ExplicitTop = 2
              end
              inherited Adv40: TAdvToolPanel
                Top = 1737
                ExplicitTop = 1737
              end
            end
          end
        end
        object tsDental: TcxTabSheet
          Caption = #3607#3633#3609#3605#3585#3619#3619#3617
          ImageIndex = 1
          inline frameDental1: TframeDental
            Left = 0
            Top = 0
            Width = 647
            Height = 411
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 647
            ExplicitHeight = 411
            inherited sbMain: THISScrollBox
              Width = 647
              Height = 411
              ExplicitWidth = 647
              ExplicitHeight = 411
            end
          end
        end
        object tsPracticeBirth: TcxTabSheet
          Caption = #3585#3634#3619#3623#3634#3591#3649#3612#3609#3588#3619#3629#3610#3588#3619#3633#3623
          ImageIndex = 2
          inline framePracticeBirth1: TframePracticeBirth
            Left = 0
            Top = 0
            Width = 647
            Height = 411
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 647
            ExplicitHeight = 411
            inherited sbMain: THISScrollBox
              Width = 647
              Height = 411
              ExplicitWidth = 647
              ExplicitHeight = 411
            end
          end
        end
        object tsBreastCancer: TcxTabSheet
          Caption = #3605#3619#3623#3592#3617#3632#3648#3619#3655#3591#3648#3605#3657#3634#3609#3617' '
          ImageIndex = 3
          inline frameBreastCancerFilter1: TframeBreastCancerFilter
            Left = 0
            Top = 0
            Width = 647
            Height = 411
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 647
            ExplicitHeight = 411
            inherited sbMain: THISScrollBox
              Width = 647
              Height = 411
              ExplicitWidth = 647
              ExplicitHeight = 411
            end
          end
        end
        object tsDepressionFilter: TcxTabSheet
          Caption = #3585#3634#3619#3588#3633#3604#3585#3619#3629#3591#3616#3634#3623#3632#3595#3638#3617#3648#3624#3619#3657#3634
          ImageIndex = 4
          inline frameCompensationDespression1: TframeCompensationDespression
            Left = 0
            Top = 0
            Width = 647
            Height = 411
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 647
            ExplicitHeight = 411
            inherited sbMain: THISScrollBox
              Width = 647
              Height = 411
              ExplicitWidth = 647
              ExplicitHeight = 411
            end
          end
        end
      end
    end
    object cxSplitter1: TcxSplitter
      Left = 262
      Top = 0
      Width = 6
      Height = 470
      HotZoneClassName = 'TcxXPTaskBarStyle'
      Control = Panel2
    end
  end
  object cxPageControl3: TcxPageControl
    Left = 0
    Top = 60
    Width = 922
    Height = 32
    ActivePage = cxTabSheet4
    Align = alTop
    HideTabs = True
    TabOrder = 2
    ClientRectBottom = 31
    ClientRectLeft = 1
    ClientRectRight = 921
    ClientRectTop = 1
    object cxTabSheet4: TcxTabSheet
      Caption = 'cxTabSheet4'
      ImageIndex = 0
      object lCaption: TcxLabel
        Left = 0
        Top = 0
        Align = alClient
        AutoSize = False
        ParentFont = False
        Style.Font.Charset = THAI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.TextColor = clBlue
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Transparent = True
        Height = 30
        Width = 920
        AnchorX = 460
        AnchorY = 15
      end
    end
  end
  object spSave: TAdvSmoothPanel
    AlignWithMargins = True
    Left = 301
    Top = 246
    Width = 428
    Height = 128
    Cursor = crDefault
    Caption.Text = 'Save'
    Caption.Location = plCenterCenter
    Caption.HTMLFont.Charset = THAI_CHARSET
    Caption.HTMLFont.Color = clWindowText
    Caption.HTMLFont.Height = -21
    Caption.HTMLFont.Name = 'Tahoma'
    Caption.HTMLFont.Style = []
    Caption.Font.Charset = THAI_CHARSET
    Caption.Font.Color = clWindowText
    Caption.Font.Height = -37
    Caption.Font.Name = 'Tahoma'
    Caption.Font.Style = []
    Caption.GradientType = gtForwardDiagonal
    Caption.TextRendering = tAntiAlias
    Fill.Color = 10079487
    Fill.ColorTo = 26367
    Fill.ColorMirror = 26367
    Fill.ColorMirrorTo = 10079487
    Fill.GradientType = gtVertical
    Fill.GradientMirrorType = gtVertical
    Fill.BorderColor = 39423
    Fill.BorderOpacity = 0
    Fill.Rounding = 10
    Fill.ShadowOffset = 0
    Fill.Glow = gmNone
    Version = '1.2.1.0'
    TabOrder = 3
  end
  object cdsSearch: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dmMaster.socket_conn
    AfterScroll = cdsSearchAfterScroll
    Left = 154
    Top = 50
  end
  object dsSearch: TDataSource
    DataSet = cdsSearch
    Left = 177
    Top = 152
  end
  object alMain: TActionList
    Left = 222
    Top = 104
    object atSearch: TAction
      Caption = #3588#3657#3609#3627#3634
      OnExecute = atSearchExecute
    end
    object atClear: TAction
      Caption = #3621#3657#3634#3591#3588#3656#3634
    end
    object atSave: TAction
      Caption = 'atSave'
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    SkinName = 'Blue'
    Left = 74
    Top = 159
  end
end
