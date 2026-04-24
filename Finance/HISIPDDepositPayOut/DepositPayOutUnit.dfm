object frmDepositIPDPayout: TfrmDepositIPDPayout
  Left = 494
  Top = 214
  Width = 785
  Height = 476
  ActiveControl = e_lhn
  Caption = #3619#3633#3610#3594#3635#3619#3632#3627#3609#3637#3657
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 16
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 777
    Height = 442
    ActivePage = cxTabSheet1
    Align = alClient
    HideTabs = True
    LookAndFeel.Kind = lfOffice11
    TabOrder = 0
    ClientRectBottom = 438
    ClientRectLeft = 2
    ClientRectRight = 773
    ClientRectTop = 2
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 0
        Width = 771
        Height = 93
        ActivePage = cxTabSheet2
        Align = alTop
        HideTabs = True
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        TabOrder = 0
        ClientRectBottom = 93
        ClientRectRight = 771
        ClientRectTop = 0
        object cxTabSheet2: TcxTabSheet
          Caption = 'cxTabSheet2'
          ImageIndex = 0
          object Label1: TLabel
            Left = 175
            Top = 14
            Width = 19
            Height = 16
            Alignment = taRightJustify
            Caption = #3594#3639#3656#3629' :'
            Transparent = True
          end
          object Label7: TLabel
            Left = 49
            Top = 14
            Width = 26
            Height = 16
            Caption = 'HN :'
            Transparent = True
          end
          object Label2: TLabel
            Left = 47
            Top = 39
            Width = 27
            Height = 16
            Alignment = taRightJustify
            Caption = #3626#3636#3607#3608#3636#3660' :'
            Transparent = True
          end
          object Label4: TLabel
            Left = 311
            Top = 15
            Width = 44
            Height = 16
            Alignment = taRightJustify
            Caption = #3609#3634#3617#3626#3585#3640#3621' :'
            Transparent = True
          end
          object Label3: TLabel
            Left = 12
            Top = 63
            Width = 61
            Height = 16
            Alignment = taRightJustify
            Caption = #3610#3619#3636#3625#3633#3607#3621#3641#3585#3627#3609#3637#3657' :'
            Transparent = True
          end
          object e_name: TcxTextEdit
            Left = 196
            Top = 11
            Properties.MaxLength = 150
            Style.Color = clWhite
            StyleDisabled.Color = 14540287
            StyleFocused.Color = 14540287
            TabOrder = 1
            Width = 111
          end
          object e_lhn: TcxTextEdit
            Left = 77
            Top = 11
            Properties.MaxLength = 30
            Style.Color = clWhite
            StyleDisabled.Color = 14540287
            StyleDisabled.TextColor = clBlack
            StyleFocused.Color = 14540287
            TabOrder = 0
            Width = 92
          end
          object b_serach: TcxButton
            Left = 473
            Top = 11
            Width = 88
            Height = 21
            Action = at_search
            TabOrder = 3
          end
          object e_rigth: TcxTextEdit
            Left = 149
            Top = 37
            TabStop = False
            Style.Color = 16444124
            Style.TextColor = clBlack
            TabOrder = 6
            Width = 320
          end
          object e_sname: TcxTextEdit
            Left = 358
            Top = 11
            Properties.MaxLength = 150
            Style.Color = clWhite
            StyleDisabled.Color = 14540287
            StyleFocused.Color = 14540287
            TabOrder = 2
            Width = 111
          end
          object e_ar: TcxTextEdit
            Left = 149
            Top = 60
            TabStop = False
            Style.Color = 16444124
            Style.TextColor = clBlack
            TabOrder = 7
            Width = 320
          end
          object b_payout: TcxButton
            Left = 473
            Top = 60
            Width = 86
            Height = 22
            Caption = #3594#3635#3619#3632#3627#3609#3637#3657
            TabOrder = 8
            OnClick = b_payoutClick
          end
          object cb_rigth: THisButtonEdit
            Left = 77
            Top = 37
            HISProperties.DataSource = dm_master.ds_pay
            HISProperties.Lookup = e_rigth
            HISProperties.FieldsName = 'fn_pay_cd;fn_pay_des'
            HISProperties.FieldsCaption = '"'#3619#3627#3633#3626'";"'#3588#3635#3629#3608#3636#3610#3634#3618'"'
            HISProperties.FieldsEngCaption = '"Code";"Description"'
            HISProperties.ReturnValue = 'fn_pay_cd'
            HISProperties.FieldsHeaderWidth = '30;300'
            HISProperties.DropDownWidth = 395
            HISProperties.DropDownHeight = 195
            HISProperties.PrimaryKeyValue = 'fn_pay_cd'
            HISProperties.PrimaryKey = 'fn_pay_cd'
            HISProperties.NextEnter = False
            HISProperties.LookupField = 'fn_pay_des'
            HISProperties.DefaultSearch = 1
            Properties.Buttons = <
              item
                Default = True
              end>
            TabOrder = 4
            Text = 'cb_rigth'
            Width = 71
          end
          object cb_ar: THisButtonEdit
            Left = 77
            Top = 60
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
            TabOrder = 5
            Text = 'cb_ar'
            Width = 71
          end
        end
      end
      object cxPageControl4: TcxPageControl
        Left = 0
        Top = 422
        Width = 771
        Height = 14
        ActivePage = cxTabSheet4
        Align = alBottom
        HideTabs = True
        LookAndFeel.NativeStyle = False
        TabOrder = 1
        ClientRectBottom = 14
        ClientRectRight = 771
        ClientRectTop = 0
        object cxTabSheet4: TcxTabSheet
          Caption = 'cxTabSheet4'
          ImageIndex = 0
        end
      end
      object cxGrid1: TcxGrid
        Left = 0
        Top = 93
        Width = 771
        Height = 123
        Align = alClient
        TabOrder = 2
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        object cxGrid1DBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = ds_search
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'md_amt'
            end
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'ad_dis_amt'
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
          object cxGrid1DBTableView1Column1: TcxGridDBColumn
            Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'fn_doc_no'
            HeaderAlignmentHorz = taCenter
            Width = 108
          end
          object cxGrid1DBTableView1Column4: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'fn_doc_date'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 114
          end
          object cxGrid1DBTableView1Column5: TcxGridDBColumn
            Caption = 'AN'
            DataBinding.FieldName = 'ip_an'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            Caption = #3610#3619#3636#3625#3633#3607
            DataBinding.FieldName = 'ar_des'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 353
          end
          object cxGrid1DBTableView1Column3: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609#3588#3657#3634#3591#3592#3656#3634#3618
            DataBinding.FieldName = 'FN_PAY_AMT'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 128
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 251
        Width = 771
        Height = 171
        Align = alBottom
        TabOrder = 3
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        object cxGridDBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = ds_detail
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'FN_PAY_AMT'
              Column = cxGridDBColumn5
            end
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'fn_disc_amt'
              Column = cxGridDBTableView1Column3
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
          Styles.OnGetContentStyle = cxGridDBTableView1StylesGetContentStyle
          object cxGridDBColumn1: TcxGridDBColumn
            Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'fn_doc_no'
            HeaderAlignmentHorz = taCenter
            Width = 106
          end
          object cxGridDBColumn2: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656#3648#3629#3585#3626#3634#3619
            DataBinding.FieldName = 'fn_doc_date'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 114
          end
          object cxGridDBColumn5: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
            DataBinding.FieldName = 'FN_PAY_AMT'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 132
          end
          object cxGridDBTableView1Column3: TcxGridDBColumn
            Caption = #3626#3656#3623#3609#3621#3604
            DataBinding.FieldName = 'FN_DISC_AMT'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 107
          end
          object cxGridDBTableView1Column1: TcxGridDBColumn
            Caption = #3612#3641#3657#3619#3633#3610#3648#3591#3636#3609
            DataBinding.FieldName = 'pb_user_last'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 143
          end
          object cxGridDBTableView1Column2: TcxGridDBColumn
            DataBinding.FieldName = 'fn_pay_sts'
            Visible = False
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
      object cxPageControl3: TcxPageControl
        Left = 0
        Top = 216
        Width = 771
        Height = 35
        ActivePage = cxTabSheet3
        Align = alBottom
        HideTabs = True
        LookAndFeel.NativeStyle = False
        TabOrder = 4
        ClientRectBottom = 35
        ClientRectRight = 771
        ClientRectTop = 0
        object cxTabSheet3: TcxTabSheet
          Caption = 'cxTabSheet3'
          ImageIndex = 0
          DesignSize = (
            771
            35)
          object Label5: TLabel
            Left = 15
            Top = 11
            Width = 42
            Height = 16
            Caption = #3594#3635#3619#3632#3649#3621#3657#3623
            Transparent = True
          end
          object b_doc: TcxButton
            Left = 487
            Top = 6
            Width = 86
            Height = 22
            Caption = #3614#3636#3617#3614#3660#3651#3610#3626#3635#3588#3633#3597
            TabOrder = 0
            OnClick = b_docClick
          end
          object cb_preview: TcxCheckBox
            Left = 410
            Top = 6
            Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
            TabOrder = 1
            Transparent = True
            Width = 75
          end
          object cb_select_t_e: TcxCheckBox
            Left = 361
            Top = 6
            Caption = #3607'/E'
            State = cbsChecked
            TabOrder = 2
            Transparent = True
            Width = 44
          end
          object b_cancel_doc: TcxButton
            Left = 575
            Top = 6
            Width = 86
            Height = 22
            Caption = #3618#3585#3648#3621#3636#3585#3648#3629#3585#3626#3634#3619
            TabOrder = 3
            OnClick = b_cancel_docClick
          end
          object b_close: TcxButton
            Left = 664
            Top = 6
            Width = 75
            Height = 22
            Anchors = [akRight, akBottom]
            Cancel = True
            Caption = #3611#3636#3604
            ModalResult = 2
            TabOrder = 4
            LookAndFeel.Kind = lfOffice11
          end
        end
      end
    end
  end
  object al_main: TActionList
    Left = 381
    Top = 190
    object at_search: TAction
      Caption = #3588#3657#3609#3627#3634
      ShortCut = 120
      OnExecute = at_searchExecute
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = True
    Left = 54
    Top = 153
  end
  object cds_search: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_nest'
    RemoteServer = dm_master.socket_conn
    Left = 388
    Top = 121
  end
  object ds_search: TDataSource
    DataSet = cds_search
    Left = 299
    Top = 119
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
    Left = 307
    Top = 222
    TranslationData = {
      737443617074696F6E730D0A5466726D4465706F7369744950445061796F7574
      01C3D1BAAAD3C3D0CBB9D5E901010D0A63785461625368656574310163785461
      6253686565743101010D0A637854616253686565743201637854616253686565
      743201010D0A4C6162656C3101AAD7E8CD203A01010D0A4C6162656C3701484E
      203A01010D0A637854616253686565743401637854616253686565743401010D
      0A4C6162656C3201CAD4B7B8D4EC203A01010D0A4C6162656C3401B9D2C1CAA1
      D8C5203A01010D0A4C6162656C3301BAC3D4C9D1B7C5D9A1CBB9D5E9203A0101
      0D0A625F7061796F757401AAD3C3D0CBB9D5E901010D0A637847726964314442
      5461626C655669657731436F6C756D6E3101E0C5A2B7D5E8E0CDA1CAD2C30101
      0D0A6378477269643144425461626C655669657731436F6C756D6E3401C7D1B9
      B7D5E8E0CDA1CAD2C301010D0A6378477269643144425461626C655669657731
      436F6C756D6E3501414E01010D0A6378477269643144425461626C6556696577
      31436F6C756D6E3201BAC3D4C9D1B701010D0A6378477269643144425461626C
      655669657731436F6C756D6E3301A8D3B9C7B9E0A7D4B9A4E9D2A7A8E8D2C201
      010D0A637847726964314C6576656C310101010D0A6378477269644442436F6C
      756D6E3101E0C5A2B7D5E8E0CDA1CAD2C301010D0A6378477269644442436F6C
      756D6E3201C7D1B9B7D5E8E0CDA1CAD2C301010D0A6378477269644442436F6C
      756D6E3501A8D3B9C7B9E0A7D4B901010D0A63784772696444425461626C6556
      69657731436F6C756D6E3301CAE8C7B9C5B401010D0A63784772696444425461
      626C655669657731436F6C756D6E3101BCD9E9C3D1BAE0A7D4B901010D0A6378
      4772696444425461626C655669657731436F6C756D6E3201666E5F7061795F73
      747301010D0A6378477269644C6576656C310101010D0A637854616253686565
      743301637854616253686565743301010D0A4C6162656C3501AAD3C3D0E1C5E9
      C701010D0A625F646F6301BED4C1BEECE3BACAD3A4D1AD01010D0A63625F7072
      657669657701B4D9A1E8CDB9BED4C1BEEC01010D0A63625F73656C6563745F74
      5F6501B72F4501010D0A625F63616E63656C5F646F6301C2A1E0C5D4A1E0CDA1
      CAD2C301010D0A625F636C6F736501BBD4B401010D0A61745F73656172636801
      A4E9B9CBD201010D0A737448696E74730D0A5466726D4465706F736974495044
      5061796F757401010D0A637850616765436F6E74726F6C3101010D0A63785461
      6253686565743101010D0A637850616765436F6E74726F6C3201010D0A637854
      616253686565743201010D0A4C6162656C3101010D0A4C6162656C3701010D0A
      655F6E616D6501010D0A655F6C686E01010D0A637850616765436F6E74726F6C
      3401010D0A637854616253686565743401010D0A4C6162656C3201010D0A4C61
      62656C3401010D0A4C6162656C3301010D0A655F726967746801010D0A655F73
      6E616D6501010D0A655F617201010D0A625F7061796F757401010D0A63625F72
      6967746801010D0A63625F617201010D0A6378477269643101010D0A63784772
      69643201010D0A637850616765436F6E74726F6C3301010D0A63785461625368
      6565743301010D0A4C6162656C3501010D0A625F646F6301010D0A63625F7072
      657669657701010D0A63625F73656C6563745F745F6501010D0A625F63616E63
      656C5F646F6301010D0A625F636C6F736501010D0A61745F7365617263680101
      0D0A7374446973706C61794C6162656C730D0A7374466F6E74730D0A5466726D
      4465706F7369744950445061796F7574014D532053616E732053657269660154
      61686F6D610D0A63785374796C6531014D532053616E73205365726966015461
      686F6D61010D0A637843616E63656C014D532053616E73205365726966015461
      686F6D61010D0A73744D756C74694C696E65730D0A655F6E616D652E50726F70
      6572746965732E4C6F6F6B75704974656D7301010D0A655F6C686E2E50726F70
      6572746965732E4C6F6F6B75704974656D7301010D0A655F72696774682E5072
      6F706572746965732E4C6F6F6B75704974656D730101010D0A655F736E616D65
      2E50726F706572746965732E4C6F6F6B75704974656D730101010D0A655F6172
      2E50726F706572746965732E4C6F6F6B75704974656D730101010D0A63625F72
      696774682E50726F706572746965732E4C6F6F6B75704974656D730101010D0A
      63625F61722E50726F706572746965732E4C6F6F6B75704974656D730101010D
      0A7374446C677343617074696F6E730D0A5761726E696E67015761726E696E67
      01010D0A4572726F72014572726F7201010D0A496E666F726D6174696F6E0149
      6E666F726D6174696F6E01010D0A436F6E6669726D01436F6E6669726D01010D
      0A596573012659657301010D0A4E6F01264E6F01010D0A4F4B014F4B01010D0A
      43616E63656C0143616E63656C01010D0A41626F7274012641626F727401010D
      0A52657472790126526574727901010D0A49676E6F7265012649676E6F726501
      010D0A416C6C0126416C6C01010D0A4E6F20546F20416C6C014E266F20746F20
      416C6C01010D0A59657320546F20416C6C0159657320746F2026416C6C01010D
      0A48656C70012648656C7001010D0A7374537472696E67730D0A73744F746865
      72537472696E67730D0A5466726D4465706F7369744950445061796F75742E48
      656C7046696C6501010D0A655F6E616D652E50726F706572746965732E496D65
      4E616D6501010D0A655F6E616D652E5465787401010D0A655F6C686E2E50726F
      706572746965732E496D654E616D6501010D0A655F6C686E2E5465787401010D
      0A655F72696774682E50726F706572746965732E496D654E616D6501010D0A65
      5F72696774682E5465787401010D0A655F736E616D652E50726F706572746965
      732E496D654E616D6501010D0A655F736E616D652E5465787401010D0A655F61
      722E50726F706572746965732E496D654E616D6501010D0A655F61722E546578
      7401010D0A63625F72696774682E50726F706572746965732E456469744D6173
      6B01010D0A63625F72696774682E50726F706572746965732E496D654E616D65
      01010D0A63625F72696774682E546578740163625F726967746801010D0A6362
      5F61722E50726F706572746965732E456469744D61736B01010D0A63625F6172
      2E50726F706572746965732E496D654E616D6501010D0A63625F61722E546578
      740163625F617201010D0A6378477269643144425461626C655669657731436F
      6C756D6E312E416C7465726E61746543617074696F6E01010D0A73744C6F6361
      6C65730D0A7374436F6C6C656374696F6E730D0A63625F72696774682E50726F
      706572746965732E427574746F6E735B305D2E43617074696F6E0101010D0A63
      625F61722E50726F706572746965732E427574746F6E735B305D2E4361707469
      6F6E0101010D0A737443686172536574730D0A5466726D4465706F7369744950
      445061796F75740144454641554C545F434841525345540144454641554C545F
      434841525345540D0A63785374796C65310144454641554C545F434841525345
      540144454641554C545F43484152534554010D0A637843616E63656C01444546
      41554C545F434841525345540144454641554C545F43484152534554010D0A}
  end
  object cds_detail: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 384
    Top = 284
  end
  object ds_detail: TDataSource
    DataSet = cds_detail
    Left = 293
    Top = 282
  end
  object cds_update: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 484
    Top = 191
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 93
    Top = 192
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 16510691
    end
    object cxCancel: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = clRed
      TextColor = clWhite
    end
  end
end
