object DepositFrm: TDepositFrm
  Left = 389
  Top = 122
  ActiveControl = b_add
  Caption = #3648#3591#3636#3609#3613#3634#3585
  ClientHeight = 275
  ClientWidth = 481
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 308
    Top = 85
    Width = 31
    Height = 13
    Caption = 'Label1'
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 481
    Height = 275
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    LookAndFeel.Kind = lfOffice11
    ClientRectBottom = 271
    ClientRectLeft = 4
    ClientRectRight = 477
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = 'cxTabSheet1'
      ImageIndex = 0
      object Label3: TLabel
        Left = 9
        Top = 217
        Width = 43
        Height = 13
        Alignment = taRightJustify
        Caption = #3613#3634#3585#3648#3591#3636#3609' :'
        Transparent = True
      end
      object Bevel1: TBevel
        Left = 9
        Top = 202
        Width = 464
        Height = 4
      end
      object Label4: TLabel
        Left = 125
        Top = 26
        Width = 53
        Height = 13
        Alignment = taRightJustify
        Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3597#3594#3637' :'
        Transparent = True
      end
      object l_fn_deposit_no: TLabel
        Left = 181
        Top = 26
        Width = 75
        Height = 13
        Caption = 'l_fn_deposit_no'
        Transparent = True
      end
      object l_op_hn: TLabel
        Left = 36
        Top = 9
        Width = 38
        Height = 13
        Caption = 'l_op_hn'
        Transparent = True
      end
      object Label7: TLabel
        Left = 11
        Top = 9
        Width = 22
        Height = 13
        Alignment = taRightJustify
        Caption = 'HN :'
        Transparent = True
      end
      object l_ip_an: TLabel
        Left = 36
        Top = 26
        Width = 34
        Height = 13
        Caption = 'l_ip_an'
        Transparent = True
      end
      object Label6: TLabel
        Left = 12
        Top = 26
        Width = 21
        Height = 13
        Alignment = taRightJustify
        Caption = 'AN :'
        Transparent = True
      end
      object Label5: TLabel
        Left = 132
        Top = 9
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = #3594#3639#3656#3629#3612#3641#3657#3611#3656#3623#3618' :'
        Transparent = True
      end
      object l_ptname: TLabel
        Left = 181
        Top = 10
        Width = 45
        Height = 13
        Caption = 'PTNAME'
        Transparent = True
      end
      object b_exit: TcxButton
        Left = 393
        Top = 239
        Width = 75
        Height = 25
        Action = at_exit
        Cancel = True
        LookAndFeel.Kind = lfOffice11
        ModalResult = 2
        OptionsImage.Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333000033338833333333333333333F333333333333
          0000333911833333983333333388F333333F3333000033391118333911833333
          38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
          911118111118333338F3338F833338F3000033333911111111833333338F3338
          3333F8330000333333911111183333333338F333333F83330000333333311111
          8333333333338F3333383333000033333339111183333333333338F333833333
          00003333339111118333333333333833338F3333000033333911181118333333
          33338333338F333300003333911183911183333333383338F338F33300003333
          9118333911183333338F33838F338F33000033333913333391113333338FF833
          38F338F300003333333333333919333333388333338FFF830000333333333333
          3333333333333333333888330000333333333333333333333333333333333333
          0000}
        OptionsImage.NumGlyphs = 2
        TabOrder = 2
      end
      object b_ok: TcxButton
        Left = 129
        Top = 239
        Width = 75
        Height = 25
        Action = at_save
        LookAndFeel.Kind = lfOffice11
        OptionsImage.NumGlyphs = 2
        TabOrder = 1
      end
      object ce_deposit: TcxCurrencyEdit
        Left = 54
        Top = 214
        Enabled = False
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        StyleDisabled.Color = 16444124
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        OnKeyDown = ce_depositKeyDown
        Width = 121
      end
      object g_deposit: TcxGrid
        Left = 9
        Top = 47
        Width = 463
        Height = 153
        TabOrder = 3
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
        object g_depositDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = ds_deposit
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #3619#3623#3617' :'
              Kind = skCount
              Column = g_depositDBTableView1Column1
            end
            item
              Format = '#,##0.00'
              Kind = skSum
              FieldName = 'fn_deposit_amt'
              Column = g_depositDBTableView1Column2
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          object g_depositDBTableView1Column1: TcxGridDBColumn
            Caption = #3623#3633#3609#3607#3637#3656
            DataBinding.FieldName = 'fn_deposit_dt'
            HeaderAlignmentHorz = taCenter
            Width = 108
          end
          object g_depositDBTableView1Column2: TcxGridDBColumn
            Caption = #3592#3635#3609#3623#3609#3648#3591#3636#3609
            DataBinding.FieldName = 'fn_deposit_amt'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '#,##0.00'
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object g_depositDBTableView1Column4: TcxGridDBColumn
            Caption = #3619#3633#3610'/'#3588#3639#3609
            DataBinding.FieldName = 'sts'
            HeaderAlignmentHorz = taCenter
          end
          object g_depositDBTableView1Column3: TcxGridDBColumn
            Caption = #3612#3641#3657#3619#3633#3610#3648#3591#3636#3609
            DataBinding.FieldName = 'deposit'
            HeaderAlignmentHorz = taCenter
            Width = 172
          end
        end
        object g_depositLevel1: TcxGridLevel
          GridView = g_depositDBTableView1
        end
      end
      object b_add: TcxButton
        Left = 52
        Top = 239
        Width = 75
        Height = 25
        Action = at_insert
        LookAndFeel.Kind = lfOffice11
        TabOrder = 4
      end
      object cxButton1: TcxButton
        Left = 283
        Top = 239
        Width = 75
        Height = 25
        Action = at_money
        LookAndFeel.Kind = lfOffice11
        OptionsImage.NumGlyphs = 2
        TabOrder = 5
      end
      object b_print: TcxButton
        Left = 206
        Top = 239
        Width = 75
        Height = 25
        Action = at_print
        TabOrder = 6
      end
      object cb_select: TcxCheckBox
        Left = 223
        Top = 214
        Caption = #3607'/E'
        State = cbsChecked
        TabOrder = 7
        Transparent = True
        Width = 44
      end
    end
  end
  object cds_deposit: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_genno'
    RemoteServer = dm_master.socket_conn
    Left = 53
    Top = 81
  end
  object siLang1: TsiLang
    Version = '6.5'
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
    Left = 133
    Top = 84
    TranslationData = {
      73007400430061007000740069006F006E0073005F0055006E00690063006F00
      640065000D000A0054004400650070006F00730069007400460072006D000100
      400E070E340E190E1D0E320E010E01004400650070006F007300690074000100
      0D000A0063007800540061006200530068006500650074003100010063007800
      540061006200530068006500650074003100010001000D000A004C0061006200
      65006C00330001001D0E320E010E400E070E340E190E20003A00010044006500
      70006F0073006900740020003A0001000D000A004C006100620065006C003400
      0100400E250E020E170E350E480E1A0E310E0D0E0A0E350E20003A0001000100
      0D000A006C005F0066006E005F006400650070006F007300690074005F006E00
      6F0001006C005F0066006E005F006400650070006F007300690074005F006E00
      6F00010001000D000A006C005F006F0070005F0068006E0001006C005F006F00
      70005F0068006E00010001000D000A004C006100620065006C00370001004800
      4E0020003A00010001000D000A006C005F00690070005F0061006E0001006C00
      5F00690070005F0061006E00010001000D000A004C006100620065006C003600
      010041004E0020003A00010001000D000A004C006100620065006C0035000100
      0A0E370E480E2D0E1C0E390E490E1B0E480E270E220E20003A00010001000D00
      0A006C005F00700074006E0061006D0065000100500054004E0041004D004500
      010001000D000A0067005F006400650070006F00730069007400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003100
      0100270E310E190E170E350E480E010001000D000A0067005F00640065007000
      6F00730069007400440042005400610062006C00650056006900650077003100
      43006F006C0075006D006E0032000100080E330E190E270E190E400E070E340E
      190E010001000D000A0067005F006400650070006F0073006900740044004200
      5400610062006C0065005600690065007700310043006F006C0075006D006E00
      330001001C0E390E490E230E310E1A0E400E070E340E190E010001000D000A00
      67005F006400650070006F007300690074004C006500760065006C0031000100
      010001000D000A00610074005F0069006E0073006500720074000100400E1E0E
      340E480E210E200046003500010001000D000A00610074005F00730061007600
      650001001A0E310E190E170E360E010E200046003900010001000D000A006100
      74005F00650078006900740001001B0E340E140E010001000D000A0061007400
      5F006D006F006E00650079000100040E370E190E400E070E340E190E20004600
      31003200010001000D000A004C006100620065006C00310001004C0061006200
      65006C003100010001000D000A00610074005F007000720069006E0074000100
      1E0E340E210E1E0E4C0E2000460031003000010001000D000A00700070004C00
      6100620065006C0031000100400E250E020E170E350E480E1A0E310E130E0A0E
      350E010001000D000A00700070004C006100620065006C00320001004C006100
      620065006C003200010001000D000A00700070004C006100620065006C003300
      01004C006100620065006C003300010001000D000A00700070004C0061006200
      65006C0034000100220E2D0E140E400E070E340E190E1D0E320E010E01000100
      0D000A00700070004C006100620065006C00370001004C006100620065006C00
      3700010001000D000A00700070004C006100620065006C003100300001004800
      4E0020003A00010001000D000A00700070004C006100620065006C0031003100
      01004C006100620065006C0031003100010001000D000A00700070004C006100
      620065006C003100320001001A0E320E170E010001000D000A00700070004C00
      6100620065006C003100350001001C0E390E490E230E310E1A0E1D0E320E010E
      010001000D000A00700070004C006100620065006C0031003600010041004E00
      20003A00010001000D000A00700070004C006100620065006C00310037000100
      4C006100620065006C0031003700010001000D000A0073007400480069006E00
      740073005F0055006E00690063006F00640065000D000A005400440065007000
      6F00730069007400460072006D000100010001000D000A006300780050006100
      6700650043006F006E00740072006F006C0031000100010001000D000A006300
      78005400610062005300680065006500740031000100010001000D000A004C00
      6100620065006C0033000100010001000D000A0042006500760065006C003100
      0100010001000D000A00630065005F006400650070006F007300690074000100
      010001000D000A004C006100620065006C0034000100010001000D000A006C00
      5F0066006E005F006400650070006F007300690074005F006E006F0001000100
      01000D000A006C005F006F0070005F0068006E000100010001000D000A004C00
      6100620065006C0037000100010001000D000A006C005F00690070005F006100
      6E000100010001000D000A004C006100620065006C0036000100010001000D00
      0A004C006100620065006C0035000100010001000D000A006C005F0070007400
      6E0061006D0065000100010001000D000A0067005F006400650070006F007300
      690074000100010001000D000A00610074005F0069006E007300650072007400
      0100010001000D000A00610074005F0073006100760065000100010001000D00
      0A00610074005F0065007800690074000100010001000D000A00610074005F00
      6D006F006E00650079000100010001000D000A004C006100620065006C003100
      0100010001000D000A00610074005F007000720069006E007400010001000100
      0D000A007300740044006900730070006C00610079004C006100620065006C00
      73005F0055006E00690063006F00640065000D000A007300740046006F006E00
      740073005F0055006E00690063006F00640065000D000A005400440065007000
      6F00730069007400460072006D0001004D0053002000530061006E0073002000
      5300650072006900660001004D0053002000530061006E007300200053006500
      72006900660001000D000A00700070004C006100620065006C00310001004100
      6E006700730061006E00610055005000430001005400610068006F006D006100
      01000D000A00700070004C006100620065006C003200010041006E0067007300
      61006E00610055005000430001005400610068006F006D00610001000D000A00
      700070004C006100620065006C003300010041006E006700730061006E006100
      55005000430001005400610068006F006D00610001000D000A00700070005300
      79007300740065006D005600610072006900610062006C006500310001004100
      6E006700730061006E00610055005000430001005400610068006F006D006100
      01000D000A00700070004C006100620065006C003400010041006E0067007300
      61006E00610055005000430001005400610068006F006D00610001000D000A00
      700070004C006100620065006C003700010041006E006700730061006E006100
      55005000430001005400610068006F006D00610001000D000A00700070004C00
      6100620065006C0031003000010041006E006700730061006E00610055005000
      430001005400610068006F006D00610001000D000A00700070004C0061006200
      65006C0031003100010041006E006700730061006E0061005500500043000100
      5400610068006F006D00610001000D000A00700070004C006100620065006C00
      31003200010041006E006700730061006E006100550050004300010054006100
      68006F006D00610001000D000A00700070004C006100620065006C0031003500
      010041006E006700730061006E00610055005000430001005400610068006F00
      6D00610001000D000A00700070004C006100620065006C003100360001004100
      6E006700730061006E00610055005000430001005400610068006F006D006100
      01000D000A00700070004C006100620065006C0031003700010041006E006700
      730061006E00610055005000430001005400610068006F006D00610001000D00
      0A00730074004D0075006C00740069004C0069006E00650073005F0055006E00
      690063006F00640065000D000A00700070005200650070006F00720074003100
      2E0043006F006C0075006D006E0050006F0073006900740069006F006E007300
      0100010001000D000A007300740044006C006700730043006100700074006900
      6F006E0073005F0055006E00690063006F00640065000D000A00570061007200
      6E0069006E00670001005700610072006E0069006E006700010001000D000A00
      4500720072006F00720001004500720072006F007200010001000D000A004900
      6E0066006F0072006D006100740069006F006E00010049006E0066006F007200
      6D006100740069006F006E00010001000D000A0043006F006E00660069007200
      6D00010043006F006E006600690072006D00010001000D000A00590065007300
      01002600590065007300010001000D000A004E006F00010026004E006F000100
      01000D000A004F004B0001004F004B00010001000D000A00430061006E006300
      65006C000100430061006E00630065006C00010001000D000A00410062006F00
      7200740001002600410062006F0072007400010001000D000A00520065007400
      720079000100260052006500740072007900010001000D000A00490067006E00
      6F007200650001002600490067006E006F0072006500010001000D000A004100
      6C006C000100260041006C006C00010001000D000A004E006F00200054006F00
      200041006C006C0001004E0026006F00200074006F00200041006C006C000100
      01000D000A00590065007300200054006F00200041006C006C00010059006500
      7300200074006F002000260041006C006C00010001000D000A00480065006C00
      700001002600480065006C007000010001000D000A0073007400530074007200
      69006E00670073005F0055006E00690063006F00640065000D000A0073007400
      4F00740068006500720053007400720069006E00670073005F0055006E006900
      63006F00640065000D000A0054004400650070006F0073006900740046007200
      6D002E00480065006C007000460069006C0065000100010001000D000A006300
      65005F006400650070006F007300690074002E00500072006F00700065007200
      74006900650073002E0044006900730070006C006100790046006F0072006D00
      6100740001003000010001000D000A00630065005F006400650070006F007300
      690074002E00500072006F0070006500720074006900650073002E0045006400
      6900740046006F0072006D00610074000100010001000D000A00630065005F00
      6400650070006F007300690074002E00500072006F0070006500720074006900
      650073002E0049006D0065004E0061006D0065000100010001000D000A006300
      65005F006400650070006F007300690074002E00500072006F00700065007200
      74006900650073002E004E0075006C006C0053007400720069006E0067000100
      010001000D000A006300640073005F006400650070006F007300690074002E00
      43006F006D006D0061006E00640054006500780074000100010001000D000A00
      6300640073005F006400650070006F007300690074002E00460069006C007400
      650072000100010001000D000A006300640073005F006400650070006F007300
      690074002E0049006E006400650078004600690065006C0064004E0061006D00
      650073000100010001000D000A006300640073005F006400650070006F007300
      690074002E00500072006F00760069006400650072004E0061006D0065000100
      010001000D000A0067005F006400650070006F00730069007400440042005400
      610062006C0065005600690065007700310043006F006C0075006D006E003100
      2E0041006C007400650072006E00610074006500430061007000740069006F00
      6E000100010001000D000A00730074004C006F00630061006C00650073005F00
      55006E00690063006F00640065000D000A007300740043006F006C006C006500
      6300740069006F006E0073005F0055006E00690063006F00640065000D000A00
      73007400430068006100720053006500740073005F0055006E00690063006F00
      640065000D000A0054004400650070006F00730069007400460072006D000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      0D000A00700070004C006100620065006C003100010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A00700070004C00
      6100620065006C0032000100440045004600410055004C0054005F0043004800
      410052005300450054000100440045004600410055004C0054005F0043004800
      4100520053004500540001000D000A00700070004C006100620065006C003300
      0100440045004600410055004C0054005F004300480041005200530045005400
      0100440045004600410055004C0054005F004300480041005200530045005400
      01000D000A0070007000530079007300740065006D0056006100720069006100
      62006C00650031000100440045004600410055004C0054005F00430048004100
      52005300450054000100440045004600410055004C0054005F00430048004100
      520053004500540001000D000A00700070004C006100620065006C0034000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      440045004600410055004C0054005F0043004800410052005300450054000100
      0D000A00700070004C006100620065006C003700010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A00700070004C00
      6100620065006C00310030000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A00700070004C006100620065006C00
      310031000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A00700070004C006100620065006C003100320001004400
      45004600410055004C0054005F00430048004100520053004500540001004400
      45004600410055004C0054005F00430048004100520053004500540001000D00
      0A00700070004C006100620065006C0031003500010044004500460041005500
      4C0054005F004300480041005200530045005400010044004500460041005500
      4C0054005F00430048004100520053004500540001000D000A00700070004C00
      6100620065006C00310036000100440045004600410055004C0054005F004300
      4800410052005300450054000100440045004600410055004C0054005F004300
      48004100520053004500540001000D000A00700070004C006100620065006C00
      310037000100440045004600410055004C0054005F0043004800410052005300
      450054000100440045004600410055004C0054005F0043004800410052005300
      4500540001000D000A00}
  end
  object ActionList1: TActionList
    Left = 201
    Top = 101
    object at_insert: TAction
      Caption = #3648#3614#3636#3656#3617' F5'
      ShortCut = 116
      OnExecute = at_insertExecute
    end
    object at_save: TAction
      Caption = #3610#3633#3609#3607#3638#3585' F9'
      Enabled = False
      ShortCut = 120
      OnExecute = at_saveExecute
    end
    object at_exit: TAction
      Caption = #3611#3636#3604
      OnExecute = at_exitExecute
    end
    object at_money: TAction
      Caption = #3588#3639#3609#3648#3591#3636#3609' F12'
      ShortCut = 123
      OnExecute = at_moneyExecute
    end
    object at_print: TAction
      Caption = #3614#3636#3617#3614#3660' F10'
      OnExecute = at_printExecute
    end
  end
  object cds_insert: TClientDataSet
    Aggregates = <>
    Params = <>
    RemoteServer = dm_master.socket_conn
    Left = 277
    Top = 2
  end
  object ds_deposit: TDataSource
    DataSet = cds_deposit
    Left = 91
    Top = 138
  end
  object ppReport1: TppReport
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Custom'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 210079
    PrinterSetup.mmPaperWidth = 147902
    PrinterSetup.PaperSize = 256
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Screen'
    DefaultFileDeviceType = 'PDF'
    EmailSettings.ReportFormat = 'PDF'
    LanguageID = 'Default'
    OpenFile = False
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    ThumbnailSettings.Enabled = True
    ThumbnailSettings.Visible = True
    ThumbnailSettings.DeadSpace = 30
    PDFSettings.EmbedFontOptions = [efUseSubset]
    PDFSettings.EncryptSettings.AllowCopy = True
    PDFSettings.EncryptSettings.AllowInteract = True
    PDFSettings.EncryptSettings.AllowModify = True
    PDFSettings.EncryptSettings.AllowPrint = True
    PDFSettings.EncryptSettings.Enabled = False
    PDFSettings.EncryptSettings.KeyLength = kl40Bit
    PDFSettings.FontEncoding = feAnsi
    PDFSettings.ImageCompressionLevel = 25
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    RTFSettings.DefaultFont.Charset = DEFAULT_CHARSET
    RTFSettings.DefaultFont.Color = clWindowText
    RTFSettings.DefaultFont.Height = -13
    RTFSettings.DefaultFont.Name = 'Arial'
    RTFSettings.DefaultFont.Style = []
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    Left = 293
    Top = 68
    Version = '15.03'
    mmColumnWidth = 135202
    object ppHeaderBand1: TppHeaderBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 69850
      mmPrintPosition = 0
      object ppLabel1: TppLabel
        UserName = 'Label1'
        Border.Weight = 1.000000000000000000
        Caption = #3648#3621#3586#3607#3637#3656#3610#3633#3603#3594#3637
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 48683
        mmTop = 10583
        mmWidth = 13758
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel2: TppLabel
        UserName = 'Label2'
        Border.Weight = 1.000000000000000000
        Caption = 'Label2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 48683
        mmTop = 19050
        mmWidth = 8996
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel3: TppLabel
        UserName = 'Label3'
        Border.Weight = 1.000000000000000000
        Caption = 'Label3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 21960
        mmTop = 10583
        mmWidth = 8996
        BandType = 0
        LayerName = Foreground
      end
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        Border.Weight = 1.000000000000000000
        VarType = vtDateTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 8202
        mmTop = 2117
        mmWidth = 27234
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        Border.Weight = 1.000000000000000000
        Caption = #3618#3629#3604#3648#3591#3636#3609#3613#3634#3585
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 6689
        mmLeft = 52419
        mmTop = 37042
        mmWidth = 15579
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        Border.Weight = 1.000000000000000000
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 6703
        mmLeft = 85461
        mmTop = 37042
        mmWidth = 9102
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        Border.Weight = 1.000000000000000000
        Caption = 'HN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 13758
        mmTop = 10583
        mmWidth = 6350
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel11: TppLabel
        UserName = 'Label11'
        Border.Weight = 1.000000000000000000
        Caption = 'Label11'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 64294
        mmTop = 10583
        mmWidth = 10724
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel12: TppLabel
        UserName = 'Label12'
        Border.Weight = 1.000000000000000000
        Caption = #3610#3634#3607
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 95779
        mmTop = 37042
        mmWidth = 5786
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel15: TppLabel
        UserName = 'Label15'
        Border.Weight = 1.000000000000000000
        Caption = #3612#3641#3657#3619#3633#3610#3613#3634#3585
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 14288
        mmTop = 51594
        mmWidth = 11077
        BandType = 0
        LayerName = Foreground
      end
      object ppLine1: TppLine
        UserName = 'Line1'
        Border.Weight = 1.000000000000000000
        Weight = 0.750000000000000000
        mmHeight = 3969
        mmLeft = 27781
        mmTop = 56621
        mmWidth = 73025
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel16: TppLabel
        UserName = 'Label101'
        Border.Weight = 1.000000000000000000
        Caption = 'AN :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6703
        mmLeft = 13758
        mmTop = 19050
        mmWidth = 6421
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel17: TppLabel
        UserName = 'Label17'
        Border.Weight = 1.000000000000000000
        Caption = 'Label17'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 21960
        mmTop = 19050
        mmWidth = 10848
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        Border.Weight = 1.000000000000000000
        Caption = #3612#3641#3657#3613#3634#3585#3648#3591#3636#3609
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'AngsanaUPC'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        mmHeight = 6668
        mmLeft = 13758
        mmTop = 60854
        mmWidth = 11832
        BandType = 0
        LayerName = Foreground
      end
      object ppLine2: TppLine
        UserName = 'Line2'
        Border.Weight = 1.000000000000000000
        Weight = 0.750000000000000000
        mmHeight = 3969
        mmLeft = 27517
        mmTop = 64823
        mmWidth = 73025
        BandType = 0
        LayerName = Foreground
      end
    end
    object ppDetailBand1: TppDetailBand
      Background1.Brush.Style = bsClear
      Background2.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppFooterBand1: TppFooterBand
      Background.Brush.Style = bsClear
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppDesignLayers1: TppDesignLayers
      object ppDesignLayer1: TppDesignLayer
        UserName = 'Foreground'
        LayerType = ltBanded
        Index = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object cds_print: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 281
    Top = 184
  end
  object ds_print: TDataSource
    DataSet = cds_print
    Left = 339
    Top = 184
  end
  object cds_chk: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dsp_cmd'
    RemoteServer = dm_master.socket_conn
    Left = 208
    Top = 54
  end
  object ppDesigner1: TppDesigner
    Caption = 'ReportBuilder'
    DataSettings.SessionType = 'BDESession'
    DataSettings.AllowEditSQL = False
    DataSettings.DatabaseType = dtParadox
    DataSettings.GuidCollationType = gcString
    DataSettings.IsCaseSensitive = True
    DataSettings.SQLType = sqBDELocal
    Position = poScreenCenter
    Report = ppReport1
    IniStorageType = 'IniFile'
    IniStorageName = '($WINSYS)\RBuilder.ini'
    WindowHeight = 400
    WindowLeft = 100
    WindowTop = 50
    WindowWidth = 600
    Left = 361
    Top = 82
  end
end
