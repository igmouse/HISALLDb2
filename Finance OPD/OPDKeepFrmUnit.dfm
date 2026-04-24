object FNOPDKeepFrm: TFNOPDKeepFrm
  Left = 363
  Top = 140
  ActiveControl = b_add
  Caption = #3627#3609#3657#3634#3592#3629#3619#3634#3618#3585#3634#3619#3648#3585#3655#3610#3648#3591#3636#3609'('#3585#3634#3619#3648#3591#3636#3609#3609#3629#3585')'
  ClientHeight = 681
  ClientWidth = 1209
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  Scaled = False
  WindowState = wsMaximized
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object RzSeparator1: TRzSeparator
    Left = 313
    Top = 297
    ShowGradient = True
    Color = clBtnFace
    ParentColor = False
  end
  object pc_fincontrol: TcxPageControl
    Left = 0
    Top = 56
    Width = 1209
    Height = 625
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = ts_pay
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    Properties.Style = 8
    ClientRectBottom = 625
    ClientRectRight = 1209
    ClientRectTop = 0
    object ts_pay: TcxTabSheet
      Caption = #3648#3585#3655#3610#3648#3591#3636#3609
      ImageIndex = 0
      object Panel2: TPanel
        Left = 0
        Top = 71
        Width = 949
        Height = 554
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 3
        object g_sumkeep: TcxGrid
          Left = 0
          Top = 370
          Width = 949
          Height = 184
          Align = alBottom
          TabOrder = 0
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          object cxGridDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = ds_fnsumkeep
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = '#,##0.00'
                Kind = skSum
                FieldName = 'total_pay'
                Column = tv_total_pay1
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsCustomize.ColumnFiltering = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Styles.Background = cxStyle1
            object tv_fn_cd1: TcxGridDBColumn
              Caption = #3619#3627#3633#3626
              DataBinding.FieldName = 'fn_cd'
              HeaderAlignmentHorz = taCenter
              Width = 80
            end
            object tv_fn_desthi1: TcxGridDBColumn
              Caption = #3588#3635#3629#3608#3636#3610#3634#3618
              DataBinding.FieldName = 'fn_desthi'
              HeaderAlignmentHorz = taCenter
              Width = 544
            end
            object tv_fn_disc_total1: TcxGridDBColumn
              DataBinding.FieldName = 'fn_disc_total'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 77
            end
            object tv_fn_servchr_total1: TcxGridDBColumn
              Caption = #3588#3656#3634#3610#3619#3636#3585#3634#3619
              DataBinding.FieldName = 'fn_servchr_total'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 68
            end
            object tv_total_pay1: TcxGridDBColumn
              Caption = #3618#3629#3604#3626#3640#3607#3608#3636
              DataBinding.FieldName = 'TOTAL_PAY'
              HeaderAlignmentHorz = taCenter
              Width = 127
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
        object cxSplitter3: TcxSplitter
          Left = 0
          Top = 362
          Width = 949
          Height = 8
          HotZoneClassName = 'TcxXPTaskBarStyle'
          AlignSplitter = salBottom
          Control = g_sumkeep
        end
        object g_main: TcxGrid
          Left = 0
          Top = 19
          Width = 949
          Height = 343
          Align = alClient
          TabOrder = 2
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          object g_mainDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = ds_finkeep
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText
                FieldName = 'fn_balanced'
                Column = tv_fn_balanced
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
                FieldName = 'fn_disc_amt_pay'
                Column = tv_fn_disc_amt_pay
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText
                FieldName = 'fn_servchr_amt_pay'
                Column = tv_fn_servchr_amt_pay
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
                FieldName = 'fn_paid'
                Column = tv_fn_paid
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems4GetText
                FieldName = 'fn_amt_pay'
                Column = tv_fn_amt_pay
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsCustomize.ColumnFiltering = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Styles.Background = cxStyle1
            Styles.ContentEven = cxStyle2
            object tv_op_vt_no: TcxGridDBColumn
              Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
              DataBinding.FieldName = 'op_vt_no'
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tv_recno: TcxGridDBColumn
              Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
              DataBinding.FieldName = 'recno'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 71
            end
            object tv_op_asgn_no: TcxGridDBColumn
              Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634
              DataBinding.FieldName = 'op_asgn_no'
              HeaderAlignmentHorz = taCenter
              Width = 59
            end
            object tv_fn_cd: TcxGridDBColumn
              Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
              DataBinding.FieldName = 'fn_cd'
              HeaderAlignmentHorz = taCenter
              Width = 74
            end
            object tv_fn_desthi: TcxGridDBColumn
              Caption = #3588#3635#3629#3608#3636#3610#3634#3618
              DataBinding.FieldName = 'fn_cd'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.KeyFieldNames = 'fn_cd'
              Properties.ListColumns = <
                item
                  FieldName = 'fn_desthi'
                end>
              Properties.ListSource = dm_master.ds_fn_code
              HeaderAlignmentHorz = taCenter
              Width = 193
            end
            object tv_fn_trn_date: TcxGridDBColumn
              Caption = #3623#3633#3609#3607#3637#3656
              DataBinding.FieldName = 'fn_trn_date'
              HeaderAlignmentHorz = taCenter
              Width = 84
            end
            object tv_fn_amt_pay: TcxGridDBColumn
              Caption = #3618#3629#3604#3648#3591#3636#3609
              DataBinding.FieldName = 'fn_amt_pay'
              HeaderAlignmentHorz = taCenter
            end
            object tv_fn_servchr_amt_pay: TcxGridDBColumn
              Caption = #3588#3656#3634#3610#3619#3636#3585#3634#3619
              DataBinding.FieldName = 'fn_servchr_amt_pay'
              HeaderAlignmentHorz = taCenter
            end
            object tv_fn_disc_amt_pay: TcxGridDBColumn
              Caption = #3626#3656#3623#3609#3621#3604
              DataBinding.FieldName = 'fn_disc_amt_pay'
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
            object tv_fn_paid: TcxGridDBColumn
              Caption = #3592#3656#3634#3618#3649#3621#3657#3623
              DataBinding.FieldName = 'fn_paid'
              HeaderAlignmentHorz = taCenter
              Width = 74
            end
            object tv_fn_balanced: TcxGridDBColumn
              Caption = #3618#3629#3604#3626#3640#3607#3608#3636
              DataBinding.FieldName = 'fn_balanced'
              HeaderAlignmentHorz = taCenter
              Width = 80
            end
            object tv_pb_dep_des: TcxGridDBColumn
              Caption = #3649#3612#3609#3585
              DataBinding.FieldName = 'pb_dep_cd'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.KeyFieldNames = 'pb_dep_cd'
              Properties.ListColumns = <
                item
                  FieldName = 'pb_dep_des'
                end>
              Properties.ListSource = dm_master.ds_dep
              HeaderAlignmentHorz = taCenter
              Width = 258
            end
            object tv_dr_des: TcxGridDBColumn
              Caption = #3649#3614#3607#3618#3660
              DataBinding.FieldName = 'dr_des'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.KeyFieldNames = 'dr_cd'
              Properties.ListColumns = <
                item
                  FieldName = 'dr_des'
                end>
              Properties.ListSource = dm_master.ds_dr
              HeaderAlignmentHorz = taCenter
              Width = 188
            end
            object tv_df_des: TcxGridDBColumn
              Caption = #3588#3656#3634#3649#3614#3607#3618#3660
              DataBinding.FieldName = 'df_des'
              HeaderAlignmentHorz = taCenter
              Width = 192
            end
            object g_mainDBTableView1Column1: TcxGridDBColumn
              DataBinding.FieldName = 'op_asgn_date'
              Visible = False
            end
            object g_mainDBTableView1Column2: TcxGridDBColumn
              DataBinding.FieldName = 'op_vt_date'
              Visible = False
            end
          end
          object g_mainLevel1: TcxGridLevel
            GridView = g_mainDBTableView1
          end
        end
        object cxPageControl1: TcxPageControl
          Left = 0
          Top = 0
          Width = 949
          Height = 19
          Align = alTop
          TabOrder = 3
          Properties.ActivePage = cxTabSheet1
          Properties.CustomButtons.Buttons = <>
          Properties.HideTabs = True
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          ClientRectBottom = 19
          ClientRectRight = 949
          ClientRectTop = 0
          object cxTabSheet1: TcxTabSheet
            Caption = 'cxTabSheet1'
            ImageIndex = 0
            object Label40: TLabel
              Left = 6
              Top = 3
              Width = 35
              Height = 13
              Caption = #3588#3657#3634#3591#3592#3656#3634#3618
              Transparent = True
            end
          end
        end
      end
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 0
        Width = 1209
        Height = 71
        Align = alTop
        TabOrder = 0
        Properties.ActivePage = p_nevigator
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        Properties.Style = 8
        ClientRectBottom = 71
        ClientRectRight = 1209
        ClientRectTop = 0
        object p_nevigator: TcxTabSheet
          Caption = 'p_nevigator'
          ImageIndex = 0
          object Shape7: TShape
            Left = 706
            Top = 6
            Width = 69
            Height = 22
            Brush.Color = 16765348
            Shape = stRoundRect
          end
          object Shape6: TShape
            Left = 545
            Top = 6
            Width = 55
            Height = 22
            Brush.Color = 15323601
            Shape = stRoundRect
          end
          object Shape5: TShape
            Left = 625
            Top = 6
            Width = 44
            Height = 22
            Brush.Color = 8421631
            Shape = stRoundRect
          end
          object Shape4: TShape
            Left = 461
            Top = 6
            Width = 69
            Height = 22
            Brush.Color = 16767411
            Shape = stRoundRect
          end
          object Shape3: TShape
            Left = 12
            Top = 6
            Width = 64
            Height = 22
            Brush.Color = 16444124
            Shape = stRoundRect
          end
          object Shape2: TShape
            Left = 87
            Top = 6
            Width = 68
            Height = 22
            Brush.Color = 16767411
            Shape = stRoundRect
          end
          object Shape1: TShape
            Left = 167
            Top = 6
            Width = 281
            Height = 22
            Brush.Color = 16444124
            Shape = stRoundRect
          end
          object Label5: TLabel
            Left = 110
            Top = 7
            Width = 19
            Height = 13
            Caption = #3619#3627#3633#3626
            Transparent = True
          end
          object Label18: TLabel
            Left = 281
            Top = 7
            Width = 43
            Height = 13
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            Transparent = True
          end
          object Label20: TLabel
            Left = 468
            Top = 7
            Width = 51
            Height = 13
            Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
            Transparent = True
          end
          object Label19: TLabel
            Left = 19
            Top = 8
            Width = 51
            Height = 13
            Caption = #3648#3621#3586#3607#3637#3656#3629#3657#3634#3591#3629#3636#3591
            Transparent = True
          end
          object Label14: TLabel
            Left = 630
            Top = 7
            Width = 33
            Height = 13
            Caption = #3626#3656#3623#3609#3621#3604
            Transparent = True
          end
          object Label21: TLabel
            Left = 551
            Top = 7
            Width = 43
            Height = 13
            Caption = #3588#3656#3634#3610#3619#3636#3585#3634#3619
            Transparent = True
          end
          object Label26: TLabel
            Left = 728
            Top = 6
            Width = 19
            Height = 13
            Caption = #3619#3623#3617
            Transparent = True
          end
          object Label44: TLabel
            Left = 9
            Top = 49
            Width = 55
            Height = 13
            Alignment = taRightJustify
            Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634' :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object e_fn_des: TcxTextEdit
            Left = 163
            Top = 20
            Enabled = False
            ParentColor = True
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 11
            Width = 293
          end
          object b_add: TcxButton
            Left = 137
            Top = 44
            Width = 53
            Height = 23
            Action = at_add
            LookAndFeel.Kind = lfOffice11
            LookAndFeel.NativeStyle = False
            TabOrder = 7
          end
          object b_save: TcxButton
            Left = 254
            Top = 44
            Width = 67
            Height = 23
            Action = at_save
            LookAndFeel.Kind = lfOffice11
            LookAndFeel.NativeStyle = False
            TabOrder = 10
          end
          object e_discount_type: TcxComboBox
            Tag = 1
            Left = 668
            Top = 20
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              '%'
              #3647)
            Properties.MaxLength = 0
            Style.Color = 8421631
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 6
            Text = '%'
            OnExit = e_amtExit
            OnKeyDown = e_amtKeyDown
            Width = 32
          end
          object e_discount: TcxCurrencyEdit
            Tag = 1
            Left = 619
            Top = 20
            HelpType = htKeyword
            HelpKeyword = ' '
            Properties.DisplayFormat = '0.00'
            Style.Color = 8421631
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            StyleFocused.Color = 15263999
            TabOrder = 5
            OnExit = e_amtExit
            OnKeyDown = e_amtKeyDown
            Width = 52
          end
          object e_charge: TcxCurrencyEdit
            Tag = 1
            Left = 537
            Top = 20
            Properties.DisplayFormat = '0.00'
            Style.Color = 15323601
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            StyleFocused.Color = 15263999
            TabOrder = 3
            OnExit = e_amtExit
            OnKeyDown = e_amtKeyDown
            Width = 52
          end
          object e_charge_type: TcxComboBox
            Tag = 1
            Left = 586
            Top = 20
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              '%'
              #3647)
            Properties.MaxLength = 0
            Style.Color = 15323601
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 4
            Text = '%'
            OnExit = e_amtExit
            OnKeyDown = e_amtKeyDown
            Width = 32
          end
          object e_amt: TcxCurrencyEdit
            Tag = 1
            Left = 456
            Top = 20
            Properties.Alignment.Horz = taRightJustify
            Properties.DisplayFormat = '0.00'
            Properties.Nullable = False
            Properties.Nullstring = '0.00 '#3610#3634#3607
            Style.Color = 16765348
            StyleDisabled.Color = 14540287
            StyleDisabled.TextColor = clBlack
            StyleFocused.Color = 15263999
            TabOrder = 2
            OnExit = e_amtExit
            OnKeyDown = e_amtKeyDown
            Width = 80
          end
          object e_amt_total: TcxCurrencyEdit
            Left = 701
            Top = 21
            Enabled = False
            Properties.Alignment.Horz = taRightJustify
            Properties.DisplayFormat = '0.00'
            Properties.Nullable = False
            Properties.Nullstring = '0.00 '#3610#3634#3607
            Style.Color = 16765348
            StyleDisabled.Color = 16765348
            StyleDisabled.TextColor = clBlack
            TabOrder = 12
            Width = 80
          end
          object e_refferent: TcxCurrencyEdit
            Tag = 1
            Left = 7
            Top = 20
            Properties.Alignment.Horz = taRightJustify
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Style.Color = 16768443
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            StyleFocused.Color = 15263999
            TabOrder = 0
            Width = 74
          end
          object b_cancel: TcxButton
            Left = 191
            Top = 44
            Width = 62
            Height = 23
            Action = at_cancel
            LookAndFeel.Kind = lfOffice11
            LookAndFeel.NativeStyle = False
            TabOrder = 8
          end
          object cb_asgn_sts: TcxComboBox
            Left = 66
            Top = 45
            Properties.DropDownListStyle = lsFixedList
            Properties.MaxLength = 0
            Properties.OnChange = cb_asgn_stsPropertiesChange
            Style.LookAndFeel.NativeStyle = False
            StyleDisabled.LookAndFeel.NativeStyle = False
            StyleFocused.LookAndFeel.NativeStyle = False
            StyleHot.LookAndFeel.NativeStyle = False
            TabOrder = 9
            OnKeyDown = cb_asgn_stsKeyDown
            Width = 69
          end
          object hbe_code: THisButtonEdit
            Tag = 1
            Left = 83
            Top = 20
            HISProperties.DataSource = dm_master.ds_fn_code
            HISProperties.Lookup = e_fn_des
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
            Properties.Buttons = <
              item
                Default = True
              end>
            Properties.ClickKey = 40
            Style.Color = 16768443
            StyleDisabled.Color = 16768443
            StyleDisabled.TextColor = clBlack
            TabOrder = 1
            Width = 77
          end
          object b_add50: TcxButton
            Left = 365
            Top = 44
            Width = 96
            Height = 23
            Caption = #3588#3656#3634#3614#3618#3634#3610#3634#3621
            LookAndFeel.Kind = lfOffice11
            TabOrder = 13
            Visible = False
            OnClick = b_add50Click
          end
        end
      end
      object p_total: TPanel
        Left = 957
        Top = 71
        Width = 252
        Height = 554
        Align = alRight
        TabOrder = 1
        DesignSize = (
          252
          554)
        object Bevel2: TBevel
          Left = 5
          Top = 5
          Width = 243
          Height = 103
          Anchors = [akLeft, akTop, akRight]
        end
        object Bevel3: TBevel
          Left = 5
          Top = 184
          Width = 240
          Height = 53
          Anchors = [akLeft, akTop, akRight]
        end
        object Label3: TLabel
          Left = 11
          Top = 189
          Width = 92
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3618#3629#3604#3607#3637#3656#3605#3657#3629#3591#3594#3635#3619#3632' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -9
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object ledp_pay: TRzLEDDisplay
          Left = 11
          Top = 204
          Width = 228
          Alignment = taRightJustify
          SegOnColor = clRed
          SegOffColor = 81
          ScrollType = stLeftToRight
        end
        object Label4: TLabel
          Left = 74
          Top = 50
          Width = 39
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3626#3656#3623#3609#3621#3604' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label23: TLabel
          Left = 64
          Top = 31
          Width = 49
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3588#3656#3634#3610#3619#3636#3585#3634#3619' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label24: TLabel
          Left = 69
          Top = 13
          Width = 44
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3618#3629#3604#3648#3591#3636#3609' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label6: TLabel
          Left = 21
          Top = 69
          Width = 92
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3618#3629#3604#3607#3637#3656#3605#3657#3629#3591#3594#3635#3619#3632' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 53
          Top = 86
          Width = 59
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3618#3629#3604#3607#3633#3657#3591#3627#3617#3604' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Bevel5: TBevel
          Left = 5
          Top = 113
          Width = 243
          Height = 66
          Anchors = [akLeft, akTop, akRight]
        end
        object Label10: TLabel
          Left = 72
          Top = 119
          Width = 43
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3613#3634#3585' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label11: TLabel
          Left = 45
          Top = 138
          Width = 69
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3613#3634#3585#3651#3594#3657#3652#3611' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label12: TLabel
          Left = 35
          Top = 156
          Width = 79
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3613#3634#3585#3588#3591#3648#3627#3621#3639#3629' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object b_group: TcxButton
          Left = 52
          Top = 245
          Width = 100
          Height = 23
          Action = at_saveall
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          TabOrder = 0
        end
        object cxButton2: TcxButton
          Left = 131
          Top = 320
          Width = 100
          Height = 23
          Action = at_report
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          TabOrder = 1
          Visible = False
        end
        object b_split_order: TcxButton
          Left = 153
          Top = 245
          Width = 92
          Height = 23
          Action = at_split_order
          Caption = #3648#3585#3655#3610#3648#3591#3636#3609'(F3)'
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          TabOrder = 2
        end
        object b_exit: TcxButton
          Left = 153
          Top = 269
          Width = 92
          Height = 23
          Cancel = True
          Caption = #3611#3636#3604
          LookAndFeel.Kind = lfOffice11
          ModalResult = 2
          TabOrder = 3
        end
        object Memo1: TMemo
          Left = 2
          Top = 348
          Width = 199
          Height = 150
          Lines.Strings = (
            'Memo1')
          TabOrder = 4
          Visible = False
        end
        object cxButton1: TcxButton
          Left = 52
          Top = 269
          Width = 100
          Height = 23
          Action = at_content
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          TabOrder = 5
        end
        object e_total: TcxTextEdit
          Left = 114
          Top = 10
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 12303359
          Style.TextColor = clBlack
          TabOrder = 6
          Text = 'e_total'
          Height = 21
          Width = 129
        end
        object e_total_charge: TcxTextEdit
          Left = 114
          Top = 28
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 13290239
          Style.TextColor = clBlack
          TabOrder = 7
          Text = 'e_total_charge'
          Height = 21
          Width = 129
        end
        object e_total_discount: TcxTextEdit
          Left = 114
          Top = 46
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 14145535
          TabOrder = 8
          Text = 'e_total_discount'
          Height = 21
          Width = 129
        end
        object e_total_paid: TcxTextEdit
          Left = 114
          Top = 64
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 15263999
          TabOrder = 9
          Text = 'e_total_paid'
          Height = 21
          Width = 129
        end
        object e_total_amt: TcxTextEdit
          Left = 114
          Top = 82
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 15921919
          TabOrder = 10
          Text = 'e_total_amt'
          Height = 21
          Width = 129
        end
        object e_deposit: TcxCurrencyEdit
          Left = 115
          Top = 117
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '#,##0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 11195903
          StyleDisabled.TextColor = clBlack
          TabOrder = 11
          Width = 128
        end
        object e_deposit_paid: TcxCurrencyEdit
          Left = 115
          Top = 135
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '#,##0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 9554175
          StyleDisabled.TextColor = clBlack
          TabOrder = 12
          Width = 128
        end
        object e_deposit_remain: TcxCurrencyEdit
          Left = 115
          Top = 153
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '#,##0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 7978239
          StyleDisabled.TextColor = clBlack
          TabOrder = 13
          Width = 128
        end
        object cxButton3: TcxButton
          Left = 52
          Top = 293
          Width = 134
          Height = 25
          Action = at_tranfer
          TabOrder = 14
          Visible = False
        end
      end
      object cxSplitter1: TcxSplitter
        Left = 949
        Top = 71
        Width = 8
        Height = 554
        HotZoneClassName = 'TcxXPTaskBarStyle'
        AlignSplitter = salRight
        Control = p_total
      end
    end
    object ts_paid: TcxTabSheet
      Caption = #3619#3623#3617#3651#3610#3618#3634
      ImageIndex = 1
      ExplicitWidth = 0
      ExplicitHeight = 530
      object cxSplitter2: TcxSplitter
        Left = 995
        Top = 0
        Width = 8
        Height = 625
        HotZoneClassName = 'TcxXPTaskBarStyle'
        AlignSplitter = salRight
        Control = Panel1
        ExplicitHeight = 530
      end
      object Panel1: TPanel
        Left = 1003
        Top = 0
        Width = 206
        Height = 625
        Align = alRight
        TabOrder = 1
        ExplicitHeight = 530
        DesignSize = (
          206
          625)
        object Bevel1: TBevel
          Left = 9
          Top = 401
          Width = 194
          Height = 35
          Anchors = [akLeft, akTop, akRight]
        end
        object Bevel4: TBevel
          Left = 9
          Top = 360
          Width = 194
          Height = 36
          Anchors = [akLeft, akTop, akRight]
        end
        object Bevel7: TBevel
          Left = 9
          Top = 289
          Width = 194
          Height = 66
          Anchors = [akLeft, akTop, akRight]
        end
        object Bevel8: TBevel
          Left = 6
          Top = 6
          Width = 194
          Height = 273
          Anchors = [akLeft, akTop, akRight]
        end
        object Label27: TLabel
          Left = 33
          Top = 93
          Width = 58
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3626#3656#3623#3609#3621#3604#3619#3623#3617' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label28: TLabel
          Left = 28
          Top = 112
          Width = 63
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3618#3629#3604#3648#3591#3636#3609#3619#3623#3617' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label29: TLabel
          Left = 23
          Top = 75
          Width = 68
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3588#3656#3634#3610#3619#3636#3585#3634#3619#3619#3623#3617' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label30: TLabel
          Left = 28
          Top = 57
          Width = 63
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3618#3629#3604#3648#3591#3636#3609#3619#3623#3617' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label31: TLabel
          Left = 58
          Top = 297
          Width = 43
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3613#3634#3585' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label32: TLabel
          Left = 32
          Top = 316
          Width = 69
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3613#3634#3585#3651#3594#3657#3652#3611' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label33: TLabel
          Left = 22
          Top = 333
          Width = 79
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3613#3634#3585#3588#3591#3648#3627#3621#3639#3629' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label34: TLabel
          Left = 12
          Top = 404
          Width = 61
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3607#3637#3656#3605#3657#3629#3591#3592#3656#3634#3618
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -9
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label35: TLabel
          Left = 163
          Top = 411
          Width = 35
          Height = 24
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = '0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -20
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label36: TLabel
          Left = 13
          Top = 363
          Width = 56
          Height = 13
          Anchors = [akLeft, akTop, akRight]
          Caption = #3648#3591#3636#3609#3607#3637#3656#3619#3623#3617#3652#3623#3657
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -9
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label37: TLabel
          Left = 163
          Top = 371
          Width = 35
          Height = 24
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = '0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -20
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label38: TLabel
          Left = 39
          Top = 16
          Width = 52
          Height = 13
          Caption = #3618#3629#3604#3607#3633#3657#3591#3626#3636#3657#3609' :'
        end
        object Label39: TLabel
          Left = 15
          Top = 131
          Width = 76
          Height = 13
          Caption = #3618#3629#3604#3607#3637#3656#3594#3635#3619#3632#3649#3621#3657#3623' :'
        end
        object cxCurrencyEdit1: TcxCurrencyEdit
          Left = 93
          Top = 55
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 14540287
          StyleDisabled.TextColor = clBlack
          TabOrder = 0
          Width = 95
        end
        object cxCurrencyEdit2: TcxCurrencyEdit
          Left = 93
          Top = 73
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 13553407
          StyleDisabled.TextColor = clBlack
          TabOrder = 1
          Width = 95
        end
        object cxCurrencyEdit3: TcxCurrencyEdit
          Left = 93
          Top = 91
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 12698111
          StyleDisabled.TextColor = clBlack
          TabOrder = 2
          Width = 95
        end
        object cxCurrencyEdit4: TcxCurrencyEdit
          Left = 93
          Top = 109
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 12171775
          StyleDisabled.TextColor = clBlack
          TabOrder = 3
          Width = 95
        end
        object cxCurrencyEdit5: TcxCurrencyEdit
          Left = 103
          Top = 294
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 11195903
          StyleDisabled.TextColor = clBlack
          TabOrder = 4
          Width = 95
        end
        object cxCurrencyEdit6: TcxCurrencyEdit
          Left = 103
          Top = 312
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 9554175
          StyleDisabled.TextColor = clBlack
          TabOrder = 5
          Width = 95
        end
        object cxCurrencyEdit7: TcxCurrencyEdit
          Left = 103
          Top = 330
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 7978239
          StyleDisabled.TextColor = clBlack
          TabOrder = 6
          Width = 95
        end
        object cxCurrencyEdit8: TcxCurrencyEdit
          Left = 93
          Top = 13
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 16771538
          StyleDisabled.TextColor = clBlack
          TabOrder = 7
          Width = 95
        end
        object cxCurrencyEdit9: TcxCurrencyEdit
          Left = 93
          Top = 127
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 16769217
          StyleDisabled.TextColor = clBlack
          TabOrder = 8
          Width = 95
        end
      end
    end
  end
  object cxPageControl3: TcxPageControl
    Left = 0
    Top = 0
    Width = 1209
    Height = 56
    Align = alTop
    TabOrder = 1
    Properties.ActivePage = p_general
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    Properties.Style = 8
    ClientRectBottom = 56
    ClientRectRight = 1209
    ClientRectTop = 0
    object p_general: TcxTabSheet
      Caption = 'p_general'
      ImageIndex = 0
      object Label15: TLabel
        Left = 33
        Top = 9
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label16: TLabel
        Left = 137
        Top = 9
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label22: TLabel
        Left = 531
        Top = 32
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = #3585#3634#3619#3594#3635#3619#3632#3648#3591#3636#3609' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label1: TLabel
        Left = 444
        Top = 8
        Width = 93
        Height = 13
        Alignment = taRightJustify
        Caption = #3623#3633#3609#3607#3637#3656#3617#3634#3650#3619#3591#3614#3618#3634#3610#3634#3621' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label2: TLabel
        Left = 366
        Top = 8
        Width = 38
        Height = 13
        Alignment = taRightJustify
        Caption = #3621#3635#3604#3633#3610#3607#3637#3656' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label8: TLabel
        Left = 320
        Top = 32
        Width = 84
        Height = 13
        Alignment = taRightJustify
        Caption = #3623#3633#3609#3607#3637#3656#3617#3634#3614#3610#3649#3614#3607#3618#3660' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label9: TLabel
        Left = 143
        Top = 31
        Width = 55
        Height = 13
        Alignment = taRightJustify
        Caption = #3648#3621#3586#3607#3637#3656#3651#3610#3618#3634' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label13: TLabel
        Left = 27
        Top = 31
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'LHN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label17: TLabel
        Left = 278
        Top = 30
        Width = 37
        Height = 13
        Caption = 'Label17'
      end
      object e_hn: TcxTextEdit
        Left = 57
        Top = 5
        Enabled = False
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        Width = 76
      end
      object e_name: TcxTextEdit
        Left = 200
        Top = 5
        Enabled = False
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Width = 154
      end
      object e_local_hn: TcxTextEdit
        Left = 57
        Top = 28
        Enabled = False
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        Width = 76
      end
      object e_vt_no: TcxTextEdit
        Left = 407
        Top = 5
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.Color = 16444124
        TabOrder = 3
        Width = 31
      end
      object e_asgn_no: TcxComboBox
        Left = 200
        Top = 28
        Enabled = False
        Properties.DropDownListStyle = lsFixedList
        Properties.MaxLength = 0
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Width = 69
      end
      object e_asgn_date: TcxComboBox
        Left = 405
        Top = 28
        Enabled = False
        Properties.MaxLength = 0
        StyleDisabled.BorderColor = 16444124
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 5
        Text = 'e_asgn_date'
        Width = 90
      end
      object e_pay: TcxComboBox
        Left = 598
        Top = 29
        Enabled = False
        Properties.MaxLength = 0
        StyleDisabled.BorderColor = 16444124
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 6
        Width = 199
      end
      object e_vt_date: TcxTextEdit
        Left = 540
        Top = 5
        Enabled = False
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 7
        Width = 77
      end
    end
  end
  object ds_finkeep: TDataSource
    DataSet = cds_finkeep
    Left = 142
    Top = 162
  end
  object ac_finkeep: TActionList
    Left = 447
    Top = 232
    object at_add: TAction
      Caption = #3648#3614#3636#3656#3617'(F5)'
      ShortCut = 116
      OnExecute = at_addExecute
    end
    object at_edit: TAction
      Caption = #3649#3585#3657#3652#3586
    end
    object at_del: TAction
      Caption = #3621#3610
    end
    object at_save: TAction
      Caption = #3610#3633#3609#3607#3638#3585'(F8)'
      ShortCut = 119
      OnExecute = at_saveExecute
    end
    object at_cancel: TAction
      Caption = #3618#3585#3648#3621#3636#3585'(F7)'
      ShortCut = 118
      OnExecute = at_cancelExecute
    end
    object at_saveall: TAction
      Caption = #3619#3623#3617#3605#3634#3617#3619#3627#3633#3626'(F9)'
      ShortCut = 120
      OnExecute = at_saveallExecute
    end
    object at_report: TAction
      Caption = #3629#3629#3585#3648#3629#3585#3626#3634#3619
      OnExecute = at_reportExecute
    end
    object at_split_order: TAction
      Caption = #3649#3618#3585#3626#3636#3607#3608#3636#3660'(F3)'
      Enabled = False
      ShortCut = 114
      OnExecute = at_split_orderExecute
    end
    object at_content: TAction
      Caption = #3626#3619#3640#3611#3619#3634#3618#3585#3634#3619'(F5)'
      ShortCut = 116
      OnExecute = at_contentExecute
    end
    object at_tranfer: TAction
      Caption = #3588#3656#3634#3651#3594#3657#3592#3656#3634#3618#3607#3637#3656#3609#3635#3648#3586#3657#3634' IPD'
      OnExecute = at_tranferExecute
    end
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 373
    Top = 232
  end
  object cds_fnsumkeep: TClientDataSet
    Aggregates = <>
    Params = <>
    OnCalcFields = cds_finkeepCalcFields
    Left = 69
    Top = 330
    object cds_fnsumkeepOP_HN: TStringField
      FieldName = 'OP_HN'
      Required = True
    end
    object cds_fnsumkeepOP_VT_NO: TIntegerField
      FieldName = 'OP_VT_NO'
      Required = True
    end
    object cds_fnsumkeepOP_VT_DATE: TDateField
      FieldName = 'OP_VT_DATE'
      Required = True
    end
    object cds_fnsumkeepFN_CD: TStringField
      FieldName = 'FN_CD'
      Required = True
    end
    object cds_fnsumkeepFN_DESTHI: TStringField
      FieldName = 'FN_DESTHI'
      Size = 80
    end
    object cds_fnsumkeepTOTAL_PAY: TFloatField
      FieldName = 'TOTAL_PAY'
      DisplayFormat = '#,##0.00'
    end
    object cds_fnsumkeepPB_CMP_CD: TStringField
      FieldName = 'PB_CMP_CD'
    end
    object cds_fnsumkeepFN_ORDERBY: TIntegerField
      FieldName = 'FN_ORDERBY'
    end
    object cds_fnsumkeepFN_PAY_CD: TStringField
      FieldName = 'FN_PAY_CD'
    end
  end
  object ds_fnsumkeep: TDataSource
    DataSet = cds_fnsumkeep
    Left = 157
    Top = 333
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 99
    Top = 215
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clSkyBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 16511206
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
    end
  end
  object cds_fnmpaydes: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 48
    Top = 398
  end
  object cds_fnmDocType: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 151
    Top = 397
  end
  object cds_arrear: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 194
    Top = 163
  end
  object cds_paid: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 314
    Top = 159
  end
  object cds_paids: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 289
    Top = 338
  end
  object siLang1: TsiLang
    Version = '6.5'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
    LangDispatcher = dm_master.siLangDispatcher1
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
    Left = 269
    Top = 231
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A00540046004E004F00500044004B0065006500700046007200
      6D0001002B0E190E490E320E080E2D0E230E320E220E010E320E230E400E010E
      470E1A0E400E070E340E190E2800010E320E230E400E070E340E190E190E2D0E
      010E2900010028004F0050004400290020006C00690073007400730020006F00
      660020005000610079006D0065006E00740001000D000A00610074005F006100
      640064000100400E1E0E340E480E210E28004600350029000100410064006400
      01000D000A00610074005F00630061006E00630065006C000100220E010E400E
      250E340E010E28004600370029000100430061006E00630065006C0001000D00
      0A00610074005F0063006F006E00740065006E00740001002A0E230E380E1B0E
      230E320E220E010E320E230E2800460035002900010001000D000A0061007400
      5F00640065006C000100250E1A0E0100440065006C0065007400650001000D00
      0A00610074005F0065006400690074000100410E010E490E440E020E01004500
      64006900740001000D000A00610074005F007200650070006F00720074000100
      2D0E2D0E010E400E2D0E010E2A0E320E230E0100490073007300750065006400
      2000460049004E00200044006F00630001000D000A00610074005F0073006100
      7600650001001A0E310E190E170E360E010E2800460038002900010053006100
      7600650001000D000A00610074005F00730061007600650061006C006C000100
      230E270E210E150E320E210E230E2B0E310E2A0E280046003900290001004900
      730073007500650064002000460049004E00200044006F00630001000D000A00
      610074005F00730070006C00690074005F006F0072006400650072000100410E
      220E010E2A0E340E170E180E340E4C0E28004600330029000100440069007600
      6900640065006400200045006C00690067006900620069006C00690074007900
      01000D000A0062005F00650078006900740001001B0E340E140E010043006C00
      6F007300650001000D000A006300780047007200690064004C00650076006500
      6C0031000100010001000D000A00630078005400610062005300680065006500
      7400310001006300780054006100620053006800650065007400310001000100
      0D000A0067005F006D00610069006E00440042005400610062006C0065005600
      690065007700310043006F006C0075006D006E00310001006F0070005F006100
      730067006E005F00640061007400650001004F00500044002000500072006500
      73006300720069007000740069006F006E002000440061007400650001000D00
      0A0067005F006D00610069006E00440042005400610062006C00650056006900
      65007700310043006F006C0075006D006E00320001006F0070005F0076007400
      5F006400610074006500010056004E002000440061007400650001000D000A00
      67005F006D00610069006E004C006500760065006C0031000100010001000D00
      0A004C006100620065006C0031000100270E310E190E170E350E480E210E320E
      420E230E070E1E0E220E320E1A0E320E250E20003A00010056004E0020004400
      61007400650001000D000A004C006100620065006C003100330001004C004800
      4E0020003A0001004C0048004E0020003A0001000D000A004C00610062006500
      6C003100340001002A0E480E270E190E250E140E010044006900730063006F00
      75006E00740001000D000A004C006100620065006C0031003500010048004E00
      20003A00010048004E0001000D000A004C006100620065006C00310036000100
      0A0E370E480E2D0E2D00190E320E210E2A0E010E380E250E20003A0001004E00
      61006D00650001000D000A004C006100620065006C00310038000100040E330E
      2D0E180E340E1A0E320E220E0100440065007300630072006900700074006900
      6F006E0001000D000A004C006100620065006C00310039000100400E250E020E
      170E350E480E2D0E490E320E070E2D0E340E070E010052006500660020004E00
      6F0001000D000A004C006100620065006C0032000100250E330E140E310E1A0E
      170E350E480E20003A00010020004E006F0020003A0001000D000A004C006100
      620065006C00320030000100080E330E190E270E190E400E070E340E190E0100
      41006D006F0075006E00740020006F00660020005000610079006D0065006E00
      740001000D000A004C006100620065006C00320031000100040E480E320E1A0E
      230E340E010E320E230E01005300650072007600690063006500200046006500
      650001000D000A004C006100620065006C00320032000100010E320E230E0A0E
      330E230E300E400E070E340E190E20003A0001005000610079006D0065006E00
      740020003A0001000D000A004C006100620065006C00320033000100040E480E
      320E1A0E230E340E010E320E230E20003A000100530065007200760069006300
      6500200046006500650020003A0001000D000A004C006100620065006C003200
      34000100220E2D0E140E400E070E340E190E20003A00010041006D006F007500
      6E00740020006F00660020005000610079006D0065006E00740020003A000100
      0D000A004C006100620065006C00320036000100230E270E210E010054006F00
      740061006C0001000D000A004C006100620065006C003200370001002A0E480E
      270E190E250E140E230E270E210E20003A00010054006F00740061006C002000
      44006900730063006F0075006E00740020003A0001000D000A004C0061006200
      65006C00320038000100220E2D0E140E400E070E340E190E230E270E210E2000
      3A00010054006F00740061006C0020005000610079006D0065006E0074002000
      3A0001000D000A004C006100620065006C00320039000100040E480E320E1A0E
      230E340E010E320E230E230E270E210E20003A00010054006F00740061006C00
      20005300650072007600690063006500200046006500650020003A0001000D00
      0A004C006100620065006C0033000100400E070E340E190E220E2D0E140E170E
      350E480E150E490E2D0E070E0A0E330E230E300E20003A000100440065007000
      6F0073006900740020003A0001000D000A004C006100620065006C0033003000
      0100220E2D0E140E400E070E340E190E230E270E210E20003A00010054006F00
      740061006C0020005000610079006D0065006E00740020003A0001000D000A00
      4C006100620065006C00330031000100400E070E340E190E1D0E320E010E2000
      3A0001004400650070006F0073006900740020003A0001000D000A004C006100
      620065006C00330032000100400E070E340E190E1D0E320E010E430E0A0E490E
      440E1B0E20003A000100550073006500640020004400650070006F0073006900
      740020003A0001000D000A004C006100620065006C00330033000100400E070E
      340E190E1D0E320E010E040E070E400E2B0E250E370E2D0E20003A0001005200
      65006D00610069006E006500640020004400650070006F007300690074002000
      3A0001000D000A004C006100620065006C00330034000100400E070E340E190E
      170E350E480E150E490E2D0E070E080E480E320E220E01004400750065002000
      5000610079006D0065006E00740001000D000A004C006100620065006C003300
      3500010030002E0030003000010001000D000A004C006100620065006C003300
      36000100400E070E340E190E170E350E480E230E270E210E440E270E490E0100
      500072006500760069006F0075007300200054006F00740061006C0020005000
      610079006D0065006E00740001000D000A004C006100620065006C0033003700
      010030002E0030003000010001000D000A004C006100620065006C0033003800
      0100220E2D0E140E170E310E490E070E2A0E340E490E190E20003A0001004700
      720061006E006400200054006F00740061006C0020005000610079006D006500
      6E00740001000D000A004C006100620065006C00330039000100220E2D0E140E
      170E350E480E0A0E330E230E300E410E250E490E270E20003A00010054006F00
      740061006C002000500061006900640020005000610079006D0065006E007400
      01000D000A004C006100620065006C00340001002A0E480E270E190E250E140E
      20003A00010044006900730063006F0075006E00740020003A0001000D000A00
      4C006100620065006C00340030000100040E490E320E070E080E480E320E220E
      01004F00750074007300740061006E00640069006E0067002000500061007900
      6D0065006E00740001000D000A004C006100620065006C00340034000100400E
      250E020E170E350E480E430E1A0E220E320E20003A00010050004E0020004E00
      6F0020003A0001000D000A004C006100620065006C0035000100230E2B0E310E
      2A0E010043006F006400650001000D000A004C006100620065006C0036000100
      400E070E340E190E220E2D0E140E170E350E480E150E490E2D0E070E0A0E330E
      230E300E20003A00010001000D000A004C006100620065006C0037000100220E
      2D0E140E170E310E490E070E2B0E210E140E20003A00010001000D000A004C00
      6100620065006C0038000100270E310E190E170E350E480E210E320E1E0E1A0E
      410E1E0E170E220E4C0E20003A00010056004E00200044006100740065002000
      3A0001000D000A004C006100620065006C0039000100400E250E020E170E350E
      480E430E1A0E220E320E20003A00010050004E0020003A0001000D000A006C00
      6500640070005F007000610079000100010001000D000A0070005F0067006500
      6E006500720061006C00010070005F00670065006E006500720061006C000100
      01000D000A0070005F006E006500760069006700610074006F00720001007000
      5F006E006500760069006700610074006F007200010001000D000A0070005F00
      74006F00740061006C000100010001000D000A00500061006E0065006C003100
      0100010001000D000A00500061006E0065006C0032000100010001000D000A00
      740073005F0070006100690064000100230E270E210E430E1A0E220E320E0100
      470072006F0075007000200041006C006C002000500072006500730063007200
      69007000740069006F006E0020005000610079006D0065006E00740001000D00
      0A00740073005F007000610079000100400E010E470E1A0E400E070E340E190E
      01005000610079006D0065006E00740001000D000A00740076005F0064006600
      5F006400650073000100040E480E320E410E1E0E170E220E4C0E010044004600
      01000D000A00740076005F00640072005F006400650073000100410E1E0E170E
      220E4C0E010044006F00630074006F00720001000D000A00740076005F006600
      6E005F00630064000100230E2B0E310E2A0E010E320E230E400E070E340E190E
      0100460049004E00200043006F006400650001000D000A00740076005F006600
      6E005F006300640031000100230E2B0E310E2A0E010043006F00640065000100
      0D000A00740076005F0066006E005F006400650073007400680069000100040E
      330E2D0E180E340E1A0E320E220E010044006500730063007200690070007400
      69006F006E0001000D000A00740076005F0066006E005F006400650073007400
      6800690031000100040E330E2D0E180E340E1A0E320E220E0100440065007300
      6300720069007000740069006F006E0001000D000A00740076005F0066006E00
      5F0064006900730063005F0074006F00740061006C003100010066006E005F00
      64006900730063005F0074006F00740061006C00010054006F00740061006C00
      200044006900730063006F0075006E00740001000D000A00740076005F006600
      6E005F0070006100690064000100080E480E320E220E410E250E490E270E0100
      500061006900640020005000610079006D0065006E00740001000D000A007400
      76005F0066006E005F0073006500720076006300680072005F0074006F007400
      61006C0031000100040E480E320E1A0E230E340E010E320E230E010053006500
      72007600690063006500200046006500650001000D000A00740076005F006F00
      70005F006100730067006E005F006E006F000100400E250E020E170E350E480E
      430E1A0E220E320E010050004E0020004E006F0001000D000A00740076005F00
      6F0070005F00760074005F006E006F000100400E250E020E170E350E480E430E
      1A0E220E320E010050004E0020004E006F0001000D000A00740076005F007000
      62005F006400650070005F006400650073000100410E1C0E190E010E01004400
      650070006100720074006D0065006E00740001000D000A00740076005F007200
      650063006E006F000100400E250E020E170E350E480E400E2D0E010E2A0E320E
      230E010044006F00630020004E006F0001000D000A00740076005F0074006F00
      740061006C005F0070006100790031000100220E2D0E140E2A0E380E170E180E
      340E010044007500650020005000610079006D0065006E00740001000D000A00
      740076005F0066006E005F00740072006E005F0064006100740065000100270E
      310E190E170E350E480E010001000D000A00740076005F0066006E005F006100
      6D0074005F007000610079000100220E2D0E140E400E070E340E190E01000100
      0D000A00740076005F0066006E005F0073006500720076006300680072005F00
      61006D0074005F007000610079000100040E480E320E1A0E230E340E010E320E
      230E010001000D000A00740076005F0066006E005F0064006900730063005F00
      61006D0074005F0070006100790001002A0E480E270E190E250E140E01000100
      0D000A00740076005F0066006E005F00620061006C0061006E00630065006400
      0100220E2D0E140E2A0E380E170E180E340E010001000D000A0062005F006100
      64006400350030000100040E480E320E1E0E220E320E1A0E320E250E01000100
      0D000A004C006100620065006C00310030000100400E070E340E190E1D0E320E
      010E20003A00010001000D000A004C006100620065006C00310031000100400E
      070E340E190E1D0E320E010E430E0A0E490E440E1B0E20003A00010001000D00
      0A004C006100620065006C00310032000100400E070E340E190E1D0E320E010E
      040E070E400E2B0E250E370E2D0E20003A00010001000D000A004C0061006200
      65006C003100370001004C006100620065006C0031003700010001000D000A00
      610074005F007400720061006E006600650072000100040E480E320E430E0A0E
      490E080E480E320E220E170E350E480E190E330E400E020E490E320E20004900
      50004400010001000D000A0073007400480069006E00740073005F0055006E00
      690063006F00640065000D000A00540046004E004F00500044004B0065006500
      7000460072006D000100010001000D000A00700063005F00660069006E006300
      6F006E00740072006F006C000100010001000D000A00740073005F0070006100
      79000100010001000D000A00500061006E0065006C0032000100010001000D00
      0A0067005F00730075006D006B006500650070000100010001000D000A006300
      7800530070006C006900740074006500720033000100010001000D000A006700
      5F006D00610069006E000100010001000D000A00630078005000610067006500
      43006F006E00740072006F006C0031000100010001000D000A00630078005400
      610062005300680065006500740031000100010001000D000A004C0061006200
      65006C00340030000100010001000D000A006300780050006100670065004300
      6F006E00740072006F006C0032000100010001000D000A0070005F006E006500
      760069006700610074006F0072000100010001000D000A005300680061007000
      650037000100010001000D000A00530068006100700065003600010001000100
      0D000A005300680061007000650035000100010001000D000A00530068006100
      7000650034000100010001000D000A0053006800610070006500330001000100
      01000D000A005300680061007000650032000100010001000D000A0053006800
      61007000650031000100010001000D000A004C006100620065006C0035000100
      010001000D000A004C006100620065006C00310038000100010001000D000A00
      4C006100620065006C00320030000100010001000D000A004C00610062006500
      6C00310039000100010001000D000A004C006100620065006C00310034000100
      010001000D000A004C006100620065006C00320031000100010001000D000A00
      4C006100620065006C00320036000100010001000D000A004C00610062006500
      6C00340034000100010001000D000A0065005F0066006E005F00640065007300
      0100010001000D000A0065005F0064006900730063006F0075006E0074005F00
      74007900700065000100010001000D000A0065005F0064006900730063006F00
      75006E0074000100010001000D000A0065005F00630068006100720067006500
      0100010001000D000A0065005F006300680061007200670065005F0074007900
      700065000100010001000D000A0065005F0061006D0074000100010001000D00
      0A0065005F0061006D0074005F0074006F00740061006C000100010001000D00
      0A0065005F0072006500660066006500720065006E0074000100010001000D00
      0A00630062005F006100730067006E005F007300740073000100010001000D00
      0A0070005F0074006F00740061006C000100010001000D000A00420065007600
      65006C0032000100010001000D000A0062005F00650078006900740001000100
      01000D000A004D0065006D006F0031000100010001000D000A00630078005300
      70006C006900740074006500720031000100010001000D000A00740073005F00
      70006100690064000100010001000D000A0063007800530070006C0069007400
      74006500720032000100010001000D000A00500061006E0065006C0031000100
      010001000D000A0042006500760065006C0031000100010001000D000A004200
      6500760065006C0034000100010001000D000A0042006500760065006C003700
      0100010001000D000A0042006500760065006C0038000100010001000D000A00
      4C006100620065006C00320037000100010001000D000A004C00610062006500
      6C00320038000100010001000D000A004C006100620065006C00320039000100
      010001000D000A004C006100620065006C00330030000100010001000D000A00
      4C006100620065006C00330031000100010001000D000A004C00610062006500
      6C00330032000100010001000D000A004C006100620065006C00330033000100
      010001000D000A004C006100620065006C00330034000100010001000D000A00
      4C006100620065006C00330035000100010001000D000A004C00610062006500
      6C00330036000100010001000D000A004C006100620065006C00330037000100
      010001000D000A004C006100620065006C00330038000100010001000D000A00
      4C006100620065006C00330039000100010001000D000A006300780043007500
      7200720065006E0063007900450064006900740031000100010001000D000A00
      63007800430075007200720065006E0063007900450064006900740032000100
      010001000D000A0063007800430075007200720065006E006300790045006400
      6900740033000100010001000D000A0063007800430075007200720065006E00
      63007900450064006900740034000100010001000D000A006300780043007500
      7200720065006E0063007900450064006900740035000100010001000D000A00
      63007800430075007200720065006E0063007900450064006900740036000100
      010001000D000A0063007800430075007200720065006E006300790045006400
      6900740037000100010001000D000A0063007800430075007200720065006E00
      63007900450064006900740038000100010001000D000A006300780043007500
      7200720065006E0063007900450064006900740039000100010001000D000A00
      63007800500061006700650043006F006E00740072006F006C00330001000100
      01000D000A0070005F00670065006E006500720061006C000100010001000D00
      0A004C006100620065006C00310035000100010001000D000A004C0061006200
      65006C00310036000100010001000D000A004C006100620065006C0032003200
      0100010001000D000A004C006100620065006C0031000100010001000D000A00
      4C006100620065006C0032000100010001000D000A004C006100620065006C00
      38000100010001000D000A004C006100620065006C0039000100010001000D00
      0A004C006100620065006C00310033000100010001000D000A0065005F006800
      6E000100010001000D000A0065005F006E0061006D0065000100010001000D00
      0A0065005F006C006F00630061006C005F0068006E000100010001000D000A00
      65005F00760074005F006E006F000100010001000D000A0065005F0061007300
      67006E005F006E006F000100010001000D000A0065005F006100730067006E00
      5F0064006100740065000100010001000D000A0065005F007000610079000100
      010001000D000A0065005F00760074005F006400610074006500010001000100
      0D000A00610074005F006100640064000100010001000D000A00610074005F00
      65006400690074000100010001000D000A00610074005F00640065006C000100
      010001000D000A00610074005F0073006100760065000100010001000D000A00
      610074005F00630061006E00630065006C000100010001000D000A0061007400
      5F00730061007600650061006C006C000100010001000D000A00610074005F00
      7200650070006F00720074000100010001000D000A00610074005F0073007000
      6C00690074005F006F0072006400650072000100010001000D000A0042006500
      760065006C0033000100010001000D000A004C006100620065006C0033000100
      010001000D000A00610074005F0063006F006E00740065006E00740001000100
      01000D000A006800620065005F0063006F00640065000100010001000D000A00
      52007A0053006500700061007200610074006F00720031000100010001000D00
      0A0062005F00610064006400350030000100010001000D000A006C0065006400
      70005F007000610079000100010001000D000A004C006100620065006C003400
      0100010001000D000A004C006100620065006C00320033000100010001000D00
      0A004C006100620065006C00320034000100010001000D000A004C0061006200
      65006C0036000100010001000D000A004C006100620065006C00370001000100
      01000D000A0042006500760065006C0035000100010001000D000A004C006100
      620065006C00310030000100010001000D000A004C006100620065006C003100
      31000100010001000D000A004C006100620065006C0031003200010001000100
      0D000A0065005F0074006F00740061006C000100010001000D000A0065005F00
      74006F00740061006C005F006300680061007200670065000100010001000D00
      0A0065005F0074006F00740061006C005F0064006900730063006F0075006E00
      74000100010001000D000A0065005F0074006F00740061006C005F0070006100
      690064000100010001000D000A0065005F0074006F00740061006C005F006100
      6D0074000100010001000D000A0065005F006400650070006F00730069007400
      0100010001000D000A0065005F006400650070006F007300690074005F007000
      6100690064000100010001000D000A0065005F006400650070006F0073006900
      74005F00720065006D00610069006E000100010001000D000A004C0061006200
      65006C00310037000100010001000D000A00610074005F007400720061006E00
      6600650072000100010001000D000A007300740044006900730070006C006100
      79004C006100620065006C0073005F0055006E00690063006F00640065000D00
      0A006300640073005F0066006E00730075006D006B006500650070004F005000
      5F0048004E0001004F0050005F0048004E00010001000D000A00630064007300
      5F0066006E00730075006D006B006500650070004F0050005F00560054005F00
      4E004F0001004F0050005F00560054005F004E004F00010001000D000A006300
      640073005F0066006E00730075006D006B006500650070004F0050005F005600
      54005F00440041005400450001004F0050005F00560054005F00440041005400
      4500010001000D000A006300640073005F0066006E00730075006D006B006500
      6500700046004E005F0043004400010046004E005F0043004400010001000D00
      0A006300640073005F0066006E00730075006D006B0065006500700046004E00
      5F00440045005300540048004900010046004E005F0044004500530054004800
      4900010001000D000A006300640073005F0066006E00730075006D006B006500
      6500700054004F00540041004C005F00500041005900010054004F0054004100
      4C005F00500041005900010001000D000A006300640073005F00660069006E00
      6B006500650070006F0070005F0068006E0001006F0070005F0068006E000100
      01000D000A006300640073005F00660069006E006B006500650070006F007000
      5F00760074005F006E006F0001006F0070005F00760074005F006E006F000100
      01000D000A006300640073005F00660069006E006B006500650070006F007000
      5F00760074005F00640061007400650001006F0070005F00760074005F006400
      610074006500010001000D000A006300640073005F00660069006E006B006500
      650070006F0070005F006100730067006E005F006E006F0001006F0070005F00
      6100730067006E005F006E006F00010001000D000A006300640073005F006600
      69006E006B006500650070006F0070005F006100730067006E005F0064006100
      7400650001006F0070005F006100730067006E005F0064006100740065000100
      01000D000A006300640073005F00660069006E006B0065006500700066006E00
      5F0063006400010066006E005F0063006400010001000D000A00630064007300
      5F00660069006E006B0065006500700066006E005F0064006500730074006800
      6900010066006E005F00640065007300740068006900010001000D000A006300
      640073005F00660069006E006B0065006500700066006E005F00720065006600
      650072005F0064006F0063005F006E006F00010066006E005F00720065006600
      650072005F0064006F0063005F006E006F00010001000D000A00630064007300
      5F00660069006E006B0065006500700066006E005F00740072006E005F006400
      610074006500010066006E005F00740072006E005F0064006100740065000100
      01000D000A006300640073005F00660069006E006B0065006500700066006E00
      5F0061006D007400010066006E005F0061006D0074005F007000610079000100
      01000D000A006300640073005F00660069006E006B0065006500700066006E00
      5F007000610069006400010066006E005F007000610069006400010001000D00
      0A006300640073005F00660069006E006B0065006500700066006E005F006200
      61006C0061006E00630065006400010066006E005F00620061006C0061006E00
      630065006400010001000D000A006300640073005F00660069006E006B006500
      6500700066006E005F0064006900730063005F0061006D007400010066006E00
      5F0064006900730063005F0061006D0074005F00700061007900010001000D00
      0A006300640073005F00660069006E006B0065006500700066006E005F007300
      6500720076006300680072005F0061006D007400010066006E005F0073006500
      720076006300680072005F0061006D0074005F00700061007900010001000D00
      0A006300640073005F00660069006E006B00650065007000700062005F006400
      650070005F00630064000100700062005F006400650070005F00630064000100
      01000D000A006300640073005F00660069006E006B0065006500700070006200
      5F006400650070005F006400650073000100700062005F006400650070005F00
      640065007300010001000D000A006300640073005F00660069006E006B006500
      65007000640072005F00630064000100640072005F0063006400010001000D00
      0A006300640073005F00660069006E006B00650065007000640072005F006400
      650073000100640072005F00640065007300010001000D000A00630064007300
      5F00660069006E006B00650065007000640066005F0063006400010064006600
      5F0063006400010001000D000A006300640073005F00660069006E006B006500
      65007000640072005F0063006D0070005F00630064000100640072005F006300
      6D0070005F0063006400010001000D000A006300640073005F00660069006E00
      6B00650065007000640066005F006400650073000100640066005F0064006500
      7300010001000D000A006300640073005F00660069006E006B00650065007000
      640072005F00770072006B005F0074007900700065000100640072005F007700
      72006B005F007400790070006500010001000D000A006300640073005F006600
      69006E006B00650065007000640066005F0061006D0074000100640066005F00
      61006D007400010001000D000A006300640073005F00660069006E006B006500
      65007000700062005F006E006F0077000100700062005F006E006F0077000100
      01000D000A006300640073005F00660069006E006B0065006500700066006E00
      5F00740072006E005F00740069006D006500010066006E005F00740072006E00
      5F00740069006D006500010001000D000A006300640073005F00660069006E00
      6B006500650070007200650063006E006F0001007200650063006E006F000100
      01000D000A007300740046006F006E00740073005F0055006E00690063006F00
      640065000D000A00540046004E004F00500044004B0065006500700046007200
      6D0001004D0053002000530061006E0073002000530065007200690066000100
      4D0053002000530061006E00730020005300650072006900660001000D000A00
      4C006100620065006C003400340001004D0053002000530061006E0073002000
      5300650072006900660001005400610068006F006D00610001000D000A004C00
      6100620065006C003200370001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D00610001000D000A004C006100
      620065006C003200380001004D0053002000530061006E007300200053006500
      72006900660001005400610068006F006D00610001000D000A004C0061006200
      65006C003200390001004D0053002000530061006E0073002000530065007200
      6900660001005400610068006F006D00610001000D000A004C00610062006500
      6C003300300001004D0053002000530061006E00730020005300650072006900
      660001005400610068006F006D00610001000D000A004C006100620065006C00
      3300310001004D0053002000530061006E007300200053006500720069006600
      01005400610068006F006D00610001000D000A004C006100620065006C003300
      320001004D0053002000530061006E0073002000530065007200690066000100
      5400610068006F006D00610001000D000A004C006100620065006C0033003300
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D00610001000D000A004C006100620065006C00330034000100
      4D0053002000530061006E007300200053006500720069006600010054006100
      68006F006D00610001000D000A004C006100620065006C003300350001004D00
      53002000530061006E0073002000530065007200690066000100540061006800
      6F006D00610001000D000A004C006100620065006C003300360001004D005300
      2000530061006E00730020005300650072006900660001005400610068006F00
      6D00610001000D000A004C006100620065006C003300370001004D0053002000
      530061006E00730020005300650072006900660001005400610068006F006D00
      610001000D000A004C006100620065006C003100350001004D00530020005300
      61006E00730020005300650072006900660001005400610068006F006D006100
      01000D000A004C006100620065006C003100360001004D005300200053006100
      6E00730020005300650072006900660001005400610068006F006D0061000100
      0D000A004C006100620065006C003200320001004D0053002000530061006E00
      730020005300650072006900660001005400610068006F006D00610001000D00
      0A004C006100620065006C00310001004D0053002000530061006E0073002000
      5300650072006900660001005400610068006F006D00610001000D000A004C00
      6100620065006C00320001004D0053002000530061006E007300200053006500
      72006900660001005400610068006F006D00610001000D000A004C0061006200
      65006C00380001004D0053002000530061006E00730020005300650072006900
      660001005400610068006F006D00610001000D000A004C006100620065006C00
      390001004D0053002000530061006E0073002000530065007200690066000100
      5400610068006F006D00610001000D000A004C006100620065006C0031003300
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D00610001000D000A00630078005300740079006C0065003100
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D00610001000D000A00630078005300740079006C0065003200
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D00610001000D000A004C006100620065006C00330001004D00
      53002000530061006E0073002000530065007200690066000100540061006800
      6F006D00610001000D000A004C006100620065006C00340001004D0053002000
      530061006E00730020005300650072006900660001005400610068006F006D00
      610001000D000A004C006100620065006C003200330001004D00530020005300
      61006E00730020005300650072006900660001005400610068006F006D006100
      01000D000A004C006100620065006C003200340001004D005300200053006100
      6E00730020005300650072006900660001005400610068006F006D0061000100
      0D000A004C006100620065006C00360001004D0053002000530061006E007300
      20005300650072006900660001005400610068006F006D00610001000D000A00
      4C006100620065006C00370001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D00610001000D000A004C006100
      620065006C003100300001004D0053002000530061006E007300200053006500
      72006900660001005400610068006F006D00610001000D000A004C0061006200
      65006C003100310001004D0053002000530061006E0073002000530065007200
      6900660001005400610068006F006D00610001000D000A004C00610062006500
      6C003100320001004D0053002000530061006E00730020005300650072006900
      660001005400610068006F006D00610001000D000A00730074004D0075006C00
      740069004C0069006E00650073005F0055006E00690063006F00640065000D00
      0A004D0065006D006F0031002E004C0069006E006500730001004D0065006D00
      6F003100010001000D000A0065005F0066006E005F006400650073002E005000
      72006F0070006500720074006900650073002E004C006F006F006B0075007000
      4900740065006D0073000100010001000D000A0065005F006400690073006300
      6F0075006E0074005F0074007900700065002E00500072006F00700065007200
      74006900650073002E004900740065006D007300010025002C003F0E01000100
      0D000A0065005F006300680061007200670065005F0074007900700065002E00
      500072006F0070006500720074006900650073002E004900740065006D007300
      010025002C003F0E010001000D000A00630062005F006100730067006E005F00
      7300740073002E00500072006F0070006500720074006900650073002E004900
      740065006D0073000100010001000D000A0065005F0068006E002E0050007200
      6F0070006500720074006900650073002E004C006F006F006B00750070004900
      740065006D0073000100010001000D000A0065005F006E0061006D0065002E00
      500072006F0070006500720074006900650073002E004C006F006F006B007500
      70004900740065006D0073000100010001000D000A0065005F006C006F006300
      61006C005F0068006E002E00500072006F007000650072007400690065007300
      2E004C006F006F006B00750070004900740065006D0073000100010001000D00
      0A0065005F00760074005F006E006F002E00500072006F007000650072007400
      6900650073002E004C006F006F006B00750070004900740065006D0073000100
      010001000D000A0065005F006100730067006E005F006E006F002E0050007200
      6F0070006500720074006900650073002E004900740065006D00730001000100
      01000D000A0065005F006100730067006E005F0064006100740065002E005000
      72006F0070006500720074006900650073002E004900740065006D0073000100
      010001000D000A0065005F007000610079002E00500072006F00700065007200
      74006900650073002E004900740065006D0073000100010001000D000A006500
      5F00760074005F0064006100740065002E00500072006F007000650072007400
      6900650073002E004C006F006F006B00750070004900740065006D0073000100
      010001000D000A006800620065005F0063006F00640065002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A0065005F0074006F00740061006C002E00
      500072006F0070006500720074006900650073002E004C006F006F006B007500
      70004900740065006D0073000100010001000D000A0065005F0074006F007400
      61006C005F006300680061007200670065002E00500072006F00700065007200
      74006900650073002E004C006F006F006B00750070004900740065006D007300
      0100010001000D000A0065005F0074006F00740061006C005F00640069007300
      63006F0075006E0074002E00500072006F007000650072007400690065007300
      2E004C006F006F006B00750070004900740065006D0073000100010001000D00
      0A0065005F0074006F00740061006C005F0070006100690064002E0050007200
      6F0070006500720074006900650073002E004C006F006F006B00750070004900
      740065006D0073000100010001000D000A0065005F0074006F00740061006C00
      5F0061006D0074002E00500072006F0070006500720074006900650073002E00
      4C006F006F006B00750070004900740065006D0073000100010001000D000A00
      7300740044006C0067007300430061007000740069006F006E0073005F005500
      6E00690063006F00640065000D000A005700610072006E0069006E0067000100
      5700610072006E0069006E006700010001000D000A004500720072006F007200
      01004500720072006F007200010001000D000A0049006E0066006F0072006D00
      6100740069006F006E00010049006E0066006F0072006D006100740069006F00
      6E00010001000D000A0043006F006E006600690072006D00010043006F006E00
      6600690072006D00010001000D000A0059006500730001002600590065007300
      010001000D000A004E006F00010026004E006F00010001000D000A004F004B00
      01004F004B00010001000D000A00430061006E00630065006C00010043006100
      6E00630065006C00010001000D000A00410062006F0072007400010026004100
      62006F0072007400010001000D000A0052006500740072007900010026005200
      6500740072007900010001000D000A00490067006E006F007200650001002600
      490067006E006F0072006500010001000D000A0041006C006C00010026004100
      6C006C00010001000D000A004E006F00200054006F00200041006C006C000100
      4E0026006F00200074006F00200041006C006C00010001000D000A0059006500
      7300200054006F00200041006C006C000100590065007300200074006F002000
      260041006C006C00010001000D000A00480065006C0070000100260048006500
      6C007000010001000D000A007300740053007400720069006E00670073005F00
      55006E00690063006F00640065000D000A00730074004F007400680065007200
      53007400720069006E00670073005F0055006E00690063006F00640065000D00
      0A00540046004E004F00500044004B00650065007000460072006D002E004800
      65006C007000460069006C0065000100010001000D000A00740076005F006600
      6E005F006300640031002E0041006C007400650072006E006100740065004300
      61007000740069006F006E000100010001000D000A00730074004C006F006300
      61006C00650073005F0055006E00690063006F00640065000D000A0073007400
      43006F006C006C0065006300740069006F006E0073005F0055006E0069006300
      6F00640065000D000A00740076005F0066006E005F0064006500730074006800
      69002E00500072006F0070006500720074006900650073002E004C0069007300
      740043006F006C0075006D006E0073005B0030005D002E004300610070007400
      69006F006E00010066006E005F00640065007300740068006900010001000D00
      0A00740076005F0066006E005F006400650073007400680069002E0050007200
      6F0070006500720074006900650073002E004C0069007300740043006F006C00
      75006D006E0073005B0030005D002E004600690065006C0064004E0061006D00
      6500010066006E005F00640065007300740068006900010001000D000A007400
      76005F00700062005F006400650070005F006400650073002E00500072006F00
      70006500720074006900650073002E004C0069007300740043006F006C007500
      6D006E0073005B0030005D002E00430061007000740069006F006E0001007000
      62005F006400650070005F00640065007300010001000D000A00740076005F00
      700062005F006400650070005F006400650073002E00500072006F0070006500
      720074006900650073002E004C0069007300740043006F006C0075006D006E00
      73005B0030005D002E004600690065006C0064004E0061006D00650001007000
      62005F006400650070005F00640065007300010001000D000A00740076005F00
      640072005F006400650073002E00500072006F00700065007200740069006500
      73002E004C0069007300740043006F006C0075006D006E0073005B0030005D00
      2E00430061007000740069006F006E000100640072005F006400650073000100
      01000D000A00740076005F00640072005F006400650073002E00500072006F00
      70006500720074006900650073002E004C0069007300740043006F006C007500
      6D006E0073005B0030005D002E004600690065006C0064004E0061006D006500
      0100640072005F00640065007300010001000D000A006800620065005F006300
      6F00640065002E00500072006F0070006500720074006900650073002E004200
      7500740074006F006E0073005B0030005D002E00430061007000740069006F00
      6E000100010001000D000A007300740043006800610072005300650074007300
      5F0055006E00690063006F00640065000D000A00540046004E004F0050004400
      4B00650065007000460072006D000100440045004600410055004C0054005F00
      43004800410052005300450054000100440045004600410055004C0054005F00
      430048004100520053004500540001000D000A004C006100620065006C003400
      34000100440045004600410055004C0054005F00430048004100520053004500
      54000100440045004600410055004C0054005F00430048004100520053004500
      540001000D000A004C006100620065006C003200370001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F00430048004100520053004500540001000D000A004C006100
      620065006C00320038000100440045004600410055004C0054005F0043004800
      410052005300450054000100440045004600410055004C0054005F0043004800
      4100520053004500540001000D000A004C006100620065006C00320039000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      0D000A004C006100620065006C00330030000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A004C00610062006500
      6C00330031000100440045004600410055004C0054005F004300480041005200
      5300450054000100440045004600410055004C0054005F004300480041005200
      53004500540001000D000A004C006100620065006C0033003200010044004500
      4600410055004C0054005F004300480041005200530045005400010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00
      4C006100620065006C00330033000100440045004600410055004C0054005F00
      43004800410052005300450054000100440045004600410055004C0054005F00
      430048004100520053004500540001000D000A004C006100620065006C003300
      34000100440045004600410055004C0054005F00430048004100520053004500
      54000100440045004600410055004C0054005F00430048004100520053004500
      540001000D000A004C006100620065006C003300350001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F00430048004100520053004500540001000D000A004C006100
      620065006C00330036000100440045004600410055004C0054005F0043004800
      410052005300450054000100440045004600410055004C0054005F0043004800
      4100520053004500540001000D000A004C006100620065006C00330037000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      0D000A004C006100620065006C00310035000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A004C00610062006500
      6C00310036000100440045004600410055004C0054005F004300480041005200
      5300450054000100440045004600410055004C0054005F004300480041005200
      53004500540001000D000A004C006100620065006C0032003200010044004500
      4600410055004C0054005F004300480041005200530045005400010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00
      4C006100620065006C0031000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A004C006100620065006C0032000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      0D000A004C006100620065006C0038000100440045004600410055004C005400
      5F0043004800410052005300450054000100440045004600410055004C005400
      5F00430048004100520053004500540001000D000A004C006100620065006C00
      39000100440045004600410055004C0054005F00430048004100520053004500
      54000100440045004600410055004C0054005F00430048004100520053004500
      540001000D000A004C006100620065006C003100330001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F00430048004100520053004500540001000D000A0063007800
      5300740079006C00650031000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A00630078005300740079006C006500
      32000100440045004600410055004C0054005F00430048004100520053004500
      54000100440045004600410055004C0054005F00430048004100520053004500
      540001000D000A004C006100620065006C003300010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A004C0061006200
      65006C0034000100440045004600410055004C0054005F004300480041005200
      5300450054000100440045004600410055004C0054005F004300480041005200
      53004500540001000D000A004C006100620065006C0032003300010044004500
      4600410055004C0054005F004300480041005200530045005400010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00
      4C006100620065006C00320034000100440045004600410055004C0054005F00
      43004800410052005300450054000100440045004600410055004C0054005F00
      430048004100520053004500540001000D000A004C006100620065006C003600
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A004C006100620065006C0037000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A004C00610062006500
      6C00310030000100440045004600410055004C0054005F004300480041005200
      5300450054000100440045004600410055004C0054005F004300480041005200
      53004500540001000D000A004C006100620065006C0031003100010044004500
      4600410055004C0054005F004300480041005200530045005400010044004500
      4600410055004C0054005F00430048004100520053004500540001000D000A00
      4C006100620065006C00310032000100440045004600410055004C0054005F00
      43004800410052005300450054000100440045004600410055004C0054005F00
      430048004100520053004500540001000D000A00}
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 404
    Top = 179
  end
  object cds_finkeep: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    AfterPost = cds_finkeepAfterPost
    AfterScroll = cds_finkeepAfterScroll
    Left = 81
    Top = 159
    object cds_finkeepop_hn: TStringField
      FieldName = 'op_hn'
    end
    object cds_finkeepop_vt_no: TIntegerField
      FieldName = 'op_vt_no'
    end
    object cds_finkeepop_vt_date: TDateField
      FieldName = 'op_vt_date'
    end
    object cds_finkeepop_asgn_no: TIntegerField
      FieldName = 'op_asgn_no'
    end
    object cds_finkeepop_asgn_date: TDateField
      FieldName = 'op_asgn_date'
    end
    object cds_finkeepfn_cd: TStringField
      FieldName = 'fn_cd'
    end
    object cds_finkeepfn_desthi: TStringField
      FieldName = 'fn_desthi'
      Size = 70
    end
    object cds_finkeepfn_refer_doc_no: TStringField
      FieldName = 'fn_refer_doc_no'
    end
    object cds_finkeepfn_trn_date: TDateField
      FieldName = 'fn_trn_date'
    end
    object cds_finkeepfn_trn_time: TTimeField
      FieldName = 'fn_trn_time'
    end
    object cds_finkeepfn_amt: TCurrencyField
      FieldName = 'fn_amt_pay'
      DisplayFormat = '#,##0.00'
      EditFormat = '#,##0.00'
    end
    object cds_finkeepfn_paid: TCurrencyField
      FieldName = 'fn_paid'
      DisplayFormat = '#,##0.00'
    end
    object cds_finkeepfn_balanced: TCurrencyField
      FieldName = 'fn_balanced'
      DisplayFormat = '#,##0.00'
    end
    object cds_finkeepfn_disc_amt: TCurrencyField
      FieldName = 'fn_disc_amt_pay'
      DisplayFormat = '#,##0.00'
      EditFormat = '#,##0.00'
    end
    object cds_finkeepfn_servchr_amt: TCurrencyField
      FieldName = 'fn_servchr_amt_pay'
      DisplayFormat = '#,##0.00'
      EditFormat = '#,##0.00'
    end
    object cds_finkeeppb_dep_cd: TStringField
      FieldName = 'pb_dep_cd'
    end
    object cds_finkeeppb_dep_des: TStringField
      FieldName = 'pb_dep_des'
      Size = 70
    end
    object cds_finkeepdr_cd: TStringField
      FieldName = 'dr_cd'
    end
    object cds_finkeepdr_des: TStringField
      FieldName = 'dr_des'
      Size = 70
    end
    object cds_finkeepdf_cd: TStringField
      FieldName = 'df_cd'
    end
    object cds_finkeepdr_cmp_cd: TStringField
      FieldName = 'dr_cmp_cd'
    end
    object cds_finkeepdf_des: TStringField
      FieldName = 'df_des'
      Size = 70
    end
    object cds_finkeepdr_wrk_type: TStringField
      FieldName = 'dr_wrk_type'
    end
    object cds_finkeepdf_amt: TFloatField
      FieldName = 'df_amt'
    end
    object cds_finkeeppb_now: TDateTimeField
      FieldName = 'pb_now'
    end
    object cds_finkeeprecno: TFloatField
      FieldName = 'recno'
    end
  end
  object cds_fn_code: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 342
    Top = 37
  end
  object cds_expgrp1: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 427
    Top = 24
  end
  object cds_depart: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 500
    Top = 19
  end
  object cds_dr: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 582
    Top = 20
  end
  object ds_fn_code: TDataSource
    DataSet = cds_fn_code
    Left = 350
    Top = 111
  end
  object DataSource2: TDataSource
    Left = 443
    Top = 119
  end
  object DataSource3: TDataSource
    Left = 479
    Top = 99
  end
  object DataSource4: TDataSource
    Left = 586
    Top = 89
  end
  object cds_common: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 542
    Top = 221
  end
  object cds_temp: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 11
    Top = 270
  end
end
