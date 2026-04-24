object MarketingFrm: TMarketingFrm
  Left = 201
  Top = 136
  Width = 805
  Height = 562
  Caption = 'Marketing'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poDefault
  Scaled = False
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object pc_master: TcxPageControl
    Left = 0
    Top = 0
    Width = 797
    Height = 533
    ActivePage = ts_mastertype
    Align = alClient
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = False
    TabOrder = 0
    ClientRectBottom = 533
    ClientRectRight = 797
    ClientRectTop = 24
    object ts_mastertype: TcxTabSheet
      Caption = 'Master Type'
      ImageIndex = 2
      inline fraMasterType1: TfraMasterType
        Left = 0
        Top = 0
        Width = 797
        Height = 509
        Align = alClient
        TabOrder = 0
        inherited cxPageControl1: TcxPageControl
          Width = 797
          Height = 509
          ClientRectBottom = 505
          ClientRectLeft = 2
          ClientRectRight = 793
          ClientRectTop = 2
          inherited cxTabSheet1: TcxTabSheet
            inherited g_master: TcxGrid
              Width = 791
              Height = 408
            end
            inherited Panel1: TPanel
              Top = 408
              Width = 791
            end
            inherited Panel2: TPanel
              Top = 467
              Width = 791
            end
          end
        end
        inherited siLang1: TsiLang
          TranslationData = {
            737443617074696F6E730D0A6378546162536865657431016378546162536865
            657431010D0A50616E656C3201010D0A61745F61646401E0BED4E8C1010D0A61
            745F64656C65746501C5BA010D0A61745F63616E63656C01C2A1E0C5D4A1010D
            0A61745F706F737401C2D7B9C2D1B9010D0A61745F7361766501BAD1B9B7D6A1
            010D0A61745F6564697401E1A1E9E4A2010D0A675F6D61737465724442546162
            6C655669657731436F6C756D6E3101C3CBD1CA010D0A675F6D61737465724442
            5461626C655669657731436F6C756D6E3201BBC3D0E0C0B7010D0A675F6D6173
            74657244425461626C655669657731436F6C756D6E3301547970652044657363
            72697074696F6E010D0A50616E656C3101010D0A4C6162656C3101C3CBD1CA20
            3A010D0A4C6162656C3201BBC3D0E0C0B7203A010D0A4C6162656C3301547970
            65204465736372697074696F6E203A010D0A737448696E74730D0A546672614D
            61737465725479706501010D0A637850616765436F6E74726F6C3101010D0A63
            7854616253686565743101010D0A675F6D617374657201010D0A50616E656C32
            01010D0A61745F61646401010D0A61745F64656C65746501010D0A61745F6361
            6E63656C01010D0A61745F706F737401010D0A61745F7361766501010D0A6174
            5F6564697401010D0A50616E656C3101010D0A4C6162656C3101010D0A4C6162
            656C3201010D0A4C6162656C3301010D0A6564625F636401010D0A6564625F64
            65736372697074696F6E01010D0A6564625F6465736372697074696F6E5F656E
            6701010D0A7374446973706C61794C6162656C730D0A7374466F6E74730D0A54
            6672614D617374657254797065014D532053616E73205365726966010D0A7374
            4D756C74694C696E65730D0A6564625F63642E50726F706572746965732E4C6F
            6F6B75704974656D7301010D0A6564625F6465736372697074696F6E2E50726F
            706572746965732E4C6F6F6B75704974656D7301010D0A6564625F6465736372
            697074696F6E5F656E672E50726F706572746965732E4C6F6F6B75704974656D
            7301010D0A7374446C677343617074696F6E730D0A5761726E696E6701576172
            6E696E6701010D0A4572726F72014572726F7201010D0A496E666F726D617469
            6F6E01496E666F726D6174696F6E01010D0A436F6E6669726D01436F6E666972
            6D01010D0A596573012659657301010D0A4E6F01264E6F01010D0A4F4B014F4B
            01010D0A43616E63656C0143616E63656C01010D0A41626F7274012641626F72
            7401010D0A52657472790126526574727901010D0A49676E6F7265012649676E
            6F726501010D0A416C6C0126416C6C01010D0A4E6F20546F20416C6C014E266F
            20746F20416C6C01010D0A59657320546F20416C6C0159657320746F2026416C
            6C01010D0A48656C70012648656C7001010D0A7374537472696E67730D0A7374
            4F74686572537472696E67730D0A73744C6F63616C65730D0A7374436F6C6C65
            6374696F6E730D0A737443686172536574730D0A546672614D61737465725479
            70650144454641554C545F43484152534554010D0A}
        end
      end
    end
    object ts_marketing: TcxTabSheet
      Caption = 'Master AR'
      ImageIndex = 2
      inline FraMarterAR1: TFraMarterAR
        Left = 0
        Top = 0
        Width = 797
        Height = 509
        Align = alClient
        TabOrder = 0
        inherited cxPageControl1: TcxPageControl
          Width = 797
          Height = 509
          ClientRectBottom = 505
          ClientRectLeft = 2
          ClientRectRight = 793
          ClientRectTop = 2
          inherited cxTabSheet1: TcxTabSheet
            inherited Panel2: TPanel
              Width = 791
            end
            inherited Panel1: TPanel
              Top = 467
              Width = 791
            end
            inherited ScrollBox1: TScrollBox
              Width = 791
              Height = 434
              inherited cxPageControl2: TcxPageControl
                ClientRectBottom = 896
                ClientRectLeft = 2
                ClientRectRight = 1000
                ClientRectTop = 2
              end
            end
          end
        end
      end
    end
    object ts_checkup: TcxTabSheet
      Caption = ' Checkup '
      ImageIndex = 0
      inline FraCheckUp1: TFraCheckUp
        Left = 0
        Top = 0
        Width = 797
        Height = 509
        Align = alClient
        TabOrder = 0
        inherited Panel3: TPanel
          Width = 443
          Height = 509
          inherited g_detail: TcxGrid
            Width = 443
            Height = 351
            inherited cxGridDBTableView1: TcxGridDBTableView
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = '#,##0.00'
                  Kind = skSum
                  FieldName = 'item_price'
                  Column = FraCheckUp1.cxGridDBTableView1Price
                end>
            end
          end
          inherited g_head: TcxGrid
            Width = 443
          end
          inherited Panel2: TPanel
            Width = 443
          end
        end
        inherited cxSplitter1: TcxSplitter
          Height = 509
        end
        inherited Panel1: TPanel
          Height = 509
          inherited cb_status: TcxComboBox
            Properties.OnChange = nil
          end
        end
      end
    end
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
    Left = 280
    Top = 276
    TranslationData = {
      737443617074696F6E730D0A544D61726B6574696E6746726D014D61726B6574
      696E67010D0A74735F6D617374657274797065014D6173746572205479706501
      0D0A74735F636865636B75700120436865636B757020010D0A737448696E7473
      0D0A544D61726B6574696E6746726D01010D0A70635F6D617374657201010D0A
      74735F6D61737465727479706501010D0A6672614D6173746572547970653101
      010D0A4672614D617274657241523101010D0A74735F636865636B757001010D
      0A7374446973706C61794C6162656C730D0A7374466F6E74730D0A544D61726B
      6574696E6746726D014D532053616E73205365726966010D0A73744D756C7469
      4C696E65730D0A7374446C677343617074696F6E730D0A5761726E696E670157
      61726E696E6701010D0A4572726F72014572726F7201010D0A496E666F726D61
      74696F6E01496E666F726D6174696F6E01010D0A436F6E6669726D01436F6E66
      69726D01010D0A596573012659657301010D0A4E6F01264E6F01010D0A4F4B01
      4F4B01010D0A43616E63656C0143616E63656C01010D0A41626F727401264162
      6F727401010D0A52657472790126526574727901010D0A49676E6F7265012649
      676E6F726501010D0A416C6C0126416C6C01010D0A4E6F20546F20416C6C014E
      266F20746F20416C6C01010D0A59657320546F20416C6C0159657320746F2026
      416C6C01010D0A48656C70012648656C7001010D0A7374537472696E67730D0A
      73744F74686572537472696E67730D0A544D61726B6574696E6746726D2E4865
      6C7046696C6501010D0A73744C6F63616C65730D0A7374436F6C6C656374696F
      6E730D0A737443686172536574730D0A544D61726B6574696E6746726D014445
      4641554C545F43484152534554010D0A}
  end
end
