object FraCheckUp: TFraCheckUp
  Left = 0
  Top = 0
  Width = 443
  Height = 275
  Align = alClient
  TabOrder = 0
  object Panel3: TPanel
    Left = 354
    Top = 0
    Width = 89
    Height = 275
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object g_detail: TcxGrid
      Left = 0
      Top = 158
      Width = 89
      Height = 117
      Align = alClient
      TabOrder = 0
      LookAndFeel.Kind = lfOffice11
      object cxGridDBTableView1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = ds_detail
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '#,##0.00'
            Kind = skSum
            FieldName = 'item_price'
            Column = cxGridDBTableView1Price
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
        Styles.ContentOdd = cxStyle1
        object cxGridDBTableView1Type_cd: TcxGridDBColumn
          Caption = #3585#3621#3640#3656#3617#3607#3635#3585#3634#3619
          DataBinding.FieldName = 'item_type'
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
        object cxGridDBTableView1Item_cd: TcxGridDBColumn
          Caption = #3619#3627#3633#3626#3607#3635#3585#3634#3619
          DataBinding.FieldName = 'item_cd'
          HeaderAlignmentHorz = taCenter
          Width = 98
        end
        object cxGridDBTableView1Item_thai: TcxGridDBColumn
          Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3616#3634#3625#3634#3652#3607#3618
          DataBinding.FieldName = 'item_des_thai'
          HeaderAlignmentHorz = taCenter
          Width = 253
        end
        object cxGridDBTableView1Item_england: TcxGridDBColumn
          Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3616#3634#3625#3634#3629#3633#3591#3585#3620#3625
          DataBinding.FieldName = 'item_des_eng'
          HeaderAlignmentHorz = taCenter
          Width = 153
        end
        object cxGridDBTableView1fn_cd: TcxGridDBColumn
          Caption = #3585#3634#3619#3648#3591#3636#3609
          DataBinding.FieldName = 'fn_cd'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'fn_cd'
          Properties.ListColumns = <
            item
              FieldName = 'fn_desthi'
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 179
        end
        object cxGridDBTableView1Price: TcxGridDBColumn
          Caption = #3619#3634#3588#3634
          DataBinding.FieldName = 'item_price'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '#,##0.00'
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = cxGridDBTableView1
      end
    end
    object g_head: TcxGrid
      Left = 0
      Top = 9
      Width = 89
      Height = 149
      Align = alTop
      TabOrder = 1
      LookAndFeel.Kind = lfOffice11
      LookAndFeel.NativeStyle = False
      object cxGridDBTableView2: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = ds_head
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
        Styles.ContentOdd = cxStyle1
        object cxGridDBTableView2Pack_cd: TcxGridDBColumn
          Caption = #3619#3627#3633#3626
          DataBinding.FieldName = 'Pack_cd'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBTableView2mk_begin_pack: TcxGridDBColumn
          Caption = #3623#3633#3609#3648#3619#3636#3656#3617#3605#3657#3609
          DataBinding.FieldName = 'mk_begin_pack'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object cxGridDBTableView2mk_end_pack: TcxGridDBColumn
          Caption = #3623#3633#3609#3626#3636#3657#3609#3626#3640#3604
          DataBinding.FieldName = 'mk_end_pack'
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object cxGridDBTableView2Pack_name: TcxGridDBColumn
          Caption = #3588#3635#3629#3608#3636#3610#3634#3618
          DataBinding.FieldName = 'pack_name'
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
        object cxGridDBTableView2ar_cd: TcxGridDBColumn
          Caption = #3619#3627#3633#3626#3621#3641#3585#3627#3609#3637#3657
          DataBinding.FieldName = 'ar_cd'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object cxGridDBTableView2ar_des: TcxGridDBColumn
          Caption = #3621#3641#3585#3627#3609#3637#3657
          DataBinding.FieldName = 'ar_cd'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'ar_cd'
          Properties.ListColumns = <
            item
              FieldName = 'ar_des'
            end>
          Properties.ListSource = ds_ar
          HeaderAlignmentHorz = taCenter
          Width = 258
        end
      end
      object cxGridLevel2: TcxGridLevel
        GridView = cxGridDBTableView2
      end
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 89
      Height = 9
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 346
    Top = 0
    Width = 8
    Height = 275
    HotZoneClassName = 'TcxSimpleStyle'
    Control = Panel1
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 346
    Height = 275
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 2
    object Label15: TLabel
      Left = 16
      Top = 12
      Width = 30
      Height = 13
      Caption = #3648#3621#3639#3629#3585' :'
      Transparent = True
    end
    object Label8: TLabel
      Left = 12
      Top = 35
      Width = 34
      Height = 13
      Caption = #3610#3619#3636#3625#3633#3607' :'
      Transparent = True
    end
    object Label1: TLabel
      Left = 366
      Top = 119
      Width = 47
      Height = 13
      Caption = #3619#3627#3633#3626#3621#3641#3585#3627#3609#3637#3657
      Transparent = True
      Visible = False
    end
    object Label3: TLabel
      Left = 9
      Top = 65
      Width = 19
      Height = 13
      Caption = #3619#3627#3633#3626
      Transparent = True
    end
    object Label4: TLabel
      Left = 91
      Top = 65
      Width = 43
      Height = 13
      Caption = #3588#3635#3629#3608#3636#3610#3634#3618
      Transparent = True
    end
    object Label5: TLabel
      Left = 11
      Top = 105
      Width = 48
      Height = 13
      Caption = #3605#3633#3657#3591#3649#3605#3656#3623#3633#3609#3607#3637#3656
      Transparent = True
    end
    object Label6: TLabel
      Left = 139
      Top = 105
      Width = 33
      Height = 13
      Caption = #3606#3638#3591#3623#3633#3609#3607#3637#3656
      Transparent = True
    end
    object Label7: TLabel
      Left = 449
      Top = 120
      Width = 71
      Height = 13
      Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3621#3641#3585#3627#3609#3637#3657
      Transparent = True
      Visible = False
    end
    object Label2: TLabel
      Left = 11
      Top = 180
      Width = 50
      Height = 13
      Caption = #3585#3621#3640#3656#3617#3607#3635#3585#3634#3619
      Transparent = True
    end
    object Label9: TLabel
      Left = 10
      Top = 254
      Width = 88
      Height = 13
      Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3616#3634#3625#3634#3652#3607#3618
      Transparent = True
    end
    object Label10: TLabel
      Left = 10
      Top = 293
      Width = 101
      Height = 13
      Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3616#3634#3625#3634#3629#3633#3591#3585#3620#3625
      Transparent = True
    end
    object Label11: TLabel
      Left = 9
      Top = 332
      Width = 23
      Height = 13
      Caption = #3619#3634#3588#3634
      Transparent = True
    end
    object Label12: TLabel
      Left = 19
      Top = 405
      Width = 55
      Height = 13
      Caption = #3619#3627#3633#3626#3585#3634#3619#3648#3591#3636#3609
      Transparent = True
      Visible = False
    end
    object Label13: TLabel
      Left = 404
      Top = 381
      Width = 79
      Height = 13
      Caption = #3588#3635#3629#3608#3636#3610#3634#3618#3585#3634#3619#3648#3591#3636#3609
      Transparent = True
      Visible = False
    end
    object Label14: TLabel
      Left = 11
      Top = 218
      Width = 67
      Height = 13
      Caption = #3619#3627#3633#3626#3585#3634#3619#3607#3635#3585#3634#3619
      Transparent = True
    end
    object RzGroupBox4: TPanel
      Left = 16
      Top = 494
      Width = 901
      Height = 44
      Alignment = taLeftJustify
      BevelWidth = 0
      TabOrder = 0
    end
    object cb_status: TcxComboBox
      Left = 49
      Top = 9
      Properties.Items.Strings = (
        #3610#3619#3636#3625#3633#3607#3621#3641#3585#3588#3657#3634
        #3610#3640#3588#3621#3607#3633#3623#3652#3611)
      Properties.OnChange = cb_statusPropertiesChange
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 1
      OnClick = cb_statusClick
      Width = 208
    end
    object e_company_cd: THisButtonEdit
      Left = 49
      Top = 33
      HISProperties.DataSource = ds_ar
      HISProperties.Lookup = cxTextEdit1
      HISProperties.siLangLink = siLang1
      HISProperties.FieldsName = 'ar_cd;ar_des'
      HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
      HISProperties.FieldsEngCaption = '"Code";"Description"'
      HISProperties.ReturnValue = 'ar_cd'
      HISProperties.FieldsHeaderWidth = '80;300'
      HISProperties.DropDownWidth = 395
      HISProperties.DropDownHeight = 195
      HISProperties.PrimaryKey = 'ar_cd'
      HISProperties.NextEnter = True
      HISProperties.LookupField = 'ar_des'
      HISProperties.DefaultSearch = 1
      Properties.Buttons = <
        item
          Default = True
        end>
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 2
      OnExit = e_company_cdExit
      Width = 80
    end
    object cxTextEdit1: TcxTextEdit
      Left = 129
      Top = 33
      Enabled = False
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 3
      Width = 185
    end
    object e_ar_cd: THisButtonEdit
      Tag = 2
      Left = 368
      Top = 134
      HISProperties.DropDownWidth = 395
      HISProperties.DropDownHeight = 195
      HISProperties.NextEnter = True
      HISProperties.DefaultSearch = 1
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      TabOrder = 4
      Text = 'e_ar_cd'
      Visible = False
      OnExit = e_ar_cdExit
      Width = 79
    end
    object e_pack_cd: TcxTextEdit
      Tag = 2
      Left = 10
      Top = 80
      Properties.MaxLength = 7
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 5
      OnKeyDown = e_packKeyDown
      Width = 79
    end
    object e_pack: TcxTextEdit
      Tag = 2
      Left = 91
      Top = 80
      Properties.MaxLength = 50
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 6
      Text = 'e_pack'
      OnKeyDown = e_packKeyDown
      Width = 226
    end
    object de_begin: TcxDateEdit
      Tag = 2
      Left = 10
      Top = 120
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 7
      OnKeyDown = e_packKeyDown
      Width = 121
    end
    object de_end: TcxDateEdit
      Tag = 2
      Left = 138
      Top = 120
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 8
      OnKeyDown = de_endKeyDown
      Width = 121
    end
    object b_cancel_h: TcxButton
      Left = 184
      Top = 146
      Width = 58
      Height = 25
      Action = ac_cancel_h
      TabOrder = 9
    end
    object b_delete_h: TcxButton
      Left = 127
      Top = 146
      Width = 56
      Height = 25
      Action = ac_delete_h
      TabOrder = 10
    end
    object b_edit_h: TcxButton
      Left = 68
      Top = 146
      Width = 57
      Height = 25
      Action = ac_edit_h
      TabOrder = 11
    end
    object b_add_h: TcxButton
      Left = 10
      Top = 146
      Width = 57
      Height = 25
      Action = ac_add_h
      TabOrder = 12
    end
    object cxLookupComboBox1: TcxLookupComboBox
      Left = 450
      Top = 134
      Enabled = False
      Properties.ListColumns = <>
      TabOrder = 13
      Visible = False
      Width = 226
    end
    object b_post_h: TcxButton
      Left = 243
      Top = 146
      Width = 58
      Height = 25
      Action = ac_post_h
      TabOrder = 14
    end
    object Button1: TButton
      Left = 189
      Top = 48
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 15
      Visible = False
      OnClick = Button1Click
    end
    object lbc_type: TcxLookupComboBox
      Tag = 1
      Left = 10
      Top = 195
      Properties.KeyFieldNames = 'pb_rec_cd'
      Properties.ListColumns = <
        item
          FieldName = 'pb_rec_cd'
        end
        item
          FieldName = 'pb_rec_des'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = ds_type
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 16
      OnExit = lbc_typeExit
      OnKeyDown = e_packKeyDown
      Width = 101
    end
    object e_item_thai: TcxTextEdit
      Tag = 1
      Left = 10
      Top = 270
      Properties.MaxLength = 80
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 17
      Text = 'e_item_thai'
      OnKeyDown = e_packKeyDown
      Width = 307
    end
    object e_item_england: TcxTextEdit
      Tag = 1
      Left = 9
      Top = 308
      Properties.MaxLength = 80
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 18
      Text = 'e_item_england'
      OnKeyDown = e_packKeyDown
      Width = 308
    end
    object e_price: TcxCurrencyEdit
      Tag = 1
      Left = 9
      Top = 347
      EditValue = 0.000000000000000000
      Properties.DisplayFormat = '0.00'
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 19
      OnKeyDown = e_packKeyDown
      Width = 72
    end
    object b_add_d: TcxButton
      Left = 9
      Top = 371
      Width = 61
      Height = 25
      Action = ac_add_d
      TabOrder = 20
    end
    object b_edit_d: TcxButton
      Left = 71
      Top = 371
      Width = 59
      Height = 25
      Action = ac_edit_d
      TabOrder = 21
    end
    object b_delete_d: TcxButton
      Left = 131
      Top = 371
      Width = 59
      Height = 25
      Action = ac_delete_d
      TabOrder = 22
    end
    object b_cencel_d: TcxButton
      Left = 191
      Top = 371
      Width = 57
      Height = 25
      Action = ac_cancel_d
      TabOrder = 23
    end
    object e_fn_pay_cd: THisButtonEdit
      Tag = 2
      Left = 19
      Top = 420
      HISProperties.DropDownWidth = 395
      HISProperties.DropDownHeight = 195
      HISProperties.NextEnter = True
      HISProperties.DefaultSearch = 1
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      TabOrder = 24
      Text = 'e_fn_pay_cd'
      Visible = False
      OnExit = e_fn_pay_cdExit
      Width = 89
    end
    object cxLookupComboBox2: TcxLookupComboBox
      Left = 404
      Top = 395
      Enabled = False
      Properties.ListColumns = <>
      TabOrder = 25
      Visible = False
      Width = 217
    end
    object cxLookupComboBox3: TcxLookupComboBox
      Left = 112
      Top = 195
      Enabled = False
      Properties.ListColumns = <>
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 26
      Visible = False
      Width = 204
    end
    object b_post_d: TcxButton
      Left = 249
      Top = 371
      Width = 57
      Height = 25
      Action = ac_post_d
      TabOrder = 27
    end
    object e_item_cd: THisButtonEdit
      Tag = 1
      Left = 10
      Top = 232
      HISProperties.Lookup = e_item_thai
      HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
      HISProperties.FieldsHeaderWidth = '80;300'
      HISProperties.DropDownWidth = 395
      HISProperties.DropDownHeight = 195
      HISProperties.NextEnter = True
      HISProperties.DefaultSearch = 1
      Properties.Buttons = <
        item
          Default = True
        end>
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.Color = 16444124
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.TextColor = clBlack
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 28
      Text = 'e_item_cd'
      OnEnter = lbc_typeExit
      OnExit = e_item_cdExit
      Width = 101
    end
    object cxButton1: TcxButton
      Left = 221
      Top = 425
      Width = 92
      Height = 25
      Caption = #3610#3633#3609#3607#3638#3585#3607#3633#3657#3591#3627#3617#3604
      TabOrder = 29
      OnClick = b_saveClick
    end
  end
  object ac_list: TActionList
    Left = 653
    Top = 90
    object ac_add_h: TAction
      Caption = #3648#3614#3636#3656#3617
      OnExecute = ac_add_hExecute
    end
    object ac_edit_h: TAction
      Caption = #3649#3585#3657#3652#3586
      OnExecute = ac_edit_hExecute
    end
    object ac_delete_h: TAction
      Caption = #3621#3610
      OnExecute = ac_delete_hExecute
    end
    object ac_cancel_h: TAction
      Caption = #3618#3585#3648#3621#3636#3585
      OnExecute = ac_cancel_hExecute
    end
    object ac_post_h: TAction
      Caption = #3610#3633#3609#3607#3638#3585
      OnExecute = ac_post_hExecute
    end
    object ac_add_d: TAction
      Caption = #3648#3614#3636#3656#3617
      OnExecute = ac_add_dExecute
    end
    object ac_edit_d: TAction
      Caption = #3649#3585#3657#3652#3586
      OnExecute = ac_edit_dExecute
    end
    object ac_cancel_d: TAction
      Caption = #3618#3585#3648#3621#3636#3585
      OnExecute = ac_cancel_dExecute
    end
    object ac_delete_d: TAction
      Caption = #3621#3610
      OnExecute = ac_delete_dExecute
    end
    object ac_post_d: TAction
      Caption = #3610#3633#3609#3607#3638#3585
      OnExecute = ac_post_dExecute
    end
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    BeforePost = cds_headBeforePost
    AfterScroll = cds_headAfterScroll
    Left = 389
    Top = 61
  end
  object ds_head: TDataSource
    DataSet = cds_head
    Left = 152
    Top = 83
  end
  object ds_detail: TDataSource
    DataSet = cds_detail
    Left = 447
    Top = 200
  end
  object cds_detail: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = cds_detailBeforePost
    AfterScroll = cds_detailAfterScroll
    Left = 391
    Top = 197
  end
  object ds_type: TDataSource
    DataSet = cds_type
    Left = 537
    Top = 180
  end
  object cds_type: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 535
    Top = 134
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 440
    Top = 278
  end
  object DataSource1: TDataSource
    Left = 387
    Top = 331
  end
  object DataSource2: TDataSource
    Left = 487
    Top = 334
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 319
    Top = 58
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 15846829
    end
  end
  object siLang1: TsiLang
    Version = '6.0.2'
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
    Left = 574
    Top = 239
    TranslationData = {
      737443617074696F6E730D0A61635F6164645F6401E0BED4E8C101416464010D
      0A61635F6164645F6401E0BED4E8C101416464010D0A61635F6164645F6801E0
      BED4E8C101416464010D0A61635F6164645F6801E0BED4E8C101416464010D0A
      61635F63616E63656C5F6401C2A1E0C5D4A10143616E63656C010D0A61635F63
      616E63656C5F6401C2A1E0C5D4A10143616E63656C010D0A61635F63616E6365
      6C5F6801C2A1E0C5D4A10143616E63656C010D0A61635F63616E63656C5F6801
      C2A1E0C5D4A10143616E63656C010D0A61635F64656C6574655F6401C5BA0144
      656C657465010D0A61635F64656C6574655F6401C5BA0144656C657465010D0A
      61635F64656C6574655F6801C5BA0144656C657465010D0A61635F64656C6574
      655F6801C5BA0144656C657465010D0A61635F656469745F6401E1A1E9E4A201
      45646974010D0A61635F656469745F6401E1A1E9E4A20145646974010D0A6163
      5F656469745F6801E1A1E9E4A20145646974010D0A61635F656469745F6801E1
      A1E9E4A20145646974010D0A61635F706F73745F6401BAD1B9B7D6A101536176
      65010D0A61635F706F73745F6401BAD1B9B7D6A10153617665010D0A61635F70
      6F73745F6801BAD1B9B7D6A10153617665010D0A61635F706F73745F6801BAD1
      B9B7D6A10153617665010D0A63784772696444425461626C655669657731666E
      5F636401A1D2C3E0A7D4B90146696E616E6365010D0A63784772696444425461
      626C655669657731666E5F636401A1D2C3E0A7D4B90146696E616E6365010D0A
      63784772696444425461626C6556696577314974656D5F636401C3CBD1CAB7D3
      A1D2C3014974656D20436F6465010D0A63784772696444425461626C65566965
      77314974656D5F636401C3CBD1CAB7D3A1D2C3014974656D20436F6465010D0A
      63784772696444425461626C6556696577314974656D5F656E676C616E6401A4
      D3CDB8D4BAD2C2C0D2C9D2CDD1A7A1C4C901456E67204465736372697074696F
      6E010D0A63784772696444425461626C6556696577314974656D5F656E676C61
      6E6401A4D3CDB8D4BAD2C2C0D2C9D2CDD1A7A1C4C901456E6720446573637269
      7074696F6E010D0A63784772696444425461626C6556696577314974656D5F74
      68616901A4D3CDB8D4BAD2C2C0D2C9D2E4B7C201546861692044657363726970
      74696F6E010D0A63784772696444425461626C6556696577314974656D5F7468
      616901A4D3CDB8D4BAD2C2C0D2C9D2E4B7C20154686169204465736372697074
      696F6E010D0A63784772696444425461626C655669657731507269636501C3D2
      A4D2015072696365010D0A63784772696444425461626C655669657731507269
      636501C3D2A4D2015072696365010D0A63784772696444425461626C65566965
      7731547970655F636401A1C5D8E8C1B7D3A1D2C30147726F7570010D0A637847
      72696444425461626C655669657731547970655F636401A1C5D8E8C1B7D3A1D2
      C30147726F7570010D0A63784772696444425461626C65566965773261725F63
      6401C3CBD1CAC5D9A1CBB9D5E901415220436F6465010D0A6378477269644442
      5461626C65566965773261725F636401C3CBD1CAC5D9A1CBB9D5E90141522043
      6F6465010D0A63784772696444425461626C65566965773261725F64657301C5
      D9A1CBB9D5E9014152010D0A63784772696444425461626C6556696577326172
      5F64657301C5D9A1CBB9D5E9014152010D0A63784772696444425461626C6556
      696577326D6B5F626567696E5F7061636B01C7D1B9E0C3D4E8C1B5E9B9014265
      67696E2044617465010D0A63784772696444425461626C6556696577326D6B5F
      626567696E5F7061636B01C7D1B9E0C3D4E8C1B5E9B901426567696E20446174
      65010D0A63784772696444425461626C6556696577326D6B5F656E645F706163
      6B01C7D1B9CAD4E9B9CAD8B401456E642044617465010D0A6378477269644442
      5461626C6556696577326D6B5F656E645F7061636B01C7D1B9CAD4E9B9CAD8B4
      01456E642044617465010D0A63784772696444425461626C6556696577325061
      636B5F636401C3CBD1CA01436F6465010D0A63784772696444425461626C6556
      696577325061636B5F636401C3CBD1CA01436F6465010D0A6378477269644442
      5461626C6556696577325061636B5F6E616D6501A4D3CDB8D4BAD2C201446573
      6372697074696F6E010D0A63784772696444425461626C655669657732506163
      6B5F6E616D6501A4D3CDB8D4BAD2C2014465736372697074696F6E010D0A6378
      477269644C6576656C310101010D0A6378477269644C6576656C310101010D0A
      6378477269644C6576656C320101010D0A6378477269644C6576656C32010101
      0D0A50616E656C310101010D0A50616E656C310101010D0A50616E656C330101
      010D0A50616E656C330101010D0A50616E656C320101010D0A737448696E7473
      0D0A54467261436865636B557001010D0A50616E656C330101010D0A675F6465
      7461696C0101010D0A675F686561640101010D0A50616E656C310101010D0A63
      7853706C6974746572310101010D0A61635F6164645F680101010D0A61635F65
      6469745F680101010D0A61635F64656C6574655F680101010D0A61635F63616E
      63656C5F680101010D0A61635F706F73745F680101010D0A61635F6164645F64
      0101010D0A61635F656469745F640101010D0A61635F63616E63656C5F640101
      010D0A61635F64656C6574655F640101010D0A61635F706F73745F640101010D
      0A50616E656C320101010D0A7374446973706C61794C6162656C730D0A737446
      6F6E74730D0A54467261436865636B5570014D532053616E7320536572696601
      4D532053616E73205365726966010D0A63785374796C6531014D532053616E73
      20536572696601010D0A73744D756C74694C696E65730D0A7374446C67734361
      7074696F6E730D0A5761726E696E67015761726E696E6701010D0A4572726F72
      014572726F7201010D0A496E666F726D6174696F6E01496E666F726D6174696F
      6E01010D0A436F6E6669726D01436F6E6669726D01010D0A5965730126596573
      01010D0A4E6F01264E6F01010D0A4F4B014F4B01010D0A43616E63656C014361
      6E63656C01010D0A41626F7274012641626F727401010D0A5265747279012652
      6574727901010D0A49676E6F7265012649676E6F726501010D0A416C6C012641
      6C6C01010D0A4E6F20546F20416C6C014E266F20746F20416C6C01010D0A5965
      7320546F20416C6C0159657320746F2026416C6C01010D0A48656C7001264865
      6C7001010D0A7374537472696E67730D0A73744F74686572537472696E67730D
      0A73744C6F63616C65730D0A7374436F6C6C656374696F6E730D0A6378477269
      6444425461626C655669657731666E5F63642E50726F706572746965732E4C69
      7374436F6C756D6E735B305D2E43617074696F6E01666E5F6465737468690101
      0D0A63784772696444425461626C655669657731666E5F63642E50726F706572
      746965732E4C697374436F6C756D6E735B305D2E4669656C644E616D6501666E
      5F64657374686901010D0A63784772696444425461626C65566965773261725F
      6465732E50726F706572746965732E4C697374436F6C756D6E735B305D2E4361
      7074696F6E0161725F64657301010D0A63784772696444425461626C65566965
      773261725F6465732E50726F706572746965732E4C697374436F6C756D6E735B
      305D2E4669656C644E616D650161725F64657301010D0A737443686172536574
      730D0A54467261436865636B55700144454641554C545F434841525345540101
      0D0A63785374796C65310144454641554C545F4348415253455401010D0A}
  end
  object SocketConnection1: TSocketConnection
    Left = 207
    Top = 66
  end
  object cds_ar: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 551
    Top = 38
  end
  object ds_ar: TDataSource
    DataSet = cds_ar
    Left = 296
    Top = 61
  end
  object cds_lab_code: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 599
    Top = 138
  end
  object ds_lab_code: TDataSource
    DataSet = cds_lab_code
    Left = 622
    Top = 155
  end
  object ds_df_code: TDataSource
    DataSet = cds_df_code
    Left = 623
    Top = 216
  end
  object cds_df_code: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 600
    Top = 199
  end
  object ds_xray_code: TDataSource
    DataSet = cds_xray_code
    Left = 623
    Top = 280
  end
  object cds_xray_code: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 600
    Top = 263
  end
  object ds_service_code: TDataSource
    DataSet = cds_service_code
    Left = 624
    Top = 345
  end
  object cds_service_code: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 601
    Top = 328
  end
end
