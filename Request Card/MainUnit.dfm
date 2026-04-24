object FrmSearchResult: TFrmSearchResult
  Left = 226
  Top = 100
  Width = 1030
  Height = 518
  Caption = #3586#3629#3610#3633#3605#3619'('#3594#3633#3657#3609'2)'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxGrid2: TcxGrid
    Left = 0
    Top = 0
    Width = 1022
    Height = 489
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    LookAndFeel.Kind = lfOffice11
    object cxGridDBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = cxGridDBTableView1CellDblClick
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
        DataBinding.FieldName = 'OP_sreq_DATETIME'
        HeaderAlignmentHorz = taCenter
        Width = 133
      end
      object cxGridDBColumn8: TcxGridDBColumn
        Caption = #3623#3633#3609'/'#3648#3623#3621#3634' '#3607#3637#3656#3586#3629
        DataBinding.FieldName = 'OP_REQ_DATETIME'
        HeaderAlignmentHorz = taCenter
        Width = 138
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
        Width = 164
      end
      object cxGridDBTableView1Column2: TcxGridDBColumn
        Caption = #3626#3636#3607#3608#3636#3660
        DataBinding.FieldName = 'OP_RIGTH'
        HeaderAlignmentHorz = taCenter
        Width = 108
      end
      object cxGridDBColumn7: TcxGridDBColumn
        Caption = #3612#3641#3657#3586#3629
        DataBinding.FieldName = 'em_name'
        HeaderAlignmentHorz = taCenter
        Width = 104
      end
      object cxGridDBTableView1Column1: TcxGridDBColumn
        Caption = #3649#3612#3609#3585
        DataBinding.FieldName = 'PB_DEP_DES'
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 152
      end
      object cxGridDBTableView1Column4: TcxGridDBColumn
        DataBinding.FieldName = 'sts'
        Width = 107
        IsCaptionAssigned = True
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object ClientDataSet2: TClientDataSet
    Aggregates = <>
    CommandText = 'select * from opt_request'
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection1
    Left = 286
    Top = 126
  end
  object DataSource2: TDataSource
    DataSet = ClientDataSet2
    Left = 368
    Top = 126
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 199
    Top = 173
  end
  object SocketConnection1: TSocketConnection
    Host = '192.168.0.1'
    Port = 1234
    Left = 168
    Top = 76
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = SocketConnection1
    Left = 279
    Top = 76
  end
end
