object frmSearchHN: TfrmSearchHN
  Left = 589
  Top = 132
  ActiveControl = e_hn_local
  Caption = #3588#3657#3609#3627#3634
  ClientHeight = 413
  ClientWidth = 592
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 592
    Height = 60
    Align = alTop
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ClientRectBottom = 56
    ClientRectLeft = 4
    ClientRectRight = 588
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label1: TLabel
        Left = 28
        Top = 10
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 31
        Top = 32
        Width = 19
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629' :'
        Transparent = True
      end
      object e_hn_local: TcxTextEdit
        Left = 54
        Top = 6
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        OnKeyDown = e_hn_localKeyDown
        Width = 113
      end
      object b_searchhn: TcxButton
        Left = 290
        Top = 28
        Width = 113
        Height = 21
        Action = at_searchhn
        TabOrder = 3
      end
      object e_name: TcxTextEdit
        Left = 54
        Top = 30
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        OnKeyDown = e_hn_localKeyDown
        Width = 113
      end
      object e_sname: TcxTextEdit
        Left = 171
        Top = 30
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        OnKeyDown = e_hn_localKeyDown
        Width = 113
      end
      object cxButton1: TcxButton
        Left = 404
        Top = 28
        Width = 113
        Height = 21
        Action = at_ok
        TabOrder = 4
      end
    end
  end
  object g_head: TcxGrid
    Left = 0
    Top = 60
    Width = 592
    Height = 353
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object g_headDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      OnCellDblClick = g_headDBTableView1CellDblClick
      DataController.DataSource = ds_searchhn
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
      object g_headDBTableView1Column1: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 126
      end
      object g_headDBTableView1Column2: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
        DataBinding.FieldName = 'ptname'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 320
      end
    end
    object g_headLevel1: TcxGridLevel
      GridView = g_headDBTableView1
    end
  end
  object al_client: TActionList
    Left = 467
    Top = 65
    object at_searchhn: TAction
      Caption = #3588#3657#3609#3627#3634' (F9)'
      ShortCut = 120
      OnExecute = at_searchhnExecute
    end
    object at_ok: TAction
      Caption = #3605#3585#3621#3591
      OnExecute = at_okExecute
    end
  end
  object cds_searchhn: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 347
    Top = 74
  end
  object ds_searchhn: TDataSource
    DataSet = cds_searchhn
    Left = 266
    Top = 77
  end
end
