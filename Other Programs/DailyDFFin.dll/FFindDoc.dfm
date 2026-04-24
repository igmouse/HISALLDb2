object frmFindDoc: TfrmFindDoc
  Left = 129
  Top = 155
  BorderStyle = bsSingle
  Caption = #3588#3657#3609#3627#3634#3648#3629#3585#3626#3634#3619
  ClientHeight = 488
  ClientWidth = 742
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object cxTabControl1: TcxTabControl
    Left = 0
    Top = 0
    Width = 742
    Height = 185
    Align = alTop
    LookAndFeel.Kind = lfOffice11
    TabOrder = 0
    ClientRectBottom = 185
    ClientRectRight = 742
    ClientRectTop = 0
    object cxDateEdit1: TcxDateEdit
      Left = 348
      Top = 159
      Properties.ShowTime = False
      Properties.OnChange = cxDateEdit1PropertiesChange
      TabOrder = 0
      Width = 111
    end
    object cxDateEdit2: TcxDateEdit
      Left = 489
      Top = 159
      Properties.ShowTime = False
      TabOrder = 1
      Width = 111
    end
    object cxLabel2: TcxLabel
      Left = 465
      Top = 161
      Caption = #3606#3638#3591
      Transparent = True
    end
    object btnSearch: TcxButton
      Left = 603
      Top = 157
      Width = 75
      Height = 25
      Caption = #3588#3657#3609#3627#3634
      TabOrder = 3
      OnClick = btnSearchClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FF601FC40070C5FF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF601FC4006C
        C53CC9FD155DBDFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FF601FC40068C52DBEFD155DBD9F13DCFF00FFFF00FFFF00FF
        FF00FFEA0BEA9434947F3F7F8684847F3F7FA92AA96021C00063C51DB3FD155D
        BD9F13DCFF00FFFF00FFFF00FFFF00FFBF20BF868484B6B5B5EBE7E7E5E1E1D6
        D2D2F7F4F48684841998DC155DBD9F13DCFF00FFFF00FFFF00FFFF00FFDF10DF
        868484ECEBEBDABC95B87116C28632B87623CDB193F7F4F48684848F18D1FF00
        FFFF00FFFF00FFFF00FFFF00FF8A3A8AF7F4F4DEBF9AB86800FDE8A3FFF8B9F8
        DE95B86800C8AC8DF7F4F4A92AA9FF00FFFF00FFFF00FFFF00FFFF00FF868484
        FDFCFCBC7212FFFFDEFFECA6FFF1ADFFEDA6F8D07BB5721EF7F4F4868484FF00
        FFFF00FFFF00FFFF00FFFF00FF868484FDFCFCBE6B00FFFFDEFFEAAFFFECB3FF
        EAB0FFDF92B26A0FF7F4F4868484FF00FFFF00FFFF00FFFF00FFFF00FF868484
        FDFCFCB76A07FFFFDEFFEDC2FFEDC4FFEDC2F8D293B5721EF7F4F4868484FF00
        FFFF00FFFF00FFFF00FFFF00FF868484F7F4F4DEBF9AC5832DFFFFDEFFFFDEFF
        FFDEC5832DCAB59EF7F4F4943494FF00FFFF00FFFF00FFFF00FFFF00FFC91AC9
        888888F7F4F4DABC95C28638CC9959BE8134CDB193F7F4F4868484EA0BEAFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FF943494878686F7F4F4F7F4F4F7F4F4F7
        F4F4F7F4F4868484BF20BFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFC91AC9868484868484868484868484868484D415D4FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      LookAndFeel.Kind = lfOffice11
    end
    object cbSearch: TcxComboBox
      Left = 73
      Top = 159
      Properties.Items.Strings = (
        'HN'
        'AN'
        'VN'
        'PN')
      Properties.OnChange = cbSearchPropertiesChange
      TabOrder = 4
      Text = 'HN'
      Width = 65
    end
    object cxLabel3: TcxLabel
      Left = 9
      Top = 161
      Caption = #3588#3657#3609#3627#3634#3650#3604#3618
      Transparent = True
    end
    object edtSearch: TcxTextEdit
      Left = 139
      Top = 159
      TabOrder = 6
      Width = 150
    end
    object cxGroupBox1: TcxGroupBox
      Left = 7
      Top = 1
      Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619
      TabOrder = 7
      Transparent = True
      Height = 155
      Width = 722
      object cxGrid1: TcxGrid
        Left = 11
        Top = 16
        Width = 699
        Height = 131
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object cxGrid1DBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = frmDfFin.dfnm_doc_type
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsData.Editing = False
          OptionsView.GroupByBox = False
          Styles.Selection = frmDfFin.cxStyle6
          object cxGrid1DBTableView1FN_DOC_TYPE: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'FN_DOC_TYPE'
            Width = 81
          end
          object cxGrid1DBTableView1FN_DOC_DES: TcxGridDBColumn
            Caption = #3588#3635#3629#3608#3636#3610#3634#3618
            DataBinding.FieldName = 'FN_DOC_DES'
            Width = 592
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object chkDate: TcxCheckBox
      Left = 296
      Top = 160
      Caption = #3623#3633#3609#3607#3637#3656
      Properties.Alignment = taRightJustify
      State = cbsChecked
      TabOrder = 8
      Transparent = True
      Width = 49
    end
  end
  object cxTabControl2: TcxTabControl
    Left = 0
    Top = 459
    Width = 742
    Height = 29
    Align = alBottom
    LookAndFeel.Kind = lfOffice11
    TabOrder = 1
    DesignSize = (
      742
      29)
    ClientRectBottom = 29
    ClientRectRight = 742
    ClientRectTop = 0
    object btnClose: TcxButton
      Left = 659
      Top = 3
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #3611#3636#3604
      ModalResult = 3
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00388888888877
        F7F787F8888888888333333F00004444400888FFF444448888888888F333FF8F
        000033334D5007FFF4333388888888883338888F0000333345D50FFFF4333333
        338F888F3338F33F000033334D5D0FFFF43333333388788F3338F33F00003333
        45D50FEFE4333333338F878F3338F33F000033334D5D0FFFF43333333388788F
        3338F33F0000333345D50FEFE4333333338F878F3338F33F000033334D5D0FFF
        F43333333388788F3338F33F0000333345D50FEFE4333333338F878F3338F33F
        000033334D5D0EFEF43333333388788F3338F33F0000333345D50FEFE4333333
        338F878F3338F33F000033334D5D0EFEF43333333388788F3338F33F00003333
        4444444444333333338F8F8FFFF8F33F00003333333333333333333333888888
        8888333F00003333330000003333333333333FFFFFF3333F00003333330AAAA0
        333333333333888888F3333F00003333330000003333333333338FFFF8F3333F
        0000}
      LookAndFeel.Kind = lfOffice11
      NumGlyphs = 2
    end
  end
  object cxGrid2: TcxGrid
    Left = 0
    Top = 185
    Width = 742
    Height = 274
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfOffice11
    object cxGrid2DBTableView1: TcxGridDBTableView
      OnDblClick = cxGrid2DBTableView1DblClick
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dcds_h
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoGroupsAlwaysExpanded]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnFiltering = False
      OptionsData.Editing = False
      OptionsView.GroupByBox = False
      Styles.Group = frmDfFin.cxStyle13
      object cxGrid2DBTableView1FN_DOC_DES: TcxGridDBColumn
        Caption = #3611#3619#3632#3648#3616#3607#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'FN_DOC_DES'
        Visible = False
        GroupIndex = 0
      end
      object cxGrid2DBTableView1FN_DOC_NO: TcxGridDBColumn
        Caption = #3648#3621#3586#3607#3637#3656#3648#3629#3585#3626#3634#3619
        DataBinding.FieldName = 'FN_DOC_NO'
        SortIndex = 0
        SortOrder = soDescending
        Width = 83
      end
      object cxGrid2DBTableView1FN_DOC_DATE: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656
        DataBinding.FieldName = 'FN_DOC_DATE'
        Width = 72
      end
      object cxGrid2DBTableView1OP_HN_LOCAL: TcxGridDBColumn
        Caption = 'HN.'
        DataBinding.FieldName = 'OP_HN_LOCAL'
        Width = 83
      end
      object cxGrid2DBTableView1IP_AN: TcxGridDBColumn
        Caption = 'AN.'
        DataBinding.FieldName = 'IP_AN'
        Width = 78
      end
      object cxGrid2DBTableView1OP_VT_DATE: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656' VN'
        DataBinding.FieldName = 'OP_VT_DATE'
        SortIndex = 1
        SortOrder = soDescending
        Width = 78
      end
      object cxGrid2DBTableView1COP_VT_NO: TcxGridDBColumn
        Caption = 'VN'
        DataBinding.FieldName = 'OP_VT_NO'
        SortIndex = 2
        SortOrder = soDescending
        Width = 48
      end
      object cxGrid2DBTableView1OP_ASGN_DATE: TcxGridDBColumn
        Caption = #3623#3633#3609#3607#3637#3656' PN'
        DataBinding.FieldName = 'OP_ASGN_DATE'
        SortIndex = 3
        SortOrder = soDescending
        Width = 73
      end
      object cxGrid2DBTableView1OP_ASGN_NO: TcxGridDBColumn
        Caption = 'PN'
        DataBinding.FieldName = 'OP_ASGN_NO'
        SortIndex = 4
        SortOrder = soDescending
        Width = 48
      end
      object cxGrid2DBTableView1PT_NAME: TcxGridDBColumn
        Caption = #3594#3639#3656#3629#3612#3641#3657#3611#3656#3623#3618
        DataBinding.FieldName = 'PT_NAME'
        Width = 162
      end
      object cxGrid2DBTableView1FN_PAID_AMT: TcxGridDBColumn
        Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
        DataBinding.FieldName = 'FN_PAID_AMT'
        PropertiesClassName = 'TcxCurrencyEditProperties'
      end
      object cxGrid2DBTableView1PB_REC_DES: TcxGridDBColumn
        Caption = #3626#3606#3634#3609#3632
        DataBinding.FieldName = 'PB_REC_DES'
        Width = 84
      end
    end
    object cxGrid2DBTableView2: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataModeController.DetailInSQLMode = True
      DataController.DataSource = dcds_d
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <
        item
          Links = <
            item
            end>
          SummaryItems = <>
        end>
      OptionsData.Editing = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
    end
    object cxGrid2Level1: TcxGridLevel
      GridView = cxGrid2DBTableView1
    end
  end
  object siLang1: TsiLang
    Version = '6.0.2'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
    LangDispatcher = frmDfFin.siLangDispatcher1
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
    Left = 296
    Top = 256
    TranslationData = {
      737443617074696F6E730D0A5466726D46696E64446F6301A4E9B9CBD2E0CDA1
      CAD2C301010D0A63784C6162656C3201B6D6A701010D0A62746E536561726368
      01A4E9B9CBD201010D0A62746E436C6F736501BBD4B401010D0A637847726964
      3244425461626C655669657731464E5F444F435F4E4F01E0C5A2B7D5E8E0CDA1
      CAD2C301010D0A6378477269643244425461626C655669657731464E5F444F43
      5F4441544501C7D1B9B7D5E801010D0A6378477269643244425461626C655669
      6577314F505F484E5F4C4F43414C01484E2E01010D0A63784772696432444254
      61626C65566965773150545F4E414D4501AAD7E8CDBCD9E9BBE8C7C201010D0A
      6378477269643244425461626C65566965773150425F5245435F44455301CAB6
      D2B9D001010D0A637847726964324C6576656C310101010D0A63784C6162656C
      3301A4E9B9CBD2E2B4C201010D0A637847726F7570426F783101BBC3D0E0C0B7
      E0CDA1CAD2C301010D0A6378477269643144425461626C655669657731464E5F
      444F435F5459504501C3CBD1CA01010D0A6378477269643144425461626C6556
      69657731464E5F444F435F44455301A4D3CDB8D4BAD2C201010D0A6378477269
      64314C6576656C310101010D0A63686B4461746501C7D1B9B7D5E801010D0A63
      78477269643244425461626C65566965773149505F414E01414E2E01010D0A63
      78477269643244425461626C6556696577314F505F4153474E5F4441544501C7
      D1B9B7D5E8E3BAC2D201010D0A6378477269643244425461626C655669657731
      4F505F4153474E5F4E4F01E3BAC2D201010D0A6378477269643244425461626C
      655669657731464E5F504149445F414D5401A8D3B9C7B9E0A7D4B901010D0A73
      7448696E74730D0A5466726D46696E64446F6301010D0A6378546162436F6E74
      726F6C3101010D0A637844617465456469743101010D0A637844617465456469
      743201010D0A63784C6162656C3201010D0A62746E53656172636801010D0A63
      78546162436F6E74726F6C3201010D0A62746E436C6F736501010D0A63784772
      69643201010D0A63625365617263680101010D0A63784C6162656C330101010D
      0A6564745365617263680101010D0A637847726F7570426F78310101010D0A63
      7847726964310101010D0A63686B446174650101010D0A7374446973706C6179
      4C6162656C730D0A7374466F6E74730D0A5466726D46696E64446F63014D5320
      53616E73205365726966015461686F6D610D0A73744D756C74694C696E65730D
      0A6378546162436F6E74726F6C312E5461627301010D0A6378546162436F6E74
      726F6C322E5461627301010D0A63625365617263682E50726F70657274696573
      2E4974656D7301484E2C414E2C564E2C504E01010D0A6564745365617263682E
      50726F706572746965732E4C6F6F6B75704974656D730101010D0A7374446C67
      7343617074696F6E730D0A5761726E696E67015761726E696E6701010D0A4572
      726F72014572726F7201010D0A496E666F726D6174696F6E01496E666F726D61
      74696F6E01010D0A436F6E6669726D01436F6E6669726D01010D0A5965730126
      59657301010D0A4E6F01264E6F01010D0A4F4B014F4B01010D0A43616E63656C
      0143616E63656C01010D0A41626F7274012641626F727401010D0A5265747279
      0126526574727901010D0A49676E6F7265012649676E6F726501010D0A416C6C
      0126416C6C01010D0A4E6F20546F20416C6C014E266F20746F20416C6C01010D
      0A59657320546F20416C6C0159657320746F2026416C6C01010D0A48656C7001
      2648656C7001010D0A7374537472696E67730D0A73744F74686572537472696E
      67730D0A5466726D46696E64446F632E48656C7046696C6501010D0A63784461
      746545646974312E50726F706572746965732E496D654E616D6501010D0A6378
      4461746545646974322E50726F706572746965732E496D654E616D6501010D0A
      63625365617263682E50726F706572746965732E456469744D61736B0101010D
      0A63625365617263682E50726F706572746965732E496D654E616D650101010D
      0A63625365617263682E5465787401484E01010D0A6564745365617263682E50
      726F706572746965732E496D654E616D650101010D0A6564745365617263682E
      546578740101010D0A6378477269643144425461626C655669657731464E5F44
      4F435F545950452E416C7465726E61746543617074696F6E0101010D0A73744C
      6F63616C65730D0A7374436F6C6C656374696F6E730D0A737443686172536574
      730D0A5466726D46696E64446F630144454641554C545F434841525345540144
      454641554C545F434841525345540D0A}
  end
  object cds_h: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    Left = 176
    Top = 208
  end
  object cds_d: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 176
    Top = 256
  end
  object dcds_h: TDataSource
    DataSet = cds_h
    Left = 232
    Top = 208
  end
  object dcds_d: TDataSource
    DataSet = cds_d
    Left = 232
    Top = 256
  end
end
