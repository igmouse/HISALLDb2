object frmSerachExtra: TfrmSerachExtra
  Left = 374
  Top = 139
  ActiveControl = e_op_hn
  Caption = 'Search HN'
  ClientHeight = 416
  ClientWidth = 823
  Color = clBtnFace
  Font.Charset = THAI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 16
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 823
    Height = 45
    ActivePage = cxTabSheet1
    Align = alTop
    HideTabs = True
    LookAndFeel.NativeStyle = False
    TabOrder = 0
    ClientRectBottom = 45
    ClientRectRight = 823
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label7: TLabel
        Left = 18
        Top = 14
        Width = 25
        Height = 16
        Caption = 'HN :'
        Transparent = True
      end
      object Label1: TLabel
        Left = 180
        Top = 14
        Width = 25
        Height = 16
        Caption = #3594#3639#3656#3629' :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 337
        Top = 14
        Width = 55
        Height = 16
        Caption = #3609#3634#3617#3626#3585#3640#3621' :'
        Transparent = True
      end
      object e_op_hn: TcxTextEdit
        Left = 46
        Top = 11
        Properties.MaxLength = 10
        TabOrder = 0
        OnKeyDown = e_op_hnKeyDown
        Width = 121
      end
      object e_op_name: TcxTextEdit
        Left = 208
        Top = 11
        TabOrder = 1
        OnKeyDown = e_op_hnKeyDown
        Width = 121
      end
      object e_op_sname: TcxTextEdit
        Left = 395
        Top = 11
        TabOrder = 2
        OnKeyDown = e_op_hnKeyDown
        Width = 121
      end
      object b_search: TcxButton
        Left = 519
        Top = 10
        Width = 75
        Height = 25
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 3
        OnClick = b_searchClick
      end
      object b_close: TcxButton
        Left = 686
        Top = 11
        Width = 75
        Height = 25
        Cancel = True
        Caption = #3611#3636#3604
        ModalResult = 2
        TabOrder = 4
      end
      object b_ok: TcxButton
        Left = 596
        Top = 10
        Width = 75
        Height = 25
        Caption = #3605#3585#3621#3591
        TabOrder = 5
        OnClick = b_okClick
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 45
    Width = 823
    Height = 371
    Align = alClient
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    object cxGrid1DBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = cxGrid1DBTableView1CellDblClick
      DataController.DataSource = ds_search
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
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3594#3639#3656#3629#3612#3641#3657#3611#3656#3623#3618
        DataBinding.FieldName = 'ptname'
        HeaderAlignmentHorz = taCenter
        Width = 329
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        DataBinding.FieldName = 'op_hn'
        Visible = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 122
    Top = 91
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 165
    Top = 107
  end
end
