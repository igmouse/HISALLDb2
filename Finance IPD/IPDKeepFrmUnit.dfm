object FNIPDKeepFrm: TFNIPDKeepFrm
  Left = 265
  Top = 86
  ActiveControl = b_add
  Caption = #3627#3609#3657#3634#3592#3629#3619#3634#3618#3585#3634#3619#3648#3585#3655#3610#3648#3591#3636#3609'('#3585#3634#3619#3648#3591#3636#3609#3651#3609')'
  ClientHeight = 615
  ClientWidth = 906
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
  object pc_fincontrol: TcxPageControl
    Left = 0
    Top = 56
    Width = 906
    Height = 559
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = ts_pay
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    Properties.Style = 8
    ClientRectBottom = 559
    ClientRectRight = 906
    ClientRectTop = 0
    object ts_pay: TcxTabSheet
      Caption = #3648#3585#3655#3610#3648#3591#3636#3609
      ImageIndex = 0
      object Panel2: TPanel
        Left = 0
        Top = 50
        Width = 647
        Height = 509
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 3
        object g_sumkeep: TcxGrid
          Left = 0
          Top = 340
          Width = 647
          Height = 169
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
                Format = '#,###.00'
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
              DataBinding.FieldName = 'fn_cd'
              HeaderAlignmentHorz = taCenter
              Width = 54
            end
            object tv_fn_desthi1: TcxGridDBColumn
              DataBinding.FieldName = 'fn_desthi'
              HeaderAlignmentHorz = taCenter
              Width = 428
            end
            object tv_fn_amt_total1: TcxGridDBColumn
              DataBinding.FieldName = 'fn_amt_total'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 83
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
              Caption = #3618#3629#3604#3648#3591#3636#3609#3626#3640#3607#3608#3636
              DataBinding.FieldName = 'total_pay'
              HeaderAlignmentHorz = taCenter
              Width = 96
            end
            object tv_fn_pay_amt_total1: TcxGridDBColumn
              Caption = #3626#3656#3623#3609#3621#3604
              DataBinding.FieldName = 'fn_pay_amt_total'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 104
            end
            object tv_fn_paid_total1: TcxGridDBColumn
              DataBinding.FieldName = 'fn_paid_total'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 87
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
        object cxSplitter3: TcxSplitter
          Left = 0
          Top = 332
          Width = 647
          Height = 8
          HotZoneClassName = 'TcxXPTaskBarStyle'
          AlignSplitter = salBottom
          Control = g_sumkeep
        end
        object g_main: TcxGrid
          Left = 0
          Top = 19
          Width = 647
          Height = 313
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
                FieldName = 'fn_amt_pay'
                Column = tv_fn_amt
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
                FieldName = 'fn_disc_amt_pay'
                Column = tv_fn_disc_amt
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText
                FieldName = 'fn_servchr_amt_pay'
                Column = tv_fn_servchr_amt
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText
                FieldName = 'fn_amt'
                Column = tv_fn_amt
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems4GetText
                FieldName = 'fn_paid'
                Column = tv_fn_paid
              end
              item
                Format = #3619#3623#3617' :'
                Kind = skCount
                Column = tv_pb_now
              end
              item
                Format = '#,##0.00'
                Kind = skSum
                OnGetText = g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems6GetText
                FieldName = 'fn_balanced'
                Column = tv_fn_belanced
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
              Visible = False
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
              DataBinding.FieldName = 'fn_desthi'
              HeaderAlignmentHorz = taCenter
              Width = 193
            end
            object tv_pb_now: TcxGridDBColumn
              Caption = #3623#3633#3609#3607#3637#3656
              DataBinding.FieldName = 'fn_trn_date'
              HeaderAlignmentHorz = taCenter
            end
            object tv_fn_amt: TcxGridDBColumn
              Caption = #3618#3629#3604#3648#3591#3636#3609
              DataBinding.FieldName = 'fn_amt_pay'
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tv_fn_servchr_amt: TcxGridDBColumn
              Caption = #3588#3656#3634#3610#3619#3636#3585#3634#3619
              DataBinding.FieldName = 'fn_servchr_amt_pay'
              HeaderAlignmentHorz = taCenter
              Width = 74
            end
            object tv_fn_servchr_type: TcxGridDBColumn
              DataBinding.FieldName = 'fn_servchr_type'
              Visible = False
              Width = 20
              IsCaptionAssigned = True
            end
            object tv_fn_disc_amt: TcxGridDBColumn
              Caption = #3626#3656#3623#3609#3621#3604
              DataBinding.FieldName = 'fn_disc_amt_pay'
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
            object tv_fn_disc_type: TcxGridDBColumn
              DataBinding.FieldName = 'fn_disc_type'
              Visible = False
              Width = 20
              IsCaptionAssigned = True
            end
            object tv_fn_paid: TcxGridDBColumn
              Caption = #3618#3629#3604#3594#3635#3619#3632#3649#3621#3657#3623
              DataBinding.FieldName = 'fn_paid'
              HeaderAlignmentHorz = taCenter
              Width = 72
            end
            object tv_fn_belanced: TcxGridDBColumn
              Caption = #3618#3629#3604#3626#3640#3607#3608#3636
              DataBinding.FieldName = 'fn_balanced'
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
            object tv_pb_dep_des: TcxGridDBColumn
              Caption = #3649#3612#3609#3585
              DataBinding.FieldName = 'pb_dep_des'
              HeaderAlignmentHorz = taCenter
              Width = 258
            end
            object tv_dr_des: TcxGridDBColumn
              Caption = #3649#3614#3607#3618#3660
              DataBinding.FieldName = 'dr_des'
              HeaderAlignmentHorz = taCenter
              Width = 150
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
          Width = 647
          Height = 19
          Align = alTop
          TabOrder = 3
          Visible = False
          Properties.ActivePage = cxTabSheet1
          Properties.CustomButtons.Buttons = <>
          Properties.HideTabs = True
          LookAndFeel.Kind = lfOffice11
          ClientRectRight = 0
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
        Width = 906
        Height = 50
        Align = alTop
        TabOrder = 0
        Properties.ActivePage = p_nevigator
        Properties.CustomButtons.Buttons = <>
        Properties.HideTabs = True
        Properties.Style = 8
        ClientRectBottom = 50
        ClientRectRight = 906
        ClientRectTop = 0
        object p_nevigator: TcxTabSheet
          Caption = 'p_nevigator'
          ImageIndex = 0
          object Shape7: TShape
            Left = 527
            Top = 6
            Width = 69
            Height = 22
            Brush.Color = 16765348
            Shape = stRoundRect
          end
          object Shape6: TShape
            Left = 366
            Top = 6
            Width = 55
            Height = 22
            Brush.Color = 15323601
            Shape = stRoundRect
          end
          object Shape5: TShape
            Left = 446
            Top = 6
            Width = 44
            Height = 22
            Brush.Color = 8421631
            Shape = stRoundRect
          end
          object Shape4: TShape
            Left = 282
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
            Visible = False
          end
          object Shape2: TShape
            Left = 12
            Top = 6
            Width = 68
            Height = 22
            Brush.Color = 16767411
            Shape = stRoundRect
          end
          object Shape1: TShape
            Left = 92
            Top = 6
            Width = 178
            Height = 22
            Brush.Color = 16444124
            Shape = stRoundRect
          end
          object Label5: TLabel
            Left = 35
            Top = 7
            Width = 19
            Height = 13
            Caption = #3619#3627#3633#3626
            Transparent = True
          end
          object Label18: TLabel
            Left = 148
            Top = 7
            Width = 43
            Height = 13
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            Transparent = True
          end
          object Label20: TLabel
            Left = 287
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
            Visible = False
          end
          object Label14: TLabel
            Left = 451
            Top = 7
            Width = 33
            Height = 13
            Caption = #3626#3656#3623#3609#3621#3604
            Transparent = True
          end
          object Label21: TLabel
            Left = 371
            Top = 7
            Width = 43
            Height = 13
            Caption = #3588#3656#3634#3610#3619#3636#3585#3634#3619
            Transparent = True
          end
          object Label26: TLabel
            Left = 549
            Top = 6
            Width = 19
            Height = 13
            Caption = #3619#3623#3617
            Transparent = True
          end
          object e_fn_des: TcxTextEdit
            Left = 86
            Top = 20
            Enabled = False
            ParentColor = True
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 9
            Width = 189
          end
          object b_add: TcxButton
            Left = 606
            Top = 21
            Width = 59
            Height = 23
            Action = at_add
            LookAndFeel.Kind = lfOffice11
            LookAndFeel.NativeStyle = False
            TabOrder = 8
          end
          object b_del: TcxButton
            Left = 606
            Top = 44
            Width = 40
            Height = 23
            Action = at_del
            LookAndFeel.Kind = lfOffice11
            LookAndFeel.NativeStyle = False
            TabOrder = 10
            Visible = False
          end
          object b_edit: TcxButton
            Left = 560
            Top = 45
            Width = 40
            Height = 23
            Action = at_edit
            LookAndFeel.Kind = lfOffice11
            LookAndFeel.NativeStyle = False
            TabOrder = 11
            Visible = False
          end
          object b_save: TcxButton
            Left = 730
            Top = 21
            Width = 57
            Height = 23
            Action = at_save
            LookAndFeel.Kind = lfOffice11
            LookAndFeel.NativeStyle = False
            TabOrder = 7
          end
          object e_discount_type: TcxComboBox
            Tag = 1
            Left = 489
            Top = 20
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              '%'
              #3647)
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
            Left = 440
            Top = 20
            HelpType = htKeyword
            HelpKeyword = ' '
            Properties.DisplayFormat = '0.00'
            Style.Color = 8421631
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 5
            OnExit = e_amtExit
            OnKeyDown = e_amtKeyDown
            Width = 52
          end
          object e_charge: TcxCurrencyEdit
            Tag = 1
            Left = 358
            Top = 20
            Properties.DisplayFormat = '0.00'
            Style.Color = 15323601
            StyleDisabled.Color = 16444124
            StyleDisabled.TextColor = clBlack
            TabOrder = 3
            OnExit = e_amtExit
            OnKeyDown = e_amtKeyDown
            Width = 52
          end
          object e_charge_type: TcxComboBox
            Tag = 1
            Left = 407
            Top = 20
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              '%'
              #3647)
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
            Left = 277
            Top = 20
            Properties.Alignment.Horz = taRightJustify
            Properties.DisplayFormat = '0.00'
            Properties.Nullable = False
            Properties.Nullstring = '0.00 '#3610#3634#3607
            Style.Color = 16765348
            StyleDisabled.Color = 14540287
            StyleDisabled.TextColor = clBlack
            TabOrder = 2
            OnExit = e_amtExit
            OnKeyDown = e_amtKeyDown
            Width = 80
          end
          object e_amt_total: TcxCurrencyEdit
            Left = 522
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
            TabOrder = 0
            Visible = False
            Width = 74
          end
          object b_cancel: TcxButton
            Left = 667
            Top = 21
            Width = 61
            Height = 23
            Action = at_cancel
            LookAndFeel.Kind = lfOffice11
            LookAndFeel.NativeStyle = False
            TabOrder = 13
          end
          object hbe_code: THisButtonEdit
            Tag = 1
            Left = 7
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
        end
      end
      object p_total: TPanel
        Left = 655
        Top = 50
        Width = 251
        Height = 509
        Align = alRight
        TabOrder = 1
        DesignSize = (
          251
          509)
        object Bevel5: TBevel
          Left = 6
          Top = 188
          Width = 239
          Height = 53
          Anchors = [akLeft, akTop, akRight]
        end
        object Bevel3: TBevel
          Left = 6
          Top = 115
          Width = 239
          Height = 66
          Anchors = [akLeft, akTop, akRight]
        end
        object Bevel2: TBevel
          Left = 6
          Top = 4
          Width = 239
          Height = 104
          Anchors = [akLeft, akTop, akRight]
        end
        object Label4: TLabel
          Left = 94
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
          Left = 84
          Top = 32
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
          Left = 89
          Top = 14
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
        object Label3: TLabel
          Left = 91
          Top = 121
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
        object Label6: TLabel
          Left = 64
          Top = 141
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
        object Label7: TLabel
          Left = 54
          Top = 158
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
        object Label10: TLabel
          Left = 10
          Top = 191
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
        object ledp_pay: TRzLEDDisplay
          Left = 9
          Top = 206
          Width = 233
          Height = 29
          Anchors = [akLeft, akTop, akRight]
          Alignment = taRightJustify
          SegOnColor = 53760
          SegOffColor = 9216
        end
        object Label1: TLabel
          Left = 64
          Top = 67
          Width = 69
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3618#3629#3604#3594#3635#3619#3632#3649#3621#3657#3623' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 88
          Top = 84
          Width = 45
          Height = 13
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Caption = #3618#3629#3604#3626#3640#3607#3608#3636' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object e_deposit: TcxCurrencyEdit
          Left = 135
          Top = 119
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '#,##0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 11195903
          StyleDisabled.TextColor = clBlack
          TabOrder = 0
          Width = 107
        end
        object e_deposit_paid: TcxCurrencyEdit
          Left = 135
          Top = 137
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '#,##0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 9554175
          StyleDisabled.TextColor = clBlack
          TabOrder = 1
          Width = 107
        end
        object e_deposit_remain: TcxCurrencyEdit
          Left = 135
          Top = 155
          Anchors = [akLeft, akTop, akRight]
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '#,##0.00'
          Properties.Nullable = False
          Properties.Nullstring = '0.00'
          StyleDisabled.Color = 7978239
          StyleDisabled.TextColor = clBlack
          TabOrder = 2
          Width = 107
        end
        object b_group: TcxButton
          Left = 48
          Top = 258
          Width = 100
          Height = 23
          Action = at_saveall
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          TabOrder = 3
        end
        object cxButton2: TcxButton
          Left = 36
          Top = 308
          Width = 87
          Height = 23
          Action = at_report
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          TabOrder = 4
          Visible = False
        end
        object b_split_order: TcxButton
          Left = 149
          Top = 258
          Width = 87
          Height = 23
          Action = at_split_order
          Caption = #3648#3585#3655#3610#3648#3591#3636#3609'(F3)'
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          TabOrder = 5
        end
        object b_exit: TcxButton
          Left = 149
          Top = 282
          Width = 87
          Height = 22
          Caption = #3611#3636#3604
          LookAndFeel.Kind = lfOffice11
          ModalResult = 1
          TabOrder = 6
        end
        object Memo1: TMemo
          Left = 17
          Top = 323
          Width = 199
          Height = 150
          Lines.Strings = (
            'Memo1')
          TabOrder = 7
          Visible = False
        end
        object cxButton1: TcxButton
          Left = 48
          Top = 282
          Width = 100
          Height = 23
          Action = at_content
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = False
          TabOrder = 8
        end
        object e_total: TcxTextEdit
          Left = 134
          Top = 10
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 12303359
          Style.TextColor = clBlack
          TabOrder = 9
          Text = 'e_total'
          Height = 21
          Width = 108
        end
        object e_total_charge: TcxTextEdit
          Left = 134
          Top = 28
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 13290239
          Style.TextColor = clBlack
          TabOrder = 10
          Text = 'e_total_charge'
          Height = 21
          Width = 108
        end
        object e_total_discount: TcxTextEdit
          Left = 134
          Top = 46
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 14145535
          TabOrder = 11
          Text = 'e_total_discount'
          Height = 21
          Width = 108
        end
        object e_total_paid: TcxTextEdit
          Left = 134
          Top = 64
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 15263999
          TabOrder = 12
          Text = 'e_total_paid'
          Height = 21
          Width = 108
        end
        object e_total_amt: TcxTextEdit
          Left = 134
          Top = 82
          TabStop = False
          Anchors = [akLeft, akTop, akRight]
          AutoSize = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.ReadOnly = True
          Style.Color = 15921919
          TabOrder = 13
          Text = 'e_total_amt'
          Height = 21
          Width = 108
        end
      end
      object cxSplitter1: TcxSplitter
        Left = 647
        Top = 50
        Width = 8
        Height = 509
        HotZoneClassName = 'TcxXPTaskBarStyle'
        AlignSplitter = salRight
        Control = p_total
      end
    end
    object ts_paid: TcxTabSheet
      Caption = #3619#3623#3617#3651#3610#3618#3634
      ImageIndex = 1
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxSplitter2: TcxSplitter
        Left = 692
        Top = 0
        Width = 8
        Height = 559
        HotZoneClassName = 'TcxXPTaskBarStyle'
        AlignSplitter = salRight
        Control = Panel1
      end
      object Panel1: TPanel
        Left = 700
        Top = 0
        Width = 206
        Height = 559
        Align = alRight
        TabOrder = 1
        DesignSize = (
          206
          559)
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
    Width = 906
    Height = 56
    Align = alTop
    TabOrder = 1
    Properties.ActivePage = p_general
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    Properties.Style = 8
    ClientRectBottom = 56
    ClientRectRight = 906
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
        Top = 8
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
        Left = 297
        Top = 31
        Width = 25
        Height = 13
        Alignment = taRightJustify
        Caption = #3626#3636#3607#3608#3636#3660' :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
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
      object Label41: TLabel
        Left = 176
        Top = 31
        Width = 21
        Height = 13
        Alignment = taRightJustify
        Caption = 'AN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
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
      object e_an: TcxTextEdit
        Left = 200
        Top = 27
        Enabled = False
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Width = 77
      end
      object e_rigth: TcxTextEdit
        Left = 324
        Top = 28
        Enabled = False
        ParentFont = False
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Width = 281
      end
    end
  end
  object cds_finkeep: TClientDataSet
    Aggregates = <>
    Params = <>
    AfterPost = cds_finkeepAfterPost
    AfterScroll = cds_finkeepAfterScroll
    Left = 69
    Top = 163
    object cds_finkeepop_hn: TStringField
      FieldName = 'op_hn'
    end
    object cds_finkeepfn_trn_date: TDateField
      FieldName = 'fn_trn_date'
    end
    object cds_finkeepfn_trn_time: TTimeField
      FieldName = 'fn_trn_time'
    end
    object cds_finkeepip_an: TStringField
      FieldName = 'ip_an'
    end
    object cds_finkeepfn_cd: TStringField
      FieldName = 'fn_cd'
    end
    object cds_finkeepfn_desthi: TStringField
      FieldName = 'fn_desthi'
      Size = 70
    end
    object cds_finkeepfn_amt: TCurrencyField
      FieldName = 'fn_amt_pay'
      DisplayFormat = '#,##0.00'
      EditFormat = '#,##0.00'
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
    object cds_finkeeppb_dep_des: TStringField
      FieldName = 'pb_dep_des'
      Size = 70
    end
    object cds_finkeeppb_dep_cd: TStringField
      FieldName = 'pb_dep_cd'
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
    object cds_finkeepdf_des: TStringField
      FieldName = 'df_des'
      Size = 70
    end
    object cds_finkeepfn_paid: TCurrencyField
      FieldName = 'fn_paid'
      DisplayFormat = '#,##0.00'
    end
    object cds_finkeepfn_balanced: TCurrencyField
      FieldName = 'fn_balanced'
      DisplayFormat = '#,##0.00'
    end
    object cds_finkeeppb_now: TDateTimeField
      FieldName = 'pb_now'
    end
    object cds_finkeeprecno: TFloatField
      FieldName = 'recno'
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
      OnExecute = at_editExecute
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
    Left = 68
    Top = 332
    object cds_fnsumkeepip_an: TStringField
      FieldName = 'ip_an'
    end
    object cds_fnsumkeepop_hn: TStringField
      FieldName = 'op_hn'
    end
    object cds_fnsumkeepfn_cd: TStringField
      DisplayLabel = #3619#3627#3633#3626
      FieldName = 'fn_cd'
    end
    object cds_fnsumkeepfn_desthi: TStringField
      DisplayLabel = #3588#3635#3629#3608#3636#3610#3634#3618
      FieldName = 'fn_desthi'
      Size = 70
    end
    object cds_fnsumkeeptotal_pay: TCurrencyField
      DisplayLabel = #3618#3629#3604#3648#3591#3636#3609#3607#3637#3656#3605#3657#3629#3591#3594#3635#3619#3632
      FieldName = 'total_pay'
      DisplayFormat = '#,##0.00'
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
    Left = 154
    Top = 397
  end
  object cds_arrear: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 225
    Top = 162
  end
  object cds_paid: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 310
    Top = 158
  end
  object cds_paids: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 268
    Top = 332
  end
  object DataSource1: TDataSource
    DataSet = cds_paids
    Left = 347
    Top = 332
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
    Left = 240
    Top = 248
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A00540046004E004900500044004B0065006500700046007200
      6D0001002B0E190E490E320E080E2D0E230E320E220E010E320E230E400E010E
      470E1A0E400E070E340E190E2800010E320E230E400E070E340E190E430E190E
      290001002800490050004400290020004C00690073007400730020006F006600
      20005000610079006D0065006E00740001000D000A00610074005F0061006400
      64000100400E1E0E340E480E210E280046003500290001004100640064000100
      0D000A00610074005F00630061006E00630065006C000100220E010E400E250E
      340E010E28004600370029000100430061006E00630065006C0001000D000A00
      610074005F00640065006C000100250E1A0E0100440065006C00650074006500
      01000D000A00610074005F0065006400690074000100410E010E490E440E020E
      0100450064006900740001000D000A00610074005F007200650070006F007200
      740001002D0E2D0E010E400E2D0E010E2A0E320E230E01004900730073007500
      650064002000460049004E00200044006F00630001000D000A00610074005F00
      730061007600650001001A0E310E190E170E360E010E28004600380029000100
      530061007600650001000D000A00610074005F00730061007600650061006C00
      6C000100230E270E210E150E320E210E230E2B0E310E2A0E2800460039002900
      01004900730073007500650064002000460049004E00200044006F0063000100
      0D000A00610074005F00730070006C00690074005F006F007200640065007200
      0100410E220E010E2A0E340E170E180E340E4C0E280046003300290001005400
      6F00740061006C0001000D000A0062005F00650078006900740001001B0E340E
      140E010043006C006F007300650001000D000A00630078004700720069006400
      4C006500760065006C0031000100010001000D000A0063007800540061006200
      5300680065006500740031000100630078005400610062005300680065006500
      74003100010001000D000A0067005F006D00610069006E004400420054006100
      62006C0065005600690065007700310043006F006C0075006D006E0031000100
      6F0070005F006100730067006E005F006400610074006500010001000D000A00
      67005F006D00610069006E00440042005400610062006C006500560069006500
      7700310043006F006C0075006D006E00320001006F0070005F00760074005F00
      6400610074006500010001000D000A0067005F006D00610069006E004C006500
      760065006C0031000100010001000D000A004C006100620065006C0031003000
      0100400E070E340E190E170E350E480E150E490E2D0E070E080E480E320E220E
      010044007500650020005000610079006D0065006E00740001000D000A004C00
      6100620065006C003100330001004C0048004E0020003A0001004C0048004E00
      20003A0001000D000A004C006100620065006C003100340001002A0E480E270E
      190E250E140E010044006900730063006F0075006E00740001000D000A004C00
      6100620065006C0031003500010048004E0020003A00010048004E0020003A00
      01000D000A004C006100620065006C003100360001000A0E370E480E2D0E2D00
      190E320E210E2A0E010E380E250E20003A0001004E0061006D00650020003A00
      01000D000A004C006100620065006C00310038000100040E330E2D0E180E340E
      1A0E320E220E01004400650073006300720069007000740069006F006E000100
      0D000A004C006100620065006C00310039000100400E250E020E170E350E480E
      2D0E490E320E070E2D0E340E070E010052006500660020004E006F0001000D00
      0A004C006100620065006C00320030000100080E330E190E270E190E400E070E
      340E190E010041006D00740020006F00660020005000610079006D0065006E00
      740001000D000A004C006100620065006C00320031000100040E480E320E1A0E
      230E340E010E320E230E01005300650072007600690063006500200046006500
      650001000D000A004C006100620065006C003200320001002A0E340E170E180E
      340E4C0E20003A00010045006C00690067006900620069006C00690074007900
      20003A0001000D000A004C006100620065006C00320033000100040E480E320E
      1A0E230E340E010E320E230E20003A0001005300650072007600690063006500
      200046006500650020003A0001000D000A004C006100620065006C0032003400
      0100220E2D0E140E400E070E340E190E20003A00010054006F00740061006C00
      20005000610079006D0065006E00740020003A0001000D000A004C0061006200
      65006C00320036000100230E270E210E010054006F00740061006C0001000D00
      0A004C006100620065006C003200370001002A0E480E270E190E250E140E230E
      270E210E20003A00010054006F00740061006C00200044006900730063006F00
      75006E00740020003A0001000D000A004C006100620065006C00320038000100
      220E2D0E140E400E070E340E190E230E270E210E20003A00010054006F007400
      61006C0020005000610079006D0065006E00740020003A0001000D000A004C00
      6100620065006C00320039000100040E480E320E1A0E230E340E010E320E230E
      230E270E210E20003A0001005300650072007600690063006500200046006500
      650020003A0001000D000A004C006100620065006C0033000100400E070E340E
      190E1D0E320E010E20003A0001004400650070006F0073006900740020003A00
      01000D000A004C006100620065006C00330030000100220E2D0E140E400E070E
      340E190E230E270E210E20003A00010054006F00740061006C00200050006100
      79006D0065006E00740020003A0001000D000A004C006100620065006C003300
      31000100400E070E340E190E1D0E320E010E20003A00010054006F0074006100
      6C0020004400650070006F0073006900740020003A0001000D000A004C006100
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
      54006F00740061006C0020005000610079006D0065006E00740001000D000A00
      4C006100620065006C0033003700010030002E0030003000010001000D000A00
      4C006100620065006C00330038000100220E2D0E140E170E310E490E070E2A0E
      340E490E190E20003A0001004700720061006E006400200054006F0074006100
      6C0020005000610079006D0065006E00740020003A0001000D000A004C006100
      620065006C00330039000100220E2D0E140E170E350E480E0A0E330E230E300E
      410E250E490E270E20003A00010054006F00740061006C002000500061006900
      640020005000610079006D0065006E00740020003A0001000D000A004C006100
      620065006C00340001002A0E480E270E190E250E140E20003A00010044006900
      730063006F0075006E00740020003A0001000D000A004C006100620065006C00
      340030000100040E490E320E070E080E480E320E220E010055006E0070006100
      6900640020005000610079006D0065006E00740001000D000A004C0061006200
      65006C0034003100010041004E0020003A00010041004E0020003A0001000D00
      0A004C006100620065006C0035000100230E2B0E310E2A0E010043006F006400
      650001000D000A004C006100620065006C0036000100400E070E340E190E1D0E
      320E010E430E0A0E490E440E1B0E20003A000100550073006500640020004400
      650070006F0073006900740020003A0001000D000A004C006100620065006C00
      37000100400E070E340E190E1D0E320E010E040E070E400E2B0E250E370E2D0E
      20003A000100520065006D00610069006E0020004400650070006F0073006900
      740020003A0001000D000A006C006500640070005F0070006100790001000100
      01000D000A0070005F00670065006E006500720061006C00010070005F006700
      65006E006500720061006C00010001000D000A0070005F006E00650076006900
      6700610074006F007200010070005F006E006500760069006700610074006F00
      7200010001000D000A0070005F0074006F00740061006C000100010001000D00
      0A00500061006E0065006C0031000100010001000D000A00500061006E006500
      6C0032000100010001000D000A00740073005F0070006100690064000100230E
      270E210E430E1A0E220E320E0100430061006C00630075006C00610074006500
      200041006C006C00200050004E0020005000610079006D0065006E0074000100
      0D000A00740073005F007000610079000100400E010E470E1A0E400E070E340E
      190E01005000610079006D0065006E007400200043006F006C006C0065006300
      740069006F006E0001000D000A00740076005F0066006E005F00620065006C00
      61006E006300650064000100220E2D0E140E2A0E380E170E180E340E01004E00
      6500740020005000610079006D0065006E00740001000D000A00740076005F00
      640066005F006400650073000100040E480E320E410E1E0E170E220E4C0E0100
      4400460001000D000A00740076005F00640072005F006400650073000100410E
      1E0E170E220E4C0E010044006F00630074006F00720001000D000A0074007600
      5F0066006E005F0061006D0074000100220E2D0E140E400E070E340E190E0100
      41006D006F0075006E00740020006F00660020005000610079006D0065006E00
      740001000D000A00740076005F0066006E005F0061006D0074005F0074006F00
      740061006C003100010066006E005F0061006D0074005F0074006F0074006100
      6C00010054006F00740061006C0020006F00660020005000610079006D006500
      6E00740001000D000A00740076005F0066006E005F00630064000100230E2B0E
      310E2A0E010E320E230E400E070E340E190E0100460049004E00200043006F00
      6400650001000D000A00740076005F0066006E005F006300640031000100230E
      2B0E310E2A0E010043006F006400650001000D000A00740076005F0066006E00
      5F006400650073007400680069000100040E330E2D0E180E340E1A0E320E220E
      01004400650073006300720069007000740069006F006E0001000D000A007400
      76005F0066006E005F0064006500730074006800690031000100040E330E2D0E
      180E340E1A0E320E220E01004400650073006300720069007000740069006F00
      6E0001000D000A00740076005F0066006E005F0064006900730063005F006100
      6D00740001002A0E480E270E190E250E140E010044006900730063006F007500
      6E00740001000D000A00740076005F0066006E005F0064006900730063005F00
      74006F00740061006C003100010066006E005F0064006900730063005F007400
      6F00740061006C00010054006F00740061006C00200044006900730063006F00
      75006E00740001000D000A00740076005F0066006E005F006400690073006300
      5F0074007900700065000100010001000D000A00740076005F0066006E005F00
      70006100690064000100220E2D0E140E0A0E330E230E300E410E250E490E270E
      0100500061006900640020005000610079006D0065006E00740001000D000A00
      740076005F0066006E005F0070006100690064005F0074006F00740061006C00
      3100010066006E005F0070006100690064005F0074006F00740061006C000100
      01000D000A00740076005F0066006E005F007000610079005F0061006D007400
      5F0074006F00740061006C00310001002A0E480E270E190E250E140E01004400
      6900730063006F0075006E00740001000D000A00740076005F0066006E005F00
      73006500720076006300680072005F0061006D0074000100040E480E320E1A0E
      230E340E010E320E230E01005300650072007600690063006500200046006500
      650001000D000A00740076005F0066006E005F00730065007200760063006800
      72005F0074006F00740061006C0031000100040E480E320E1A0E230E340E010E
      320E230E01005300650072007600690063006500200046006500650001000D00
      0A00740076005F0066006E005F0073006500720076006300680072005F007400
      7900700065000100010001000D000A00740076005F006F0070005F0061007300
      67006E005F006E006F000100400E250E020E170E350E480E430E1A0E220E320E
      010050004E0020004E006F0001000D000A00740076005F006F0070005F007600
      74005F006E006F000100400E250E020E170E350E480E430E1A0E220E320E0100
      50004E0020004E006F0001000D000A00740076005F00700062005F0064006500
      70005F006400650073000100410E1C0E190E010E010044006500700061007200
      74006D0065006E00740001000D000A00740076005F00700062005F006E006F00
      77000100270E310E190E170E350E480E0100440061007400650001000D000A00
      740076005F007200650063006E006F000100400E250E020E170E350E480E400E
      2D0E010E2A0E320E230E010044006F00630020004E006F0001000D000A007400
      76005F0074006F00740061006C005F0070006100790031000100220E2D0E140E
      400E070E340E190E2A0E380E170E180E340E0100440075006500200050006100
      79006D0065006E00740001000D000A00610074005F0063006F006E0074006500
      6E00740001002A0E230E380E1B0E230E320E220E010E320E230E280046003500
      29000100440065007400610069006C0001000D000A004C006100620065006C00
      31000100220E2D0E140E0A0E330E230E300E410E250E490E270E20003A000100
      01000D000A004C006100620065006C0032000100220E2D0E140E2A0E380E170E
      180E340E20003A00010001000D000A0073007400480069006E00740073005F00
      55006E00690063006F00640065000D000A00540046004E004900500044004B00
      650065007000460072006D000100010001000D000A00700063005F0066006900
      6E0063006F006E00740072006F006C000100010001000D000A00740073005F00
      7000610079000100010001000D000A00500061006E0065006C00320001000100
      01000D000A0067005F00730075006D006B006500650070000100010001000D00
      0A0063007800530070006C006900740074006500720033000100010001000D00
      0A0067005F006D00610069006E000100010001000D000A006300780050006100
      6700650043006F006E00740072006F006C0031000100010001000D000A006300
      78005400610062005300680065006500740031000100010001000D000A004C00
      6100620065006C00340030000100010001000D000A0063007800500061006700
      650043006F006E00740072006F006C0032000100010001000D000A0070005F00
      6E006500760069006700610074006F0072000100010001000D000A0053006800
      61007000650037000100010001000D000A005300680061007000650036000100
      010001000D000A005300680061007000650035000100010001000D000A005300
      680061007000650034000100010001000D000A00530068006100700065003300
      0100010001000D000A005300680061007000650032000100010001000D000A00
      5300680061007000650031000100010001000D000A004C006100620065006C00
      35000100010001000D000A004C006100620065006C0031003800010001000100
      0D000A004C006100620065006C00320030000100010001000D000A004C006100
      620065006C00310039000100010001000D000A004C006100620065006C003100
      34000100010001000D000A004C006100620065006C0032003100010001000100
      0D000A004C006100620065006C00320036000100010001000D000A0065005F00
      66006E005F006400650073000100010001000D000A0065005F00640069007300
      63006F0075006E0074005F0074007900700065000100010001000D000A006500
      5F0064006900730063006F0075006E0074000100010001000D000A0065005F00
      6300680061007200670065000100010001000D000A0065005F00630068006100
      7200670065005F0074007900700065000100010001000D000A0065005F006100
      6D0074000100010001000D000A0065005F0061006D0074005F0074006F007400
      61006C000100010001000D000A0065005F007200650066006600650072006500
      6E0074000100010001000D000A0070005F0074006F00740061006C0001000100
      01000D000A0042006500760065006C0035000100010001000D000A0042006500
      760065006C0033000100010001000D000A0042006500760065006C0032000100
      010001000D000A004C006100620065006C0034000100010001000D000A004C00
      6100620065006C00320033000100010001000D000A004C006100620065006C00
      320034000100010001000D000A004C006100620065006C003300010001000100
      0D000A004C006100620065006C0036000100010001000D000A004C0061006200
      65006C0037000100010001000D000A004C006100620065006C00310030000100
      010001000D000A006C006500640070005F007000610079000100010001000D00
      0A0065005F006400650070006F007300690074000100010001000D000A006500
      5F006400650070006F007300690074005F007000610069006400010001000100
      0D000A0065005F006400650070006F007300690074005F00720065006D006100
      69006E000100010001000D000A0062005F006500780069007400010001000100
      0D000A004D0065006D006F0031000100010001000D000A006300780053007000
      6C006900740074006500720031000100010001000D000A00740073005F007000
      6100690064000100010001000D000A0063007800530070006C00690074007400
      6500720032000100010001000D000A00500061006E0065006C00310001000100
      01000D000A0042006500760065006C0031000100010001000D000A0042006500
      760065006C0034000100010001000D000A0042006500760065006C0037000100
      010001000D000A0042006500760065006C0038000100010001000D000A004C00
      6100620065006C00320037000100010001000D000A004C006100620065006C00
      320038000100010001000D000A004C006100620065006C003200390001000100
      01000D000A004C006100620065006C00330030000100010001000D000A004C00
      6100620065006C00330031000100010001000D000A004C006100620065006C00
      330032000100010001000D000A004C006100620065006C003300330001000100
      01000D000A004C006100620065006C00330034000100010001000D000A004C00
      6100620065006C00330035000100010001000D000A004C006100620065006C00
      330036000100010001000D000A004C006100620065006C003300370001000100
      01000D000A004C006100620065006C00330038000100010001000D000A004C00
      6100620065006C00330039000100010001000D000A0063007800430075007200
      720065006E0063007900450064006900740031000100010001000D000A006300
      7800430075007200720065006E00630079004500640069007400320001000100
      01000D000A0063007800430075007200720065006E0063007900450064006900
      740033000100010001000D000A0063007800430075007200720065006E006300
      7900450064006900740034000100010001000D000A0063007800430075007200
      720065006E0063007900450064006900740035000100010001000D000A006300
      7800430075007200720065006E00630079004500640069007400360001000100
      01000D000A0063007800430075007200720065006E0063007900450064006900
      740037000100010001000D000A0063007800430075007200720065006E006300
      7900450064006900740038000100010001000D000A0063007800430075007200
      720065006E0063007900450064006900740039000100010001000D000A006300
      7800500061006700650043006F006E00740072006F006C003300010001000100
      0D000A0070005F00670065006E006500720061006C000100010001000D000A00
      4C006100620065006C00310035000100010001000D000A004C00610062006500
      6C00310036000100010001000D000A004C006100620065006C00320032000100
      010001000D000A004C006100620065006C00310033000100010001000D000A00
      4C006100620065006C00340031000100010001000D000A0065005F0068006E00
      0100010001000D000A0065005F006E0061006D0065000100010001000D000A00
      65005F006C006F00630061006C005F0068006E000100010001000D000A006500
      5F0061006E000100010001000D000A00610074005F0061006400640001000100
      01000D000A00610074005F0065006400690074000100010001000D000A006100
      74005F00640065006C000100010001000D000A00610074005F00730061007600
      65000100010001000D000A00610074005F00630061006E00630065006C000100
      010001000D000A00610074005F00730061007600650061006C006C0001000100
      01000D000A00610074005F007200650070006F00720074000100010001000D00
      0A00610074005F00730070006C00690074005F006F0072006400650072000100
      010001000D000A006800620065005F0063006F00640065000100010001000D00
      0A00610074005F0063006F006E00740065006E0074000100010001000D000A00
      65005F00720069006700740068000100010001000D000A004C00610062006500
      6C0031000100010001000D000A004C006100620065006C003200010001000100
      0D000A0065005F0074006F00740061006C000100010001000D000A0065005F00
      74006F00740061006C005F006300680061007200670065000100010001000D00
      0A0065005F0074006F00740061006C005F0064006900730063006F0075006E00
      74000100010001000D000A0065005F0074006F00740061006C005F0070006100
      690064000100010001000D000A0065005F0074006F00740061006C005F006100
      6D0074000100010001000D000A007300740044006900730070006C0061007900
      4C006100620065006C0073005F0055006E00690063006F00640065000D000A00
      6300640073005F00660069006E006B0065006500700066006E005F0063006400
      010066006E005F0063006400010001000D000A006300640073005F0066006900
      6E006B0065006500700066006E005F0064006500730074006800690001006600
      6E005F00640065007300740068006900010001000D000A006300640073005F00
      660069006E006B00650065007000700062005F006E006F007700010070006200
      5F006E006F007700010001000D000A006300640073005F00660069006E006B00
      65006500700066006E005F0061006D007400010066006E005F0061006D007400
      5F00700061007900010001000D000A006300640073005F00660069006E006B00
      65006500700066006E005F0064006900730063005F0061006D00740001006600
      6E005F0064006900730063005F0061006D0074005F0070006100790001000100
      0D000A006300640073005F00660069006E006B0065006500700066006E005F00
      73006500720076006300680072005F0061006D007400010066006E005F007300
      6500720076006300680072005F0061006D0074005F0070006100790001000100
      0D000A006300640073005F00660069006E006B00650065007000700062005F00
      6400650070005F006400650073000100700062005F006400650070005F006400
      65007300010001000D000A006300640073005F00660069006E006B0065006500
      7000700062005F006400650070005F00630064000100700062005F0064006500
      70005F0063006400010001000D000A006300640073005F00660069006E006B00
      650065007000640072005F00630064000100640072005F006300640001000100
      0D000A006300640073005F00660069006E006B00650065007000640072005F00
      6400650073000100640072005F00640065007300010001000D000A0063006400
      73005F00660069006E006B00650065007000640066005F006300640001006400
      66005F0063006400010001000D000A006300640073005F00660069006E006B00
      650065007000640066005F006400650073000100640066005F00640065007300
      010001000D000A006300640073005F00660069006E006B006500650070006600
      6E005F007000610069006400010066006E005F00700061006900640001000100
      0D000A006300640073005F00660069006E006B00650065007000690070005F00
      61006E000100690070005F0061006E00010001000D000A006300640073005F00
      66006E00730075006D006B0065006500700066006E005F00630064000100230E
      2B0E310E2A0E010001000D000A006300640073005F0066006E00730075006D00
      6B0065006500700066006E005F006400650073007400680069000100040E330E
      2D0E180E340E1A0E320E220E010001000D000A006300640073005F0066006E00
      730075006D006B0065006500700074006F00740061006C005F00700061007900
      0100220E2D0E140E400E070E340E190E170E350E480E150E490E2D0E070E0A0E
      330E230E300E010001000D000A006300640073005F00660069006E006B006500
      650070006F0070005F0068006E0001006F0070005F0068006E00010001000D00
      0A006300640073005F0066006E00730075006D006B0065006500700069007000
      5F0061006E000100690070005F0061006E00010001000D000A00630064007300
      5F0066006E00730075006D006B006500650070006F0070005F0068006E000100
      6F0070005F0068006E00010001000D000A006300640073005F00660069006E00
      6B0065006500700066006E005F00620061006C0061006E006300650064000100
      66006E005F00620061006C0061006E00630065006400010001000D000A006300
      640073005F00660069006E006B0065006500700066006E005F00740072006E00
      5F006400610074006500010066006E005F00740072006E005F00640061007400
      6500010001000D000A006300640073005F00660069006E006B00650065007000
      66006E005F00740072006E005F00740069006D006500010066006E005F007400
      72006E005F00740069006D006500010001000D000A006300640073005F006600
      69006E006B006500650070007200650063006E006F0001007200650063006E00
      6F00010001000D000A007300740046006F006E00740073005F0055006E006900
      63006F00640065000D000A00540046004E004900500044004B00650065007000
      460072006D0001004D0053002000530061006E00730020005300650072006900
      660001004D0053002000530061006E0073002000530065007200690066000100
      0D000A004C006100620065006C00340001004D0053002000530061006E007300
      20005300650072006900660001005400610068006F006D00610001000D000A00
      4C006100620065006C003200330001004D0053002000530061006E0073002000
      5300650072006900660001005400610068006F006D00610001000D000A004C00
      6100620065006C003200340001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D00610001000D000A004C006100
      620065006C00330001004D0053002000530061006E0073002000530065007200
      6900660001005400610068006F006D00610001000D000A004C00610062006500
      6C00360001004D0053002000530061006E007300200053006500720069006600
      01005400610068006F006D00610001000D000A004C006100620065006C003700
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D00610001000D000A004C006100620065006C00310030000100
      4D0053002000530061006E007300200053006500720069006600010054006100
      68006F006D00610001000D000A004C006100620065006C003200370001004D00
      53002000530061006E0073002000530065007200690066000100540061006800
      6F006D00610001000D000A004C006100620065006C003200380001004D005300
      2000530061006E00730020005300650072006900660001005400610068006F00
      6D00610001000D000A004C006100620065006C003200390001004D0053002000
      530061006E00730020005300650072006900660001005400610068006F006D00
      610001000D000A004C006100620065006C003300300001004D00530020005300
      61006E00730020005300650072006900660001005400610068006F006D006100
      01000D000A004C006100620065006C003300310001004D005300200053006100
      6E00730020005300650072006900660001005400610068006F006D0061000100
      0D000A004C006100620065006C003300320001004D0053002000530061006E00
      730020005300650072006900660001005400610068006F006D00610001000D00
      0A004C006100620065006C003300330001004D0053002000530061006E007300
      20005300650072006900660001005400610068006F006D00610001000D000A00
      4C006100620065006C003300340001004D0053002000530061006E0073002000
      5300650072006900660001005400610068006F006D00610001000D000A004C00
      6100620065006C003300350001004D0053002000530061006E00730020005300
      650072006900660001005400610068006F006D00610001000D000A004C006100
      620065006C003300360001004D0053002000530061006E007300200053006500
      72006900660001005400610068006F006D00610001000D000A004C0061006200
      65006C003300370001004D0053002000530061006E0073002000530065007200
      6900660001005400610068006F006D00610001000D000A004C00610062006500
      6C003100350001004D0053002000530061006E00730020005300650072006900
      660001005400610068006F006D00610001000D000A004C006100620065006C00
      3100360001004D0053002000530061006E007300200053006500720069006600
      01005400610068006F006D00610001000D000A004C006100620065006C003200
      320001004D0053002000530061006E0073002000530065007200690066000100
      5400610068006F006D00610001000D000A004C006100620065006C0031003300
      01004D0053002000530061006E00730020005300650072006900660001005400
      610068006F006D00610001000D000A004C006100620065006C00340031000100
      4D0053002000530061006E007300200053006500720069006600010054006100
      68006F006D00610001000D000A00630078005300740079006C00650031000100
      4D0053002000530061006E007300200053006500720069006600010054006100
      68006F006D00610001000D000A00630078005300740079006C00650032000100
      4D0053002000530061006E007300200053006500720069006600010054006100
      68006F006D00610001000D000A004C006100620065006C00310001004D005300
      2000530061006E00730020005300650072006900660001005400610068006F00
      6D00610001000D000A004C006100620065006C00320001004D00530020005300
      61006E00730020005300650072006900660001005400610068006F006D006100
      01000D000A00730074004D0075006C00740069004C0069006E00650073005F00
      55006E00690063006F00640065000D000A004D0065006D006F0031002E004C00
      69006E006500730001004D0065006D006F003100010001000D000A0065005F00
      66006E005F006400650073002E00500072006F00700065007200740069006500
      73002E004C006F006F006B00750070004900740065006D007300010001000100
      0D000A0065005F0064006900730063006F0075006E0074005F00740079007000
      65002E00500072006F0070006500720074006900650073002E00490074006500
      6D007300010025002C003F0E010001000D000A0065005F006300680061007200
      670065005F0074007900700065002E00500072006F0070006500720074006900
      650073002E004900740065006D007300010025002C003F0E010001000D000A00
      65005F0068006E002E00500072006F0070006500720074006900650073002E00
      4C006F006F006B00750070004900740065006D0073000100010001000D000A00
      65005F006E0061006D0065002E00500072006F00700065007200740069006500
      73002E004C006F006F006B00750070004900740065006D007300010001000100
      0D000A0065005F006C006F00630061006C005F0068006E002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A0065005F0061006E002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A006800620065005F0063006F0064006500
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A0065005F0072006900
      6700740068002E00500072006F0070006500720074006900650073002E004C00
      6F006F006B00750070004900740065006D0073000100010001000D000A006500
      5F0074006F00740061006C002E00500072006F00700065007200740069006500
      73002E004C006F006F006B00750070004900740065006D007300010001000100
      0D000A0065005F0074006F00740061006C005F00630068006100720067006500
      2E00500072006F0070006500720074006900650073002E004C006F006F006B00
      750070004900740065006D0073000100010001000D000A0065005F0074006F00
      740061006C005F0064006900730063006F0075006E0074002E00500072006F00
      70006500720074006900650073002E004C006F006F006B007500700049007400
      65006D0073000100010001000D000A0065005F0074006F00740061006C005F00
      70006100690064002E00500072006F0070006500720074006900650073002E00
      4C006F006F006B00750070004900740065006D0073000100010001000D000A00
      65005F0074006F00740061006C005F0061006D0074002E00500072006F007000
      6500720074006900650073002E004C006F006F006B0075007000490074006500
      6D0073000100010001000D000A007300740044006C0067007300430061007000
      740069006F006E0073005F0055006E00690063006F00640065000D000A005700
      610072006E0069006E00670001005700610072006E0069006E00670001000100
      0D000A004500720072006F00720001004500720072006F007200010001000D00
      0A0049006E0066006F0072006D006100740069006F006E00010049006E006600
      6F0072006D006100740069006F006E00010001000D000A0043006F006E006600
      690072006D00010043006F006E006600690072006D00010001000D000A005900
      6500730001002600590065007300010001000D000A004E006F00010026004E00
      6F00010001000D000A004F004B0001004F004B00010001000D000A0043006100
      6E00630065006C000100430061006E00630065006C00010001000D000A004100
      62006F007200740001002600410062006F0072007400010001000D000A005200
      65007400720079000100260052006500740072007900010001000D000A004900
      67006E006F007200650001002600490067006E006F0072006500010001000D00
      0A0041006C006C000100260041006C006C00010001000D000A004E006F002000
      54006F00200041006C006C0001004E0026006F00200074006F00200041006C00
      6C00010001000D000A00590065007300200054006F00200041006C006C000100
      590065007300200074006F002000260041006C006C00010001000D000A004800
      65006C00700001002600480065006C007000010001000D000A00730074005300
      7400720069006E00670073005F0055006E00690063006F00640065000D000A00
      730074004F00740068006500720053007400720069006E00670073005F005500
      6E00690063006F00640065000D000A00540046004E004900500044004B006500
      65007000460072006D002E00480065006C007000460069006C00650001000100
      01000D000A00740076005F0066006E005F006300640031002E0041006C007400
      650072006E00610074006500430061007000740069006F006E00010001000100
      0D000A00730074004C006F00630061006C00650073005F0055006E0069006300
      6F00640065000D000A007300740043006F006C006C0065006300740069006F00
      6E0073005F0055006E00690063006F00640065000D000A006800620065005F00
      63006F00640065002E00500072006F0070006500720074006900650073002E00
      42007500740074006F006E0073005B0030005D002E0043006100700074006900
      6F006E000100010001000D000A00730074004300680061007200530065007400
      73005F0055006E00690063006F00640065000D000A00540046004E0049005000
      44004B00650065007000460072006D000100440045004600410055004C005400
      5F0043004800410052005300450054000100440045004600410055004C005400
      5F00430048004100520053004500540001000D000A004C006100620065006C00
      34000100440045004600410055004C0054005F00430048004100520053004500
      54000100440045004600410055004C0054005F00430048004100520053004500
      540001000D000A004C006100620065006C003200330001004400450046004100
      55004C0054005F00430048004100520053004500540001004400450046004100
      55004C0054005F00430048004100520053004500540001000D000A004C006100
      620065006C00320034000100440045004600410055004C0054005F0043004800
      410052005300450054000100440045004600410055004C0054005F0043004800
      4100520053004500540001000D000A004C006100620065006C00330001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F00430048004100520053004500540001000D00
      0A004C006100620065006C0036000100440045004600410055004C0054005F00
      43004800410052005300450054000100440045004600410055004C0054005F00
      430048004100520053004500540001000D000A004C006100620065006C003700
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A004C006100620065006C0031003000010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A004C0061006200
      65006C00320037000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A004C006100620065006C003200380001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F00430048004100520053004500540001000D00
      0A004C006100620065006C00320039000100440045004600410055004C005400
      5F0043004800410052005300450054000100440045004600410055004C005400
      5F00430048004100520053004500540001000D000A004C006100620065006C00
      330030000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A004C006100620065006C00330031000100440045004600
      410055004C0054005F0043004800410052005300450054000100440045004600
      410055004C0054005F00430048004100520053004500540001000D000A004C00
      6100620065006C00330032000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A004C006100620065006C0033003300
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A004C006100620065006C0033003400010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A004C0061006200
      65006C00330035000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A004C006100620065006C003300360001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F00430048004100520053004500540001000D00
      0A004C006100620065006C00330037000100440045004600410055004C005400
      5F0043004800410052005300450054000100440045004600410055004C005400
      5F00430048004100520053004500540001000D000A004C006100620065006C00
      310035000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A004C006100620065006C00310036000100440045004600
      410055004C0054005F0043004800410052005300450054000100440045004600
      410055004C0054005F00430048004100520053004500540001000D000A004C00
      6100620065006C00320032000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A004C006100620065006C0031003300
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A004C006100620065006C0034003100010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A00630078005300
      740079006C00650031000100440045004600410055004C0054005F0043004800
      410052005300450054000100440045004600410055004C0054005F0043004800
      4100520053004500540001000D000A00630078005300740079006C0065003200
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A004C006100620065006C0031000100440045004600410055004C00
      54005F0043004800410052005300450054000100440045004600410055004C00
      54005F00430048004100520053004500540001000D000A004C00610062006500
      6C0032000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A00}
  end
end
