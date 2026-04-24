object frmAutoFinance: TfrmAutoFinance
  Left = 0
  Top = 0
  Caption = #3611#3636#3604#3585#3634#3619#3648#3591#3636#3609#3629#3633#3605#3650#3609#3617#3633#3605#3636
  ClientHeight = 383
  ClientWidth = 746
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 746
    Height = 345
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    ClientRectBottom = 344
    ClientRectLeft = 1
    ClientRectRight = 745
    ClientRectTop = 1
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object g_main: TcxGrid
        Left = 0
        Top = 0
        Width = 744
        Height = 343
        Align = alClient
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        object g_mainDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = ds_auto_finance
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <
            item
              Links = <
                item
                  Column = tv_op_hn
                end>
              SummaryItems.BeginText = '['
              SummaryItems.EndText = ']'
              SummaryItems = <
                item
                  Format = #3619#3623#3617'=#,###'
                  Kind = skCount
                  FieldName = 'op_hn'
                  Column = tv_op_hn
                end>
            end>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object tv_op_vt_no: TcxGridDBColumn
            Caption = 'VN'
            DataBinding.FieldName = 'op_vt_no'
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 59
          end
          object tv_op_vt_date: TcxGridDBColumn
            Caption = 'Visit Date'
            DataBinding.FieldName = 'op_vt_date'
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 91
          end
          object tv_op_asgn_no: TcxGridDBColumn
            Caption = 'PN'
            DataBinding.FieldName = 'op_asgn_no'
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 66
          end
          object tv_op_asgn_date: TcxGridDBColumn
            Caption = 'Assign Date'
            DataBinding.FieldName = 'op_asgn_date'
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 93
          end
          object tv_op_hn: TcxGridDBColumn
            Caption = 'HN'
            DataBinding.FieldName = 'op_hn'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            SortIndex = 0
            SortOrder = soDescending
            Width = 92
          end
          object tv_op_hn_local: TcxGridDBColumn
            Caption = 'HN'
            DataBinding.FieldName = 'op_hn_local'
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 79
          end
          object tv_ptname: TcxGridDBColumn
            Caption = #3594#3639#3656#3629' - '#3609#3634#3617#3626#3585#3640#3621
            DataBinding.FieldName = 'ptname'
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 153
          end
          object tv_amount: TcxGridDBColumn
            Caption = #3588#3656#3634#3651#3594#3656#3592#3656#3634#3618#3619#3623#3617
            DataBinding.FieldName = 'Amount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 93
          end
          object vt_ardes: TcxGridDBColumn
            Caption = #3610#3619#3636#3625#3633#3607
            DataBinding.FieldName = 'ARDes'
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 263
          end
          object vt_pay: TcxGridDBColumn
            Caption = #3626#3636#3607#3608#3636#3660
            DataBinding.FieldName = 'fn_pay_des'
            HeaderAlignmentHorz = taCenter
            Width = 194
          end
          object vt_doctor: TcxGridDBColumn
            Caption = #3649#3614#3607#3618#3660
            DataBinding.FieldName = 'doctor'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 262
          end
        end
        object g_mainLevel1: TcxGridLevel
          GridView = g_mainDBTableView1
          Options.DetailFrameColor = clGradientActiveCaption
          Options.DetailTabsPosition = dtpTop
        end
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 345
    Width = 746
    Height = 38
    Align = alBottom
    TabOrder = 1
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    ClientRectBottom = 37
    ClientRectLeft = 1
    ClientRectRight = 745
    ClientRectTop = 1
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      DesignSize = (
        744
        36)
      object bAdd: TcxButton
        Left = 6
        Top = 6
        Width = 50
        Height = 25
        Caption = '+ '#3648#3614#3636#3656#3617
        TabOrder = 0
        OnClick = bAddClick
      end
      object bDeleteAll: TcxButton
        Left = 61
        Top = 6
        Width = 68
        Height = 25
        Caption = '- '#3621#3610#3607#3633#3657#3591#3627#3617#3604
        TabOrder = 1
        OnClick = bDeleteAllClick
      end
      object bAutoFinance: TcxButton
        Left = 134
        Top = 6
        Width = 122
        Height = 25
        Caption = #3611#3636#3604#3585#3634#3619#3648#3591#3636#3609#3629#3633#3605#3650#3609#3617#3633#3605#3636
        TabOrder = 2
        OnClick = bAutoFinanceClick
      end
      object bClose: TcxButton
        Left = 662
        Top = 6
        Width = 75
        Height = 25
        Anchors = [akRight]
        Cancel = True
        Caption = #3611#3636#3604
        ModalResult = 2
        TabOrder = 3
      end
      object cxLabel3: TcxLabel
        Left = 276
        Top = 9
        Caption = 'XXX'
        Transparent = True
      end
    end
  end
  object ds_auto_finance: TDataSource
    DataSet = cds_auto_finance
    Left = 97
    Top = 114
  end
  object cds_auto_finance: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'pb_cmp_cd'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'op_vt_no'
        DataType = ftInteger
      end
      item
        Name = 'op_vt_date'
        DataType = ftDateTime
      end
      item
        Name = 'op_asgn_no'
        DataType = ftInteger
      end
      item
        Name = 'op_asgn_date'
        DataType = ftDateTime
      end
      item
        Name = 'PtName'
        DataType = ftString
        Size = 180
      end
      item
        Name = 'op_hn'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'op_hn_local'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Amount'
        DataType = ftFloat
      end
      item
        Name = 'ARCode'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PayCode'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'ARDes'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'fn_pay_des'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'doctor'
        DataType = ftString
        Size = 255
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    StoreDefs = True
    AfterPost = cds_auto_financeAfterPost
    AfterDelete = cds_auto_financeAfterPost
    Left = 100
    Top = 67
  end
  object cds_document: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'pb_cmp_cd'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'op_vt_no'
        DataType = ftInteger
      end
      item
        Name = 'op_vt_date'
        DataType = ftDateTime
      end
      item
        Name = 'op_asgn_no'
        DataType = ftInteger
      end
      item
        Name = 'op_asgn_date'
        DataType = ftDateTime
      end
      item
        Name = 'PtName'
        DataType = ftString
        Size = 180
      end
      item
        Name = 'op_hn'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'op_hn_local'
        DataType = ftString
        Size = 20
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = dm_master.socket_conn
    StoreDefs = True
    Left = 292
    Top = 75
  end
  object cds_select: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'pb_cmp_cd'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'op_vt_no'
        DataType = ftInteger
      end
      item
        Name = 'op_vt_date'
        DataType = ftDateTime
      end
      item
        Name = 'op_asgn_no'
        DataType = ftInteger
      end
      item
        Name = 'op_asgn_date'
        DataType = ftDateTime
      end
      item
        Name = 'PtName'
        DataType = ftString
        Size = 180
      end
      item
        Name = 'op_hn'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'op_hn_local'
        DataType = ftString
        Size = 20
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    StoreDefs = True
    Left = 291
    Top = 128
  end
  object cds_insert: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'pb_cmp_cd'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'op_vt_no'
        DataType = ftInteger
      end
      item
        Name = 'op_vt_date'
        DataType = ftDateTime
      end
      item
        Name = 'op_asgn_no'
        DataType = ftInteger
      end
      item
        Name = 'op_asgn_date'
        DataType = ftDateTime
      end
      item
        Name = 'PtName'
        DataType = ftString
        Size = 180
      end
      item
        Name = 'op_hn'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'op_hn_local'
        DataType = ftString
        Size = 20
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dsp_cmd_trans'
    RemoteServer = dm_master.socket_conn
    StoreDefs = True
    Left = 391
    Top = 140
  end
end
