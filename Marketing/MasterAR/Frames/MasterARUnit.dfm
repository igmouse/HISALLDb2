object FraMarterAR: TFraMarterAR
  Left = 0
  Top = 0
  Width = 853
  Height = 526
  Align = alClient
  TabOrder = 0
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 853
    Height = 526
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    LookAndFeel.Kind = lfOffice11
    TabOrder = 0
    ClientRectBottom = 522
    ClientRectLeft = 2
    ClientRectRight = 849
    ClientRectTop = 2
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 847
        Height = 33
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object Label1: TLabel
          Left = 9
          Top = 9
          Width = 34
          Height = 13
          Alignment = taRightJustify
          Caption = #3610#3619#3636#3625#3633#3607' :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          Transparent = True
        end
        object e_company_cd: THisButtonEdit
          Left = 45
          Top = 6
          HISProperties.DataSource = dm_marketing.ds_ar
          HISProperties.Lookup = e_company_des
          HISProperties.FieldsName = 'ar_cd;ar_des'
          HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
          HISProperties.FieldsEngCaption = 'Code;Description'
          HISProperties.ReturnValue = 'ar_cd'
          HISProperties.FieldsHeaderWidth = '80;400'
          HISProperties.DropDownWidth = 495
          HISProperties.DropDownHeight = 195
          HISProperties.PrimaryKey = 'ar_cd'
          HISProperties.NextEnter = True
          HISProperties.LookupField = 'ar_des'
          HISProperties.DefaultSearch = 1
          Properties.Buttons = <
            item
              Default = True
            end>
          StyleDisabled.Color = 16444124
          StyleDisabled.TextColor = clBlack
          TabOrder = 0
          Text = 'e_company_cd'
          OnKeyDown = e_company_cdKeyDown
          Width = 91
        end
        object e_company_des: TcxTextEdit
          Left = 137
          Top = 6
          Enabled = False
          StyleDisabled.Color = 16444124
          StyleDisabled.TextColor = clBlack
          TabOrder = 1
          Text = 'e_company_des'
          Width = 310
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 484
        Width = 847
        Height = 36
        Align = alBottom
        TabOrder = 1
        object b_insert: TcxButton
          Left = 9
          Top = 5
          Width = 74
          Height = 25
          Action = at_insert
          TabOrder = 0
          LookAndFeel.Kind = lfOffice11
        end
        object b_edit: TcxButton
          Left = 87
          Top = 5
          Width = 74
          Height = 25
          Action = at_edit
          TabOrder = 1
          LookAndFeel.Kind = lfOffice11
        end
        object b_delete: TcxButton
          Left = 164
          Top = 5
          Width = 74
          Height = 25
          Action = at_delete
          TabOrder = 2
          LookAndFeel.Kind = lfOffice11
        end
        object b_cancel: TcxButton
          Left = 241
          Top = 5
          Width = 74
          Height = 25
          Action = at_cancel
          TabOrder = 3
          LookAndFeel.Kind = lfOffice11
        end
        object b_save: TcxButton
          Left = 320
          Top = 5
          Width = 71
          Height = 25
          Action = at_save
          TabOrder = 4
          LookAndFeel.Kind = lfOffice11
        end
      end
      object ScrollBox1: TScrollBox
        Left = 0
        Top = 33
        Width = 847
        Height = 451
        Align = alClient
        TabOrder = 2
        object cxPageControl2: TcxPageControl
          Left = 0
          Top = 0
          Width = 1004
          Height = 900
          ActivePage = ts_panel
          HideTabs = True
          LookAndFeel.Kind = lfOffice11
          TabOrder = 0
          ClientRectBottom = 896
          ClientRectLeft = 2
          ClientRectRight = 1000
          ClientRectTop = 2
          object ts_panel: TcxTabSheet
            Caption = 'ts_panel'
            ImageIndex = 0
            object Label2: TLabel
              Left = 13
              Top = 29
              Width = 45
              Height = 13
              Caption = #3588#3635#3609#3635#3627#3609#3657#3634
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label3: TLabel
              Left = 10
              Top = 50
              Width = 67
              Height = 13
              Caption = #3594#3639#3656#3629#3610#3619#3636#3625#3633#3607'('#3652#3607#3618')'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label5: TLabel
              Left = 13
              Top = 281
              Width = 57
              Height = 13
              Caption = #3607#3637#3656#3629#3618#3641#3656#3623#3634#3591#3610#3636#3621' 1'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label6: TLabel
              Left = 13
              Top = 303
              Width = 43
              Height = 13
              Caption = #3592#3656#3634#3627#3609#3657#3634#3606#3638#3591
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label7: TLabel
              Left = 13
              Top = 236
              Width = 41
              Height = 13
              Caption = #3650#3607#3619#3624#3633#3614#3607#3660
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label8: TLabel
              Left = 224
              Top = 234
              Width = 17
              Height = 13
              Caption = 'Fax'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label10: TLabel
              Left = 13
              Top = 73
              Width = 64
              Height = 13
              Caption = #3610#3619#3636#3625#3633#3607#3607#3637#3656#3623#3634#3591#3610#3636#3621
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label17: TLabel
              Left = 14
              Top = 347
              Width = 52
              Height = 13
              Caption = #3612#3641#3657#3617#3637#3629#3635#3609#3634#3592' 1'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label18: TLabel
              Left = 13
              Top = 370
              Width = 53
              Height = 13
              Caption = #3612#3641#3657#3617#3637#3629#3635#3609#3634#3592' 2'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label26: TLabel
              Left = 13
              Top = 258
              Width = 65
              Height = 13
              Caption = #3611#3619#3632#3648#3616#3607#3610#3619#3636#3625#3633#3607
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label28: TLabel
              Left = 13
              Top = 96
              Width = 20
              Height = 13
              Caption = #3607#3637#3656#3629#3618#3641#3656
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label29: TLabel
              Left = 13
              Top = 120
              Width = 38
              Height = 13
              Caption = #3611#3619#3632#3648#3607#3624
              Font.Charset = THAI_CHARSET
              Font.Color = clBlack
              Font.Height = -9
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label31: TLabel
              Left = 14
              Top = 165
              Width = 29
              Height = 13
              Caption = #3629#3635#3648#3616#3629
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label33: TLabel
              Left = 13
              Top = 211
              Width = 62
              Height = 13
              Caption = #3619#3627#3633#3626#3652#3611#3619#3625#3603#3637#3618#3660
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label19: TLabel
              Left = 13
              Top = 392
              Width = 42
              Height = 13
              Caption = #3648#3591#3639#3656#3629#3609#3652#3586'3'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label20: TLabel
              Left = 13
              Top = 415
              Width = 42
              Height = 13
              Caption = #3648#3591#3639#3656#3629#3609#3652#3586'4'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label38: TLabel
              Left = 13
              Top = 437
              Width = 42
              Height = 13
              Caption = #3648#3591#3639#3656#3629#3609#3652#3586'5'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label4: TLabel
              Left = 13
              Top = 325
              Width = 34
              Height = 13
              Caption = #3612#3641#3657#3605#3636#3604#3605#3656#3629
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label51: TLabel
              Left = 146
              Top = 212
              Width = 104
              Height = 13
              Caption = #3648#3621#3586#3611#3619#3632#3592#3635#3605#3633#3623#3612#3641#3657#3648#3626#3637#3618#3616#3634#3625#3637
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label12: TLabel
              Left = 399
              Top = 166
              Width = 41
              Height = 13
              Caption = #3648#3591#3639#3656#3629#3609#3652#3586'1'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label14: TLabel
              Left = 399
              Top = 189
              Width = 42
              Height = 13
              Caption = #3648#3591#3639#3656#3629#3609#3652#3586'2'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label23: TLabel
              Left = 399
              Top = 119
              Width = 50
              Height = 13
              Caption = #3627#3617#3634#3618#3648#3627#3605#3640'1'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label24: TLabel
              Left = 399
              Top = 143
              Width = 51
              Height = 13
              Caption = #3627#3617#3634#3618#3648#3627#3605#3640'2'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label25: TLabel
              Left = 399
              Top = 213
              Width = 80
              Height = 13
              Caption = #3623#3633#3609#3607#3637#3656#3648#3619#3636#3656#3617#3607#3635#3626#3633#3597#3597#3634
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label9: TLabel
              Left = 399
              Top = 240
              Width = 77
              Height = 13
              Caption = #3623#3633#3609#3607#3637#3656#3626#3636#3657#3609#3626#3640#3604#3626#3633#3597#3597#3634
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label21: TLabel
              Left = 399
              Top = 410
              Width = 80
              Height = 13
              Caption = #3619#3627#3633#3626#3626#3606#3634#3609#3607#3637#3656#3626#3656#3591#3586#3629#3591
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label43: TLabel
              Left = 577
              Top = 385
              Width = 53
              Height = 13
              Caption = #3619#3627#3633#3626#3612#3641#3657#3605#3636#3604#3605#3656#3629
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label44: TLabel
              Left = 577
              Top = 410
              Width = 77
              Height = 13
              Caption = #3619#3627#3633#3626#3586#3609#3626#3656#3591#3648#3619#3636#3656#3617#3605#3657#3609
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label48: TLabel
              Left = 399
              Top = 439
              Width = 49
              Height = 13
              Caption = #3618#3629#3604#3623#3591#3648#3591#3636#3609
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label49: TLabel
              Left = 577
              Top = 439
              Width = 73
              Height = 13
              Caption = #3618#3629#3604#3623#3591#3648#3591#3636#3609#3626#3641#3591#3626#3640#3604
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label54: TLabel
              Left = 577
              Top = 360
              Width = 81
              Height = 13
              Caption = #3619#3627#3633#3626#3611#3619#3632#3648#3616#3607#3621#3641#3585#3588#3657#3634
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label55: TLabel
              Left = 399
              Top = 360
              Width = 64
              Height = 13
              Caption = #3619#3627#3633#3626#3585#3621#3640#3656#3617#3621#3641#3585#3588#3657#3634
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label56: TLabel
              Left = 399
              Top = 385
              Width = 67
              Height = 13
              Caption = #3619#3627#3633#3626#3585#3621#3640#3656#3617#3621#3641#3585#3627#3609#3637#3657
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label16: TLabel
              Left = 600
              Top = 242
              Width = 74
              Height = 13
              Caption = #3592#3635#3609#3623#3609#3614#3609#3633#3585#3591#3634#3609
            end
            object Label40: TLabel
              Left = 398
              Top = 73
              Width = 73
              Height = 13
              Caption = #3619#3627#3633#3626#3626#3656#3623#3609#3621#3604' IPD'
              Transparent = True
            end
            object Label39: TLabel
              Left = 392
              Top = 48
              Width = 78
              Height = 13
              Caption = #3619#3627#3633#3626#3626#3656#3623#3609#3621#3604' OPD'
              Transparent = True
            end
            object Label11: TLabel
              Left = 13
              Top = 143
              Width = 31
              Height = 13
              Caption = #3592#3633#3591#3627#3623#3633#3604
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label13: TLabel
              Left = 15
              Top = 187
              Width = 25
              Height = 13
              Caption = #3605#3635#3610#3621
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label15: TLabel
              Left = 13
              Top = 6
              Width = 19
              Height = 13
              Caption = #3619#3627#3633#3626
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object DateTimePicker1: TDateTimePicker
              Left = 483
              Top = 211
              Width = 85
              Height = 21
              Date = 37032.612366435180000000
              Time = 37032.612366435180000000
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 17
            end
            object DateTimePicker2: TDateTimePicker
              Left = 483
              Top = 237
              Width = 87
              Height = 21
              Date = 37259.701947106480000000
              Time = 37259.701947106480000000
              TabOrder = 22
            end
            object BitBtn12: TBitBtn
              Left = 733
              Top = 94
              Width = 17
              Height = 20
              Caption = 'F4'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 23
              Visible = False
            end
            object BitBtn13: TBitBtn
              Left = 733
              Top = 117
              Width = 17
              Height = 20
              Caption = 'F4'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 24
              Visible = False
            end
            object RadioGroup2: TRadioGroup
              Left = 463
              Top = 302
              Width = 90
              Height = 51
              Caption = #3611#3619#3632#3648#3616#3607
              ItemIndex = 0
              Items.Strings = (
                #3610#3640#3588#3588#3621#3608#3619#3619#3617#3604#3634
                #3609#3636#3605#3636#3610#3640#3588#3588#3621)
              TabOrder = 28
            end
            object RadioGroup3: TRadioGroup
              Left = 558
              Top = 302
              Width = 90
              Height = 52
              Caption = #3611#3619#3632#3648#3616#3607
              ItemIndex = 0
              Items.Strings = (
                #3621#3641#3585#3588#3657#3634
                #3621#3641#3585#3627#3609#3637#3657)
              TabOrder = 29
            end
            object RadioGroup4: TRadioGroup
              Left = 653
              Top = 302
              Width = 80
              Height = 51
              Caption = #3611#3619#3632#3648#3616#3607
              ItemIndex = 0
              Items.Strings = (
                'InActive'
                'Active')
              TabOrder = 30
            end
            object CheckBox1: TCheckBox
              Left = 583
              Top = 209
              Width = 62
              Height = 16
              Caption = #3619#3632#3610#3640#3623#3633#3609#3607#3637#3656
              TabOrder = 36
            end
            object BitBtn19: TBitBtn
              Left = 733
              Top = 161
              Width = 17
              Height = 21
              Caption = 'F4'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 37
              Visible = False
            end
            object BitBtn18: TBitBtn
              Left = 733
              Top = 139
              Width = 17
              Height = 20
              Caption = 'F4'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 38
              Visible = False
            end
            object BitBtn10: TBitBtn
              Left = 502
              Top = 46
              Width = 16
              Height = 20
              Caption = 'F4'
              TabOrder = 42
            end
            object BitBtn11: TBitBtn
              Left = 502
              Top = 69
              Width = 16
              Height = 19
              Caption = 'F4'
              TabOrder = 43
            end
            object Edit19: TcxTextEdit
              Left = 683
              Top = 239
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 39
              Width = 42
            end
            object Label42: TcxTextEdit
              Left = 517
              Top = 68
              TabOrder = 40
              Text = 'Label42'
              Width = 209
            end
            object Label41: TcxTextEdit
              Left = 517
              Top = 45
              TabOrder = 41
              Text = 'Label41'
              Width = 209
            end
            object e_ctry_cd: THisButtonEdit
              Left = 85
              Top = 115
              HISProperties.DataSource = dm_marketing.ds_ctry
              HISProperties.Lookup = e_ctry_des
              HISProperties.FieldsName = 'pb_ctry_cd;pb_ctry_des'
              HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
              HISProperties.FieldsEngCaption = '"Code";"Description"'
              HISProperties.ReturnValue = 'pb_ctry_cd'
              HISProperties.FieldsHeaderWidth = '80;300'
              HISProperties.DropDownWidth = 395
              HISProperties.DropDownHeight = 195
              HISProperties.PrimaryKey = 'pb_ctry_cd'
              HISProperties.NextEnter = True
              HISProperties.LookupField = 'pb_ctry_des'
              HISProperties.DefaultSearch = 1
              Properties.Buttons = <
                item
                  Default = True
                end>
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 46
              OnExit = Edit26Exit
              Width = 67
            end
            object e_prov_cd: THisButtonEdit
              Left = 85
              Top = 138
              HISProperties.DataSource = dm_marketing.ds_prov
              HISProperties.Lookup = e_prov_des
              HISProperties.FieldsName = 'pb_prov_cd;pb_prov_des'
              HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
              HISProperties.FieldsEngCaption = '"Code";"Description"'
              HISProperties.ReturnValue = 'pb_prov_cd'
              HISProperties.FieldsHeaderWidth = '80;300'
              HISProperties.DropDownWidth = 395
              HISProperties.DropDownHeight = 195
              HISProperties.PrimaryKey = 'pb_prov_cd'
              HISProperties.NextEnter = True
              HISProperties.LookupField = 'pb_prov_des'
              HISProperties.DefaultSearch = 1
              Properties.Buttons = <
                item
                  Default = True
                end>
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 47
              OnExit = Edit27Exit
              Width = 67
            end
            object e_ampr_cd: THisButtonEdit
              Left = 85
              Top = 161
              HISProperties.DataSource = dm_marketing.ds_ampr
              HISProperties.Lookup = e_ampr_des
              HISProperties.FieldsName = 'pb_ampr_cd;pb_ampr_des'
              HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
              HISProperties.FieldsEngCaption = '"Code";"Description"'
              HISProperties.ReturnValue = 'pb_ampr_cd'
              HISProperties.FieldsHeaderWidth = '80;300'
              HISProperties.DropDownWidth = 395
              HISProperties.DropDownHeight = 195
              HISProperties.PrimaryKey = 'pb_ampr_cd'
              HISProperties.NextEnter = True
              HISProperties.LookupField = 'pb_ampr_des'
              HISProperties.DefaultSearch = 1
              Properties.Buttons = <
                item
                  Default = True
                end>
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 48
              OnExit = Edit28Exit
              Width = 67
            end
            object e_dist_cd: THisButtonEdit
              Left = 85
              Top = 184
              HISProperties.DataSource = dm_marketing.ds_dist
              HISProperties.Lookup = e_dist_des
              HISProperties.FieldsName = 'pb_dist_cd;pb_dist_des'
              HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
              HISProperties.FieldsEngCaption = '"Code";"Description"'
              HISProperties.ReturnValue = 'pb_dist_cd'
              HISProperties.FieldsHeaderWidth = '80;300'
              HISProperties.DropDownWidth = 395
              HISProperties.DropDownHeight = 195
              HISProperties.PrimaryKey = 'pb_dist_cd'
              HISProperties.NextEnter = True
              HISProperties.LookupField = 'pb_dist_des'
              HISProperties.DefaultSearch = 1
              Properties.Buttons = <
                item
                  Default = True
                end>
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 49
              Width = 67
            end
            object e_ctry_des: TcxTextEdit
              Left = 153
              Top = 115
              Enabled = False
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 50
              Width = 225
            end
            object e_prov_des: TcxTextEdit
              Left = 153
              Top = 138
              Enabled = False
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 51
              Width = 225
            end
            object e_ampr_des: TcxTextEdit
              Left = 153
              Top = 161
              Enabled = False
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 52
              Width = 225
            end
            object e_dist_des: TcxTextEdit
              Left = 153
              Top = 184
              Enabled = False
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 53
              Width = 225
            end
            object Edit24: THisButtonEdit
              Left = 85
              Top = 254
              HISProperties.Lookup = e_dist_des
              HISProperties.FieldsName = 'pb_dist_cd;pb_dist_des'
              HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
              HISProperties.FieldsEngCaption = '"Code";"Description"'
              HISProperties.ReturnValue = 'pb_dist_cd'
              HISProperties.FieldsHeaderWidth = '80;300'
              HISProperties.DropDownWidth = 395
              HISProperties.DropDownHeight = 195
              HISProperties.PrimaryKey = 'pb_dist_cd'
              HISProperties.NextEnter = True
              HISProperties.LookupField = 'pb_dist_des'
              HISProperties.DefaultSearch = 1
              Properties.Buttons = <
                item
                  Default = True
                end>
              StyleDisabled.Color = 16444124
              StyleDisabled.TextColor = clBlack
              TabOrder = 54
              Width = 67
            end
            object Edit2: TcxTextEdit
              Left = 85
              Top = 24
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 0
              Text = 'Edit2'
              Width = 82
            end
            object Edit3: TcxTextEdit
              Left = 85
              Top = 46
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 1
              Text = 'Edit3'
              Width = 292
            end
            object Edit4: TcxTextEdit
              Left = 85
              Top = 69
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 2
              Text = 'Edit4'
              Width = 293
            end
            object Edit6: TcxTextEdit
              Left = 85
              Top = 277
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 3
              Text = 'Edit6'
              Width = 644
            end
            object Edit7: TcxTextEdit
              Left = 85
              Top = 300
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 4
              Text = 'Edit7'
              Width = 293
            end
            object Edit8: TcxTextEdit
              Left = 85
              Top = 231
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 5
              Text = 'Edit8'
              Width = 130
            end
            object Edit9: TcxTextEdit
              Left = 253
              Top = 231
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 6
              Text = 'Edit9'
              Width = 125
            end
            object Edit14: TcxTextEdit
              Left = 85
              Top = 344
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 7
              Text = 'Edit14'
              Width = 293
            end
            object Edit15: TcxTextEdit
              Left = 85
              Top = 366
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 8
              Text = 'Edit15'
              Width = 293
            end
            object Edit16: TcxTextEdit
              Left = 85
              Top = 388
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 9
              Text = 'Edit16'
              Width = 293
            end
            object Edit17: TcxTextEdit
              Left = 85
              Top = 411
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 10
              Text = 'Edit17'
              Width = 293
            end
            object Edit18: TcxTextEdit
              Left = 85
              Top = 433
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 11
              Text = 'Edit18'
              Width = 293
            end
            object Edit25: TcxTextEdit
              Left = 85
              Top = 92
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 12
              Text = 'Edit25'
              Width = 641
            end
            object Edit30: TcxTextEdit
              Left = 85
              Top = 208
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 13
              Text = 'Edit30'
              Width = 57
            end
            object Label27: TcxTextEdit
              Left = 153
              Top = 254
              TabOrder = 14
              Text = 'Label27'
              Width = 225
            end
            object Edit5: TcxTextEdit
              Left = 85
              Top = 322
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 15
              Text = 'Edit5'
              Width = 293
            end
            object Edit36: TcxTextEdit
              Left = 253
              Top = 208
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 16
              Text = 'Edit36'
              Width = 125
            end
            object Edit11: TcxTextEdit
              Left = 450
              Top = 162
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 18
              Text = 'Edit11'
              Width = 276
            end
            object Edit13: TcxTextEdit
              Left = 450
              Top = 185
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 19
              Text = 'Edit13'
              Width = 276
            end
            object Edit20: TcxTextEdit
              Left = 450
              Top = 116
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 20
              Text = 'Edit20'
              Width = 276
            end
            object Edit21: TcxTextEdit
              Left = 450
              Top = 139
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 21
              Text = 'Edit21'
              Width = 276
            end
            object Edit31: TcxTextEdit
              Left = 480
              Top = 407
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 25
              Text = 'Edit31'
              Width = 75
            end
            object Edit32: TcxTextEdit
              Left = 658
              Top = 381
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 26
              Text = 'Edit32'
              Width = 72
            end
            object Edit33: TcxTextEdit
              Left = 658
              Top = 407
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 27
              Text = 'Edit33'
              Width = 72
            end
            object Edit34: TcxTextEdit
              Left = 480
              Top = 432
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 31
              Text = 'Edit34'
              Width = 75
            end
            object Edit35: TcxTextEdit
              Left = 658
              Top = 432
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 32
              Text = 'Edit35'
              Width = 72
            end
            object Edit39: TcxTextEdit
              Left = 658
              Top = 356
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 33
              Text = 'Edit39'
              Width = 72
            end
            object Edit40: TcxTextEdit
              Left = 480
              Top = 356
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 34
              Text = 'Edit40'
              Width = 75
            end
            object Edit41: TcxTextEdit
              Left = 481
              Top = 381
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 35
              Text = 'Edit41'
              Width = 75
            end
            object Edit38: TcxTextEdit
              Left = 472
              Top = 68
              TabOrder = 44
              Text = 'Edit38'
              Width = 31
            end
            object Edit37: TcxTextEdit
              Left = 472
              Top = 45
              TabOrder = 45
              Text = 'Edit37'
              Width = 31
            end
            object Edit1: TcxTextEdit
              Left = 85
              Top = 2
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'MS Sans Serif'
              Style.Font.Style = []
              TabOrder = 55
              Text = 'Edit1'
              Width = 82
            end
          end
        end
      end
    end
  end
  object ActionList1: TActionList
    Left = 418
    Top = 499
    object at_insert: TAction
      Caption = #3648#3614#3636#3656#3617
      OnExecute = at_insertExecute
    end
    object at_edit: TAction
      Caption = #3649#3585#3657#3652#3586
      OnExecute = at_editExecute
    end
    object at_delete: TAction
      Caption = #3621#3610
    end
    object at_cancel: TAction
      Caption = #3618#3585#3648#3621#3636#3585
      OnExecute = at_cancelExecute
    end
    object at_save: TAction
      Caption = #3610#3633#3609#3607#3638#3585
      OnExecute = at_saveExecute
    end
  end
  object cds_marketing: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 130
    Top = 462
  end
  object ds_marketing: TDataSource
    DataSet = cds_marketing
    Left = 255
    Top = 561
  end
  object siLang1: TsiLang
    Version = '6.0.1'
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
    Left = 510
    Top = 50
    TranslationData = {
      737443617074696F6E730D0A6378546162536865657431016378546162536865
      657431010D0A50616E656C3201010D0A4C6162656C3101BAC3D4C9D1B7203A01
      0D0A50616E656C3101010D0A74735F70616E656C0174735F70616E656C010D0A
      61745F696E7365727401E0BED4E8C1010D0A61745F6564697401E1A1E9E4A201
      0D0A61745F64656C65746501C5BA010D0A61745F63616E63656C01C2A1E0C5D4
      A1010D0A61745F7361766501BAD1B9B7D6A1010D0A737448696E74730D0A5446
      72614D6172746572415201010D0A637850616765436F6E74726F6C3101010D0A
      637854616253686565743101010D0A50616E656C3201010D0A4C6162656C3101
      010D0A655F636F6D70616E795F636401010D0A655F636F6D70616E795F646573
      01010D0A50616E656C3101010D0A5363726F6C6C426F783101010D0A63785061
      6765436F6E74726F6C3201010D0A74735F70616E656C01010D0A61745F696E73
      65727401010D0A61745F6564697401010D0A61745F64656C65746501010D0A61
      745F63616E63656C01010D0A61745F7361766501010D0A7374446973706C6179
      4C6162656C730D0A7374466F6E74730D0A544672614D61727465724152014D53
      2053616E73205365726966010D0A4C6162656C31014D532053616E7320536572
      6966010D0A73744D756C74694C696E65730D0A655F636F6D70616E795F63642E
      50726F706572746965732E4C6F6F6B75704974656D7301010D0A655F636F6D70
      616E795F6465732E50726F706572746965732E4C6F6F6B75704974656D730101
      0D0A7374446C677343617074696F6E730D0A5761726E696E67015761726E696E
      6701010D0A4572726F72014572726F7201010D0A496E666F726D6174696F6E01
      496E666F726D6174696F6E01010D0A436F6E6669726D01436F6E6669726D0101
      0D0A596573012659657301010D0A4E6F01264E6F01010D0A4F4B014F4B01010D
      0A43616E63656C0143616E63656C01010D0A41626F7274012641626F72740101
      0D0A52657472790126526574727901010D0A49676E6F7265012649676E6F7265
      01010D0A416C6C0126416C6C01010D0A4E6F20546F20416C6C014E266F20746F
      20416C6C01010D0A59657320546F20416C6C0159657320746F2026416C6C0101
      0D0A48656C70012648656C7001010D0A7374537472696E67730D0A73744F7468
      6572537472696E67730D0A655F636F6D70616E795F63642E50726F7065727469
      65732E456469744D61736B01010D0A655F636F6D70616E795F63642E50726F70
      6572746965732E496D654E616D6501010D0A655F636F6D70616E795F63642E54
      65787401655F636F6D70616E795F6364010D0A655F636F6D70616E795F646573
      2E50726F706572746965732E496D654E616D6501010D0A655F636F6D70616E79
      5F6465732E5465787401655F636F6D70616E795F646573010D0A6364735F6D61
      726B6574696E672E436F6D6D616E645465787401010D0A6364735F6D61726B65
      74696E672E46696C74657201010D0A6364735F6D61726B6574696E672E496E64
      65784669656C644E616D657301010D0A6364735F6D61726B6574696E672E5072
      6F76696465724E616D65016473705F636D64010D0A73744C6F63616C65730D0A
      7374436F6C6C656374696F6E730D0A655F636F6D70616E795F63642E50726F70
      6572746965732E427574746F6E735B305D2E43617074696F6E01010D0A737443
      686172536574730D0A544672614D617274657241520144454641554C545F4348
      4152534554010D0A4C6162656C310144454641554C545F43484152534554010D
      0A}
  end
  object SocketBC: TSocketConnection
    ServerName = 'AccountAppSQL.data'
    Host = 'server2'
    Port = 8889
    Left = 289
    Top = 422
  end
  object QBccount: TClientDataSet
    Aggregates = <>
    CommandText = 'select count(*)no from bcapotherdebt where docno='#39'14808/0046'#39
    Params = <>
    ProviderName = 'sqlcmd'
    RemoteServer = SocketBC
    Left = 339
    Top = 461
  end
  object QBCExec: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'sqlcmd'
    RemoteServer = SocketBC
    Left = 339
    Top = 510
  end
end
