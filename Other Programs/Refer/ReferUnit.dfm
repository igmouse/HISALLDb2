object FrmRefer: TFrmRefer
  Left = 73
  Top = 41
  Width = 871
  Height = 649
  Caption = #3585#3634#3619#3626#3656#3591'/'#3619#3633#3610#3612#3641#3657#3611#3656#3623#3618#3652#3611#3619#3633#3610#3585#3634#3619#3605#3619#3623#3592
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 863
    Height = 620
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 616
    ClientRectLeft = 2
    ClientRectRight = 859
    ClientRectTop = 2
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object cxGroupBox1: TcxGroupBox
        Left = 0
        Top = 0
        Align = alLeft
        Caption = ' '#3588#3657#3609#3627#3634#3619#3634#3618#3585#3634#3619' Refer '#3612#3641#3657#3611#3656#3623#3618' '
        TabOrder = 0
        Height = 594
        Width = 246
        object g_refer: TcxGrid
          Left = 2
          Top = 123
          Width = 242
          Height = 469
          Align = alClient
          TabOrder = 0
          object g_referDBTableView1: TcxGridDBTableView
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
            OnCellDblClick = g_referDBTableView1CellDblClick
            DataController.DataSource = ds_refer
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
            object g_referDBTableView1Column2: TcxGridDBColumn
              Caption = 'Refer date'
              DataBinding.FieldName = 'PB_REFER_DATE'
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object g_referDBTableView1Column1: TcxGridDBColumn
              Caption = 'HN'
              DataBinding.FieldName = 'op_hn_local'
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object g_referDBTableView1Column3: TcxGridDBColumn
              Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621
              DataBinding.FieldName = 'ptname'
              HeaderAlignmentHorz = taCenter
              Width = 151
            end
            object g_referDBTableView1Column4: TcxGridDBColumn
              Caption = 'Refer I/O'
              DataBinding.FieldName = 'OP_INOUT'
              HeaderAlignmentHorz = taCenter
              Width = 87
            end
          end
          object g_referLevel1: TcxGridLevel
            GridView = g_referDBTableView1
          end
        end
        object cxPageControl6: TcxPageControl
          Left = 2
          Top = 18
          Width = 242
          Height = 105
          ActivePage = cxTabSheet7
          Align = alTop
          HideTabs = True
          TabOrder = 1
          ClientRectBottom = 101
          ClientRectLeft = 2
          ClientRectRight = 238
          ClientRectTop = 2
          object cxTabSheet7: TcxTabSheet
            Caption = 'cxTabSheet7'
            ImageIndex = 0
            object Label1: TLabel
              Left = 9
              Top = 4
              Width = 59
              Height = 13
              Caption = #3648#3621#3586#3607#3637#3656' Refer :'
              Transparent = True
            end
            object Label14: TLabel
              Left = 12
              Top = 51
              Width = 22
              Height = 13
              Caption = 'HN :'
              Transparent = True
            end
            object Label15: TLabel
              Left = 15
              Top = 74
              Width = 19
              Height = 13
              Caption = #3594#3639#3656#3629' :'
              Transparent = True
            end
            object Label17: TLabel
              Left = 17
              Top = 28
              Width = 51
              Height = 13
              Caption = #3623#3633#3609#3607#3637#3656' refer :'
              Transparent = True
            end
            object e_refer_no_s: TcxTextEdit
              Left = 71
              Top = 1
              TabOrder = 0
              OnKeyDown = e_refer_no_sKeyDown
              Width = 93
            end
            object e_op_hn_local_s: TcxTextEdit
              Left = 36
              Top = 48
              TabOrder = 2
              OnKeyDown = e_refer_no_sKeyDown
              Width = 89
            end
            object e_name_s: TcxTextEdit
              Left = 36
              Top = 71
              TabOrder = 3
              OnKeyDown = e_refer_no_sKeyDown
              Width = 89
            end
            object e_sname_s: TcxTextEdit
              Left = 128
              Top = 71
              TabOrder = 4
              OnKeyDown = e_refer_no_sKeyDown
              Width = 89
            end
            object de_refer_date_s: TcxDateEdit
              Left = 71
              Top = 25
              TabOrder = 1
              OnKeyDown = e_refer_no_sKeyDown
              Width = 121
            end
            object b_search_refer: TcxButton
              Left = 128
              Top = 48
              Width = 89
              Height = 22
              Caption = #3588#3657#3609#3627#3634' Refer'
              TabOrder = 5
              OnClick = b_search_referClick
            end
          end
        end
      end
      object dxStatusBar1: TdxStatusBar
        Left = 0
        Top = 594
        Width = 857
        Height = 20
        Panels = <>
        PaintStyle = stpsOffice11
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
      end
      object cxSplitter1: TcxSplitter
        Left = 246
        Top = 0
        Width = 8
        Height = 594
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGroupBox1
      end
      object cxGroupBox2: TcxGroupBox
        Left = 254
        Top = 0
        Align = alClient
        Caption = ' '#3586#3657#3629#3617#3641#3621#3607#3633#3657#3623#3652#3611#3586#3629#3591#3612#3641#3657#3611#3656#3623#3618' '
        TabOrder = 3
        Height = 594
        Width = 603
        object cxPageControl2: TcxPageControl
          Left = 2
          Top = 18
          Width = 599
          Height = 111
          ActivePage = cxTabSheet2
          Align = alTop
          HideTabs = True
          TabOrder = 1
          ClientRectBottom = 107
          ClientRectLeft = 2
          ClientRectRight = 595
          ClientRectTop = 2
          object cxTabSheet2: TcxTabSheet
            Caption = 'cxTabSheet1'
            ImageIndex = 0
            object Label2: TLabel
              Left = 41
              Top = 34
              Width = 61
              Height = 13
              Caption = #3594#3639#3656#3629'-'#3609#3634#3617#3626#3585#3640#3621' :'
              Transparent = True
            end
            object Label3: TLabel
              Left = 313
              Top = 35
              Width = 27
              Height = 13
              Caption = #3648#3614#3624' :'
              Transparent = True
            end
            object Label4: TLabel
              Left = 416
              Top = 34
              Width = 24
              Height = 13
              Caption = #3629#3634#3618#3640' :'
              Transparent = True
            end
            object Label5: TLabel
              Left = 43
              Top = 11
              Width = 59
              Height = 13
              Caption = #3648#3621#3586#3607#3637#3656' Refer :'
              Transparent = True
            end
            object Label6: TLabel
              Left = 20
              Top = 57
              Width = 82
              Height = 13
              Caption = #3626#3606#3634#3609#3607#3637#3656#3651#3585#3621#3657#3648#3588#3637#3618#3591' :'
              Transparent = True
            end
            object Label7: TLabel
              Left = 32
              Top = 80
              Width = 70
              Height = 13
              Caption = #3626#3606#3634#3609#3614#3618#3634#3610#3634#3621' :'
              Transparent = True
            end
            object Label16: TLabel
              Left = 222
              Top = 11
              Width = 22
              Height = 13
              Caption = 'HN :'
              Transparent = True
            end
            object e_ptname: TcxTextEdit
              Left = 105
              Top = 31
              Properties.ReadOnly = True
              Style.Color = 16773087
              TabOrder = 1
              Width = 200
            end
            object e_sex: TcxTextEdit
              Left = 342
              Top = 31
              Properties.ReadOnly = True
              Style.Color = 16773087
              TabOrder = 2
              Width = 68
            end
            object e_ages: TcxTextEdit
              Left = 444
              Top = 30
              Properties.ReadOnly = True
              Style.Color = 16773087
              TabOrder = 3
              Width = 68
            end
            object e_HOSPITAL_NEAR: TcxTextEdit
              Tag = 5
              Left = 105
              Top = 54
              Style.Color = clWhite
              StyleDisabled.Color = 16774120
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 200
            end
            object hbe_hospital_cd: THisButtonEdit
              Tag = 5
              Left = 105
              Top = 77
              HISProperties.DataSource = ds_hospital
              HISProperties.Lookup = e_hospital_des
              HISProperties.FieldsName = 'AREA_OFF_ID;AREA_OFF_NAME'
              HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
              HISProperties.FieldsEngCaption = '"Code";"Description"'
              HISProperties.ReturnValue = 'AREA_OFF_ID'
              HISProperties.FieldsHeaderWidth = '80;350'
              HISProperties.DropDownWidth = 395
              HISProperties.DropDownHeight = 195
              HISProperties.PrimaryKeyValue = 'AREA_OFF_ID'
              HISProperties.PrimaryKey = 'AREA_OFF_ID'
              HISProperties.NextEnter = True
              HISProperties.LookupField = 'AREA_OFF_NAME'
              HISProperties.DefaultSearch = 0
              Properties.Buttons = <
                item
                  Default = True
                end>
              Properties.ClickKey = 40
              StyleDisabled.Color = 16774120
              StyleDisabled.TextColor = clBlack
              TabOrder = 5
              Width = 83
            end
            object e_hospital_des: TcxTextEdit
              Left = 189
              Top = 77
              Enabled = False
              Style.Color = 16773087
              StyleDisabled.Color = 16773087
              StyleDisabled.TextColor = clBlack
              TabOrder = 6
              Width = 222
            end
            object rb_referin_sts: TcxRadioButton
              Tag = 6
              Left = 474
              Top = 6
              Width = 73
              Height = 20
              Caption = 'Refer in'
              Checked = True
              TabOrder = 7
              TabStop = True
              OnClick = rb_referin_stsClick
              Transparent = True
            end
            object rb_referout_sts: TcxRadioButton
              Tag = 6
              Left = 554
              Top = 6
              Width = 81
              Height = 18
              Caption = 'Refer out'
              TabOrder = 8
              TabStop = True
              OnClick = rb_referin_stsClick
              Transparent = True
            end
            object e_op_hn_local: TcxButtonEdit
              Left = 247
              Top = 8
              Properties.Buttons = <
                item
                  Default = True
                  Kind = bkEllipsis
                end>
              Properties.ReadOnly = True
              Properties.OnButtonClick = e_op_hn_localPropertiesButtonClick
              Style.Color = 16773087
              TabOrder = 9
              Width = 111
            end
            object e_OP_REFER_NO: TcxTextEdit
              Left = 105
              Top = 8
              Style.Color = 16773087
              TabOrder = 0
              Text = '*********'
              Width = 110
            end
          end
        end
        object cxPageControl3: TcxPageControl
          Left = 2
          Top = 129
          Width = 599
          Height = 421
          ActivePage = cxTabSheet3
          Align = alClient
          TabOrder = 0
          ClientRectBottom = 417
          ClientRectLeft = 2
          ClientRectRight = 595
          ClientRectTop = 22
          object cxTabSheet3: TcxTabSheet
            Caption = ' Refer IN/OUT '
            ImageIndex = 0
            object cxPageControl4: TcxPageControl
              Left = 0
              Top = 0
              Width = 593
              Height = 395
              ActivePage = cxTabSheet5
              Align = alClient
              HideTabs = True
              TabOrder = 0
              ClientRectBottom = 391
              ClientRectLeft = 2
              ClientRectRight = 589
              ClientRectTop = 2
              object cxTabSheet5: TcxTabSheet
                Caption = 'cxTabSheet5'
                ImageIndex = 0
                object cxGroupBox4: TcxGroupBox
                  Left = 0
                  Top = 0
                  Align = alClient
                  Caption = ' '#3586#3657#3629#3617#3641#3621#3585#3634#3619#3619#3633#3585#3625#3634' '
                  TabOrder = 0
                  DesignSize = (
                    359
                    389)
                  Height = 389
                  Width = 359
                  object Label8: TLabel
                    Left = 14
                    Top = 20
                    Width = 75
                    Height = 13
                    Caption = #3611#3619#3632#3623#3633#3605#3636#3586#3629#3591#3588#3609#3652#3586#3657
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsUnderline]
                    ParentFont = False
                    Transparent = True
                  end
                  object Label9: TLabel
                    Left = 15
                    Top = 99
                    Width = 82
                    Height = 13
                    Caption = #3623#3636#3609#3636#3592#3593#3633#3618#3650#3619#3588#3586#3633#3657#3609#3605#3657#3609
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsUnderline]
                    ParentFont = False
                    Transparent = True
                  end
                  object Label10: TLabel
                    Left = 16
                    Top = 177
                    Width = 64
                    Height = 13
                    Caption = #3585#3634#3619#3619#3633#3585#3625#3634#3607#3637#3656#3652#3604#3657
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsUnderline]
                    ParentFont = False
                    Transparent = True
                  end
                  object Label11: TLabel
                    Left = 17
                    Top = 257
                    Width = 48
                    Height = 13
                    Caption = #3626#3634#3648#3627#3605#3640#3607#3637#3656#3626#3656#3591
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsUnderline]
                    ParentFont = False
                    Transparent = True
                  end
                  object Label12: TLabel
                    Left = 17
                    Top = 297
                    Width = 50
                    Height = 13
                    Caption = #3626#3634#3648#3627#3605#3640#3629#3639#3656#3609#3654
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsUnderline]
                    ParentFont = False
                    Transparent = True
                  end
                  object Label13: TLabel
                    Left = 16
                    Top = 337
                    Width = 77
                    Height = 13
                    Caption = #3649#3614#3607#3618#3660#3612#3641#3657#3626#3633#3656#3591' Refer'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsUnderline]
                    ParentFont = False
                    Transparent = True
                  end
                  object mm_op_refer_history: TcxMemo
                    Tag = 5
                    Left = 7
                    Top = 34
                    Anchors = [akLeft, akTop, akRight]
                    Properties.ScrollBars = ssVertical
                    StyleDisabled.Color = 16774120
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 0
                    Height = 61
                    Width = 343
                  end
                  object mm_op_refer_diagnoses: TcxMemo
                    Tag = 5
                    Left = 7
                    Top = 113
                    Anchors = [akLeft, akTop, akRight]
                    Properties.ScrollBars = ssVertical
                    StyleDisabled.Color = 16774120
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 1
                    Height = 61
                    Width = 343
                  end
                  object mm_op_refer_treatment: TcxMemo
                    Tag = 5
                    Left = 6
                    Top = 193
                    Anchors = [akLeft, akTop, akRight]
                    Properties.ScrollBars = ssVertical
                    StyleDisabled.Color = 16774120
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 2
                    Height = 59
                    Width = 343
                  end
                  object e_case_refer_other: TcxTextEdit
                    Tag = 5
                    Left = 7
                    Top = 312
                    Anchors = [akLeft, akTop, akRight]
                    StyleDisabled.Color = 16774120
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 3
                    Width = 343
                  end
                  object e_dr_refer: TcxTextEdit
                    Tag = 5
                    Left = 7
                    Top = 354
                    Anchors = [akLeft, akTop, akRight]
                    Style.Color = 16773087
                    StyleDisabled.Color = 16774120
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 4
                    Width = 186
                  end
                  object cb_case_refer: TcxComboBox
                    Tag = 5
                    Left = 7
                    Top = 273
                    StyleDisabled.Color = 16774120
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 5
                    Text = 'cb_case_refer'
                    Width = 227
                  end
                  object hbe_dr_cd: THisButtonEdit
                    Tag = 5
                    Left = 7
                    Top = 378
                    HISProperties.DataSource = ds_dr
                    HISProperties.Lookup = e_dr_des
                    HISProperties.FieldsName = 'EM_CD;EM_DES'
                    HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
                    HISProperties.FieldsEngCaption = '"Code";"Description"'
                    HISProperties.ReturnValue = 'EM_CD'
                    HISProperties.FieldsHeaderWidth = '80;350'
                    HISProperties.DropDownWidth = 395
                    HISProperties.DropDownHeight = 195
                    HISProperties.PrimaryKeyValue = 'EM_CD'
                    HISProperties.PrimaryKey = 'EM_CD'
                    HISProperties.NextEnter = True
                    HISProperties.LookupField = 'EM_DES'
                    HISProperties.DefaultSearch = 0
                    Properties.Buttons = <
                      item
                        Default = True
                      end>
                    Properties.ClickKey = 40
                    StyleDisabled.Color = 16774120
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 6
                    Visible = False
                    Width = 84
                  end
                  object e_dr_des: TcxTextEdit
                    Left = 92
                    Top = 378
                    Enabled = False
                    Style.Color = 16773087
                    StyleDisabled.Color = 16773087
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 7
                    Visible = False
                    Width = 243
                  end
                end
                object cxGroupBox3: TcxGroupBox
                  Left = 359
                  Top = 0
                  Align = alRight
                  Caption = ' '#3621#3633#3585#3625#3603#3632#3585#3634#3619' Refer '
                  TabOrder = 1
                  Height = 389
                  Width = 228
                  object Label18: TLabel
                    Left = 15
                    Top = 25
                    Width = 50
                    Height = 13
                    Caption = #3623#3633#3609#3607#3637#3656' Refer'
                    Transparent = True
                  end
                  object de_refer: TcxDateEdit
                    Tag = 5
                    Left = 15
                    Top = 42
                    Properties.SaveTime = False
                    Properties.ShowTime = False
                    StyleDisabled.Color = 16776441
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 5
                    Width = 121
                  end
                  object cb_a: TcxCheckBox
                    Tag = 5
                    Left = 13
                    Top = 77
                    Caption = #3619#3633#3610#3651#3623#3657#3626#3656#3591#3605#3656#3629
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 0
                    Transparent = True
                    Width = 105
                  end
                  object cb_b: TcxCheckBox
                    Tag = 5
                    Left = 13
                    Top = 98
                    Caption = #3588#3640#3617#3651#3623#3657#3626#3633#3591#3648#3585#3605
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 1
                    Transparent = True
                    Width = 105
                  end
                  object cb_c: TcxCheckBox
                    Tag = 5
                    Left = 13
                    Top = 119
                    Caption = #3605#3619#3623#3592#3594#3633#3609#3626#3641#3605#3619
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 2
                    Transparent = True
                    Width = 105
                  end
                  object cb_d: TcxCheckBox
                    Tag = 5
                    Left = 13
                    Top = 140
                    Caption = #3586#3629#3607#3619#3634#3610#3612#3621
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 3
                    Transparent = True
                    Width = 105
                  end
                  object cb_disease_sts: TcxCheckBox
                    Tag = 5
                    Left = 13
                    Top = 162
                    Caption = #3612#3641#3657#3611#3656#3623#3618#3648#3611#3655#3609#3650#3619#3588#3605#3636#3604#3605#3656#3629#3607#3637#3656#3652#3604#3657#3649#3592#3657#3591#3588#3623#3634#3617#3649#3621#3657#3623
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 4
                    Transparent = True
                    Width = 206
                  end
                end
              end
            end
          end
          object cxTabSheet4: TcxTabSheet
            Caption = #3612#3621#3585#3634#3619' Refer'
            ImageIndex = 1
            object cxGroupBox5: TcxGroupBox
              Left = 0
              Top = 0
              Align = alClient
              Caption = #3626#3619#3640#3611#3612#3621#3605#3619#3623#3592
              TabOrder = 0
              Height = 395
              Width = 593
              object Label19: TLabel
                Left = 18
                Top = 23
                Width = 65
                Height = 13
                Caption = #3623#3633#3609#3607#3637#3656#3626#3656#3591#3612#3621#3585#3621#3633#3610
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsUnderline]
                ParentFont = False
                Transparent = True
              end
              object Label20: TLabel
                Left = 19
                Top = 66
                Width = 53
                Height = 13
                Caption = #3585#3634#3619#3623#3636#3609#3636#3592#3593#3633#3618
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsUnderline]
                ParentFont = False
                Transparent = True
              end
              object Label21: TLabel
                Left = 19
                Top = 110
                Width = 64
                Height = 13
                Caption = #3585#3634#3619#3619#3633#3585#3625#3634#3607#3637#3656#3651#3627#3657
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsUnderline]
                ParentFont = False
                Transparent = True
              end
              object Label22: TLabel
                Left = 17
                Top = 193
                Width = 34
                Height = 13
                Caption = #3612#3621#3649#3621#3610
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsUnderline]
                ParentFont = False
                Transparent = True
              end
              object Label23: TLabel
                Left = 17
                Top = 275
                Width = 107
                Height = 13
                Caption = #3626#3636#3656#3591#3607#3637#3656#3586#3629#3651#3627#3657#3604#3635#3648#3609#3636#3609#3585#3634#3619#3605#3656#3629
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsUnderline]
                ParentFont = False
                Transparent = True
              end
              object Label24: TLabel
                Left = 16
                Top = 356
                Width = 62
                Height = 13
                Caption = #3649#3614#3607#3618#3660#3612#3641#3657#3605#3619#3623#3592
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsUnderline]
                ParentFont = False
                Transparent = True
              end
              object Label25: TLabel
                Left = 406
                Top = 25
                Width = 74
                Height = 13
                Caption = #3619#3634#3618#3619#3632#3648#3629#3637#3618#3604#3629#3639#3656#3609#3654
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsUnderline]
                ParentFont = False
                Transparent = True
              end
              object de_return_refer: TcxDateEdit
                Tag = 5
                Left = 30
                Top = 40
                StyleDisabled.Color = 16774120
                StyleDisabled.TextColor = clBlack
                TabOrder = 0
                Width = 121
              end
              object e_op_consider_disease: TcxTextEdit
                Tag = 5
                Left = 30
                Top = 83
                StyleDisabled.Color = 16774120
                StyleDisabled.TextColor = clBlack
                TabOrder = 1
                Width = 364
              end
              object mm_maintain: TcxMemo
                Tag = 5
                Left = 30
                Top = 128
                StyleDisabled.Color = 16774120
                StyleDisabled.TextColor = clBlack
                TabOrder = 2
                Height = 60
                Width = 364
              end
              object mm_lab: TcxMemo
                Tag = 5
                Left = 30
                Top = 209
                StyleDisabled.Color = 16774120
                StyleDisabled.TextColor = clBlack
                TabOrder = 3
                Height = 60
                Width = 364
              end
              object mm_consider_ref: TcxMemo
                Tag = 5
                Left = 30
                Top = 292
                StyleDisabled.Color = 16774120
                StyleDisabled.TextColor = clBlack
                TabOrder = 4
                Height = 60
                Width = 364
              end
              object e_dr_des1: TcxTextEdit
                Left = 115
                Top = 372
                Enabled = False
                Style.Color = 16773087
                StyleDisabled.Color = 16773087
                StyleDisabled.TextColor = clBlack
                TabOrder = 5
                Width = 279
              end
              object mm_other: TcxMemo
                Tag = 5
                Left = 420
                Top = 41
                StyleDisabled.Color = 16774120
                StyleDisabled.TextColor = clBlack
                TabOrder = 6
                Height = 351
                Width = 215
              end
              object hbe_dr_cd1: THisButtonEdit
                Tag = 5
                Left = 30
                Top = 372
                HISProperties.DataSource = ds_dr
                HISProperties.Lookup = e_dr_des1
                HISProperties.FieldsName = 'EM_CD;EM_DES'
                HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
                HISProperties.FieldsEngCaption = '"Code";"Description"'
                HISProperties.ReturnValue = 'EM_CD'
                HISProperties.FieldsHeaderWidth = '80;350'
                HISProperties.DropDownWidth = 395
                HISProperties.DropDownHeight = 195
                HISProperties.PrimaryKey = 'EM_CD'
                HISProperties.NextEnter = True
                HISProperties.LookupField = 'EM_DES'
                HISProperties.DefaultSearch = 0
                Properties.Buttons = <
                  item
                    Default = True
                  end>
                Properties.ClickKey = 40
                StyleDisabled.Color = 16774120
                StyleDisabled.TextColor = clBlack
                TabOrder = 7
                Width = 84
              end
            end
          end
        end
        object cxPageControl5: TcxPageControl
          Left = 2
          Top = 550
          Width = 599
          Height = 42
          ActivePage = cxTabSheet6
          Align = alBottom
          HideTabs = True
          TabOrder = 2
          ClientRectBottom = 38
          ClientRectLeft = 2
          ClientRectRight = 595
          ClientRectTop = 2
          object cxTabSheet6: TcxTabSheet
            Caption = 'cxTabSheet6'
            ImageIndex = 0
            object b_add: TcxButton
              Left = 17
              Top = 8
              Width = 75
              Height = 25
              Caption = #3648#3614#3636#3656#3617
              TabOrder = 0
              OnClick = b_addClick
            end
            object b_edit: TcxButton
              Left = 96
              Top = 8
              Width = 75
              Height = 25
              Caption = #3649#3585#3657#3652#3586
              TabOrder = 1
              OnClick = b_editClick
            end
            object b_cancel: TcxButton
              Left = 174
              Top = 8
              Width = 75
              Height = 25
              Caption = #3618#3585#3648#3621#3636#3585
              TabOrder = 2
              OnClick = b_cancelClick
            end
            object b_save: TcxButton
              Left = 253
              Top = 8
              Width = 75
              Height = 25
              Caption = #3610#3633#3609#3607#3638#3585
              TabOrder = 3
              OnClick = b_saveClick
            end
            object b_del: TcxButton
              Left = 332
              Top = 8
              Width = 75
              Height = 25
              Caption = #3621#3610
              TabOrder = 4
              OnClick = b_saveClick
            end
          end
        end
      end
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = True
    Left = 166
    Top = 330
  end
  object cds_insert: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 162
    Top = 190
  end
  object cds_select1: TClientDataSet
    Aggregates = <>
    CommandText = 
      'select ROWORDER, PB_CMP_CD, OP_HN, OP_REFER_NO, IP_AN, PTNAME, O' +
      'P_VISIT_NO, OP_VISIT_DATE, OP_ASGN_NO, OP_ASGN_DATE, PB_REFER_IO' +
      ', PB_REFER_DATE, OP_REFER_FROM_CMP_CD, OP_REFER_IN_CMP_DES, OP_R' +
      'EFER_HISTORY, OP_REFER_DIAGNOSES, OP_REFER_TREATMENT, OP_CASE_RE' +
      'FER, OP_CASE_REFER_OTHER, OP_REFER_OUT_STS, OP_REFER_OUT_DR_CD, ' +
      'OP_REFER_IN_STS, OP_REFER_IN_DR_CD, OP_IN_CONTAGIOUS_DISEASE_STS' +
      ', OP_IN_CONTAGIOUS_DISEASE, OP_OUT_CONTAGIOUS_DISEASE_STS, OP_OU' +
      'T_CONTAGIOUS_DISEASE, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW,' +
      ' PB_NOW'
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 160
    Top = 242
  end
  object ds_select: TDataSource
    DataSet = cds_select1
    Left = 215
    Top = 241
  end
  object cds_datatimeserver: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_getdatetime'
    Left = 76
    Top = 254
  end
  object cds_ks: TClientDataSet
    Aggregates = <>
    CommandText = 
      'select ROWORDER, PB_CMP_CD, OP_HN, OP_REFER_NO, IP_AN, PTNAME, O' +
      'P_VISIT_NO, OP_VISIT_DATE, OP_ASGN_NO, OP_ASGN_DATE, PB_REFER_IO' +
      ', PB_REFER_DATE, OP_REFER_FROM_CMP_CD, OP_REFER_IN_CMP_DES, OP_R' +
      'EFER_HISTORY, OP_REFER_DIAGNOSES, OP_REFER_TREATMENT, OP_CASE_RE' +
      'FER, OP_CASE_REFER_OTHER, OP_REFER_OUT_STS, OP_REFER_OUT_DR_CD, ' +
      'OP_REFER_IN_STS, OP_REFER_IN_DR_CD, OP_IN_CONTAGIOUS_DISEASE_STS' +
      ', OP_IN_CONTAGIOUS_DISEASE, OP_OUT_CONTAGIOUS_DISEASE_STS, OP_OU' +
      'T_CONTAGIOUS_DISEASE, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW,' +
      ' PB_NOW'
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 164
    Top = 385
  end
  object cds_hospital: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 61
    Top = 363
  end
  object cds_dr: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 61
    Top = 418
  end
  object ds_dr: TDataSource
    DataSet = cds_dr
    Left = 81
    Top = 437
  end
  object ds_hospital: TDataSource
    DataSet = cds_hospital
    Left = 76
    Top = 371
  end
  object cds_mater_cause_refer: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 162
    Top = 150
  end
  object cds_genno: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    Left = 35
    Top = 191
  end
  object DataSource1: TDataSource
    DataSet = cds_select
    Left = 233
    Top = 455
  end
  object cds_select: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 162
    Top = 443
  end
  object cds_refer: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 216
    Top = 38
  end
  object ds_refer: TDataSource
    DataSet = cds_refer
    Left = 229
    Top = 53
  end
end
