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
    ClientRectBottom = 60
    ClientRectRight = 922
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
        Left = 454
        Top = 29
        Width = 67
        Height = 21
        Action = atSearch
        LookAndFeel.Kind = lfOffice11
        TabOrder = 2
      end
      object e_local_hn: TcxTextEdit
        Tag = 1
        Left = 215
        Top = 7
        Properties.MaxLength = 10
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Width = 94
      end
      object e_name: TcxTextEdit
        Tag = 1
        Left = 215
        Top = 29
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Width = 94
      end
      object e_surname: TcxTextEdit
        Tag = 1
        Left = 359
        Top = 29
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 5
        Width = 94
      end
      object e_hn: TcxTextEdit
        Tag = 1
        Left = 359
        Top = 7
        Properties.MaxLength = 10
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 6
        Width = 94
      end
      object bClear: TcxButton
        Left = 522
        Top = 29
        Width = 67
        Height = 21
        Action = atClear
        LookAndFeel.Kind = lfOffice11
        TabOrder = 7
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
      Left = 270
      Top = 0
      Width = 652
      Height = 470
      Align = alClient
      BevelOuter = bvNone
      Caption = 'Panel3'
      TabOrder = 1
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 0
        Width = 652
        Height = 30
        ActivePage = cxTabSheet2
        Align = alTop
        HideTabs = True
        TabOrder = 0
        ClientRectBottom = 30
        ClientRectRight = 652
        ClientRectTop = 0
        object cxTabSheet2: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          object cxLabel2: TcxLabel
            Left = 35
            Top = 4
            Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592' :'
            Transparent = True
          end
          object deOuterVisitDate: TcxDateEdit
            Left = 89
            Top = 3
            Properties.SaveTime = False
            Properties.ShowTime = False
            TabOrder = 1
            Width = 121
          end
          object cxButton1: TcxButton
            Left = 216
            Top = 3
            Width = 67
            Height = 21
            Caption = #3610#3633#3609#3607#3638#3585
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
            OnClick = cxButton1Click
          end
        end
      end
      object pcMain: TcxPageControl
        Left = 0
        Top = 30
        Width = 652
        Height = 440
        Align = alClient
        TabOrder = 1
        ClientRectBottom = 440
        ClientRectRight = 652
        ClientRectTop = 0
      end
      inline fraRiskFilter1: TfraRiskFilter
        Left = 0
        Top = 30
        Width = 652
        Height = 440
        Align = alClient
        TabOrder = 2
        ExplicitTop = 30
        ExplicitWidth = 652
        ExplicitHeight = 30
        inherited sbMain: THISScrollBox
          Width = 652
          Height = 440
          ExplicitWidth = 652
          ExplicitHeight = 30
          inherited AdvToolPanel2: TPanel
            inherited ckDiabetes2: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckHypertension2: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckGout2: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckChronicRenal2: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckMyocardialInfarction2: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckCerebral2: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckEmphysema2: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckUnknown2: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckOther2: TcxCheckBox
              ExplicitHeight = 21
            end
          end
          inherited AdvToolPanel7: TPanel
            inherited ckCrispy: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited cklSalty: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckNot_at_all: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckSweet: TcxCheckBox
              ExplicitHeight = 21
            end
          end
          inherited AdvToolPanel8: TPanel
            inherited ckBlood_sugar_Of_vein_after: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckBlood_sugar_Of_vein_Without_dieting: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckBlood_sugar_Of_capillaries_after: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckBlood_sugar_Of_capillaries_Without_dieting: TcxCheckBox
              ExplicitHeight = 21
            end
          end
          inherited AdvToolPanel11: TPanel
            inherited ckForward_to_maintain: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckRisk_of_Metabolic_Disease_Group_register: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckThe_instructions_for_selfcare: TcxCheckBox
              ExplicitHeight = 21
            end
          end
          inherited AdvToolPanel1: TPanel
            inherited ckDiabetes1: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckChronicRenal1: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckEmphysema1: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckHypertension1: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckMyocardialInfarction1: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckUnknown1: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckGout1: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckCerebral1: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited ckOther1: TcxCheckBox
              ExplicitHeight = 21
            end
          end
          inherited Adv40: TPanel
            inherited cbObesity: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited cbStoke: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited cbHT: TcxCheckBox
              ExplicitHeight = 21
            end
            inherited cbDM: TcxCheckBox
              ExplicitHeight = 21
            end
          end
        end
      end
    end
    object cxSplitter1: TcxSplitter
      Left = 262
      Top = 0
      Width = 8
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
    ClientRectBottom = 32
    ClientRectRight = 922
    ClientRectTop = 0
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
        Height = 32
        Width = 922
        AnchorX = 461
        AnchorY = 16
      end
    end
  end
  object cdsSearch: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    AfterScroll = cdsSearchAfterScroll
    Left = 140
    Top = 96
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
end
