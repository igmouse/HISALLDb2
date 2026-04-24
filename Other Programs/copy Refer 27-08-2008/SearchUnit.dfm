object frmSeach: TfrmSeach
  Left = 225
  Top = 112
  Width = 656
  Height = 438
  Caption = #3588#3657#3609#3627#3634
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object g_mainsearch: TcxGrid
    Left = 0
    Top = 102
    Width = 648
    Height = 287
    Align = alClient
    TabOrder = 0
    object g_mainsearchDBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      NavigatorButtons.First.Visible = True
      NavigatorButtons.PriorPage.Visible = True
      NavigatorButtons.Prior.Visible = True
      NavigatorButtons.Next.Visible = True
      NavigatorButtons.NextPage.Visible = True
      NavigatorButtons.Last.Visible = True
      NavigatorButtons.Insert.Visible = True
      NavigatorButtons.Append.Visible = False
      NavigatorButtons.Delete.Visible = True
      NavigatorButtons.Edit.Visible = True
      NavigatorButtons.Post.Visible = True
      NavigatorButtons.Cancel.Visible = True
      NavigatorButtons.Refresh.Visible = True
      NavigatorButtons.SaveBookmark.Visible = True
      NavigatorButtons.GotoBookmark.Visible = True
      NavigatorButtons.Filter.Visible = True
      DataController.DataSource = ds_search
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
      Styles.ContentOdd = cxStyle1
      object g_mainsearchDBTableView1Column1: TcxGridDBColumn
        Caption = 'HN'
        DataBinding.FieldName = 'op_hn_local'
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object g_mainsearchDBTableView1Column4: TcxGridDBColumn
        DataBinding.FieldName = 'AN'
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
      object g_mainsearchDBTableView1Column5: TcxGridDBColumn
        Caption = 'VT'
        DataBinding.FieldName = 'op_vt_no'
        HeaderAlignmentHorz = taCenter
      end
      object g_mainsearchDBTableView1Column2: TcxGridDBColumn
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
        DataBinding.FieldName = 'ptname'
        HeaderAlignmentHorz = taCenter
        Width = 179
      end
      object g_mainsearchDBTableView1Column3: TcxGridDBColumn
        Caption = #3619#3627#3633#3626#3610#3633#3605#3619#3611#3619#3632#3594#3634#3594#3609
        DataBinding.FieldName = 'id_card'
        HeaderAlignmentHorz = taCenter
        Width = 102
      end
    end
    object g_mainsearchLevel1: TcxGridLevel
      GridView = g_mainsearchDBTableView1
    end
  end
  object dxStatusBar1: TdxStatusBar
    Left = 0
    Top = 389
    Width = 648
    Height = 20
    Panels = <
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
      end>
    PaintStyle = stpsOffice11
    LookAndFeel.Kind = lfOffice11
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 648
    Height = 102
    ActivePage = cxTabSheet1
    Align = alTop
    HideTabs = True
    TabOrder = 2
    ClientRectBottom = 102
    ClientRectRight = 648
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      OnShow = cxTabSheet1Show
      object Label1: TLabel
        Left = 83
        Top = 30
        Width = 22
        Height = 13
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 86
        Top = 53
        Width = 19
        Height = 13
        Caption = #3594#3639#3656#3629' :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 72
        Top = 76
        Width = 33
        Height = 13
        Caption = #3619#3611#3611#3594' :'
        Transparent = True
      end
      object Label4: TLabel
        Left = 22
        Top = 7
        Width = 83
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656#3607#3635#3585#3634#3619#3619#3633#3585#3625#3634' :'
        Transparent = True
      end
      object e_op_hn_local: TcxTextEdit
        Left = 108
        Top = 27
        Properties.MaxLength = 10
        TabOrder = 1
        OnKeyDown = e_op_hn_localKeyDown
        Width = 84
      end
      object e_name: TcxTextEdit
        Left = 108
        Top = 50
        TabOrder = 2
        OnKeyDown = e_op_hn_localKeyDown
        Width = 121
      end
      object e_sname: TcxTextEdit
        Left = 233
        Top = 50
        TabOrder = 3
        OnKeyDown = e_op_hn_localKeyDown
        Width = 121
      end
      object e_id_cd: TcxTextEdit
        Left = 108
        Top = 73
        Properties.MaxLength = 13
        TabOrder = 4
        OnKeyDown = e_op_hn_localKeyDown
        Width = 121
      end
      object b_seach: TcxButton
        Left = 234
        Top = 4
        Width = 100
        Height = 22
        Caption = #3588#3657#3609#3627#3634'(Ctrl+Enter)'
        TabOrder = 5
        OnClick = b_seachClick
      end
      object b_clear: TcxButton
        Left = 339
        Top = 4
        Width = 100
        Height = 22
        Caption = #3621#3657#3634#3591#3588#3656#3634'(Ctrl+Del)'
        TabOrder = 6
      end
      object de_op_vt_date: TcxDateEdit
        Left = 108
        Top = 4
        Properties.SaveTime = False
        Properties.ShowTime = False
        TabOrder = 0
        OnKeyDown = e_op_hn_localKeyDown
        Width = 121
      end
      object cxButton1: TcxButton
        Left = 443
        Top = 4
        Width = 90
        Height = 22
        Caption = #3605#3585#3621#3591
        ModalResult = 1
        TabOrder = 7
      end
      object b_cancel: TcxButton
        Left = 537
        Top = 4
        Width = 90
        Height = 22
        Cancel = True
        Caption = #3618#3585#3648#3621#3636#3585
        ModalResult = 2
        TabOrder = 8
      end
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = FrmRefer.sc_connect
    Left = 133
    Top = 128
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 201
    Top = 128
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 68
    Top = 115
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 16444382
    end
  end
end
