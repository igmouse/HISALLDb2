object FrmFinCheckMain: TFrmFinCheckMain
  Left = 377
  Top = 47
  Caption = #3626#3619#3640#3611#3619#3634#3618#3585#3634#3619
  ClientHeight = 459
  ClientWidth = 808
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pc_check: TcxPageControl
    Left = 0
    Top = 42
    Width = 808
    Height = 417
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = ts_kidney
    Properties.CustomButtons.Buttons = <>
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    OnChange = pc_checkChange
    ClientRectBottom = 417
    ClientRectRight = 808
    ClientRectTop = 24
    object ts_lab: TcxTabSheet
      Caption = 'LAB'
      ImageIndex = 0
      object g_lab_h: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 357
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object g_lab_hDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_lab_h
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
          object g_lab_hDBTableView1Column4: TcxGridDBColumn
            Caption = 'Req. No.'
            DataBinding.FieldName = 'lb_req_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object g_lab_hDBTableView1Column1: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'LB_REQ_DATE'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object g_lab_hDBTableView1Column3: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object g_lab_hDBTableView1Column2: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object g_lab_hLevel1: TcxGridLevel
          GridView = g_lab_hDBTableView1
        end
      end
      object g_lab_d: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 357
        Align = alClient
        TabOrder = 1
        LookAndFeel.Kind = lfOffice11
        object g_lab_dDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_lab_d
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = g_lab_dDBTableView1Column3
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object g_lab_dDBTableView1Column1: TcxGridDBColumn
            Caption = 'Req. Type'
            DataBinding.FieldName = 'lb_req_type'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object g_lab_dDBTableView1Column5: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'lb_cd'
            HeaderAlignmentHorz = taCenter
            Width = 78
          end
          object g_lab_dDBTableView1Column4: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' LAB'
            DataBinding.FieldName = 'lb_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object g_lab_dDBTableView1Column2: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' '#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_desthi'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 177
          end
          object g_lab_dDBTableView1Column7: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'qty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 78
          end
          object g_lab_dDBTableView1Column6: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 93
          end
          object g_lab_dDBTableView1Column3: TcxGridDBColumn
            Caption = #3619#3634#3588#3634
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
        end
        object g_lab_dLevel1: TcxGridLevel
          GridView = g_lab_dDBTableView1
        end
      end
      object cxPageControl1: TcxPageControl
        Left = 0
        Top = 357
        Width = 808
        Height = 36
        Align = alBottom
        TabOrder = 2
        Properties.ActivePage = cxTabSheet1
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 32
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet1: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object b_print: TcxButton
            Left = 3
            Top = 4
            Width = 103
            Height = 25
            Action = at_prt_lab
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
          end
          object b_close: TcxButton
            Left = 218
            Top = 6
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object b_printall: TcxButton
            Left = 112
            Top = 5
            Width = 103
            Height = 25
            Action = at_prt_all_lab
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
        end
      end
      object cxSplitter1: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 357
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = g_lab_h
      end
    end
    object ts_xray: TcxTabSheet
      Caption = 'X-RAY'
      ImageIndex = 1
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 320
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_xray_h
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
            Caption = 'Req. No.'
            DataBinding.FieldName = 'xr_req_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object cxGridDBColumn2: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'xr_REQ_DATE'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object cxGridDBColumn3: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object cxGridDBColumn4: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
      object cxSplitter2: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 320
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGrid1
      end
      object cxGrid2: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 320
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_xray_d
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = cxGridDBColumn8
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn5: TcxGridDBColumn
            Caption = 'Req. Type'
            DataBinding.FieldName = 'xr_req_type'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object cxGridDBTableView2Column1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'xr_cd'
            HeaderAlignmentHorz = taCenter
          end
          object cxGridDBColumn6: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' X-RAY'
            DataBinding.FieldName = 'xr_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object cxGridDBColumn7: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' '#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_desthi'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 177
          end
          object cxGridDBTableView2Column3: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'qty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 87
          end
          object cxGridDBTableView2Column2: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 91
          end
          object cxGridDBColumn8: TcxGridDBColumn
            Caption = #3619#3634#3588#3634
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
        end
        object cxGridLevel2: TcxGridLevel
          GridView = cxGridDBTableView2
        end
      end
      object cxPageControl3: TcxPageControl
        Left = 0
        Top = 320
        Width = 808
        Height = 73
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet3
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 69
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet3: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object cxButton1: TcxButton
            Left = 17
            Top = 41
            Width = 103
            Height = 25
            Action = at_prt_xray
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
          end
          object cxButton2: TcxButton
            Left = 126
            Top = 41
            Width = 103
            Height = 25
            Action = at_prt_all_xtray
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object cxButton15: TcxButton
            Left = 235
            Top = 40
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
          object de_xstart: TcxDateEdit
            Left = 18
            Top = 7
            Properties.Kind = ckDateTime
            TabOrder = 3
            Width = 152
          end
          object de_xstop: TcxDateEdit
            Left = 176
            Top = 7
            Properties.Kind = ckDateTime
            TabOrder = 4
            Width = 152
          end
          object b_xprint: TcxButton
            Left = 333
            Top = 6
            Width = 83
            Height = 22
            Caption = #3614#3636#3617#3614#3660'('#3623#3633#3609#3607#3637#3656#3648#3623#3621#3634')'
            LookAndFeel.Kind = lfOffice11
            TabOrder = 5
            OnClick = b_xprintClick
          end
          object cb_xfin: TcxCheckBox
            Left = 418
            Top = 6
            Caption = #3605#3634#3617#3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
            Properties.OnChange = cb_xfinPropertiesChange
            TabOrder = 6
            Transparent = True
            Width = 98
          end
          object nbe_xcode: THisButtonEdit
            Tag = 1
            Left = 521
            Top = 7
            HISProperties.DataSource = dm_master.ds_fn_code
            HISProperties.Lookup = nbe_xdes
            HISProperties.siLangLink = siLang1
            HISProperties.FieldsName = 'fn_grp_cd;fn_cd;fn_desthi;fn_deseng'
            HISProperties.FieldsCaption = '"'#3585#3621#3640#3656#3617'";"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3652#3607#3618'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3629#3633#3591#3585#3620#3625'"'
            HISProperties.FieldsEngCaption = '"Group";"Code";"Thai desception";"English desception"'
            HISProperties.ReturnValue = 'fn_cd'
            HISProperties.FieldsHeaderWidth = '30;50;200;200'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
            HISProperties.PrimaryKey = 'fn_cd'
            HISProperties.NextEnter = True
            HISProperties.LookupField = 'fn_desthi'
            HISProperties.DefaultSearch = 1
            Enabled = False
            Properties.Buttons = <
              item
                Default = True
              end>
            Properties.ClickKey = 40
            Style.Color = 16768443
            StyleDisabled.Color = 16768443
            StyleDisabled.TextColor = clBlack
            TabOrder = 7
            Width = 109
          end
          object nbe_xdes: TcxTextEdit
            Left = 636
            Top = 6
            Enabled = False
            ParentColor = True
            Properties.ReadOnly = True
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 8
            Width = 233
          end
        end
      end
    end
    object ts_pharmacy: TcxTabSheet
      Caption = 'Pharmacy'
      ImageIndex = 2
      object cxGrid3: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 329
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView3: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_ph_h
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
          object cxGridDBColumn9: TcxGridDBColumn
            Caption = 'Req. No.'
            DataBinding.FieldName = 'ph_doc_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object cxGridDBColumn10: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'ph_doc_date'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object cxGridDBColumn11: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object cxGridDBColumn12: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object cxGridLevel3: TcxGridLevel
          GridView = cxGridDBTableView3
        end
      end
      object cxSplitter3: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 329
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGrid3
      end
      object cxGrid4: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 329
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView4: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_ph_d
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = cxGridDBTableView4Column2
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn13: TcxGridDBColumn
            Caption = 'Req. Type'
            DataBinding.FieldName = 'ph_doc_type'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object cxGridDBTableView4Column4: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'ph_drug_cd'
            HeaderAlignmentHorz = taCenter
          end
          object cxGridDBColumn14: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3618#3634
            DataBinding.FieldName = 'ph_tradname'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object cxGridDBColumn15: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' '#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_desthi'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 177
          end
          object cxGridDBTableView4Column3: TcxGridDBColumn
            Caption = #3627#3609#3656#3623#3618
            DataBinding.FieldName = 'ph_unit_des'
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBColumn16: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'ph_pay_qnty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object cxGridDBTableView4Column1: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'ph_pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 83
          end
          object cxGridDBTableView4Column2: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3619#3623#3617
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
          end
        end
        object cxGridLevel4: TcxGridLevel
          GridView = cxGridDBTableView4
        end
      end
      object cxPageControl4: TcxPageControl
        Left = 0
        Top = 329
        Width = 808
        Height = 64
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet4
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 60
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet4: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object cxButton3: TcxButton
            Left = 6
            Top = 33
            Width = 103
            Height = 25
            Action = at_prt_pharmacy
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object cxButton4: TcxButton
            Left = 114
            Top = 33
            Width = 103
            Height = 25
            Action = at_prt_all_pharmacy
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
          object cxButton16: TcxButton
            Left = 329
            Top = 32
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 3
          end
          object hbe_code1: THisButtonEdit
            Tag = 1
            Left = 507
            Top = 6
            HISProperties.DataSource = dm_master.ds_fn_code
            HISProperties.Lookup = e_fn_des1
            HISProperties.siLangLink = siLang1
            HISProperties.FieldsName = 'fn_grp_cd;fn_cd;fn_desthi;fn_deseng'
            HISProperties.FieldsCaption = '"'#3585#3621#3640#3656#3617'";"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3652#3607#3618'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3629#3633#3591#3585#3620#3625'"'
            HISProperties.FieldsEngCaption = '"Group";"Code";"Thai desception";"English desception"'
            HISProperties.ReturnValue = 'fn_cd'
            HISProperties.FieldsHeaderWidth = '30;50;200;200'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
            HISProperties.PrimaryKey = 'fn_cd'
            HISProperties.NextEnter = True
            HISProperties.LookupField = 'fn_desthi'
            HISProperties.DefaultSearch = 1
            Enabled = False
            Properties.Buttons = <
              item
                Default = True
              end>
            Properties.ClickKey = 40
            Style.Color = 16768443
            StyleDisabled.Color = 16768443
            StyleDisabled.TextColor = clBlack
            TabOrder = 4
            Width = 109
          end
          object e_fn_des1: TcxTextEdit
            Left = 618
            Top = 7
            Enabled = False
            ParentColor = True
            Properties.ReadOnly = True
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 5
            Width = 233
          end
          object cb_fn_code1: TcxCheckBox
            Left = 408
            Top = 5
            Caption = #3605#3634#3617#3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
            Properties.OnChange = cb_fn_code1PropertiesChange
            TabOrder = 6
            Transparent = True
            Width = 98
          end
          object de_start: TcxDateEdit
            Left = 9
            Top = 6
            Properties.Kind = ckDateTime
            TabOrder = 7
            Width = 152
          end
          object de_end: TcxDateEdit
            Left = 166
            Top = 6
            Properties.Kind = ckDateTime
            TabOrder = 8
            Width = 152
          end
          object cxButton25: TcxButton
            Left = 323
            Top = 5
            Width = 83
            Height = 22
            Action = at_prt_date_phamacy
            Caption = #3614#3636#3617#3614#3660'('#3623#3633#3609#3607#3637#3656#3648#3623#3621#3634')'
            LookAndFeel.Kind = lfOffice11
            TabOrder = 9
          end
          object cxButton26: TcxButton
            Left = 223
            Top = 33
            Width = 103
            Height = 25
            Action = at_pharmacy
            LookAndFeel.Kind = lfOffice11
            TabOrder = 10
          end
          object b_72hours: TcxButton
            Left = 426
            Top = 32
            Width = 75
            Height = 25
            Action = at_72hours
            LookAndFeel.Kind = lfOffice11
            TabOrder = 11
          end
          object r_medical_supply: TRadioButton
            Left = 594
            Top = 36
            Width = 74
            Height = 17
            Caption = #3648#3623#3594#3616#3633#3603#3601#3660
            TabOrder = 0
          end
          object r_sodium: TRadioButton
            Left = 679
            Top = 36
            Width = 74
            Height = 17
            Caption = #3609#3657#3635#3648#3585#3621#3639#3629
            TabOrder = 12
          end
          object r_all: TRadioButton
            Left = 514
            Top = 36
            Width = 74
            Height = 17
            Caption = #3607#3633#3657#3591#3627#3617#3604
            Checked = True
            TabOrder = 13
            TabStop = True
          end
        end
      end
    end
    object ts_another: TcxTabSheet
      Caption = 'Other'
      ImageIndex = 3
      object cxGrid7: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 357
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView7: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_sv_h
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
          object cxGridDBColumn21: TcxGridDBColumn
            Caption = 'Req. No.'
            DataBinding.FieldName = 'sv_req_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object cxGridDBColumn24: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'sv_req_date'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object cxGridDBColumn28: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object cxGridDBColumn29: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object cxGridLevel7: TcxGridLevel
          GridView = cxGridDBTableView7
        end
      end
      object cxSplitter5: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 357
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGrid7
      end
      object cxGrid8: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 357
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView8: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_sv_d
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = cxGridDBColumn34
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn30: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3607#3633#3609#3605#3649#3614#3607#3618#3660
            DataBinding.FieldName = 'sv_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object cxGridDBTableView8Column1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'sv_cd'
            HeaderAlignmentHorz = taCenter
          end
          object cxGridDBColumn31: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' '#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_desthi'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 177
          end
          object cxGridDBColumn32: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'qty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object cxGridDBColumn33: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 83
          end
          object cxGridDBColumn34: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3619#3623#3617
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 78
          end
        end
        object cxGridLevel8: TcxGridLevel
          GridView = cxGridDBTableView8
        end
      end
      object cxPageControl6: TcxPageControl
        Left = 0
        Top = 357
        Width = 808
        Height = 36
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet6
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 32
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet6: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object cxButton7: TcxButton
            Left = 9
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_other
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
          end
          object cxButton8: TcxButton
            Left = 118
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_all_other
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object cxButton17: TcxButton
            Left = 226
            Top = 6
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
        end
      end
    end
    object ts_dental: TcxTabSheet
      Caption = 'Dental'
      ImageIndex = 4
      object cxGrid5: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 357
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView5: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_dental_h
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
          object cxGridDBColumn17: TcxGridDBColumn
            Caption = 'Req. No.'
            DataBinding.FieldName = 'dt_req_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object cxGridDBColumn18: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'dt_req_date'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object cxGridDBColumn19: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object cxGridDBColumn20: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object cxGridLevel5: TcxGridLevel
          GridView = cxGridDBTableView5
        end
      end
      object cxSplitter4: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 357
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGrid5
      end
      object cxGrid6: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 357
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView6: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_dental_d
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = cxGridDBColumn27
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn22: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3607#3633#3609#3605#3649#3614#3607#3618#3660
            DataBinding.FieldName = 'dt_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object cxGridDBTableView6Column1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'dt_cd'
            HeaderAlignmentHorz = taCenter
          end
          object cxGridDBColumn23: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' '#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_desthi'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 177
          end
          object cxGridDBColumn25: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'qty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object cxGridDBColumn26: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 83
          end
          object cxGridDBColumn27: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3619#3623#3617
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
          end
        end
        object cxGridLevel6: TcxGridLevel
          GridView = cxGridDBTableView6
        end
      end
      object cxPageControl5: TcxPageControl
        Left = 0
        Top = 357
        Width = 808
        Height = 36
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet5
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 32
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet5: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object cxButton5: TcxButton
            Left = 9
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_dental
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
          end
          object cxButton6: TcxButton
            Left = 116
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_all_dental
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object cxButton18: TcxButton
            Left = 226
            Top = 6
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
        end
      end
    end
    object ts_operate: TcxTabSheet
      Caption = ' OR '
      ImageIndex = 5
      object cxGrid9: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 357
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView9: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_or_h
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
          object cxGridDBColumn35: TcxGridDBColumn
            Caption = 'Req. No.'
            DataBinding.FieldName = 'or_req_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object cxGridDBColumn36: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'or_req_date'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object cxGridDBColumn37: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object cxGridDBColumn38: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object cxGridLevel9: TcxGridLevel
          GridView = cxGridDBTableView9
        end
      end
      object cxSplitter6: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 357
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGrid9
      end
      object cxGrid10: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 357
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView10: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_or_d
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = cxGridDBColumn43
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn39: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' OR'
            DataBinding.FieldName = 'or_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object cxGridDBTableView10Column2: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'or_cd'
            HeaderAlignmentHorz = taCenter
          end
          object cxGridDBColumn40: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' '#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_desthi'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 177
          end
          object cxGridDBTableView10Column1: TcxGridDBColumn
            Caption = #3627#3609#3656#3623#3618
            DataBinding.FieldName = 'or_unit'
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object cxGridDBColumn41: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'qty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object cxGridDBColumn42: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 83
          end
          object cxGridDBColumn43: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3619#3623#3617
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
          end
        end
        object cxGridLevel10: TcxGridLevel
          GridView = cxGridDBTableView10
        end
      end
      object cxPageControl7: TcxPageControl
        Left = 0
        Top = 357
        Width = 808
        Height = 36
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet7
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 32
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet7: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object cxButton9: TcxButton
            Left = 9
            Top = 5
            Width = 103
            Height = 25
            Action = at_prt_or
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
          end
          object cxButton10: TcxButton
            Left = 114
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_or_all
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object cxButton19: TcxButton
            Left = 226
            Top = 6
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
        end
      end
    end
    object ts_physics: TcxTabSheet
      Caption = 'Physics'
      ImageIndex = 6
      object cxGrid11: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 357
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView11: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_py_h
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
          object cxGridDBColumn44: TcxGridDBColumn
            Caption = 'Req. No.'
            DataBinding.FieldName = 'py_req_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object cxGridDBColumn45: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'py_req_date'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object cxGridDBColumn46: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object cxGridDBColumn47: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object cxGridLevel11: TcxGridLevel
          GridView = cxGridDBTableView11
        end
      end
      object cxSplitter7: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 357
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGrid11
      end
      object cxGrid12: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 357
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView12: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_py_d
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = cxGridDBColumn53
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn48: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            DataBinding.FieldName = 'py_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object cxGridDBTableView12Column1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'py_cd'
            HeaderAlignmentHorz = taCenter
            Width = 78
          end
          object cxGridDBColumn49: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' '#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_desthi'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 177
          end
          object cxGridDBColumn51: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'qty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object cxGridDBColumn52: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 83
          end
          object cxGridDBColumn53: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3619#3623#3617
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
        end
        object cxGridLevel12: TcxGridLevel
          GridView = cxGridDBTableView12
        end
      end
      object cxPageControl8: TcxPageControl
        Left = 0
        Top = 357
        Width = 808
        Height = 36
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet8
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 32
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet8: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object cxButton11: TcxButton
            Left = 9
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_physics
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
          end
          object cxButton12: TcxButton
            Left = 116
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_all_physics
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object cxButton20: TcxButton
            Left = 225
            Top = 7
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
        end
      end
    end
    object ts_kidney: TcxTabSheet
      Caption = 'Kidney'
      ImageIndex = 7
      object cxGrid13: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 357
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView13: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_ky_h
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
          object cxGridDBColumn50: TcxGridDBColumn
            Caption = 'Req. No.'
            DataBinding.FieldName = 'ky_req_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object cxGridDBColumn54: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'ky_req_date'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object cxGridDBColumn55: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object cxGridDBColumn56: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object cxGridLevel13: TcxGridLevel
          GridView = cxGridDBTableView13
        end
      end
      object cxSplitter8: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 357
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGrid13
      end
      object cxGrid14: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 357
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView14: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_ky_d
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = cxGridDBColumn61
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBTableView14Column1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626#3607#3635#3585#3634#3619
            DataBinding.FieldName = 'ky_cd'
            HeaderAlignmentHorz = taCenter
            Width = 96
          end
          object cxGridDBTableView14Column3: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'ky_cd'
            HeaderAlignmentHorz = taCenter
          end
          object cxGridDBColumn57: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3619#3627#3633#3626#3607#3635#3585#3634#3619
            DataBinding.FieldName = 'ky_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object cxGridDBColumn59: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'qty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object cxGridDBColumn60: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 83
          end
          object cxGridDBColumn61: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3619#3623#3617
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 74
          end
        end
        object cxGridLevel14: TcxGridLevel
          GridView = cxGridDBTableView14
        end
      end
      object cxPageControl9: TcxPageControl
        Left = 0
        Top = 357
        Width = 808
        Height = 36
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet9
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 32
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet9: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object cxButton13: TcxButton
            Left = 8
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_kidney
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
          end
          object cxButton14: TcxButton
            Left = 118
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_all_kidney
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object cxButton21: TcxButton
            Left = 226
            Top = 6
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
        end
      end
    end
    object ts_pharmacy_or: TcxTabSheet
      Caption = 'OR Pharmacy'
      ImageIndex = 2
      object cxGrid15: TcxGrid
        Left = 0
        Top = 0
        Width = 312
        Height = 357
        Align = alLeft
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView15: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_ph_orh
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
          object cxGridDBColumn62: TcxGridDBColumn
            Caption = 'Req. No.'
            DataBinding.FieldName = 'ph_doc_no'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object cxGridDBColumn63: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'ph_doc_date'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 84
          end
          object cxGridDBColumn64: TcxGridDBColumn
            Caption = #3649#3612#3609#3585
            DataBinding.FieldName = 'pb_dep_des'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object cxGridDBColumn65: TcxGridDBColumn
            Caption = 'Status'
            Visible = False
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
        end
        object cxGridLevel15: TcxGridLevel
          GridView = cxGridDBTableView15
        end
      end
      object cxSplitter9: TcxSplitter
        Left = 312
        Top = 0
        Width = 8
        Height = 357
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGrid15
      end
      object cxGrid16: TcxGrid
        Left = 320
        Top = 0
        Width = 488
        Height = 357
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        object cxGridDBTableView16: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dm_check.ds_ph_ord
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'sumpri'
              Column = cxGridDBColumn73
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn66: TcxGridDBColumn
            Caption = 'Req. Type'
            DataBinding.FieldName = 'ph_doc_type'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object cxGridDBColumn67: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'ph_drug_cd'
            HeaderAlignmentHorz = taCenter
          end
          object cxGridDBColumn68: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3618#3634
            DataBinding.FieldName = 'ph_tradname'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 136
          end
          object cxGridDBColumn69: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618' '#3585#3634#3619#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_desthi'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 177
          end
          object cxGridDBColumn70: TcxGridDBColumn
            Caption = #3627#3609#3656#3623#3618
            DataBinding.FieldName = 'ph_unit_des'
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object cxGridDBColumn71: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609
            DataBinding.FieldName = 'ph_pay_qnty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object cxGridDBColumn72: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3605#3656#3629#3627#3609#3656#3623#3618
            DataBinding.FieldName = 'ph_pri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 83
          end
          object cxGridDBColumn73: TcxGridDBColumn
            Caption = #3619#3634#3588#3634#3619#3623#3617
            DataBinding.FieldName = 'sumpri'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
          end
        end
        object cxGridLevel16: TcxGridLevel
          GridView = cxGridDBTableView16
        end
      end
      object cxPageControl10: TcxPageControl
        Left = 0
        Top = 357
        Width = 808
        Height = 36
        Align = alBottom
        TabOrder = 3
        Properties.ActivePage = cxTabSheet12
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        LookAndFeel.Kind = lfOffice11
        ClientRectBottom = 32
        ClientRectLeft = 4
        ClientRectRight = 804
        ClientRectTop = 4
        object cxTabSheet12: TcxTabSheet
          Caption = 'cxTabSheet1'
          ImageIndex = 0
          object cxButton22: TcxButton
            Left = 5
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_or_phamacy
            LookAndFeel.Kind = lfOffice11
            TabOrder = 0
          end
          object cxButton23: TcxButton
            Left = 113
            Top = 6
            Width = 103
            Height = 25
            Action = at_prt_all_or_phamacy
            LookAndFeel.Kind = lfOffice11
            TabOrder = 1
          end
          object cxButton24: TcxButton
            Left = 221
            Top = 6
            Width = 75
            Height = 25
            Action = at_close
            LookAndFeel.Kind = lfOffice11
            TabOrder = 2
          end
          object cb_fn_code2: TcxCheckBox
            Left = 338
            Top = 9
            Caption = #3605#3634#3617#3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
            Properties.OnChange = cb_fn_code2PropertiesChange
            TabOrder = 3
            Transparent = True
            Width = 98
          end
          object hbe_code2: THisButtonEdit
            Tag = 1
            Left = 446
            Top = 9
            HISProperties.DataSource = dm_master.ds_fn_code
            HISProperties.Lookup = e_fn_des2
            HISProperties.siLangLink = siLang1
            HISProperties.FieldsName = 'fn_grp_cd;fn_cd;fn_desthi;fn_deseng'
            HISProperties.FieldsCaption = '"'#3585#3621#3640#3656#3617'";"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3652#3607#3618'";"'#3588#3635#3629#3608#3636#3610#3634#3618#3629#3633#3591#3585#3620#3625'"'
            HISProperties.FieldsEngCaption = '"Group";"Code";"Thai desception";"English desception"'
            HISProperties.ReturnValue = 'fn_cd'
            HISProperties.FieldsHeaderWidth = '30;50;200;200'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
            HISProperties.PrimaryKey = 'fn_cd'
            HISProperties.NextEnter = True
            HISProperties.LookupField = 'fn_desthi'
            HISProperties.DefaultSearch = 1
            Enabled = False
            Properties.Buttons = <
              item
                Default = True
              end>
            Properties.ClickKey = 40
            Style.Color = 16768443
            StyleDisabled.Color = 16768443
            StyleDisabled.TextColor = clBlack
            TabOrder = 4
            Width = 109
          end
          object e_fn_des2: TcxTextEdit
            Left = 556
            Top = 9
            Enabled = False
            ParentColor = True
            Properties.ReadOnly = True
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 5
            Width = 233
          end
        end
      end
    end
    object cxTabSheet10: TcxTabSheet
      Caption = #3624#3641#3609#3618#3660#3610#3619#3636#3585#3634#3619
      ImageIndex = 9
      object cxButton27: TcxButton
        Tag = 1
        Left = 32
        Top = 40
        Width = 75
        Height = 25
        Caption = #3588#3656#3634#3627#3657#3629#3591
        TabOrder = 0
        OnClick = cxButton27Click
      end
      object cxButton28: TcxButton
        Tag = 2
        Left = 32
        Top = 93
        Width = 75
        Height = 25
        Caption = #3588#3656#3634#3629#3634#3627#3634#3619
        TabOrder = 1
        OnClick = cxButton27Click
      end
      object cxButton30: TcxButton
        Tag = 3
        Left = 34
        Top = 147
        Width = 75
        Height = 25
        Caption = #3588#3656#3634#3610#3619#3636#3585#3634#3619
        TabOrder = 2
        OnClick = cxButton27Click
      end
      object cxButton29: TcxButton
        Tag = 4
        Left = 34
        Top = 201
        Width = 75
        Height = 25
        Caption = #3588#3656#3634#3629#3639#3656#3609#3654
        TabOrder = 3
        OnClick = cxButton27Click
      end
    end
  end
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 808
    Height = 42
    Align = alTop
    TabOrder = 1
    Properties.ActivePage = cxTabSheet2
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    ClientRectBottom = 38
    ClientRectLeft = 4
    ClientRectRight = 804
    ClientRectTop = 4
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      object Label1: TLabel
        Left = 16
        Top = 14
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 277
        Top = 14
        Width = 21
        Height = 13
        Alignment = taRightJustify
        Caption = 'AN :'
        Transparent = True
      end
      object l_hn: TLabel
        Left = 332
        Top = -1
        Width = 20
        Height = 13
        Caption = 'l_hn'
        Transparent = True
        Visible = False
      end
      object l_an: TLabel
        Left = 301
        Top = 14
        Width = 20
        Height = 13
        Caption = 'l_an'
        Transparent = True
      end
      object Label3: TLabel
        Left = 363
        Top = -1
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'LHN :'
        Transparent = True
        Visible = False
      end
      object l_lhn: TLabel
        Left = 41
        Top = 13
        Width = 20
        Height = 13
        Caption = 'l_hn'
        Transparent = True
      end
      object Label5: TLabel
        Left = 120
        Top = 14
        Width = 19
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629' :'
        Transparent = True
      end
      object l_ptname: TLabel
        Left = 142
        Top = 14
        Width = 43
        Height = 13
        Caption = 'l_ptname'
        Transparent = True
      end
      object Label4: TLabel
        Left = 368
        Top = 14
        Width = 23
        Height = 13
        Alignment = taRightJustify
        Caption = 'VN :'
        Transparent = True
      end
      object l_vt_no: TLabel
        Left = 394
        Top = 14
        Width = 35
        Height = 13
        Caption = 'l_vt_no'
        Transparent = True
      end
      object Label7: TLabel
        Left = 454
        Top = 14
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'VISIT DATE :'
        Transparent = True
      end
      object l_vt_date: TLabel
        Left = 524
        Top = 14
        Width = 44
        Height = 13
        Caption = 'l_vt_date'
        Transparent = True
      end
    end
  end
  object siLang1: TsiLang
    Version = '6.5'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
    LangDelim = 1
    LangNames.Strings = (
      'Thai'
      'English')
    Language = 'Thai'
    ExcludedProperties.Strings = (
      'Category'
      'SecondaryShortCuts'
      'HelpKeyword'
      'InitialDir'
      'HelpKeyword'
      'ActivePage'
      'ImeName'
      'DefaultExt'
      'FileName'
      'FieldName'
      'PickList'
      'DisplayFormat'
      'EditMask'
      'KeyList'
      'LookupDisplayFields'
      'DropDownSpecRow'
      'TableName'
      'DatabaseName'
      'IndexName'
      'MasterFields')
    Left = 363
    Top = 157
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A005400460072006D00460069006E0043006800650063006B00
      4D00610069006E0001002A0E230E380E1B0E230E320E220E010E320E230E0100
      01000D000A00740073005F006C006100620001004C0041004200010001000D00
      0A0067005F006C00610062005F006800440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E00340001005200650071002E00
      20004E006F002E00010001000D000A0067005F006C00610062005F0068004400
      42005400610062006C0065005600690065007700310043006F006C0075006D00
      6E0031000100270E310E190E170E350E480E010001000D000A0067005F006C00
      610062005F006800440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0033000100410E1C0E190E010E010001000D000A00
      67005F006C00610062005F006800440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E003200010053007400610074007500
      7300010001000D000A0067005F006C00610062005F0068004C00650076006500
      6C0031000100010001000D000A0067005F006C00610062005F00640044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      310001005200650071002E0020005400790070006500010001000D000A006700
      5F006C00610062005F006400440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E0034000100040E330E2D0E180E340E1A0E
      320E220E20004C0041004200010001000D000A0067005F006C00610062005F00
      6400440042005400610062006C0065005600690065007700310043006F006C00
      75006D006E0032000100040E330E2D0E180E340E1A0E320E220E2000010E320E
      230E400E070E340E190E010001000D000A0067005F006C00610062005F006400
      440042005400610062006C0065005600690065007700310043006F006C007500
      6D006E0033000100230E320E040E320E010001000D000A0067005F006C006100
      62005F0064004C006500760065006C0031000100010001000D000A0063007800
      5400610062005300680065006500740031000100630078005400610062005300
      68006500650074003100010001000D000A00740073005F007800720061007900
      010058002D00520041005900010001000D000A00630078004700720069006400
      4400420043006F006C0075006D006E00310001005200650071002E0020004E00
      6F002E00010001000D000A006300780047007200690064004400420043006F00
      6C0075006D006E0032000100270E310E190E170E350E480E010001000D000A00
      6300780047007200690064004400420043006F006C0075006D006E0033000100
      410E1C0E190E010E010001000D000A0063007800470072006900640044004200
      43006F006C0075006D006E003400010053007400610074007500730001000100
      0D000A006300780047007200690064004C006500760065006C00310001000100
      01000D000A006300780047007200690064004400420043006F006C0075006D00
      6E00350001005200650071002E0020005400790070006500010001000D000A00
      6300780047007200690064004400420043006F006C0075006D006E0036000100
      040E330E2D0E180E340E1A0E320E220E200058002D0052004100590001000100
      0D000A006300780047007200690064004400420043006F006C0075006D006E00
      37000100040E330E2D0E180E340E1A0E320E220E2000010E320E230E400E070E
      340E190E010001000D000A006300780047007200690064004400420043006F00
      6C0075006D006E0038000100230E320E040E320E010001000D000A0063007800
      47007200690064004C006500760065006C0032000100010001000D000A006300
      7800540061006200530068006500650074003300010063007800540061006200
      530068006500650074003100010001000D000A00740073005F00700068006100
      72006D00610063007900010050006800610072006D0061006300790001000100
      0D000A006300780047007200690064004400420043006F006C0075006D006E00
      390001005200650071002E0020004E006F002E00010001000D000A0063007800
      47007200690064004400420043006F006C0075006D006E00310030000100270E
      310E190E170E350E480E010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E00310031000100410E1C0E190E010E01000100
      0D000A006300780047007200690064004400420043006F006C0075006D006E00
      310032000100530074006100740075007300010001000D000A00630078004700
      7200690064004C006500760065006C0033000100010001000D000A0063007800
      47007200690064004400420043006F006C0075006D006E003100330001005200
      650071002E0020005400790070006500010001000D000A006300780047007200
      690064004400420043006F006C0075006D006E00310034000100040E330E2D0E
      180E340E1A0E320E220E220E320E010001000D000A0063007800470072006900
      64004400420043006F006C0075006D006E00310035000100040E330E2D0E180E
      340E1A0E320E220E2000010E320E230E400E070E340E190E010001000D000A00
      630078004700720069006400440042005400610062006C006500560069006500
      7700340043006F006C0075006D006E00330001002B0E190E480E270E220E0100
      01000D000A006300780047007200690064004400420043006F006C0075006D00
      6E00310036000100080E330E190E270E190E010001000D000A00630078004700
      720069006400440042005400610062006C006500560069006500770034004300
      6F006C0075006D006E0031000100230E320E040E320E150E480E2D0E2B0E190E
      480E270E220E010001000D000A00630078004700720069006400440042005400
      610062006C0065005600690065007700340043006F006C0075006D006E003200
      0100230E320E040E320E230E270E210E010001000D000A006300780047007200
      690064004C006500760065006C0034000100010001000D000A00630078005400
      6100620053006800650065007400340001006300780054006100620053006800
      6500650074003100010001000D000A00740073005F0061006E006F0074006800
      6500720001004F007400680065007200010001000D000A006300780047007200
      690064004400420043006F006C0075006D006E00320031000100520065007100
      2E0020004E006F002E00010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E00320034000100270E310E190E170E350E480E
      010001000D000A006300780047007200690064004400420043006F006C007500
      6D006E00320038000100410E1C0E190E010E010001000D000A00630078004700
      7200690064004400420043006F006C0075006D006E0032003900010053007400
      6100740075007300010001000D000A006300780047007200690064004C006500
      760065006C0037000100010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E00330030000100040E330E2D0E180E340E1A0E
      320E220E170E310E190E150E410E1E0E170E220E4C0E010001000D000A006300
      780047007200690064004400420043006F006C0075006D006E00330031000100
      040E330E2D0E180E340E1A0E320E220E2000010E320E230E400E070E340E190E
      010001000D000A006300780047007200690064004400420043006F006C007500
      6D006E00330032000100080E330E190E270E190E010001000D000A0063007800
      47007200690064004400420043006F006C0075006D006E00330033000100230E
      320E040E320E150E480E2D0E2B0E190E480E270E220E010001000D000A006300
      780047007200690064004400420043006F006C0075006D006E00330034000100
      230E320E040E320E230E270E210E010001000D000A0063007800470072006900
      64004C006500760065006C0038000100010001000D000A006300780054006100
      6200530068006500650074003600010063007800540061006200530068006500
      650074003100010001000D000A00740073005F00640065006E00740061006C00
      0100440065006E00740061006C00010001000D000A0063007800470072006900
      64004400420043006F006C0075006D006E003100370001005200650071002E00
      20004E006F002E00010001000D000A0063007800470072006900640044004200
      43006F006C0075006D006E00310038000100270E310E190E170E350E480E0100
      01000D000A006300780047007200690064004400420043006F006C0075006D00
      6E00310039000100410E1C0E190E010E010001000D000A006300780047007200
      690064004400420043006F006C0075006D006E00320030000100530074006100
      740075007300010001000D000A006300780047007200690064004C0065007600
      65006C0035000100010001000D000A0063007800470072006900640044004200
      43006F006C0075006D006E00320032000100040E330E2D0E180E340E1A0E320E
      220E170E310E190E150E410E1E0E170E220E4C0E010001000D000A0063007800
      47007200690064004400420043006F006C0075006D006E00320033000100040E
      330E2D0E180E340E1A0E320E220E2000010E320E230E400E070E340E190E0100
      01000D000A006300780047007200690064004400420043006F006C0075006D00
      6E00320035000100080E330E190E270E190E010001000D000A00630078004700
      7200690064004400420043006F006C0075006D006E00320036000100230E320E
      040E320E150E480E2D0E2B0E190E480E270E220E010001000D000A0063007800
      47007200690064004400420043006F006C0075006D006E00320037000100230E
      320E040E320E230E270E210E010001000D000A00630078004700720069006400
      4C006500760065006C0036000100010001000D000A0063007800540061006200
      5300680065006500740035000100630078005400610062005300680065006500
      74003100010001000D000A00740073005F006F00700065007200610074006500
      010020004F0052002000010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E003300350001005200650071002E0020004E00
      6F002E00010001000D000A006300780047007200690064004400420043006F00
      6C0075006D006E00330036000100270E310E190E170E350E480E010001000D00
      0A006300780047007200690064004400420043006F006C0075006D006E003300
      37000100410E1C0E190E010E010001000D000A00630078004700720069006400
      4400420043006F006C0075006D006E0033003800010053007400610074007500
      7300010001000D000A006300780047007200690064004C006500760065006C00
      39000100010001000D000A006300780047007200690064004400420043006F00
      6C0075006D006E00330039000100040E330E2D0E180E340E1A0E320E220E2000
      4F005200010001000D000A006300780047007200690064004400420043006F00
      6C0075006D006E00340030000100040E330E2D0E180E340E1A0E320E220E2000
      010E320E230E400E070E340E190E010001000D000A0063007800470072006900
      6400440042005400610062006C00650056006900650077003100300043006F00
      6C0075006D006E00310001002B0E190E480E270E220E010001000D000A006300
      780047007200690064004400420043006F006C0075006D006E00340031000100
      080E330E190E270E190E010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E00340032000100230E320E040E320E150E480E
      2D0E2B0E190E480E270E220E010001000D000A00630078004700720069006400
      4400420043006F006C0075006D006E00340033000100230E320E040E320E230E
      270E210E010001000D000A006300780047007200690064004C00650076006500
      6C00310030000100010001000D000A0063007800540061006200530068006500
      6500740037000100630078005400610062005300680065006500740031000100
      01000D000A00740073005F007000680079007300690063007300010050006800
      79007300690063007300010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E003400340001005200650071002E0020004E00
      6F002E00010001000D000A006300780047007200690064004400420043006F00
      6C0075006D006E00340035000100270E310E190E170E350E480E010001000D00
      0A006300780047007200690064004400420043006F006C0075006D006E003400
      36000100410E1C0E190E010E010001000D000A00630078004700720069006400
      4400420043006F006C0075006D006E0034003700010053007400610074007500
      7300010001000D000A006300780047007200690064004C006500760065006C00
      310031000100010001000D000A00630078004700720069006400440042004300
      6F006C0075006D006E00340038000100040E330E2D0E180E340E1A0E320E220E
      010001000D000A006300780047007200690064004400420043006F006C007500
      6D006E00340039000100040E330E2D0E180E340E1A0E320E220E2000010E320E
      230E400E070E340E190E010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E00350031000100080E330E190E270E190E0100
      01000D000A006300780047007200690064004400420043006F006C0075006D00
      6E00350032000100230E320E040E320E150E480E2D0E2B0E190E480E270E220E
      010001000D000A006300780047007200690064004400420043006F006C007500
      6D006E00350033000100230E320E040E320E230E270E210E010001000D000A00
      6300780047007200690064004C006500760065006C0031003200010001000100
      0D000A0063007800540061006200530068006500650074003800010063007800
      540061006200530068006500650074003100010001000D000A00740073005F00
      6B00690064006E006500790001004B00690064006E0065007900010001000D00
      0A006300780047007200690064004400420043006F006C0075006D006E003500
      300001005200650071002E0020004E006F002E00010001000D000A0063007800
      47007200690064004400420043006F006C0075006D006E00350034000100270E
      310E190E170E350E480E010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E00350035000100410E1C0E190E010E01000100
      0D000A006300780047007200690064004400420043006F006C0075006D006E00
      350036000100530074006100740075007300010001000D000A00630078004700
      7200690064004C006500760065006C00310033000100010001000D000A006300
      780047007200690064004400420043006F006C0075006D006E00350037000100
      040E330E2D0E180E340E1A0E320E220E230E2B0E310E2A0E170E330E010E320E
      230E010001000D000A006300780047007200690064004400420043006F006C00
      75006D006E00350039000100080E330E190E270E190E010001000D000A006300
      780047007200690064004400420043006F006C0075006D006E00360030000100
      230E320E040E320E150E480E2D0E2B0E190E480E270E220E010001000D000A00
      6300780047007200690064004400420043006F006C0075006D006E0036003100
      0100230E320E040E320E230E270E210E010001000D000A006300780047007200
      690064004C006500760065006C00310034000100010001000D000A0063007800
      5400610062005300680065006500740039000100630078005400610062005300
      68006500650074003100010001000D000A006300780054006100620053006800
      6500650074003200010063007800540061006200530068006500650074003200
      010001000D000A004C006100620065006C003100010048004E0020003A000100
      01000D000A004C006100620065006C003200010041004E0020003A0001000100
      0D000A006C005F0068006E0001006C005F0068006E00010001000D000A006C00
      5F0061006E0001006C005F0061006E00010001000D000A004C00610062006500
      6C00330001004C0048004E0020003A00010001000D000A006C005F006C006800
      6E0001006C005F0068006E00010001000D000A004C006100620065006C003500
      01000A0E370E480E2D0E20003A00010001000D000A006C005F00700074006E00
      61006D00650001006C005F00700074006E0061006D006500010001000D000A00
      4C006100620065006C003400010056004E0020003A00010001000D000A006C00
      5F00760074005F006E006F0001006C005F00760074005F006E006F0001000100
      0D000A004C006100620065006C00370001005600490053004900540020004400
      41005400450020003A00010001000D000A006C005F00760074005F0064006100
      7400650001006C005F00760074005F006400610074006500010001000D000A00
      67005F006C00610062005F006400440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E0035000100230E2B0E310E2A0E0100
      01000D000A00630078004700720069006400440042005400610062006C006500
      5600690065007700320043006F006C0075006D006E0031000100230E2B0E310E
      2A0E010001000D000A0063007800470072006900640044004200540061006200
      6C0065005600690065007700340043006F006C0075006D006E0034000100230E
      2B0E310E2A0E010001000D000A00630062005F0066006E005F0063006F006400
      650031000100150E320E210E230E2B0E310E2A0E010E320E230E400E070E340E
      190E010001000D000A0063007800470072006900640044004200540061006200
      6C0065005600690065007700380043006F006C0075006D006E0031000100230E
      2B0E310E2A0E010001000D000A00630078004700720069006400440042005400
      610062006C0065005600690065007700360043006F006C0075006D006E003100
      0100230E2B0E310E2A0E010001000D000A006300780047007200690064004400
      42005400610062006C00650056006900650077003100300043006F006C007500
      6D006E0032000100230E2B0E310E2A0E010001000D000A006300780047007200
      69006400440042005400610062006C0065005600690065007700310032004300
      6F006C0075006D006E0031000100230E2B0E310E2A0E010001000D000A006300
      78004700720069006400440042005400610062006C0065005600690065007700
      3100340043006F006C0075006D006E0031000100230E2B0E310E2A0E170E330E
      010E320E230E010001000D000A00630078004700720069006400440042005400
      610062006C00650056006900650077003100340043006F006C0075006D006E00
      33000100230E2B0E310E2A0E010001000D000A00740073005F00700068006100
      72006D006100630079005F006F00720001004F00520020005000680061007200
      6D00610063007900010001000D000A0063007800470072006900640044004200
      43006F006C0075006D006E003600320001005200650071002E0020004E006F00
      2E00010001000D000A006300780047007200690064004400420043006F006C00
      75006D006E00360033000100270E310E190E170E350E480E010001000D000A00
      6300780047007200690064004400420043006F006C0075006D006E0036003400
      0100410E1C0E190E010E010001000D000A006300780047007200690064004400
      420043006F006C0075006D006E00360035000100530074006100740075007300
      010001000D000A006300780047007200690064004C006500760065006C003100
      35000100010001000D000A006300780047007200690064004400420043006F00
      6C0075006D006E003600360001005200650071002E0020005400790070006500
      010001000D000A006300780047007200690064004400420043006F006C007500
      6D006E00360037000100230E2B0E310E2A0E010001000D000A00630078004700
      7200690064004400420043006F006C0075006D006E00360038000100040E330E
      2D0E180E340E1A0E320E220E220E320E010001000D000A006300780047007200
      690064004400420043006F006C0075006D006E00360039000100040E330E2D0E
      180E340E1A0E320E220E2000010E320E230E400E070E340E190E010001000D00
      0A006300780047007200690064004400420043006F006C0075006D006E003700
      300001002B0E190E480E270E220E010001000D000A0063007800470072006900
      64004400420043006F006C0075006D006E00370031000100080E330E190E270E
      190E010001000D000A006300780047007200690064004400420043006F006C00
      75006D006E00370032000100230E320E040E320E150E480E2D0E2B0E190E480E
      270E220E010001000D000A006300780047007200690064004400420043006F00
      6C0075006D006E00370033000100230E320E040E320E230E270E210E01000100
      0D000A006300780047007200690064004C006500760065006C00310036000100
      010001000D000A00630078005400610062005300680065006500740031003200
      010063007800540061006200530068006500650074003100010001000D000A00
      630062005F0066006E005F0063006F006400650032000100150E320E210E230E
      2B0E310E2A0E010E320E230E400E070E340E190E010001000D000A0061007400
      5F0063006C006F0073006500010043006C006F0073006500010001000D000A00
      610074005F007000720074005F006C006100620001001E0E340E210E1E0E4C0E
      010001000D000A00610074005F007000720074005F0061006C006C005F006C00
      6100620001001E0E340E210E1E0E4C0E170E310E490E070E2B0E210E140E0100
      01000D000A00610074005F007000720074005F00780072006100790001001E0E
      340E210E1E0E4C0E010001000D000A00610074005F007000720074005F006100
      6C006C005F007800740072006100790001001E0E340E210E1E0E4C0E170E310E
      490E070E2B0E210E140E010001000D000A00610074005F007000720074005F00
      70006800610072006D0061006300790001001E0E340E210E1E0E4C0E01000100
      0D000A00610074005F007000720074005F0061006C006C005F00700068006100
      72006D0061006300790001001E0E340E210E1E0E4C0E170E310E490E070E2B0E
      210E140E010001000D000A00610074005F007000720074005F006F0074006800
      6500720001001E0E340E210E1E0E4C0E010001000D000A00610074005F007000
      720074005F0061006C006C005F006F00740068006500720001001E0E340E210E
      1E0E4C0E170E310E490E070E2B0E210E140E010001000D000A00610074005F00
      7000720074005F00640065006E00740061006C0001001E0E340E210E1E0E4C0E
      010001000D000A00610074005F007000720074005F0061006C006C005F006400
      65006E00740061006C0001001E0E340E210E1E0E4C0E170E310E490E070E2B0E
      210E140E010001000D000A00610074005F007000720074005F00700068007900
      730069006300730001001E0E340E210E1E0E4C0E010001000D000A0061007400
      5F007000720074005F0061006C006C005F007000680079007300690063007300
      01001E0E340E210E1E0E4C0E170E310E490E070E2B0E210E140E010001000D00
      0A00610074005F007000720074005F006B00690064006E006500790001001E0E
      340E210E1E0E4C0E010001000D000A00610074005F007000720074005F006100
      6C006C005F006B00690064006E006500790001001E0E340E210E1E0E4C0E170E
      310E490E070E2B0E210E140E010001000D000A00610074005F00700072007400
      5F006F0072005F007000680061006D0061006300790001001E0E340E210E1E0E
      4C0E010001000D000A00610074005F007000720074005F0061006C006C005F00
      6F0072005F007000680061006D0061006300790001001E0E340E210E1E0E4C0E
      170E310E490E070E2B0E210E140E010001000D000A00610074005F0070007200
      74005F006F00720001001E0E340E210E1E0E4C0E010001000D000A0061007400
      5F007000720074005F006F0072005F0061006C006C0001001E0E340E210E1E0E
      4C0E170E310E490E070E2B0E210E140E010001000D000A00700070004C006100
      620065006C003100010048004E0020003A00010001000D000A00700070004C00
      6100620065006C00320001000A0E370E480E2D0E20003A00010001000D000A00
      700070004C006100620065006C003300010041004E0020003A00010001000D00
      0A00700070004C006100620065006C0034000100230E2B0E310E2A0E01000100
      0D000A00700070004C006100620065006C0035000100040E330E2D0E180E340E
      1A0E320E220E010001000D000A0070007000440065007300690067006E006500
      7200310001005200650070006F00720074004200750069006C00640065007200
      010001000D000A0073007400480069006E00740073005F0055006E0069006300
      6F00640065000D000A005400460072006D00460069006E004300680065006300
      6B004D00610069006E000100010001000D000A00700063005F00630068006500
      63006B000100010001000D000A00740073005F006C0061006200010001000100
      0D000A0067005F006C00610062005F0068000100010001000D000A0067005F00
      6C00610062005F0064000100010001000D000A00630078005000610067006500
      43006F006E00740072006F006C0031000100010001000D000A00630078005400
      610062005300680065006500740031000100010001000D000A00630078005300
      70006C006900740074006500720031000100010001000D000A00740073005F00
      78007200610079000100010001000D000A006300780047007200690064003100
      0100010001000D000A0063007800530070006C00690074007400650072003200
      0100010001000D000A0063007800470072006900640032000100010001000D00
      0A0063007800500061006700650043006F006E00740072006F006C0033000100
      010001000D000A00630078005400610062005300680065006500740033000100
      010001000D000A00740073005F0070006800610072006D006100630079000100
      010001000D000A0063007800470072006900640033000100010001000D000A00
      63007800530070006C006900740074006500720033000100010001000D000A00
      63007800470072006900640034000100010001000D000A006300780050006100
      6700650043006F006E00740072006F006C0034000100010001000D000A006300
      78005400610062005300680065006500740034000100010001000D000A007400
      73005F0061006E006F0074006800650072000100010001000D000A0063007800
      470072006900640037000100010001000D000A0063007800530070006C006900
      740074006500720035000100010001000D000A00630078004700720069006400
      38000100010001000D000A0063007800500061006700650043006F006E007400
      72006F006C0036000100010001000D000A006300780054006100620053006800
      65006500740036000100010001000D000A00740073005F00640065006E007400
      61006C000100010001000D000A00630078004700720069006400350001000100
      01000D000A0063007800530070006C0069007400740065007200340001000100
      01000D000A0063007800470072006900640036000100010001000D000A006300
      7800500061006700650043006F006E00740072006F006C003500010001000100
      0D000A0063007800540061006200530068006500650074003500010001000100
      0D000A00740073005F006F007000650072006100740065000100010001000D00
      0A0063007800470072006900640039000100010001000D000A00630078005300
      70006C006900740074006500720036000100010001000D000A00630078004700
      720069006400310030000100010001000D000A00630078005000610067006500
      43006F006E00740072006F006C0037000100010001000D000A00630078005400
      610062005300680065006500740037000100010001000D000A00740073005F00
      70006800790073006900630073000100010001000D000A006300780047007200
      69006400310031000100010001000D000A0063007800530070006C0069007400
      74006500720037000100010001000D000A006300780047007200690064003100
      32000100010001000D000A0063007800500061006700650043006F006E007400
      72006F006C0038000100010001000D000A006300780054006100620053006800
      65006500740038000100010001000D000A00740073005F006B00690064006E00
      650079000100010001000D000A00630078004700720069006400310033000100
      010001000D000A0063007800530070006C006900740074006500720038000100
      010001000D000A00630078004700720069006400310034000100010001000D00
      0A0063007800500061006700650043006F006E00740072006F006C0039000100
      010001000D000A00630078005400610062005300680065006500740039000100
      010001000D000A0063007800500061006700650043006F006E00740072006F00
      6C0032000100010001000D000A00630078005400610062005300680065006500
      740032000100010001000D000A004C006100620065006C003100010001000100
      0D000A004C006100620065006C0032000100010001000D000A006C005F006800
      6E000100010001000D000A006C005F0061006E000100010001000D000A004C00
      6100620065006C0033000100010001000D000A006C005F006C0068006E000100
      010001000D000A004C006100620065006C0035000100010001000D000A006C00
      5F00700074006E0061006D0065000100010001000D000A004C00610062006500
      6C0034000100010001000D000A006C005F00760074005F006E006F0001000100
      01000D000A004C006100620065006C0037000100010001000D000A006C005F00
      760074005F0064006100740065000100010001000D000A006800620065005F00
      63006F006400650031000100010001000D000A0065005F0066006E005F006400
      6500730031000100010001000D000A00630062005F0066006E005F0063006F00
      6400650031000100010001000D000A00740073005F0070006800610072006D00
      6100630079005F006F0072000100010001000D000A0063007800470072006900
      6400310035000100010001000D000A0063007800530070006C00690074007400
      6500720039000100010001000D000A0063007800470072006900640031003600
      0100010001000D000A0063007800500061006700650043006F006E0074007200
      6F006C00310030000100010001000D000A006300780054006100620053006800
      650065007400310032000100010001000D000A00630062005F0066006E005F00
      63006F006400650032000100010001000D000A006800620065005F0063006F00
      6400650032000100010001000D000A0065005F0066006E005F00640065007300
      32000100010001000D000A00610074005F0063006C006F007300650001000100
      01000D000A00610074005F007000720074005F006C0061006200010001000100
      0D000A00610074005F007000720074005F0061006C006C005F006C0061006200
      0100010001000D000A00610074005F007000720074005F007800720061007900
      0100010001000D000A00610074005F007000720074005F0061006C006C005F00
      780074007200610079000100010001000D000A00610074005F00700072007400
      5F0070006800610072006D006100630079000100010001000D000A0061007400
      5F007000720074005F0061006C006C005F0070006800610072006D0061006300
      79000100010001000D000A00610074005F007000720074005F006F0074006800
      650072000100010001000D000A00610074005F007000720074005F0061006C00
      6C005F006F0074006800650072000100010001000D000A00610074005F007000
      720074005F00640065006E00740061006C000100010001000D000A0061007400
      5F007000720074005F0061006C006C005F00640065006E00740061006C000100
      010001000D000A00610074005F007000720074005F0070006800790073006900
      630073000100010001000D000A00610074005F007000720074005F0061006C00
      6C005F0070006800790073006900630073000100010001000D000A0061007400
      5F007000720074005F006B00690064006E00650079000100010001000D000A00
      610074005F007000720074005F0061006C006C005F006B00690064006E006500
      79000100010001000D000A00610074005F007000720074005F006F0072005F00
      7000680061006D006100630079000100010001000D000A00610074005F007000
      720074005F0061006C006C005F006F0072005F007000680061006D0061006300
      79000100010001000D000A00610074005F007000720074005F006F0072000100
      010001000D000A00610074005F007000720074005F006F0072005F0061006C00
      6C000100010001000D000A007300740044006900730070006C00610079004C00
      6100620065006C0073005F0055006E00690063006F00640065000D000A007300
      740046006F006E00740073005F0055006E00690063006F00640065000D000A00
      5400460072006D00460069006E0043006800650063006B004D00610069006E00
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D0061000D000A00700070004400420054006500780074003100
      010041006E006700730061006E00610055005000430001005400610068006F00
      6D00610001000D000A00700070004C006100620065006C003100010041006E00
      6700730061006E00610055005000430001005400610068006F006D0061000100
      0D000A00700070004400420054006500780074003200010041006E0067007300
      61006E00610055005000430001005400610068006F006D00610001000D000A00
      700070004C006100620065006C003200010041006E006700730061006E006100
      55005000430001005400610068006F006D00610001000D000A00700070004C00
      6100620065006C003300010041006E006700730061006E006100550050004300
      01005400610068006F006D00610001000D000A00700070004400420054006500
      780074003300010041006E006700730061006E00610055005000430001005400
      610068006F006D00610001000D000A00700070004C006100620065006C003400
      010041006E006700730061006E00610055005000430001005400610068006F00
      6D00610001000D000A00700070004C006100620065006C003500010041006E00
      6700730061006E00610055005000430001005400610068006F006D0061000100
      0D000A00700070004400420054006500780074003400010041006E0067007300
      61006E00610055005000430001005400610068006F006D00610001000D000A00
      730074004D0075006C00740069004C0069006E00650073005F0055006E006900
      63006F00640065000D000A007000720074002E0043006F006C0075006D006E00
      50006F0073006900740069006F006E0073000100010001000D000A0068006200
      65005F0063006F006400650031002E00500072006F0070006500720074006900
      650073002E004C006F006F006B00750070004900740065006D00730001000100
      01000D000A0065005F0066006E005F0064006500730031002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A006800620065005F0063006F0064006500
      32002E00500072006F0070006500720074006900650073002E004C006F006F00
      6B00750070004900740065006D0073000100010001000D000A0065005F006600
      6E005F0064006500730032002E00500072006F00700065007200740069006500
      73002E004C006F006F006B00750070004900740065006D007300010001000100
      0D000A007300740044006C0067007300430061007000740069006F006E007300
      5F0055006E00690063006F00640065000D000A005700610072006E0069006E00
      670001005700610072006E0069006E006700010001000D000A00450072007200
      6F00720001004500720072006F007200010001000D000A0049006E0066006F00
      72006D006100740069006F006E00010049006E0066006F0072006D0061007400
      69006F006E00010001000D000A0043006F006E006600690072006D0001004300
      6F006E006600690072006D00010001000D000A00590065007300010026005900
      65007300010001000D000A004E006F00010026004E006F00010001000D000A00
      4F004B0001004F004B00010001000D000A00430061006E00630065006C000100
      430061006E00630065006C00010001000D000A00410062006F00720074000100
      2600410062006F0072007400010001000D000A00520065007400720079000100
      260052006500740072007900010001000D000A00490067006E006F0072006500
      01002600490067006E006F0072006500010001000D000A0041006C006C000100
      260041006C006C00010001000D000A004E006F00200054006F00200041006C00
      6C0001004E0026006F00200074006F00200041006C006C00010001000D000A00
      590065007300200054006F00200041006C006C00010059006500730020007400
      6F002000260041006C006C00010001000D000A00480065006C00700001002600
      480065006C007000010001000D000A007300740053007400720069006E006700
      73005F0055006E00690063006F00640065000D000A00730074004F0074006800
      6500720053007400720069006E00670073005F0055006E00690063006F006400
      65000D000A005400460072006D00460069006E0043006800650063006B004D00
      610069006E002E00480065006C007000460069006C0065000100010001000D00
      0A0067005F006C00610062005F006800440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E0034002E0041006C0074006500
      72006E00610074006500430061007000740069006F006E000100010001000D00
      0A00730074004C006F00630061006C00650073005F0055006E00690063006F00
      640065000D000A007300740043006F006C006C0065006300740069006F006E00
      73005F0055006E00690063006F00640065000D000A006800620065005F006300
      6F006400650031002E00500072006F0070006500720074006900650073002E00
      42007500740074006F006E0073005B0030005D002E0043006100700074006900
      6F006E000100010001000D000A006800620065005F0063006F00640065003200
      2E00500072006F0070006500720074006900650073002E004200750074007400
      6F006E0073005B0030005D002E00430061007000740069006F006E0001000100
      01000D000A0073007400430068006100720053006500740073005F0055006E00
      690063006F00640065000D000A005400460072006D00460069006E0043006800
      650063006B004D00610069006E000100440045004600410055004C0054005F00
      43004800410052005300450054000100440045004600410055004C0054005F00
      43004800410052005300450054000D000A007000700044004200540065007800
      740031000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A00700070004C006100620065006C003100010044004500
      4600410055004C0054005F004300480041005200530045005400010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00
      7000700044004200540065007800740032000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A00700070004C006100
      620065006C0032000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A00700070004C006100620065006C0033000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      0D000A0070007000440042005400650078007400330001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F00430048004100520053004500540001000D000A0070007000
      4C006100620065006C0034000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A00700070004C006100620065006C00
      35000100440045004600410055004C0054005F00430048004100520053004500
      54000100440045004600410055004C0054005F00430048004100520053004500
      540001000D000A00700070004400420054006500780074003400010044004500
      4600410055004C0054005F004300480041005200530045005400010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00}
  end
  object ActionList1: TActionList
    Left = 430
    Top = 289
    object at_close: TAction
      Caption = 'Close'
      OnExecute = at_closeExecute
    end
    object at_prt_lab: TAction
      Caption = #3614#3636#3617#3614#3660
      OnExecute = at_prt_labExecute
    end
    object at_prt_all_lab: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_all_labExecute
    end
    object at_prt_xray: TAction
      Caption = #3614#3636#3617#3614#3660
      OnExecute = at_prt_xrayExecute
    end
    object at_prt_all_xtray: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_all_xtrayExecute
    end
    object at_prt_pharmacy: TAction
      Caption = #3614#3636#3617#3614#3660#3649#3605#3656#3621#3632#3619#3634#3618#3585#3634#3619
      OnExecute = at_prt_pharmacyExecute
    end
    object at_prt_all_pharmacy: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_all_pharmacyExecute
    end
    object at_prt_other: TAction
      Caption = #3614#3636#3617#3614#3660
      OnExecute = at_prt_otherExecute
    end
    object at_prt_all_other: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_all_otherExecute
    end
    object at_prt_dental: TAction
      Caption = #3614#3636#3617#3614#3660
      OnExecute = at_prt_dentalExecute
    end
    object at_prt_all_dental: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_all_dentalExecute
    end
    object at_prt_physics: TAction
      Caption = #3614#3636#3617#3614#3660
      OnExecute = at_prt_physicsExecute
    end
    object at_prt_all_physics: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_all_physicsExecute
    end
    object at_prt_kidney: TAction
      Caption = #3614#3636#3617#3614#3660
      OnExecute = at_prt_kidneyExecute
    end
    object at_prt_all_kidney: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_all_kidneyExecute
    end
    object at_prt_or_phamacy: TAction
      Caption = #3614#3636#3617#3614#3660
      OnExecute = at_prt_or_phamacyExecute
    end
    object at_prt_all_or_phamacy: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_all_or_phamacyExecute
    end
    object at_prt_or: TAction
      Caption = #3614#3636#3617#3614#3660
      OnExecute = at_prt_orExecute
    end
    object at_prt_or_all: TAction
      Caption = #3614#3636#3617#3614#3660#3607#3633#3657#3591#3627#3617#3604
      OnExecute = at_prt_or_allExecute
    end
    object at_prt_date_phamacy: TAction
      Caption = #3614#3636#3617#3614#3660'('#3623#3633#3609#3607#3637#3656')'
      OnExecute = at_prt_date_phamacyExecute
    end
    object at_pharmacy: TAction
      Caption = #3614#3636#3617#3614#3660#3651#3610#3618#3634
      OnExecute = at_pharmacyExecute
    end
    object at_72hours: TAction
      Caption = '72 '#3594#3633#3656#3623#3650#3617#3591
      OnExecute = at_72hoursExecute
    end
  end
  object dbp_h: TppDBPipeline
    DataSource = ds_h
    UserName = 'dbp_h'
    Left = 204
    Top = 338
  end
  object prt: TppReport
    AutoStop = False
    DataPipeline = dbp_d
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Letter'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 279401
    PrinterSetup.mmPaperWidth = 215900
    PrinterSetup.PaperSize = 1
    Template.FileName = 'E:\Projects\HIS\KNT NEW\EXE\Reports\req_lab.rtm'
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Screen'
    DefaultFileDeviceType = 'PDF'
    EmailSettings.ReportFormat = 'PDF'
    LanguageID = 'Default'
    OpenFile = False
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    ThumbnailSettings.Enabled = True
    ThumbnailSettings.Visible = True
    ThumbnailSettings.DeadSpace = 30
    PDFSettings.EmbedFontOptions = [efUseSubset]
    PDFSettings.EncryptSettings.AllowCopy = True
    PDFSettings.EncryptSettings.AllowInteract = True
    PDFSettings.EncryptSettings.AllowModify = True
    PDFSettings.EncryptSettings.AllowPrint = True
    PDFSettings.EncryptSettings.Enabled = False
    PDFSettings.EncryptSettings.KeyLength = kl40Bit
    PDFSettings.FontEncoding = feAnsi
    PDFSettings.ImageCompressionLevel = 25
    RTFSettings.DefaultFont.Charset = DEFAULT_CHARSET
    RTFSettings.DefaultFont.Color = clWindowText
    RTFSettings.DefaultFont.Height = -13
    RTFSettings.DefaultFont.Name = 'Arial'
    RTFSettings.DefaultFont.Style = []
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    Left = 262
    Top = 338
    Version = '15.03'
    mmColumnWidth = 0
    DataPipelineName = 'dbp_d'
    object ppHeaderBand1: TppHeaderBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 28840
      mmPrintPosition = 0
      object ppDBText1: TppDBText
        UserName = 'DBText1'
        Border.Weight = 1.000000000000000000
        DataPipeline = dbp_d
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        DataPipelineName = 'dbp_d'
        mmHeight = 6703
        mmLeft = 13494
        mmTop = 5027
        mmWidth = 17198
        BandType = 0
      end
      object ppLabel1: TppLabel
        UserName = 'Label1'
        Border.Weight = 1.000000000000000000
        Caption = 'HN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 6615
        mmTop = 5027
        mmWidth = 6421
        BandType = 0
      end
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        Border.Weight = 1.000000000000000000
        DataPipeline = dbp_d
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        DataPipelineName = 'dbp_d'
        mmHeight = 6615
        mmLeft = 13494
        mmTop = 12965
        mmWidth = 17198
        BandType = 0
      end
      object ppLabel2: TppLabel
        UserName = 'Label2'
        Border.Weight = 1.000000000000000000
        Caption = #3594#3639#3656#3629' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 7408
        mmTop = 12965
        mmWidth = 5821
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label3'
        Border.Weight = 1.000000000000000000
        Caption = 'AN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 48154
        mmTop = 5027
        mmWidth = 6421
        BandType = 0
      end
      object ppDBText3: TppDBText
        UserName = 'DBText3'
        Border.Weight = 1.000000000000000000
        DataPipeline = dbp_d
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        DataPipelineName = 'dbp_d'
        mmHeight = 6615
        mmLeft = 55033
        mmTop = 5027
        mmWidth = 17198
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        Border.Weight = 1.000000000000000000
        Caption = #3619#3627#3633#3626
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 19315
        mmTop = 21960
        mmWidth = 6085
        BandType = 0
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        Border.Weight = 1.000000000000000000
        Caption = #3588#3635#3629#3608#3636#3610#3634#3618
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 51594
        mmTop = 21696
        mmWidth = 12435
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      Background1.Brush.Style = bsClear
      Background2.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 11113
      mmPrintPosition = 0
      object ppDBText4: TppDBText
        UserName = 'DBText4'
        Border.Weight = 1.000000000000000000
        DataPipeline = dbp_d
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        DataPipelineName = 'dbp_d'
        mmHeight = 6615
        mmLeft = 9525
        mmTop = 529
        mmWidth = 17198
        BandType = 4
      end
    end
    object ppFooterBand1: TppFooterBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 13229
      mmPrintPosition = 0
    end
    object ppDesignLayers1: TppDesignLayers
      object ppDesignLayer1: TppDesignLayer
        UserName = 'Foreground'
        LayerType = ltBanded
        Index = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object dbp_d: TppDBPipeline
    DataSource = ds_d
    UserName = 'dbp_d'
    Left = 180
    Top = 457
  end
  object cds_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 41
    Top = 364
  end
  object ds_h: TDataSource
    DataSet = cds_h
    Left = 108
    Top = 373
  end
  object ds_d: TDataSource
    DataSet = cds_d
    Left = 116
    Top = 462
  end
  object cds_d: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 48
    Top = 458
  end
  object ppDesigner1: TppDesigner
    Caption = 'ReportBuilder'
    DataSettings.SessionType = 'BDESession'
    DataSettings.AllowEditSQL = False
    DataSettings.DatabaseType = dtParadox
    DataSettings.GuidCollationType = gcString
    DataSettings.IsCaseSensitive = True
    DataSettings.SQLType = sqBDELocal
    Position = poScreenCenter
    Report = prt
    IniStorageType = 'IniFile'
    IniStorageName = '($WINSYS)\RBuilder.ini'
    WindowHeight = 400
    WindowLeft = 100
    WindowTop = 50
    WindowWidth = 600
    Left = 364
    Top = 340
  end
end
