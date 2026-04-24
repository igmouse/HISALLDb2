inherited fraMasterType: TfraMasterType
  inherited cxPageControl1: TcxPageControl
    ClientRectBottom = 271
    ClientRectLeft = 2
    ClientRectRight = 439
    ClientRectTop = 2
    inherited cxTabSheet1: TcxTabSheet
      inherited g_master: TcxGrid
        Height = 174
        TabOrder = 2
        inherited g_masterDBTableView1: TcxGridDBTableView
          DataController.DataSource = ds_MasterType
          object g_masterDBTableView1Column1: TcxGridDBColumn
            Caption = #3619#3627#3633#3626
            DataBinding.FieldName = 'mk_type_cd'
            HeaderAlignmentHorz = taCenter
            Width = 64
          end
          object g_masterDBTableView1Column2: TcxGridDBColumn
            Caption = #3611#3619#3632#3648#3616#3607
            DataBinding.FieldName = 'mk_type_des'
            HeaderAlignmentHorz = taCenter
            Width = 179
          end
          object g_masterDBTableView1Column3: TcxGridDBColumn
            Caption = 'Type Description'
            DataBinding.FieldName = 'mk_type_des_eng'
            HeaderAlignmentHorz = taCenter
            Width = 214
          end
        end
      end
      object Panel1: TPanel [1]
        Left = 0
        Top = 174
        Width = 437
        Height = 59
        Align = alBottom
        TabOrder = 0
        object Label1: TLabel
          Left = 7
          Top = 9
          Width = 25
          Height = 13
          Alignment = taRightJustify
          Caption = #3619#3627#3633#3626' :'
        end
        object Label2: TLabel
          Left = 158
          Top = 9
          Width = 43
          Height = 13
          Alignment = taRightJustify
          Caption = #3611#3619#3632#3648#3616#3607' :'
        end
        object Label3: TLabel
          Left = 115
          Top = 35
          Width = 86
          Height = 13
          Alignment = taRightJustify
          Caption = 'Type Description :'
        end
        object edb_cd: TcxDBTextEdit
          Tag = 1
          Left = 35
          Top = 6
          DataBinding.DataField = 'mk_type_cd'
          DataBinding.DataSource = ds_MasterType
          Enabled = False
          StyleDisabled.Color = 16444124
          StyleDisabled.TextColor = clBlack
          TabOrder = 0
          OnKeyDown = edb_cdKeyDown
          Width = 78
        end
        object edb_description: TcxDBTextEdit
          Tag = 1
          Left = 203
          Top = 6
          DataBinding.DataField = 'mk_type_des'
          DataBinding.DataSource = ds_MasterType
          Enabled = False
          StyleDisabled.Color = 16444124
          StyleDisabled.TextColor = clBlack
          TabOrder = 1
          OnKeyDown = edb_cdKeyDown
          Width = 266
        end
        object edb_description_eng: TcxDBTextEdit
          Tag = 1
          Left = 203
          Top = 32
          DataBinding.DataField = 'mk_type_des_eng'
          DataBinding.DataSource = ds_MasterType
          Enabled = False
          StyleDisabled.Color = 16444124
          StyleDisabled.TextColor = clBlack
          TabOrder = 2
          OnKeyDown = edb_description_engKeyDown
          Width = 266
        end
      end
      inherited Panel2: TPanel
        inherited b_save: TcxButton
          Left = 411
          Top = 5
        end
      end
    end
  end
  object cds_MasterType: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    BeforePost = cds_MasterTypeBeforePost
    AfterScroll = cds_MasterTypeAfterScroll
    Left = 110
    Top = 52
  end
  object ds_MasterType: TDataSource
    DataSet = cds_MasterType
    Left = 163
    Top = 52
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    Kind = lfOffice11
    NativeStyle = True
    Left = 89
    Top = 117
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
    Left = 297
    Top = 100
    TranslationData = {
      737443617074696F6E730D0A6378546162536865657431016378546162536865
      657431010D0A675F6D61737465724C6576656C3101010D0A50616E656C320101
      0D0A61745F61646401E0BED4E8C1010D0A61745F64656C65746501C5BA010D0A
      61745F63616E63656C01C2A1E0C5D4A1010D0A61745F706F737401C2D7B9C2D1
      B9010D0A61745F7361766501BAD1B9B7D6A1010D0A61745F6564697401E1A1E9
      E4A2010D0A675F6D617374657244425461626C655669657731436F6C756D6E31
      01C3CBD1CA010D0A675F6D617374657244425461626C655669657731436F6C75
      6D6E3201BBC3D0E0C0B7010D0A675F6D617374657244425461626C6556696577
      31436F6C756D6E330154797065204465736372697074696F6E010D0A50616E65
      6C3101010D0A4C6162656C3101C3CBD1CA203A010D0A4C6162656C3201BBC3D0
      E0C0B7203A010D0A4C6162656C330154797065204465736372697074696F6E20
      3A010D0A737448696E74730D0A546672614D61737465725479706501010D0A63
      7850616765436F6E74726F6C3101010D0A637854616253686565743101010D0A
      675F6D617374657201010D0A50616E656C3201010D0A61745F61646401010D0A
      61745F64656C65746501010D0A61745F63616E63656C01010D0A61745F706F73
      7401010D0A61745F7361766501010D0A61745F6564697401010D0A50616E656C
      3101010D0A4C6162656C3101010D0A4C6162656C3201010D0A4C6162656C3301
      010D0A6564625F636401010D0A6564625F6465736372697074696F6E01010D0A
      6564625F6465736372697074696F6E5F656E6701010D0A7374446973706C6179
      4C6162656C730D0A7374466F6E74730D0A546672614D61737465725479706501
      4D532053616E73205365726966010D0A73744D756C74694C696E65730D0A6564
      625F63642E50726F706572746965732E4C6F6F6B75704974656D7301010D0A65
      64625F6465736372697074696F6E2E50726F706572746965732E4C6F6F6B7570
      4974656D7301010D0A6564625F6465736372697074696F6E5F656E672E50726F
      706572746965732E4C6F6F6B75704974656D7301010D0A7374446C6773436170
      74696F6E730D0A5761726E696E67015761726E696E6701010D0A4572726F7201
      4572726F7201010D0A496E666F726D6174696F6E01496E666F726D6174696F6E
      01010D0A436F6E6669726D01436F6E6669726D01010D0A596573012659657301
      010D0A4E6F01264E6F01010D0A4F4B014F4B01010D0A43616E63656C0143616E
      63656C01010D0A41626F7274012641626F727401010D0A526574727901265265
      74727901010D0A49676E6F7265012649676E6F726501010D0A416C6C0126416C
      6C01010D0A4E6F20546F20416C6C014E266F20746F20416C6C01010D0A596573
      20546F20416C6C0159657320746F2026416C6C01010D0A48656C70012648656C
      7001010D0A7374537472696E67730D0A73744F74686572537472696E67730D0A
      73744C6F63616C65730D0A7374436F6C6C656374696F6E730D0A737443686172
      536574730D0A546672614D6173746572547970650144454641554C545F434841
      52534554010D0A}
  end
end
