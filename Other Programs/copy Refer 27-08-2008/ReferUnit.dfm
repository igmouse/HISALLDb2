object FrmRefer: TFrmRefer
  Left = 215
  Top = 74
  Width = 917
  Height = 653
  Caption = #3585#3634#3619#3626#3656#3591'/'#3619#3633#3610#3612#3641#3657#3611#3656#3623#3618#3652#3611#3619#3633#3610#3585#3634#3619#3605#3619#3623#3592
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 909
    Height = 624
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    TabOrder = 0
    ClientRectBottom = 624
    ClientRectRight = 909
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object cxGroupBox1: TcxGroupBox
        Left = 0
        Top = 0
        Align = alLeft
        Caption = ' '#3588#3657#3609#3627#3634#3619#3634#3618#3585#3634#3619' Refer '#3612#3641#3657#3611#3656#3623#3618' '
        TabOrder = 0
        Height = 604
        Width = 246
        object g_refer: TcxGrid
          Left = 2
          Top = 145
          Width = 242
          Height = 457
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
            object g_referDBTableView1Column1: TcxGridDBColumn
            end
          end
          object g_referLevel1: TcxGridLevel
            GridView = g_referDBTableView1
          end
        end
        object cxPageControl6: TcxPageControl
          Left = 2
          Top = 16
          Width = 242
          Height = 129
          ActivePage = cxTabSheet7
          Align = alTop
          HideTabs = True
          TabOrder = 1
          ClientRectBottom = 129
          ClientRectRight = 242
          ClientRectTop = 0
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
              Left = 7
              Top = 29
              Width = 27
              Height = 13
              Caption = #3623#3633#3609#3607#3637#3656' :'
              Transparent = True
            end
            object e_refer_no_s: TcxTextEdit
              Left = 71
              Top = 1
              TabOrder = 0
              Text = 'e_refer_no_s'
              Width = 93
            end
            object e_op_hn_local_s: TcxTextEdit
              Left = 36
              Top = 48
              TabOrder = 2
              Text = 'cxTextEdit1'
              Width = 89
            end
            object e_name_s: TcxTextEdit
              Left = 36
              Top = 71
              TabOrder = 3
              Text = 'cxTextEdit1'
              Width = 89
            end
            object e_sname_s: TcxTextEdit
              Left = 128
              Top = 71
              TabOrder = 4
              Text = 'cxTextEdit1'
              Width = 89
            end
            object rb_referin_s: TcxRadioButton
              Left = 20
              Top = 104
              Width = 74
              Height = 17
              Caption = 'Refer in'
              Checked = True
              TabOrder = 5
              TabStop = True
              Transparent = True
            end
            object rb_referout_s: TcxRadioButton
              Left = 110
              Top = 104
              Width = 74
              Height = 17
              Caption = 'Refer out'
              TabOrder = 6
              Transparent = True
            end
            object de_refer_date_s: TcxDateEdit
              Left = 36
              Top = 25
              TabOrder = 1
              Width = 121
            end
          end
        end
      end
      object dxStatusBar1: TdxStatusBar
        Left = 0
        Top = 604
        Width = 909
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
        Height = 604
        HotZoneClassName = 'TcxXPTaskBarStyle'
        Control = cxGroupBox1
      end
      object cxGroupBox2: TcxGroupBox
        Left = 254
        Top = 0
        Align = alClient
        Caption = ' '#3586#3657#3629#3617#3641#3621#3607#3633#3657#3623#3652#3611#3586#3629#3591#3612#3641#3657#3611#3656#3623#3618' '
        TabOrder = 3
        Height = 604
        Width = 655
        object cxPageControl2: TcxPageControl
          Left = 2
          Top = 16
          Width = 651
          Height = 112
          ActivePage = cxTabSheet2
          Align = alTop
          HideTabs = True
          TabOrder = 1
          ClientRectBottom = 112
          ClientRectRight = 651
          ClientRectTop = 0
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
            object e_en_home: TcxTextEdit
              Left = 105
              Top = 54
              Style.Color = clWhite
              TabOrder = 4
              Width = 200
            end
            object hbe_hospital_cd: THisButtonEdit
              Left = 105
              Top = 77
              HISProperties.DropDownWidth = 395
              HISProperties.DropDownHeight = 195
              HISProperties.NextEnter = True
              HISProperties.DefaultSearch = 1
              Properties.Buttons = <
                item
                  Default = True
                end>
              Properties.ClickKey = 40
              TabOrder = 5
              Width = 83
            end
            object e_hospital_des: TcxTextEdit
              Left = 189
              Top = 77
              Style.Color = 16773087
              TabOrder = 6
              Width = 222
            end
            object rb_referin_sts: TcxRadioButton
              Left = 474
              Top = 0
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
              Left = 554
              Top = 0
              Width = 81
              Height = 18
              Caption = 'Refer out'
              TabOrder = 8
              OnClick = rb_referin_stsClick
              Transparent = True
            end
            object e_OP_REFER_NO: TcxButtonEdit
              Left = 105
              Top = 8
              Properties.Buttons = <
                item
                  Default = True
                  Kind = bkEllipsis
                end>
              Properties.ReadOnly = True
              Style.Color = 16773087
              TabOrder = 0
              Text = '*********'
              Width = 110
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
          end
        end
        object cxPageControl3: TcxPageControl
          Left = 2
          Top = 128
          Width = 651
          Height = 432
          ActivePage = cxTabSheet3
          Align = alClient
          TabOrder = 0
          ClientRectBottom = 432
          ClientRectRight = 651
          ClientRectTop = 24
          object cxTabSheet3: TcxTabSheet
            Caption = ' Refer IN/OUT '
            ImageIndex = 0
            object cxPageControl4: TcxPageControl
              Left = 0
              Top = 0
              Width = 651
              Height = 408
              ActivePage = cxTabSheet5
              Align = alClient
              HideTabs = True
              TabOrder = 0
              ClientRectBottom = 408
              ClientRectRight = 651
              ClientRectTop = 0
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
                    423
                    408)
                  Height = 408
                  Width = 423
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
                    Left = 7
                    Top = 34
                    Anchors = [akLeft, akTop, akRight]
                    Properties.ScrollBars = ssVertical
                    TabOrder = 0
                    Height = 61
                    Width = 407
                  end
                  object mm_op_refer_diagnoses: TcxMemo
                    Left = 7
                    Top = 114
                    Anchors = [akLeft, akTop, akRight]
                    Properties.ScrollBars = ssVertical
                    TabOrder = 1
                    Height = 61
                    Width = 407
                  end
                  object mm_op_refer_treatment: TcxMemo
                    Left = 7
                    Top = 193
                    Anchors = [akLeft, akTop, akRight]
                    Properties.ScrollBars = ssVertical
                    TabOrder = 2
                    Height = 59
                    Width = 407
                  end
                  object e_case_refer_other: TcxTextEdit
                    Left = 8
                    Top = 312
                    Anchors = [akLeft, akTop, akRight]
                    TabOrder = 3
                    Text = 'e_case_refer_other'
                    Width = 226
                  end
                  object e_dr_refer: TcxTextEdit
                    Left = 8
                    Top = 354
                    Anchors = [akLeft, akTop, akRight]
                    Style.Color = 16773087
                    TabOrder = 4
                    Text = 'cxTextEdit2'
                    Width = 250
                  end
                  object cb_case_refer: TcxComboBox
                    Left = 8
                    Top = 273
                    TabOrder = 5
                    Text = 'cb_case_refer'
                    Width = 227
                  end
                  object hbe_dr_cd: THisButtonEdit
                    Left = 8
                    Top = 378
                    HISProperties.DropDownWidth = 395
                    HISProperties.DropDownHeight = 195
                    HISProperties.NextEnter = True
                    HISProperties.DefaultSearch = 1
                    Properties.Buttons = <
                      item
                        Default = True
                        Kind = bkEllipsis
                      end>
                    Properties.ClickKey = 40
                    TabOrder = 6
                    Visible = False
                    Width = 94
                  end
                  object hbe_dr_des: TcxTextEdit
                    Left = 103
                    Top = 378
                    Style.Color = 16773087
                    TabOrder = 7
                    Visible = False
                    Width = 200
                  end
                end
                object cxGroupBox3: TcxGroupBox
                  Left = 423
                  Top = 0
                  Align = alRight
                  Caption = ' '#3621#3633#3585#3625#3603#3632#3585#3634#3619' Refer '
                  TabOrder = 1
                  Height = 408
                  Width = 228
                  object Label18: TLabel
                    Left = 15
                    Top = 25
                    Width = 50
                    Height = 13
                    Caption = #3623#3633#3609#3607#3637#3656' Refer'
                    Transparent = True
                  end
                  object cxDateEdit2: TcxDateEdit
                    Left = 15
                    Top = 42
                    TabOrder = 0
                    Width = 121
                  end
                  object cb_a: TcxCheckBox
                    Left = 13
                    Top = 77
                    Caption = #3619#3633#3610#3651#3623#3657#3626#3656#3591#3605#3656#3629
                    TabOrder = 1
                    Transparent = True
                    Width = 105
                  end
                  object cxCheckBox1: TcxCheckBox
                    Left = 13
                    Top = 98
                    Caption = #3588#3640#3617#3651#3623#3657#3626#3633#3591#3648#3585#3605
                    TabOrder = 2
                    Transparent = True
                    Width = 105
                  end
                  object cxCheckBox2: TcxCheckBox
                    Left = 13
                    Top = 119
                    Caption = #3605#3619#3623#3592#3594#3633#3609#3626#3641#3605#3619
                    TabOrder = 3
                    Transparent = True
                    Width = 105
                  end
                  object cxCheckBox3: TcxCheckBox
                    Left = 13
                    Top = 140
                    Caption = #3586#3629#3607#3619#3634#3610#3612#3621
                    TabOrder = 4
                    Transparent = True
                    Width = 105
                  end
                  object cb_disease_sts: TcxCheckBox
                    Left = 13
                    Top = 162
                    Caption = #3612#3641#3657#3611#3656#3623#3618#3648#3611#3655#3609#3650#3619#3588#3605#3636#3604#3605#3656#3629#3607#3637#3656#3652#3604#3657#3649#3592#3657#3591#3588#3623#3634#3617#3649#3621#3657#3623
                    TabOrder = 5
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
              Height = 408
              Width = 651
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
                Left = 410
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
                Left = 30
                Top = 40
                TabOrder = 0
                Width = 121
              end
              object e_consider: TcxTextEdit
                Left = 30
                Top = 83
                TabOrder = 1
                Text = 'e_consider'
                Width = 364
              end
              object mm_maintain: TcxMemo
                Left = 30
                Top = 128
                Lines.Strings = (
                  'mm_maintain')
                TabOrder = 2
                Height = 60
                Width = 364
              end
              object mm_lab: TcxMemo
                Left = 30
                Top = 210
                Lines.Strings = (
                  'mm_lab')
                TabOrder = 3
                Height = 60
                Width = 364
              end
              object mm_consider_ref: TcxMemo
                Left = 30
                Top = 292
                Lines.Strings = (
                  'mm_consider_ref')
                TabOrder = 4
                Height = 60
                Width = 364
              end
              object HisButtonEdit1: THisButtonEdit
                Left = 30
                Top = 372
                HISProperties.DropDownWidth = 395
                HISProperties.DropDownHeight = 195
                HISProperties.NextEnter = True
                HISProperties.DefaultSearch = 1
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.ClickKey = 40
                TabOrder = 5
                Width = 94
              end
              object cxTextEdit2: TcxTextEdit
                Left = 126
                Top = 372
                Style.Color = 16773087
                TabOrder = 6
                Text = 'cxTextEdit2'
                Width = 200
              end
              object mm_other: TcxMemo
                Left = 424
                Top = 42
                Lines.Strings = (
                  'mm_other')
                TabOrder = 7
                Height = 349
                Width = 215
              end
            end
          end
        end
        object cxPageControl5: TcxPageControl
          Left = 2
          Top = 560
          Width = 651
          Height = 42
          ActivePage = cxTabSheet6
          Align = alBottom
          HideTabs = True
          TabOrder = 2
          ClientRectBottom = 42
          ClientRectRight = 651
          ClientRectTop = 0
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
            end
            object b_edit: TcxButton
              Left = 96
              Top = 8
              Width = 75
              Height = 25
              Caption = #3649#3585#3657#3652#3586
              TabOrder = 1
            end
            object b_cancel: TcxButton
              Left = 175
              Top = 8
              Width = 75
              Height = 25
              Caption = #3618#3585#3648#3621#3636#3585
              TabOrder = 2
            end
            object b_save: TcxButton
              Left = 254
              Top = 8
              Width = 75
              Height = 25
              Caption = #3610#3633#3609#3607#3638#3585
              TabOrder = 3
              OnClick = b_saveClick
            end
          end
        end
      end
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    Left = 152
    Top = 329
  end
  object cds_insert: TClientDataSet
    Aggregates = <>
    CommandText = 
      'insert into DB2ADMIN.PBT_REFER (ROWORDER, PB_CMP_CD, OP_HN, OP_R' +
      'EFER_NO, IP_AN, PTNAME, OP_VISIT_NO, OP_VISIT_DATE, OP_ASGN_NO, ' +
      'OP_ASGN_DATE, PB_REFER_IO, PB_REFER_DATE, OP_REFER_FROM_CMP_CD, ' +
      'OP_REFER_IN_CMP_DES, OP_REFER_HISTORY, OP_REFER_DIAGNOSES, OP_RE' +
      'FER_TREATMENT, OP_CASE_REFER, OP_CASE_REFER_OTHER, OP_REFER_OUT_' +
      'STS, OP_REFER_OUT_DR_CD, OP_REFER_IN_STS, OP_REFER_IN_DR_CD, OP_' +
      'IN_CONTAGIOUS_DISEASE_STS, OP_IN_CONTAGIOUS_DISEASE, OP_OUT_CONT' +
      'AGIOUS_DISEASE_STS, OP_OUT_CONTAGIOUS_DISEASE, PB_USER_CREATE, P' +
      'B_USER_LAST, PB_USER_NOW, PB_NOW)values (:ROWORDER, :PB_CMP_CD, ' +
      ':OP_HN, :OP_REFER_NO, :IP_AN, :PTNAME, :OP_VISIT_NO, :OP_VISIT_D' +
      'ATE, :OP_ASGN_NO, :OP_ASGN_DATE, :PB_REFER_IO, :PB_REFER_DATE, :' +
      'OP_REFER_FROM_CMP_CD, :OP_REFER_IN_CMP_DES, :OP_REFER_HISTORY, :' +
      'OP_REFER_DIAGNOSES, :OP_REFER_TREATMENT, :OP_CASE_REFER, :OP_CAS' +
      'E_REFER_OTHER, :OP_REFER_OUT_STS, :OP_REFER_OUT_DR_CD, :OP_REFER' +
      '_IN_STS, :OP_REFER_IN_DR_CD, :OP_IN_CONTAGIOUS_DISEASE_STS, :OP_' +
      'IN_CONTAGIOUS_DISEASE, :OP_OUT_CONTAGIOUS_DISEASE_STS, :OP_OUT_C' +
      'ONTAGIOUS_DISEASE, :PB_USER_CREATE, :PB_USER_LAST, :PB_USER_NOW,' +
      ' :PB_NOW)'
    Params = <
      item
        DataType = ftUnknown
        Name = 'PB_CMP_CD'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_HN'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ROWORDER'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_NO'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'IP_AN'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PTNAME'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_VISIT_NO'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_VISIT_DATE'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_ASGN_NO'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_ASGN_DATE'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PB_REFER_IO'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PB_REFER_DATE'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_FROM_CMP_CD'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_IN_CMP_DES'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_HISTORY'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_DIAGNOSES'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_TREATMENT'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_CASE_REFER'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_CASE_REFER_OTHER'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_OUT_STS'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_OUT_DR_CD'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_IN_STS'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_REFER_IN_DR_CD'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_IN_CONTAGIOUS_DISEASE_STS'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_IN_CONTAGIOUS_DISEASE'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_OUT_CONTAGIOUS_DISEASE_STS'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OP_OUT_CONTAGIOUS_DISEASE'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PB_USER_CREATE'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PB_USER_LAST'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PB_USER_NOW'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PB_NOW'
        ParamType = ptUnknown
      end>
    ProviderName = 'dsp_cmd'
    RemoteServer = sc_connect
    Left = 162
    Top = 191
    object cds_insertROWORDER: TFloatField
      FieldName = 'ROWORDER'
    end
    object cds_insertPB_CMP_CD: TStringField
      FieldName = 'PB_CMP_CD'
    end
    object cds_insertOP_HN: TStringField
      FieldName = 'OP_HN'
    end
    object cds_insertOP_REFER_NO: TStringField
      FieldName = 'OP_REFER_NO'
    end
    object cds_insertIP_AN: TStringField
      FieldName = 'IP_AN'
    end
    object cds_insertPTNAME: TStringField
      FieldName = 'PTNAME'
      Size = 100
    end
    object cds_insertOP_VISIT_NO: TIntegerField
      FieldName = 'OP_VISIT_NO'
    end
    object cds_insertOP_VISIT_DATE: TDateField
      FieldName = 'OP_VISIT_DATE'
    end
    object cds_insertOP_ASGN_NO: TIntegerField
      FieldName = 'OP_ASGN_NO'
    end
    object cds_insertOP_ASGN_DATE: TDateField
      FieldName = 'OP_ASGN_DATE'
    end
    object cds_insertPB_REFER_IO: TStringField
      FieldName = 'PB_REFER_IO'
      Size = 1
    end
    object cds_insertPB_REFER_DATE: TDateField
      FieldName = 'PB_REFER_DATE'
    end
    object cds_insertOP_REFER_FROM_CMP_CD: TStringField
      FieldName = 'OP_REFER_FROM_CMP_CD'
    end
    object cds_insertOP_REFER_IN_CMP_DES: TStringField
      FieldName = 'OP_REFER_IN_CMP_DES'
      Size = 80
    end
    object cds_insertOP_REFER_HISTORY: TMemoField
      FieldName = 'OP_REFER_HISTORY'
      BlobType = ftMemo
      Size = 1
    end
    object cds_insertOP_REFER_DIAGNOSES: TMemoField
      FieldName = 'OP_REFER_DIAGNOSES'
      BlobType = ftMemo
      Size = 1
    end
    object cds_insertOP_REFER_TREATMENT: TMemoField
      FieldName = 'OP_REFER_TREATMENT'
      BlobType = ftMemo
      Size = 1
    end
    object cds_insertOP_CASE_REFER: TStringField
      FieldName = 'OP_CASE_REFER'
      Size = 255
    end
    object cds_insertOP_CASE_REFER_OTHER: TStringField
      FieldName = 'OP_CASE_REFER_OTHER'
      Size = 255
    end
    object cds_insertOP_REFER_OUT_STS: TStringField
      FieldName = 'OP_REFER_OUT_STS'
      Size = 5
    end
    object cds_insertOP_REFER_OUT_DR_CD: TStringField
      FieldName = 'OP_REFER_OUT_DR_CD'
    end
    object cds_insertOP_REFER_IN_STS: TStringField
      FieldName = 'OP_REFER_IN_STS'
      Size = 5
    end
    object cds_insertOP_REFER_IN_DR_CD: TStringField
      FieldName = 'OP_REFER_IN_DR_CD'
      Size = 100
    end
    object cds_insertOP_IN_CONTAGIOUS_DISEASE_STS: TStringField
      FieldName = 'OP_IN_CONTAGIOUS_DISEASE_STS'
      Size = 1
    end
    object cds_insertOP_IN_CONTAGIOUS_DISEASE: TMemoField
      FieldName = 'OP_IN_CONTAGIOUS_DISEASE'
      BlobType = ftMemo
      Size = 1
    end
    object cds_insertOP_OUT_CONTAGIOUS_DISEASE_STS: TStringField
      FieldName = 'OP_OUT_CONTAGIOUS_DISEASE_STS'
      Size = 1
    end
    object cds_insertOP_OUT_CONTAGIOUS_DISEASE: TMemoField
      FieldName = 'OP_OUT_CONTAGIOUS_DISEASE'
      BlobType = ftMemo
      Size = 1
    end
    object cds_insertPB_USER_CREATE: TStringField
      FieldName = 'PB_USER_CREATE'
    end
    object cds_insertPB_USER_LAST: TStringField
      FieldName = 'PB_USER_LAST'
    end
    object cds_insertPB_USER_NOW: TStringField
      FieldName = 'PB_USER_NOW'
    end
    object cds_insertPB_NOW: TDateTimeField
      FieldName = 'PB_NOW'
    end
  end
  object sc_connect: TSocketConnection
    ServerGUID = '{B0D43C4D-83BB-4249-8556-536DA0195C59}'
    ServerName = 'AppFinanceXCBDEServII7.Data'
    Host = '127.0.0.1'
    Port = 5555
    Left = 73
    Top = 189
  end
  object cds_select: TClientDataSet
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
    RemoteServer = sc_connect
    Left = 160
    Top = 242
    object cds_selectROWORDER: TFloatField
      FieldName = 'ROWORDER'
    end
    object cds_selectPB_CMP_CD: TStringField
      FieldName = 'PB_CMP_CD'
    end
    object cds_selectOP_HN: TStringField
      FieldName = 'OP_HN'
    end
    object cds_selectOP_REFER_NO: TStringField
      FieldName = 'OP_REFER_NO'
    end
    object cds_selectIP_AN: TStringField
      FieldName = 'IP_AN'
    end
    object cds_selectPTNAME: TStringField
      FieldName = 'PTNAME'
      Size = 100
    end
    object cds_selectOP_VISIT_NO: TIntegerField
      FieldName = 'OP_VISIT_NO'
    end
    object cds_selectOP_VISIT_DATE: TDateField
      FieldName = 'OP_VISIT_DATE'
    end
    object cds_selectOP_ASGN_NO: TIntegerField
      FieldName = 'OP_ASGN_NO'
    end
    object cds_selectOP_ASGN_DATE: TDateField
      FieldName = 'OP_ASGN_DATE'
    end
    object cds_selectPB_REFER_IO: TStringField
      FieldName = 'PB_REFER_IO'
      Size = 1
    end
    object cds_selectPB_REFER_DATE: TDateField
      FieldName = 'PB_REFER_DATE'
    end
    object cds_selectOP_REFER_FROM_CMP_CD: TStringField
      FieldName = 'OP_REFER_FROM_CMP_CD'
    end
    object cds_selectOP_REFER_IN_CMP_DES: TStringField
      FieldName = 'OP_REFER_IN_CMP_DES'
      Size = 80
    end
    object cds_selectOP_REFER_HISTORY: TMemoField
      FieldName = 'OP_REFER_HISTORY'
      BlobType = ftMemo
      Size = 1
    end
    object cds_selectOP_REFER_DIAGNOSES: TMemoField
      FieldName = 'OP_REFER_DIAGNOSES'
      BlobType = ftMemo
      Size = 1
    end
    object cds_selectOP_REFER_TREATMENT: TMemoField
      FieldName = 'OP_REFER_TREATMENT'
      BlobType = ftMemo
      Size = 1
    end
    object cds_selectOP_CASE_REFER: TStringField
      FieldName = 'OP_CASE_REFER'
      Size = 255
    end
    object cds_selectOP_CASE_REFER_OTHER: TStringField
      FieldName = 'OP_CASE_REFER_OTHER'
      Size = 255
    end
    object cds_selectOP_REFER_OUT_STS: TStringField
      FieldName = 'OP_REFER_OUT_STS'
      Size = 5
    end
    object cds_selectOP_REFER_OUT_DR_CD: TStringField
      FieldName = 'OP_REFER_OUT_DR_CD'
    end
    object cds_selectOP_REFER_IN_STS: TStringField
      FieldName = 'OP_REFER_IN_STS'
      Size = 5
    end
    object cds_selectOP_REFER_IN_DR_CD: TStringField
      FieldName = 'OP_REFER_IN_DR_CD'
      Size = 100
    end
    object cds_selectOP_IN_CONTAGIOUS_DISEASE_STS: TStringField
      FieldName = 'OP_IN_CONTAGIOUS_DISEASE_STS'
      Size = 1
    end
    object cds_selectOP_IN_CONTAGIOUS_DISEASE: TMemoField
      FieldName = 'OP_IN_CONTAGIOUS_DISEASE'
      BlobType = ftMemo
      Size = 1
    end
    object cds_selectOP_OUT_CONTAGIOUS_DISEASE_STS: TStringField
      FieldName = 'OP_OUT_CONTAGIOUS_DISEASE_STS'
      Size = 1
    end
    object cds_selectOP_OUT_CONTAGIOUS_DISEASE: TMemoField
      FieldName = 'OP_OUT_CONTAGIOUS_DISEASE'
      BlobType = ftMemo
      Size = 1
    end
    object cds_selectPB_USER_CREATE: TStringField
      FieldName = 'PB_USER_CREATE'
    end
    object cds_selectPB_USER_LAST: TStringField
      FieldName = 'PB_USER_LAST'
    end
    object cds_selectPB_USER_NOW: TStringField
      FieldName = 'PB_USER_NOW'
    end
    object cds_selectPB_NOW: TDateTimeField
      FieldName = 'PB_NOW'
    end
  end
  object ds_select: TDataSource
    DataSet = cds_select
    Left = 215
    Top = 241
  end
  object cds_datatimeserver: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_getdatetime'
    RemoteServer = sc_connect
    Left = 75
    Top = 253
  end
end
