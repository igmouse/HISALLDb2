object frmRequest: TfrmRequest
  Left = 274
  Top = 117
  Width = 958
  Height = 573
  Caption = #3586#3629#3610#3633#3605#3619
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefault
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object MediaPlayer1: TMediaPlayer
    Left = 221
    Top = 84
    Width = 253
    Height = 30
    Visible = False
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 26
    Width = 950
    Height = 518
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 5
    object cxGrid1: TcxGrid
      Left = 0
      Top = 0
      Width = 950
      Height = 176
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.Kind = lfOffice11
      object cxGrid1DBTableView1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        OnCellDblClick = cxGrid1DBTableView1CellDblClick
        DataController.DataSource = DataSource1
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnFiltering = False
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        Styles.ContentOdd = cxStyle1
        object cxGrid1DBTableView1OP_REC_NO: TcxGridDBColumn
          Caption = #3619#3627#3633#3626
          DataBinding.FieldName = 'OP_REC_NO'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 54
        end
        object cxGrid1DBTableView1OP_CMP_CD: TcxGridDBColumn
          DataBinding.FieldName = 'OP_CMP_CD'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object cxGrid1DBTableView1Column1: TcxGridDBColumn
          Caption = #3623#3633#3609#3607#3637#3656#3586#3629
          DataBinding.FieldName = 'OP_REQ_DATETIME'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 141
        end
        object cxGrid1DBTableView1OP_HN: TcxGridDBColumn
          Caption = 'HN'
          DataBinding.FieldName = 'OP_LOCAL_HN'
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object cxGrid1DBTableView1OP_LOCAL_HN: TcxGridDBColumn
          Caption = 'LOCAL HN'
          DataBinding.FieldName = 'OP_LOCAL_HN'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object cxGrid1DBTableView1pt_name: TcxGridDBColumn
          Caption = #3594#3639#3656#3629#3612#3641#3657#3611#3656#3623#3618
          DataBinding.FieldName = 'ptname'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 192
        end
        object cxGrid1DBTableView1Column3: TcxGridDBColumn
          Caption = #3626#3636#3607#3608#3636#3660
          DataBinding.FieldName = 'OP_RIGTH'
          HeaderAlignmentHorz = taCenter
        end
        object cxGrid1DBTableView1Column4: TcxGridDBColumn
          Caption = #3626#3606#3634#3609#3632
          DataBinding.FieldName = 'op_sts'
          HeaderAlignmentHorz = taCenter
          Width = 84
        end
        object cxGrid1DBTableView1OP_USER_CREATE: TcxGridDBColumn
          Caption = #3612#3641#3657#3586#3629
          DataBinding.FieldName = 'em_name'
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          Caption = #3649#3612#3609#3585
          DataBinding.FieldName = 'PB_DEP_DES'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 148
        end
        object cxGrid1DBTableView1Column5: TcxGridDBColumn
          DataBinding.FieldName = 'sts'
          Width = 83
          IsCaptionAssigned = True
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object cxGrid2: TcxGrid
      Left = 0
      Top = 176
      Width = 950
      Height = 342
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      LookAndFeel.Kind = lfOffice11
      object cxGridDBTableView1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = DataSource2
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnFiltering = False
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        Styles.ContentOdd = cxStyle1
        object cxGridDBColumn1: TcxGridDBColumn
          Caption = #3619#3627#3633#3626
          DataBinding.FieldName = 'OP_REC_NO'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 54
        end
        object cxGridDBColumn2: TcxGridDBColumn
          Caption = #3626#3656#3591#3652#3611#3649#3621#3657#3623
          DataBinding.FieldName = 'OP_SENDER'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.DisplayChecked = 'C'
          Properties.DisplayUnchecked = 'T'
          Properties.ValueChecked = 'C'
          Properties.ValueUnchecked = 'T'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object cxGridDBColumn3: TcxGridDBColumn
          DataBinding.FieldName = 'OP_CMP_CD'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object cxGridDBTableView1Column3: TcxGridDBColumn
          Caption = #3623#3633#3609'/'#3648#3623#3621#3634' '#3588#3657#3609#3627#3634
          DataBinding.FieldName = 'op_sreq_datetime'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 142
        end
        object cxGridDBColumn8: TcxGridDBColumn
          Caption = #3623#3633#3609'/'#3648#3623#3621#3634' '#3607#3637#3656#3586#3629
          DataBinding.FieldName = 'OP_REQ_DATETIME'
          HeaderAlignmentHorz = taCenter
          Width = 136
        end
        object cxGridDBColumn4: TcxGridDBColumn
          Caption = 'HN'
          DataBinding.FieldName = 'OP_LOCAL_HN'
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object cxGridDBColumn5: TcxGridDBColumn
          Caption = 'LOCAL HN'
          DataBinding.FieldName = 'OP_LOCAL_HN'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object cxGridDBColumn6: TcxGridDBColumn
          Caption = #3594#3639#3656#3629#3612#3641#3657#3611#3656#3623#3618
          DataBinding.FieldName = 'ptname'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 192
        end
        object cxGridDBTableView1Column2: TcxGridDBColumn
          Caption = #3626#3636#3607#3608#3636#3660
          DataBinding.FieldName = 'OP_RIGTH'
          HeaderAlignmentHorz = taCenter
        end
        object cxGridDBTableView1Column6: TcxGridDBColumn
          Caption = #3626#3606#3634#3609#3632
          DataBinding.FieldName = 'op_sts'
          HeaderAlignmentHorz = taCenter
          Width = 84
        end
        object cxGridDBColumn7: TcxGridDBColumn
          Caption = #3612#3641#3657#3586#3629
          DataBinding.FieldName = 'em_name'
          HeaderAlignmentHorz = taCenter
          Width = 109
        end
        object cxGridDBTableView1Column1: TcxGridDBColumn
          Caption = #3649#3612#3609#3585
          DataBinding.FieldName = 'PB_DEP_DES'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = cxGridDBTableView1
      end
    end
  end
  object SocketConnection1: TSocketConnection
    ServerGUID = '{1C977870-5714-4942-B171-0B3448439F20}'
    ServerName = 'AppFinanceXCServ.Data'
    Host = '200.1.1.11'
    Port = 1234
    Left = 103
    Top = 238
  end
  object ClientDataSet1: TClientDataSet
    Aggregates = <>
    CommandText = 'select * from opt_request'
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection1
    AfterScroll = ClientDataSet1AfterScroll
    Left = 275
    Top = 65
  end
  object DataSource1: TDataSource
    DataSet = ClientDataSet1
    Left = 353
    Top = 67
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 241
    Top = 111
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection1
    Left = 282
    Top = 301
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 132
    Top = 107
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 16577261
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = True
    Left = 134
    Top = 55
  end
  object ClientDataSet2: TClientDataSet
    Aggregates = <>
    CommandText = 'select * from opt_request'
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection1
    Left = 285
    Top = 243
  end
  object DataSource2: TDataSource
    DataSet = ClientDataSet2
    Left = 364
    Top = 244
  end
  object Timer2: TTimer
    Enabled = False
    Left = 226
    Top = 269
  end
  object dxBarManager1: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Categories.Strings = (
      'Default')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      True)
    PopupMenuLinks = <>
    UseSystemFont = True
    Left = 47
    Top = 72
    DockControlHeights = (
      0
      0
      26
      0)
    object dxBarManager1Bar1: TdxBar
      Caption = 'Main'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 304
      FloatTop = 147
      FloatClientWidth = 23
      FloatClientHeight = 22
      IsMainMenu = True
      ItemLinks = <
        item
          Visible = True
          ItemName = 'bb_option'
        end>
      MultiLine = True
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = True
    end
    object bb_option: TdxBarButton
      Caption = 'Option'
      Category = 0
      Hint = 'Option'
      Visible = ivAlways
      OnClick = bb_optionClick
    end
  end
end
