object frmAddAutoFinance: TfrmAddAutoFinance
  Left = 0
  Top = 0
  Caption = 'Add Auto Finance'
  ClientHeight = 383
  ClientWidth = 790
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object g_main: TcxGrid
    Left = 0
    Top = 66
    Width = 790
    Height = 317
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
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.HideFocusRectOnExit = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object tv_auto: TcxGridDBColumn
        Caption = #3648#3621#3639#3629#3585
        DataBinding.FieldName = 'Checked'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.ReadOnly = False
        Properties.ValueChecked = 'T'
        Properties.ValueUnchecked = 'F'
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 46
      end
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
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '#,##0.00'
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 95
      end
      object tv_ardes: TcxGridDBColumn
        Caption = #3610#3619#3636#3625#3633#3607
        DataBinding.FieldName = 'AR_DES'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 158
      end
      object vt_pay_des: TcxGridDBColumn
        Caption = #3626#3636#3607#3608#3636#3660
        DataBinding.FieldName = 'fn_pay_des'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 214
      end
      object tv_doctor: TcxGridDBColumn
        Caption = #3649#3614#3607#3618#3660
        DataBinding.FieldName = 'doctor'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 173
      end
    end
    object g_mainLevel1: TcxGridLevel
      GridView = g_mainDBTableView1
      Options.DetailFrameColor = clGradientActiveCaption
      Options.DetailTabsPosition = dtpTop
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 790
    Height = 66
    Align = alTop
    TabOrder = 1
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    ClientRectBottom = 62
    ClientRectLeft = 4
    ClientRectRight = 786
    ClientRectTop = 4
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label3: TLabel
        Left = 8
        Top = 40
        Width = 63
        Height = 13
        Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
      end
      object deDate1: TcxDateEdit
        Left = 74
        Top = 12
        Properties.SaveTime = False
        Properties.ShowTime = False
        Properties.OnChange = deDate1PropertiesChange
        TabOrder = 0
        Width = 97
      end
      object cxLabel1: TcxLabel
        Left = 43
        Top = 13
        Caption = #3623#3633#3609#3607#3637#3656' :'
        Transparent = True
      end
      object deDate2: TcxDateEdit
        Left = 182
        Top = 12
        Properties.ShowTime = False
        Properties.UseLeftAlignmentOnEditing = False
        TabOrder = 1
        Width = 97
      end
      object cxLabel2: TcxLabel
        Left = 172
        Top = 13
        Caption = '-'
        Transparent = True
      end
      object bSearch: TcxButton
        Left = 285
        Top = 11
        Width = 64
        Height = 21
        Caption = #3588#3657#3609#3627#3634
        TabOrder = 2
        OnClick = bSearchClick
      end
      object bAdd: TcxButton
        Left = 543
        Top = 11
        Width = 45
        Height = 21
        Caption = '+ '#3648#3614#3636#3656#3617
        TabOrder = 3
        OnClick = bAddClick
      end
      object bSelectAll: TcxButton
        Left = 355
        Top = 11
        Width = 81
        Height = 21
        Caption = '+ '#3607#3633#3657#3591#3627#3617#3604
        TabOrder = 6
        OnClick = bSelectAllClick
      end
      object bDisSelectAll: TcxButton
        Left = 442
        Top = 11
        Width = 95
        Height = 21
        Caption = '- '#3652#3617#3656#3648#3621#3639#3629#3585#3607#3633#3657#3591#3627#3617#3604
        TabOrder = 7
        OnClick = bDisSelectAllClick
      end
      object cb_ar: THisButtonEdit
        Left = 74
        Top = 36
        HISProperties.DataSource = dm_master.ds_ar_code
        HISProperties.Lookup = e_ar
        HISProperties.FieldsName = 'ar_cd;ar_des'
        HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
        HISProperties.FieldsEngCaption = '"Code";"Description"'
        HISProperties.ReturnValue = 'ar_cd'
        HISProperties.FieldsHeaderWidth = '60;300'
        HISProperties.DropDownWidth = 395
        HISProperties.DropDownHeight = 195
        HISProperties.PrimaryKeyValue = 'ar_cd'
        HISProperties.PrimaryKey = 'ar_cd'
        HISProperties.NextEnter = False
        HISProperties.LookupField = 'ar_des'
        HISProperties.DefaultSearch = 1
        Properties.Buttons = <
          item
            Default = True
          end>
        Properties.ClickKey = 40
        TabOrder = 8
        Width = 71
      end
      object e_ar: TcxTextEdit
        Left = 144
        Top = 36
        TabStop = False
        Style.Color = 16444124
        Style.TextColor = clBlack
        TabOrder = 9
        Width = 181
      end
      object cxLabel3: TcxLabel
        Left = 340
        Top = 38
        Caption = 'XXX'
        Transparent = True
      end
    end
  end
  object cds_auto_finance: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 80
    Top = 82
  end
  object ds_auto_finance: TDataSource
    DataSet = cds_auto_finance
    Left = 100
    Top = 161
  end
end
