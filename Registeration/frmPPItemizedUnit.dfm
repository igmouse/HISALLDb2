object frmPPItemized: TfrmPPItemized
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'PP Itemized'
  ClientHeight = 391
  ClientWidth = 451
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefault
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object nb: TdxNavBar
    Left = 0
    Top = 0
    Width = 205
    Height = 391
    Align = alLeft
    Font.Charset = THAI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ActiveGroupIndex = 0
    TabOrder = 0
    View = 13
    OptionsStyle.DefaultStyles.Item.BackColor = clWhite
    OptionsStyle.DefaultStyles.Item.BackColor2 = clWhite
    OptionsStyle.DefaultStyles.Item.Font.Charset = THAI_CHARSET
    OptionsStyle.DefaultStyles.Item.Font.Color = clWindowText
    OptionsStyle.DefaultStyles.Item.Font.Height = -16
    OptionsStyle.DefaultStyles.Item.Font.Name = 'Tahoma'
    OptionsStyle.DefaultStyles.Item.Font.Style = []
    OptionsStyle.DefaultStyles.Item.AssignedValues = [savFont]
    object nbgPPItemizedAdd: TdxNavBarGroup
      Caption = #3648#3614#3636#3656#3617
      SelectedLinkIndex = -1
      TopVisibleLinkIndex = 0
      Links = <
        item
          Item = nbiRiskFilter
        end
        item
          Item = nbiPracticeBirth
        end
        item
          Item = nbiDental
        end
        item
          Item = nbiCompensationDespression
        end
        item
          Item = nbiBreastCancerFilter
        end
        item
          Item = nbiEvaluation
        end>
    end
    object nbiRiskFilter: TdxNavBarItem
      Tag = 1
      Action = atRiskFilter
    end
    object nbiPracticeBirth: TdxNavBarItem
      Tag = 2
      Action = atPracticeBirth
    end
    object nbiDental: TdxNavBarItem
      Tag = 3
      Action = atDental
    end
    object nbiCompensationDespression: TdxNavBarItem
      Tag = 4
      Action = atCompensationDespression
    end
    object nbiBreastCancerFilter: TdxNavBarItem
      Tag = 5
      Action = atBreastCancerFilter
    end
    object nbiEvaluation: TdxNavBarItem
      Tag = 6
      Action = atEvaluation
    end
  end
  object Panel1: TPanel
    Left = 205
    Top = 0
    Width = 246
    Height = 391
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 1
    DesignSize = (
      246
      391)
    object cxGrid1: TcxGrid
      Left = 0
      Top = 33
      Width = 246
      Height = 358
      Align = alClient
      Font.Charset = THAI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        OnCellDblClick = cxGrid1DBTableView1CellDblClick
        DataController.DataSource = ds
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
          Caption = #3623#3633#3609#3607#3637#3656#3605#3619#3623#3592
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
      Top = 0
      Width = 246
      Height = 33
      Align = alTop
      TabOrder = 1
      Properties.ActivePage = cxTabSheet1
      Properties.CustomButtons.Buttons = <>
      Properties.HideTabs = True
      ClientRectBottom = 29
      ClientRectLeft = 4
      ClientRectRight = 242
      ClientRectTop = 4
      object cxTabSheet1: TcxTabSheet
        Caption = 'cxTabSheet1'
        ImageIndex = 0
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 246
        ExplicitHeight = 33
        object l_risk: TcxLabel
          Left = 52
          Top = 0
          Align = alClient
          Caption = 'XXXX'
          ParentColor = False
          ParentFont = False
          Style.Color = clBtnFace
          Style.Font.Charset = THAI_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -21
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextColor = clBlue
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          Properties.Alignment.Vert = taVCenter
          Transparent = True
          ExplicitWidth = 194
          ExplicitHeight = 33
          AnchorX = 145
          AnchorY = 13
        end
        object bAdd: TcxButton
          Left = 0
          Top = 0
          Width = 52
          Height = 25
          Align = alLeft
          Caption = #3648#3614#3636#3656#3617
          TabOrder = 1
          Font.Charset = THAI_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = bAddClick
          ExplicitHeight = 33
        end
      end
    end
    object bCancel: TcxButton
      Left = 176
      Top = 361
      Width = 69
      Height = 29
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = #3611#3636#3604
      TabOrder = 2
      Font.Charset = THAI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      OnClick = bCancelClick
    end
  end
  object alCommand: TActionList
    Left = 299
    Top = 188
    object atBreastCancerFilter: TAction
      Tag = 5
      Caption = #3588#3633#3604#3585#3619#3629#3591#3617#3632#3648#3619#3655#3591#3648#3605#3657#3634#3609#3617
      OnExecute = atRiskFilterExecute
    end
    object atCompensationDespression: TAction
      Tag = 4
      Caption = #3588#3633#3604#3585#3619#3629#3591#3616#3634#3623#3632#3595#3638#3617#3648#3624#3619#3657#3634
      OnExecute = atRiskFilterExecute
    end
    object atDental: TAction
      Tag = 3
      Caption = #3607#3633#3609#3605#3585#3619#3619#3617
      OnExecute = atRiskFilterExecute
    end
    object atPracticeBirth: TAction
      Tag = 2
      Caption = #3585#3634#3619#3623#3634#3591#3649#3612#3609#3588#3619#3629#3610#3588#3619#3633#3623
      OnExecute = atRiskFilterExecute
    end
    object atRiskFilter: TAction
      Tag = 1
      Caption = #3588#3633#3604#3585#3619#3629#3591#3588#3623#3634#3617#3648#3626#3637#3618#3591
      OnExecute = atRiskFilterExecute
    end
    object atEvaluation: TAction
      Tag = 6
      Caption = #3614#3633#3602#3609#3634#3585#3634#3619#3648#3604#3655#3585
      OnExecute = atRiskFilterExecute
    end
  end
  object cds: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 313
    Top = 109
  end
  object ds: TDataSource
    DataSet = cds
    Left = 367
    Top = 110
  end
end
