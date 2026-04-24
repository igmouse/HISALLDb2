object frmPayout: TfrmPayout
  Left = 244
  Top = 150
  Width = 846
  Height = 475
  Caption = #3594#3635#3619#3632#3627#3609#3637#3657
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl2: TcxPageControl
    Left = 0
    Top = 0
    Width = 838
    Height = 58
    ActivePage = cxTabSheet2
    Align = alTop
    HideTabs = True
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    TabOrder = 0
    ClientRectBottom = 58
    ClientRectRight = 838
    ClientRectTop = 0
    object cxTabSheet2: TcxTabSheet
      Caption = 'cxTabSheet2'
      ImageIndex = 0
      object Label1: TLabel
        Left = 297
        Top = 35
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629'-'#3626#3585#3640#3621' :'
        Transparent = True
      end
      object Label7: TLabel
        Left = 55
        Top = 34
        Width = 22
        Height = 13
        Caption = 'HN :'
        Transparent = True
      end
      object Label2: TLabel
        Left = 12
        Top = 10
        Width = 65
        Height = 13
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619' :'
        Transparent = True
      end
      object Label3: TLabel
        Left = 190
        Top = 11
        Width = 27
        Height = 13
        Caption = #3623#3633#3609#3607#3637#3656' :'
        Transparent = True
      end
      object l_doc_no: TLabel
        Left = 442
        Top = 11
        Width = 15
        Height = 13
        Caption = 'xxx'
        Transparent = True
        Visible = False
      end
      object Label4: TLabel
        Left = 356
        Top = 11
        Width = 79
        Height = 13
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619#3651#3627#3617#3656
        Transparent = True
        Visible = False
      end
      object Label5: TLabel
        Left = 177
        Top = 35
        Width = 21
        Height = 13
        Caption = 'AN :'
        Transparent = True
      end
      object e_ptname: TcxTextEdit
        Left = 340
        Top = 31
        Properties.MaxLength = 150
        Properties.ReadOnly = True
        Style.Color = 16771538
        StyleDisabled.Color = 14540287
        StyleFocused.Color = 14540287
        TabOrder = 1
        Width = 170
      end
      object e_lhn: TcxTextEdit
        Left = 80
        Top = 31
        Properties.MaxLength = 30
        Properties.ReadOnly = True
        Style.Color = 16771538
        StyleDisabled.Color = 14540287
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 14540287
        TabOrder = 0
        Width = 92
      end
      object e_doc_no: TcxTextEdit
        Left = 80
        Top = 7
        Properties.MaxLength = 30
        Properties.ReadOnly = True
        Style.Color = 16771538
        StyleDisabled.Color = 14540287
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 14540287
        TabOrder = 2
        Width = 92
      end
      object b_payout: TcxButton
        Left = 640
        Top = 5
        Width = 86
        Height = 22
        Action = at_payout_doc_no
        TabOrder = 3
      end
      object b_doc: TcxButton
        Left = 641
        Top = 31
        Width = 86
        Height = 22
        Action = at_doc_no
        TabOrder = 4
      end
      object de_doc_date: TcxDateEdit
        Left = 220
        Top = 7
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Style.Color = 16771538
        TabOrder = 5
        Width = 121
      end
      object b_retireall: TcxButton
        Left = 562
        Top = 5
        Width = 75
        Height = 22
        Action = at_retireall
        TabOrder = 6
      end
      object cb_preview: TcxCheckBox
        Left = 562
        Top = 31
        Caption = #3604#3641#3585#3656#3629#3609#3614#3636#3617#3614#3660
        TabOrder = 7
        Transparent = True
        Width = 75
      end
      object cb_select_t_e: TcxCheckBox
        Left = 513
        Top = 31
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 8
        Transparent = True
        Width = 44
      end
      object e_an: TcxTextEdit
        Left = 201
        Top = 31
        Properties.MaxLength = 30
        Properties.ReadOnly = True
        Style.Color = 16771538
        StyleDisabled.Color = 14540287
        StyleDisabled.TextColor = clBlack
        StyleFocused.Color = 14540287
        TabOrder = 9
        Width = 92
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 58
    Width = 838
    Height = 388
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    object cxGrid1DBTableView1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = ds_payout
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #3619#3623#3617
          Kind = skCount
          Column = cxGrid1DBTableView1Column5
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_payout'
          Column = cxGrid1DBTableView1Column2
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_payout_amt'
          Column = cxGrid1DBTableView1Column6
        end
        item
          Format = '#,##0.00'
          Kind = skSum
          FieldName = 'fn_disc'
          Column = cxGrid1DBTableView1Column7
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object cxGrid1DBTableView1Column1: TcxGridDBColumn
        Caption = #3619#3627#3633#3626
        DataBinding.FieldName = 'fn_cd'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 93
      end
      object cxGrid1DBTableView1Column4: TcxGridDBColumn
        Caption = #3588#3635#3629#3608#3636#3610#3634#3618
        DataBinding.FieldName = 'fn_des'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 267
      end
      object cxGrid1DBTableView1Column3: TcxGridDBColumn
        Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609#3588#3657#3634#3591#3592#3656#3634#3618
        DataBinding.FieldName = 'FN_PAY_AMT'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 97
      end
      object cxGrid1DBTableView1Column5: TcxGridDBColumn
        Caption = #3594#3635#3619#3632#3649#3621#3657#3623
        DataBinding.FieldName = 'FN_PAID_AMT'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 87
      end
      object cxGrid1DBTableView1Column6: TcxGridDBColumn
        Caption = #3619#3623#3617#3588#3657#3634#3591#3594#3635#3619#3632
        DataBinding.FieldName = 'fn_payout_amt'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 86
      end
      object cxGrid1DBTableView1Column2: TcxGridDBColumn
        Caption = #3594#3635#3619#3632
        DataBinding.FieldName = 'fn_payout'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object cxGrid1DBTableView1Column7: TcxGridDBColumn
        Caption = #3626#3656#3623#3609#3621#3604
        DataBinding.FieldName = 'fn_disc'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object at_list: TActionList
    Left = 347
    Top = 133
    object at_payout_doc_no: TAction
      Caption = #3629#3629#3585#3648#3629#3585#3626#3634#3619
      OnExecute = at_payout_doc_noExecute
    end
    object at_doc_no: TAction
      Caption = #3614#3636#3617#3614#3660#3651#3610#3626#3635#3588#3633#3597
      Enabled = False
      OnExecute = at_doc_noExecute
    end
    object at_retireall: TAction
      Caption = #3594#3635#3619#3632#3648#3605#3655#3617
      OnExecute = at_retireallExecute
    end
  end
  object cds_payout: TClientDataSet
    Aggregates = <>
    CommandText = 
      'select * from V_FIN_PAYOUT where PB_CMP_CD='#39'1'#39' and fn_doc_type='#39 +
      '001'#39' and fn_doc_no='#39'2007000001'#39' ORDER BY FN_DOC_TYPE, FN_DOC_NO,' +
      ' FN_CD'
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    OnCalcFields = cds_payoutCalcFields
    Left = 197
    Top = 148
    object cds_payoutPB_CMP_CD: TStringField
      FieldName = 'PB_CMP_CD'
    end
    object cds_payoutFN_DOC_DATE: TDateField
      FieldName = 'FN_DOC_DATE'
    end
    object cds_payoutFN_DOC_NO: TStringField
      FieldName = 'FN_DOC_NO'
      Size = 10
    end
    object cds_payoutFN_DOC_TYPE: TStringField
      FieldName = 'FN_DOC_TYPE'
      Size = 3
    end
    object cds_payoutFN_CD: TStringField
      FieldName = 'FN_CD'
      Size = 10
    end
    object cds_payoutFN_DES: TStringField
      FieldName = 'FN_DES'
      Size = 80
    end
    object cds_payoutFN_PAY_AMT: TFloatField
      FieldName = 'FN_PAY_AMT'
      DisplayFormat = '#,##0.00'
    end
    object cds_payoutFN_PAID_AMT: TFloatField
      FieldName = 'FN_PAID_AMT'
      DisplayFormat = '#,##0.00'
    end
    object cds_payoutfn_payout_amt: TFloatField
      FieldKind = fkCalculated
      FieldName = 'fn_payout_amt'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
    object cds_payoutfn_payout: TFloatField
      FieldName = 'fn_payout'
      DisplayFormat = '##0.00'
    end
    object cds_payoutfn_disc: TFloatField
      FieldName = 'fn_disc'
      DisplayFormat = '##0.00'
    end
  end
  object ds_payout: TDataSource
    DataSet = cds_payout
    Left = 269
    Top = 147
  end
  object InsertDS: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = dm_master.socket_conn
    Left = 196
    Top = 200
  end
  object cds_head: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    OnCalcFields = cds_payoutCalcFields
    Left = 199
    Top = 85
  end
  object cds_insert: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 268
    Top = 200
  end
  object siLang1: TsiLang
    Version = '6.0.2'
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
    Left = 416
    Top = 158
    TranslationData = {
      737443617074696F6E730D0A5466726D5061796F757401AAD3C3D0CBB9D5E901
      010D0A637854616253686565743201637854616253686565743201010D0A4C61
      62656C3101AAD7E8CD2DCAA1D8C5203A01010D0A4C6162656C3701484E203A01
      010D0A4C6162656C3201E0C5A2B7D5E8E0CDA1CAD2C3203A01010D0A4C616265
      6C3301C7D1B9B7D5E8203A01010D0A6C5F646F635F6E6F0178787801010D0A4C
      6162656C3401E0C5A2B7D5E8E0CDA1CAD2C3E3CBC1E801010D0A4C6162656C35
      01414E203A01010D0A63625F7072657669657701B4D9A1E8CDB9BED4C1BEEC01
      010D0A63625F73656C6563745F745F6501B72F4501010D0A6378477269643144
      425461626C655669657731436F6C756D6E3101C3CBD1CA01010D0A6378477269
      643144425461626C655669657731436F6C756D6E3401A4D3CDB8D4BAD2C20101
      0D0A6378477269643144425461626C655669657731436F6C756D6E3301A8D3B9
      C7B9E0A7D4B9A4E9D2A7A8E8D2C201010D0A6378477269643144425461626C65
      5669657731436F6C756D6E3501AAD3C3D0E1C5E9C701010D0A63784772696431
      44425461626C655669657731436F6C756D6E3601C3C7C1A4E9D2A7AAD3C3D001
      010D0A6378477269643144425461626C655669657731436F6C756D6E3201AAD3
      C3D001010D0A6378477269643144425461626C655669657731436F6C756D6E37
      01CAE8C7B9C5B401010D0A637847726964314C6576656C310101010D0A61745F
      7061796F75745F646F635F6E6F01CDCDA1E0CDA1CAD2C301010D0A61745F646F
      635F6E6F01BED4C1BEECE3BACAD3A4D1AD01010D0A61745F726574697265616C
      6C01AAD3C3D0E0B5E7C101010D0A737448696E74730D0A5466726D5061796F75
      7401010D0A637850616765436F6E74726F6C320101010D0A6378546162536865
      6574320101010D0A4C6162656C310101010D0A4C6162656C370101010D0A4C61
      62656C320101010D0A4C6162656C330101010D0A6C5F646F635F6E6F0101010D
      0A4C6162656C340101010D0A4C6162656C350101010D0A655F70746E616D6501
      01010D0A655F6C686E0101010D0A655F646F635F6E6F0101010D0A64655F646F
      635F646174650101010D0A63625F707265766965770101010D0A63625F73656C
      6563745F745F650101010D0A655F616E0101010D0A637847726964310101010D
      0A61745F7061796F75745F646F635F6E6F0101010D0A61745F646F635F6E6F01
      01010D0A61745F726574697265616C6C0101010D0A7374446973706C61794C61
      62656C730D0A6364735F7061796F757450425F434D505F43440150425F434D50
      5F434401010D0A6364735F7061796F7574464E5F444F435F4441544501464E5F
      444F435F4441544501010D0A6364735F7061796F7574464E5F444F435F4E4F01
      464E5F444F435F4E4F01010D0A6364735F7061796F7574464E5F444F435F5459
      504501464E5F444F435F5459504501010D0A6364735F7061796F7574464E5F43
      4401464E5F434401010D0A6364735F7061796F7574464E5F44455301464E5F44
      455301010D0A6364735F7061796F7574464E5F5041595F414D5401464E5F5041
      595F414D5401010D0A6364735F7061796F7574464E5F504149445F414D540146
      4E5F504149445F414D5401010D0A6364735F7061796F7574666E5F7061796F75
      745F616D7401666E5F7061796F75745F616D7401010D0A6364735F7061796F75
      74666E5F7061796F757401666E5F7061796F757401010D0A6364735F7061796F
      7574666E5F6469736301666E5F6469736301010D0A7374466F6E74730D0A5466
      726D5061796F7574014D532053616E73205365726966015461686F6D61010D0A
      73744D756C74694C696E65730D0A655F70746E616D652E50726F706572746965
      732E4C6F6F6B75704974656D730101010D0A655F6C686E2E50726F7065727469
      65732E4C6F6F6B75704974656D730101010D0A655F646F635F6E6F2E50726F70
      6572746965732E4C6F6F6B75704974656D730101010D0A655F616E2E50726F70
      6572746965732E4C6F6F6B75704974656D730101010D0A7374446C6773436170
      74696F6E730D0A5761726E696E67015761726E696E6701010D0A4572726F7201
      4572726F7201010D0A496E666F726D6174696F6E01496E666F726D6174696F6E
      01010D0A436F6E6669726D01436F6E6669726D01010D0A596573012659657301
      010D0A4E6F01264E6F01010D0A4F4B014F4B01010D0A43616E63656C0143616E
      63656C01010D0A41626F7274012641626F727401010D0A526574727901265265
      74727901010D0A49676E6F7265012649676E6F726501010D0A416C6C0126416C
      6C01010D0A4E6F20546F20416C6C014E266F20746F20416C6C01010D0A596573
      20546F20416C6C0159657320746F2026416C6C01010D0A48656C70012648656C
      7001010D0A7374537472696E67730D0A73744F74686572537472696E67730D0A
      5466726D5061796F75742E48656C7046696C650101010D0A655F70746E616D65
      2E50726F706572746965732E496D654E616D650101010D0A655F70746E616D65
      2E546578740101010D0A655F6C686E2E50726F706572746965732E496D654E61
      6D650101010D0A655F6C686E2E546578740101010D0A655F646F635F6E6F2E50
      726F706572746965732E496D654E616D650101010D0A655F646F635F6E6F2E54
      6578740101010D0A64655F646F635F646174652E50726F706572746965732E49
      6D654E616D650101010D0A63625F707265766965772E50726F70657274696573
      2E43617074696F6E0101010D0A63625F707265766965772E50726F7065727469
      65732E446973706C6179436865636B6564015472756501010D0A63625F707265
      766965772E50726F706572746965732E446973706C6179477261796564010101
      0D0A63625F707265766965772E50726F706572746965732E446973706C617955
      6E636865636B65640146616C736501010D0A63625F73656C6563745F745F652E
      50726F706572746965732E43617074696F6E0101010D0A63625F73656C656374
      5F745F652E50726F706572746965732E446973706C6179436865636B65640154
      72756501010D0A63625F73656C6563745F745F652E50726F706572746965732E
      446973706C61794772617965640101010D0A63625F73656C6563745F745F652E
      50726F706572746965732E446973706C6179556E636865636B65640146616C73
      6501010D0A655F616E2E50726F706572746965732E496D654E616D650101010D
      0A655F616E2E546578740101010D0A6378477269643144425461626C65566965
      7731436F6C756D6E312E416C7465726E61746543617074696F6E0101010D0A73
      744C6F63616C65730D0A7374436F6C6C656374696F6E730D0A73744368617253
      6574730D0A5466726D5061796F75740144454641554C545F4348415253455401
      44454641554C545F43484152534554010D0A}
  end
end
